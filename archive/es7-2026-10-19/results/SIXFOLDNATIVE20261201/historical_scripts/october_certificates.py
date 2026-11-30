"""Replay the 97 October certificate pairs as Lean theorems on their exact formulas."""
import argparse
from datetime import datetime
import fcntl
import gzip
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import time

HERE=Path(__file__).resolve().parent
AFTERNOON=HERE.parent.parent
CYCLIC=AFTERNOON/"Cyclic archive recovery"
PROJECT=Path(os.environ["HALL_PROJECT"])
CHECKOUT=Path(os.environ["LIBRARY_CHECKOUT"])
DATA=CHECKOUT/"experiments/es7-central-2026-10-31"
INDEX=AFTERNOON.parent/"other-project-files-sha256.jsonl.gz"
MANIFEST=DATA/"CERTIFICATES.json"
STANDARD={"propext","Classical.choice","Quot.sound"}
EVAL=STANDARD|{"Lean.ofReduceBool","Lean.trustCompiler"}

def module(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    obj=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(obj)
    return obj

engine=module("cyclic_archive_lean",CYCLIC/"Check cyclic proof batches.py")
sha=engine.sha

def now():
    return datetime.now().astimezone().isoformat(timespec="seconds")

def save(path, record):
    with tempfile.NamedTemporaryFile("w",dir=path.parent,delete=False) as fp:
        json.dump(record,fp,indent=2)
        fp.write("\n")
        fp.flush()
        os.fsync(fp.fileno())
    os.replace(fp.name,path)

def environment(project,work):
    binpath=Path(os.environ["LEAN_BIN"])
    output=subprocess.check_output([binpath/"lake","env","printenv","LEAN_PATH"],cwd=project,text=True)
    env=dict(os.environ,LEAN_PATH=os.pathsep.join([str(work),*[str((project/p).resolve()) for p in output.strip().split(os.pathsep) if p]]),LEAN_NUM_THREADS="1")
    return binpath/"lean",env

def geometry(work):
    manifest=json.loads(MANIFEST.read_bytes())
    hashes={r["path"]:r["sha256"] for r in manifest["source_files"]}
    lean,env=environment(CHECKOUT,work)
    names=[]
    sources={}
    for mod in ["Central14Witness","CentralAreaObstructions"]:
        path=DATA/(mod+".lean")
        if sha(path)!=hashes[path.name]:
            raise ValueError("Historical theorem source differs " + str(path))
        src=work/path.name
        shutil.copyfile(path,src)
        build=subprocess.run([lean,"-j1","-s","65536","-M","12000","--root="+str(work),"-o",src.with_suffix(".olean"),src],
                             cwd=CHECKOUT,env=env,text=True,capture_output=True)
        if build.returncode or "error:" in build.stdout+build.stderr:
            raise RuntimeError(build.stdout[-2300:]+build.stderr[-1600:])
        names.extend(mod+"."+x for x in re.findall(r"^theorem (\w+)",src.read_text(),re.M))
        sources[mod]=dict(source_sha256=sha(src),object_sha256=sha(src.with_suffix(".olean")),
                          compiler_warnings=len(re.findall(r": warning:",build.stdout+build.stderr)))
    check=work/"CheckOctoberGeometry.lean"
    check.write_text("import Central14Witness\nimport CentralAreaObstructions\nimport Mathlib.Util.AssertNoSorry\n"+
                     "\n".join(f"assert_no_sorry {n}\n#print axioms {n}" for n in names)+"\n")
    out=subprocess.run([lean,"-j1","-M","12000",check],cwd=CHECKOUT,env=env,text=True,capture_output=True)
    if out.returncode or out.stderr.strip() or "error:" in out.stdout:
        raise RuntimeError(out.stdout[-2400:] + out.stderr[-1800:])
    verified={n:sorted(x.strip() for x in a.split(",")) for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]+)\]",out.stdout)}
    verified.update({n:[] for n in re.findall(r"'([^']+)' does not depend on any axioms",out.stdout)})
    if set(verified)!=set(names) or not all(set(v)<=STANDARD for v in verified.values()):
        raise ValueError("Unexpected geometry axiom audit "+str(verified))
    save(HERE/"Geometry readback.json",dict(completed=now(),manifest_sha256=sha(MANIFEST),sources=sources,
                                              checked=verified,lean=subprocess.check_output([lean,"--version"],text=True).strip()))
    print(len(verified),"kernel-checked geometric declarations",flush=True)

def blob_index(manifest):
    need={r[k+"_sha256"] for r in manifest for k in ("cnf","proof")}
    blobs={}
    with gzip.open(INDEX,"rt") as src:
        for line in src:
            rec=json.loads(line)
            if rec[2] in need:
                blobs[rec[2]]=rec[3]
    return blobs

def materialize(row,field,target,blobs):
    old=DATA/row[field]
    digest=row[field+"_sha256"]
    if old.is_file() and not old.is_symlink():
        shutil.copyfile(old,target)
        mode="historical path"
    else:
        blob=blobs[digest]
        if not re.fullmatch("[0-9a-f]{40}",blob):
            raise ValueError("Unexpected Git object")
        with target.open("wb") as fp:
            subprocess.run(["git","cat-file","blob",blob],stdout=fp,cwd=CHECKOUT,check=True)
        mode="Git blob "+blob
    if sha(target)!=digest:
        raise ValueError("Historical input SHA-256 differs at "+str(old))
    return mode

def validate_dimacs_layout(path):
    line_pattern=re.compile(rb" *(?:-?[1-9][0-9]* +)*0 *\n?")
    header=None
    count=0
    with path.open("rb") as fp:
        for line in fp:
            if line.startswith(b"c") or line==b"\n":
                continue
            if line.startswith(b"p"):
                match=re.fullmatch(rb"p +cnf +([0-9]+) +([0-9]+) *\n?",line)
                if not match or header is not None or count:
                    raise ValueError("Unexpected DIMACS header")
                header=tuple(map(int,match.groups()))
            else:
                if header is None or not line_pattern.fullmatch(line):
                    raise ValueError("The DIMACS layout differs from the Lean reader")
                count+=1
    if header is None or count!=header[1]:
        raise ValueError("DIMACS clause count differs")
    return count

def prepare_refutation(row,inputs,d,formula,fetch,compact=None):
    where={"cnf":fetch(row,"cnf",formula,inputs)}
    if compact:
        saved=compact(row,inputs,d,formula)
        if saved is not None:
            where["proof"],digest,count,derived=saved
            return where,digest,count,derived
    original=d/"input.lrat"
    where["proof"]=fetch(row,"proof",original,inputs)
    trim=CYCLIC/"tools/lrat-trim"
    trace=d/"trimmed.lrat"
    engine.archive.checked([trim,"-a",formula,original,trace],20,b"s VERIFIED")
    count,derived=engine.core.restrict(formula,trace,d)
    engine.archive.checked([trim,"-S",d/"core.cnf",d/"core.lrat"],20,b"s VERIFIED")
    return where,sha(original),count,derived

def replay(row,blobs,work,lean,env,fetch=materialize,namespace="OctoberCNF.D",compact=None,page_proof=None):
    started=time.monotonic()
    with tempfile.TemporaryDirectory(dir=work,prefix="formula-") as tmp:
        d=Path(tmp)
        formula=d/"input.cnf"
        trim=CYCLIC/"tools/lrat-trim"
        where,raw_sha,count,derived=prepare_refutation(row,blobs,d,formula,fetch,compact)
        ns=namespace+row["cnf_sha256"]
        src=d/"OctoberProof.lean"
        pages=page_proof(d/"core.lrat",lean,env) if page_proof else None
        prefix="import OctoberCNFSoundness\n"+(pages["imports"] if pages else "")
        derivation=pages["definition"] if pages else 'private def proof : Array LRAT.IntAction := (LRAT.parseLRATProof (include_str "core.lrat").toUTF8).toOption.getD #[]\n'
        rule="ArchivedResearchCNF.unsat_of_direct_pages clauses positions proofPages" if pages else "OctoberCNF.checked_subset_unsat clauses positions proof"
        src.write_text(prefix+"namespace "+ns+"\nopen Std.Sat Std.Tactic.BVDecide\n"+
                       'def clauses : CNF Nat := Erdos810.SixteenCertificate.readDimacs (include_str "input.cnf")\n'+
                       'private def positions : List Nat := ((include_str "positions.txt").splitOn " ").filterMap String.toNat?\n'+
                       derivation+'theorem unsat : CNF.Unsat clauses := by\n  apply '+rule+'\n  native_decide\n'+
                       'end '+ns+'\nassert_no_sorry '+ns+'.unsat\n#print axioms '+ns+'.unsat\n')
        ax=engine.run_lean(lean,pages["env"] if pages else env,PROJECT,d,src)
        theorem=ns+".unsat"
        if set(ax)!={theorem} or not set(ax[theorem])<=EVAL:
            raise ValueError("Unexpected checked theorem assumptions "+str(ax))
        return dict(cnf=row["cnf"],proof=row["proof"],cnf_sha256=sha(formula),proof_sha256=raw_sha,
                    original_locations=where,initial_clauses_used=count,derived_clauses=derived,
                    positions_sha256=sha(d/"positions.txt"),core_lrat_sha256=sha(d/"core.lrat"),
                    generated_source_sha256=sha(src),theorem=theorem,axioms=ax[theorem],completed=now(),
                    checker_sources={p.name:sha(p) for p in [HERE/"OctoberCNFSoundness.lean",CYCLIC/"CyclicProofSoundness.lean",
                    CYCLIC/"Select LRAT core.py",PROJECT/"SixteenPointCertificate.lean",trim]},
                    seconds=round(time.monotonic()-started,2),**(pages["fields"] if pages else {}))

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work",required=True,type=Path)
    parser.add_argument("--geometry",action="store_true")
    parser.add_argument("--case",help="Check one historical .lrat from CERTIFICATES.json")
    args=parser.parse_args()
    args.work.mkdir(exist_ok=True,parents=True)
    with tempfile.TemporaryDirectory(dir=args.work) as folder:
        work=Path(folder)
        if args.geometry:
            geometry(work)
            return
        lean,env=environment(PROJECT,work)
        for p in [CYCLIC/"CyclicProofSoundness.lean",HERE/"OctoberCNFSoundness.lean"]:
            shutil.copyfile(p,work/p.name)
            audited=engine.run_lean(lean,env,PROJECT,work,work/p.name)
            if len(audited)!=1 or not all(set(a)<=STANDARD for a in audited.values()):
                raise ValueError("Unexpected core soundness assumptions")
        cases=json.loads(MANIFEST.read_bytes())["proofs"]
        if len(cases)!=97 or len({r["proof"] for r in cases})!=len(cases):
            raise ValueError("Historical certificate inventory changed")
        index=blob_index(cases)
        target=HERE/"Lean cases"
        target.mkdir(exist_ok=True)
        lock=(HERE/".cases.lock").open("a+")
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        selected=[r for r in cases if not args.case or args.case==r["proof"]]
        if not selected:
            raise ValueError("Unrecognized certificate name")
        for row in selected:
            path=target/(row["proof_sha256"]+".json")
            old=json.loads(path.read_bytes()) if path.exists() else None
            if old and not args.case:
                if (old["cnf_sha256"],old["proof_sha256"]) != (row["cnf_sha256"],row["proof_sha256"]):
                    raise ValueError("Historical input changed")
                continue
            record=replay(row,index,work,lean,env)
            if old:
                for k in ["cnf_sha256","proof_sha256","positions_sha256","core_lrat_sha256","generated_source_sha256","theorem","axioms","checker_sources"]:
                    if record[k]!=old[k]:
                        raise ValueError("Independent proof readback changed field " + k)
            else:
                save(path,record)
            print(row["proof"],record["initial_clauses_used"],record["derived_clauses"],record["seconds"],flush=True)
        if not args.case:
            groups={}
            aliases=[]
            layouts={}
            for row in cases:
                r=json.loads((target/(row["proof_sha256"]+".json")).read_bytes())
                if (r["cnf_sha256"],r["proof_sha256"])!=(row["cnf_sha256"],row["proof_sha256"]):
                    raise ValueError("Final theorem index mismatch")
                if row["cnf_sha256"] not in layouts:
                    with tempfile.TemporaryDirectory(dir=work) as tmp:
                        file=Path(tmp)/"formula.cnf"
                        materialize(row,"cnf",file,index)
                        layouts[row["cnf_sha256"]]=validate_dimacs_layout(file)
                if (r["cnf"],r["proof"]) != (row["cnf"],row["proof"]):
                    with tempfile.TemporaryDirectory(dir=work) as tmp:
                        for field in ("cnf","proof"):
                            materialize(row,field,Path(tmp)/field,index)
                    aliases.append(dict(cnf=row["cnf"],proof=row["proof"],theorem=r["theorem"],source_cnf=r["cnf"],source_proof=r["proof"]))
                group=str(Path(row["proof"]).parent)
                groups[group]=groups.get(group,0)+1
            save(HERE/"Certified formula index.json",dict(completed=now(),manifest_sha256=sha(MANIFEST),
                 historical_cases=len(cases),distinct_formulas=len({r["cnf_sha256"] for r in cases}),
                 groups=groups,matching_historical_aliases=aliases,validated_dimacs_clause_counts=layouts,lean=subprocess.check_output([lean,"--version"],text=True).strip()))
            print("All 97 historical certificate pairs are covered.",flush=True)
if __name__=="__main__":
    main()
