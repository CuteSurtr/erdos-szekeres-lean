"""Produce replayable Lean theorems for batches of historical cyclic formulas."""
import argparse
import concurrent.futures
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
import sqlite3
import subprocess
import tempfile
import time

HERE=Path(__file__).resolve().parent
RECEIPTS=HERE/"Lean batches"

def load(name, path):
    spec=importlib.util.spec_from_file_location(name,path)
    module=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module

archive=load("cyclic_recovery",HERE/"Cyclic archive.py")
core=load("core_selection",HERE/"Select LRAT core.py")
sha=archive.metadata.sha_file
STANDARD={"propext","Classical.choice","Quot.sound"}
COMPILED=STANDARD|{"Lean.ofReduceBool","Lean.trustCompiler"}

def run_lean(lean,env,project,folder,path):
    obj=path.with_suffix(".olean")
    run=subprocess.run([lean,"-j1","-s","65536","-M","14000","-DwarningAsError=true","--root="+str(folder),
                        "-o",obj,path],cwd=project,env=env,text=True,capture_output=True)
    if run.returncode or run.stderr.strip():
        raise RuntimeError(f"Lean returned {run.returncode} for {path.name}\n{run.stdout[-2200:]}\n{run.stderr[-1300:]}")
    return {n:sorted(a.strip() for a in raw.split(",")) for n,raw in
            re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]+)\]",run.stdout)}

def setup(project,work):
    shared=work/"shared"
    shared.mkdir(parents=True,exist_ok=True)
    libpaths=subprocess.check_output(["lake","env","printenv","LEAN_PATH"],cwd=project,text=True).strip()
    env=dict(os.environ,LEAN_PATH=os.pathsep.join([str(shared),*[str((project/p).resolve()) for p in libpaths.split(os.pathsep) if p]]),LEAN_NUM_THREADS="1")
    lean=Path(subprocess.check_output(["lake","env","which","lean"],cwd=project,text=True).strip())
    sound=shared/"CyclicProofSoundness.lean"
    shutil.copyfile(HERE/sound.name,sound)
    rec=run_lean(lean,env,project,shared,sound)
    if set(rec)!={"Erdos810.CyclicArchive.all_exact_formulas_unsat"} or not set(next(iter(rec.values())))<=STANDARD:
        raise ValueError("The generic soundness theorem has unexpected assumptions")
    modules={}
    for base in sorted(archive.config()["bases"]):
        data=archive.base_data(base)
        raw=shared/(base+".cnf")
        raw.write_bytes(data)
        name="CyclicBase"+base[:10]
        src=shared/(name+".lean")
        src.write_text("import CyclicProofSoundness\nnamespace Erdos810.CyclicArchive\n"+
                       f'def base_{base} : Array (Std.Sat.CNF.Clause Nat) :=\n  (Erdos810.SixteenCertificate.readDimacs (include_str "{raw.name}")).toArray\n'+
                       "end Erdos810.CyclicArchive\n")
        run_lean(lean,env,project,shared,src)
        modules[base]=name
    return lean,env,modules

def get_row(digest):
    with archive.connect() as db:
        row=db.execute("""select * from proofs where formula_sha=?
                          order by case when state in ('removed','ready') then 0 else 1 end,path limit 1""",(digest,)).fetchone()
        if row is None:raise ValueError(f"Unknown formula {digest}")
        return dict(row)

def canonical_proof(row, formula, directory):
    out=directory/"compact.drat"
    if row["state"] not in ("removed","ready"):
        path=Path(archive.config()["original_root"])/archive.metadata.member_path(row["path"])
        try:
            raw=path.read_bytes()
        except FileNotFoundError:
            row=get_row(row["formula_sha"])
            if row["state"] not in ("removed","ready"):
                raise
        else:
            if archive.digest(raw)!=row["gzip_sha"]:
                raise ValueError("Historical gzip checksum mismatch")
            data=gzip.decompress(raw)
            if archive.digest(data)!=row["raw_sha"]:
                raise ValueError("Original DRAT checksum mismatch")
            original=directory/"original.drat"
            original.write_bytes(data)
            archive.checked([archive.TOOLS/"drat-trim",formula,original,"-C","-l",out],0,b"s VERIFIED")
            if not out.is_file() or out.stat().st_size==0:out.write_bytes(b"a\x00")
            return out
    packed=archive.read_compact(row)
    if archive.digest(packed)!=row["compact_sha"]:
        raise ValueError("Stored proof checksum mismatch")
    out.write_bytes(gzip.decompress(packed))
    return out

def leaf_files(row,directory,dest,read_proof=canonical_proof):
    directory.mkdir()
    formula=directory/"leaf.cnf"
    archive.write_formula(row,formula)
    proof=read_proof(row,formula,directory)
    if proof.suffix==".lrat":
        exported=proof
        archive.checked([archive.TOOLS/"lrat-trim","-S",formula,exported],20,b"s VERIFIED",timeout=None)
        proof_key="canonical_lrat_sha256"
    else:
        exported=directory/"full.lrat"
        archive.checked([archive.TOOLS/"drat-trim",formula,proof,"-L",exported],0,b"s VERIFIED")
        proof_key="canonical_drat_sha256"
    count,steps=core.restrict(formula,exported,directory)
    archive.checked([archive.TOOLS/"lrat-trim","-S",directory/"core.cnf",directory/"core.lrat"],20,b"s VERIFIED",timeout=None)
    units=dest/("u"+row["formula_sha"]+".txt")
    ids=dest/("p"+row["formula_sha"]+".txt")
    cert=dest/("c"+row["formula_sha"]+".lrat")
    units.write_bytes(row["units"])
    (directory/"positions.txt").rename(ids)
    (directory/"core.lrat").rename(cert)
    out=dict(formula_sha256=row["formula_sha"],units_sha256=sha(units),
             positions_sha256=sha(ids),lrat_sha256=sha(cert),initial_clauses_used=count,derived_clauses=steps)
    out[proof_key]=sha(proof)
    shutil.rmtree(directory)
    return out

def group_key(digests):
    return hashlib.sha256(("\n".join(digests)+"\n").encode()).hexdigest()

def build(project,work,setup_values,digests,lookup=get_row,read_proof=canonical_proof,object_dir=None):
    lean,env,modules=setup_values
    rows=[lookup(d) for d in digests]
    bases={r["base"] for r in rows}
    if len(bases)!=1 or len(set(digests))!=len(digests):
        raise ValueError("A batch must contain distinct formulas from one base")
    base=bases.pop()
    key=group_key(digests)
    pack="Batch"+key
    started=time.monotonic()
    with tempfile.TemporaryDirectory(prefix="group-",dir=work) as tmp:
        dest=Path(tmp).resolve()
        records=[]
        lines=["import "+modules[base],"set_option autoImplicit false","namespace Erdos810.CyclicArchive."+pack,
               "open Std.Sat Erdos810.CyclicArchive"]
        names=[]
        for row in rows:
            record=leaf_files(row,dest/"leaf",dest,read_proof)
            digest=row["formula_sha"]
            name="leaf_"+digest
            names.append(name)
            records.append(record)
            lines.extend([f'private def {name} : LeafEvidence := evidence "{digest}"',
                          f'  (include_str "u{digest}.txt") (include_str "p{digest}.txt") (include_str "c{digest}.lrat")'])
        lines+=[f'def leaves : List LeafEvidence := [{", ".join(names)}]',
                f'theorem all_unsat : ∀ leaf ∈ leaves, CNF.Unsat (base_{base}.toList ++ leaf.units) := by',
                "  apply all_exact_formulas_unsat","  native_decide",
                "end Erdos810.CyclicArchive."+pack,
                "assert_no_sorry Erdos810.CyclicArchive."+pack+".all_unsat",
                "#print axioms Erdos810.CyclicArchive."+pack+".all_unsat"]
        src=dest/(pack+".lean")
        src.write_text("\n".join(lines)+"\n")
        rec=run_lean(lean,env,project,dest,src)
        theorem="Erdos810.CyclicArchive."+pack+".all_unsat"
        if set(rec)!={theorem} or not set(rec[theorem])<=COMPILED:
            raise ValueError(f"Unexpected group assumption {rec}")
        if object_dir is not None:
            object_dir.mkdir(parents=True,exist_ok=True)
            shutil.copyfile(src.with_suffix(".olean"),object_dir/(pack+".olean"))
        return dict(group=key,base_sha256=base,theorem=theorem,axioms=rec[theorem],leaves=records,
                    source_sha256=sha(src),soundness_sha256=sha(HERE/"CyclicProofSoundness.lean"),
                    core_selection_sha256=sha(HERE/"Select LRAT core.py"),
                    lean=subprocess.check_output([lean,"--version"],text=True).strip(),
                    seconds=round(time.monotonic()-started,3),completed=datetime.now().astimezone().isoformat(timespec="seconds"))

def save(result):
    RECEIPTS.mkdir(exist_ok=True)
    target=RECEIPTS/(result["group"]+".json")
    if target.exists():
        prev=json.loads(target.read_bytes())
        for key in ("base_sha256","leaves","source_sha256","soundness_sha256","axioms","theorem"):
            if result[key]!=prev[key]:raise ValueError(f"Changed batch replay {key}")
        return
    with tempfile.NamedTemporaryFile("w",dir=RECEIPTS,delete=False) as out:
        temp=Path(out.name)
        json.dump(result,out,separators=(",",":"))
        out.write("\n")
        out.flush()
        os.fsync(out.fileno())
    try:
        os.link(temp,target)
    finally:
        temp.unlink(missing_ok=True)

def verified():
    done=set()
    for path in RECEIPTS.glob("*.json"):
        rec=json.loads(path.read_bytes())
        digests=[r["formula_sha256"] for r in rec["leaves"]]
        if (path.stem!=group_key(digests) or rec["soundness_sha256"]!=sha(HERE/"CyclicProofSoundness.lean")
                or rec["core_selection_sha256"]!=sha(HERE/"Select LRAT core.py") or set(digests)&done):
            raise ValueError("Stale, overlapping or damaged Lean batch receipt")
        done.update(digests)
    return done

def groups_to_check(done, size):
    with archive.connect() as db:
        rows=list(db.execute("""select base,formula_sha,min(gzip_bytes) as old_size,
            min(case when state in ('ready','removed') then 0 when state='kept' then 1 else 2 end) as tier
            from proofs group by base,formula_sha order by tier,old_size,formula_sha"""))
    buckets={}
    weights={}
    for row in rows:
        digest=row["formula_sha"]
        if digest in done:
            continue
        base=row["base"]
        bucket=buckets.setdefault(base,[])
        weight=weights.get(base,0)
        if bucket and (len(bucket)>=size or weight+row["old_size"]>40*1024**2):
            yield bucket
            bucket=buckets[base]=[]
            weight=0
        bucket.append(digest)
        weights[base]=weight+row["old_size"]
    for bucket in buckets.values():
        if bucket:yield bucket

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work",required=True,type=Path)
    parser.add_argument("--project",type=Path,default=Path(os.environ["HALL_PROJECT"]))
    parser.add_argument("--group-size",type=int,choices=range(1,65),default=12)
    parser.add_argument("--jobs",type=int,choices=range(1,5),default=1)
    parser.add_argument("--worker-limit-file",type=Path)
    parser.add_argument("--batches",type=int,help="Stop after this many new groups")
    parser.add_argument("--recheck",type=Path,help="Replay an existing JSON receipt exactly")
    args=parser.parse_args()
    work=args.work.resolve()
    work.mkdir(parents=True,exist_ok=True)
    project=args.project.resolve()
    state=setup(project,work)
    if args.recheck:
        old=json.loads(args.recheck.read_bytes())
        result=build(project,work,state,[r["formula_sha256"] for r in old["leaves"]])
        for field in ("group","base_sha256","leaves","source_sha256","soundness_sha256","axioms","theorem"):
            if result[field]!=old[field]:raise ValueError("Different proof replay "+field)
        print("Independently rechecked",len(result["leaves"]),"formulas",flush=True)
        return
    lock=(HERE/".lean-batches.lock").open("a+")
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    done=verified()
    groups=iter(groups_to_check(done,args.group_size))
    submitted=0
    active=set()
    finished=False
    last=0
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
        while active or not finished:
            limit=args.jobs
            if args.worker_limit_file and args.worker_limit_file.exists():
                raw=args.worker_limit_file.read_text().strip()
                if raw.isdecimal():limit=max(1,min(args.jobs,int(raw)))
            while not finished and len(active)<limit:
                group=next(groups,None) if args.batches is None or submitted<args.batches else None
                if group is None:
                    finished=True
                else:
                    active.add(pool.submit(build,project,work,state,group))
                    submitted+=1
            if not active:break
            complete,active=concurrent.futures.wait(active,timeout=3,return_when=concurrent.futures.FIRST_COMPLETED)
            for future in complete:
                result=future.result()
                save(result)
                done.update(r["formula_sha256"] for r in result["leaves"])
                if time.monotonic()-last>45 or (finished and not active):
                    print(len(done),"unique cyclic formulas Lean-checked",flush=True)
                    last=time.monotonic()
    print("Completed this Lean batch pass.",flush=True)

if __name__=="__main__":
    main()
