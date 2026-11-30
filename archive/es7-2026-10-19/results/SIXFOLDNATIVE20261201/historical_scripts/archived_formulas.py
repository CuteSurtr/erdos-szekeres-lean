"""Recheck archived Erdős–Szekeres SAT formulas using Lean's verified LRAT theorem."""
import argparse
from contextlib import contextmanager
import fcntl
import gzip
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import shutil
import sqlite3
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
AFTER = HERE.parent.parent
OLD = AFTER.parent/"Verification 2026-11-23 1850/Overnight replay"
CENTRAL = HERE.parent/"October central certificates"
CYC = AFTER/"Cyclic archive recovery"
STORAGE = AFTER/"Erdős–Szekeres archive recovery"
ARCH = Path(os.environ["PROOF_ARCHIVES"])

def load(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    m=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return m

paging=load("archived_formula_blocks",HERE/"Check common base.py")
proof_pages=load("archived_lrat_pages",HERE/"Proof pages.py")
central=load("october_certificate_checker",CENTRAL/"Check October certificates.py")
storage=load("historical_container_reader",STORAGE/"Recover research archive.py")
sha=central.sha

def candidates():
    ledger=OLD/"ES proof replay.sqlite"
    with sqlite3.connect(ledger.as_uri()+"?mode=ro",uri=True) as db:
        states=dict(db.execute("select state,count(*) from cases group by state"))
        if states!={"unfinished":20,"verified":821}:
            raise ValueError("The historical research replay ledger changed")
        for name,plan,detail,compressed in db.execute("select proof,payload,detail,archive_bytes from cases where state='verified'"):
            row=json.loads(plan)
            verdict=json.loads(detail)
            if row["proof"]!=name:
                raise ValueError("Historical proof index path mismatch")
            raw=row.get("bytes") or verdict.get("proof_bytes")
            yield dict(cnf=row["base"],proof=name,clauses=row.get("clauses",[]),
                       cnf_sha256=row.get("cnf_sha") or verdict["cnf_sha"],
                       proof_sha256=row.get("proof_sha") or verdict["proof_sha"],
                       raw_bytes=raw,compressed_bytes=compressed)

@contextmanager
def data_stream(name,config):
    inventory,bases=config
    if name.startswith("@replay/"):
        rel=storage.meta.member_path(name.removeprefix("@replay/"))
        p=OLD/rel
        if not p.is_file() and rel.as_posix() in {"work/c3-base.cnf","work/central34-base.cnf"}:
            local=bases/rel.name
            if not local.is_file():
                subprocess.run(["python3","-I","-B",OLD/"Formula generators/Build bases.py",bases],check=True)
            p=local
        if p.suffix!=".zst":
            with p.open("rb") as src:yield src
        else:
            with p.open("rb") as src,storage.pipeline([[storage.TOOLS/"zstd-pipe","unpack"]],src) as stream:
                yield stream
        return
    rel=storage.meta.member_path(name)
    raw_path=ARCH/rel
    if raw_path.suffix!=".zst":
        with raw_path.open("rb") as src:yield src
        return
    info=inventory[name]
    rec=storage.load_record(info)
    source=None
    if not rec or rec["state"] not in {"ready","removed"}:
        try:
            source=raw_path.open("rb")
        except FileNotFoundError:
            rec=storage.load_record(info)
            if not rec or rec["state"] not in {"ready","removed"}:raise
    if source:
        with source as src,storage.pipeline([[storage.TOOLS/"zstd-pipe","unpack"]],src) as stream:
            yield stream
    else:
        with storage.raw_stream(rec) as stream:
            yield stream

def fetch(row,field,dest,config):
    name=row[field]
    with data_stream(name,config) as raw, dest.open("wb") as out:
        clauses=row["clauses"] if field=="cnf" else []
        if clauses:
            for ln in raw:
                if ln.startswith(b"p cnf "):
                    _,_,variables,count=ln.split()
                    out.write(b"p cnf %d %d\n"%(int(variables),int(count)+len(clauses)))
                    break
                out.write(ln)
            else:raise ValueError("Original DIMACS header missing")
        tail=b"\n"
        for block in iter(lambda:raw.read(4<<20),b""):
            out.write(block)
            tail=block[-1:]
        if clauses and tail!=b"\n":
            out.write(b"\n")
        for clause in clauses:
            out.write((" ".join(map(str,clause))+(" 0\n" if clause else "0\n")).encode())
    if sha(dest)!=row[field+"_sha256"]:
        raise ValueError("Historical "+field+" digest mismatch: "+str(name))
    if field=="cnf":
        if "block_base" in row:
            base=row["block_base"]
            if any(type(lit) is not int or not 0<abs(lit)<=base["variables"] for clause in row["clauses"] for lit in clause):
                raise ValueError("Invalid cube clause")
            count=base["clauses"]+len(row["clauses"])
        else:
            count=central.validate_dimacs_layout(dest)
        return str(name)+", "+str(count)+" checked DIMACS rows"
    return name

def retained_core(row,config,work,formula):
    first=storage.load_record(config[0][row["proof"]])
    if not first or first["state"] not in ("ready","removed") or not first.get("compact_sha256"):return None
    solver=storage.lossless_blocks().solver_archive()
    saved=solver.record(first["compact_sha256"])
    if not saved:return None
    if (saved["cnf_sha256"],saved["raw_sha256"],saved["historical_sha256"])!=(row["cnf_sha256"],row["proof_sha256"],first["sha256"]):
        raise ValueError("Compact solver proof does not identify this historical formula and trace")
    solver.settings()
    solver.check_proof(saved,formula,work)
    return ("Verified compact LRAT "+saved["object_sha256"]+"; historical trace matched at conversion",
            saved["raw_sha256"],saved["selected_clauses"],saved["derived_clauses"])

def update_coverage():
    expected={r["proof"]:r for r in candidates()}
    published=HERE/"Formula coverage.json"
    with (HERE/".coverage.lock").open("a+") as guard:
        fcntl.flock(guard,fcntl.LOCK_EX)
        formulas=set()
        proofs=set()
        completed=set()
        for path in (HERE/"Lean cases").glob("*.json"):
            result=json.loads(path.read_bytes())
            name=result["proof"]
            row=expected.get(name)
            if (row is None or path.stem!=hashlib.sha256(name.encode()).hexdigest() or
                    result["cnf_sha256"]!=row["cnf_sha256"] or result["proof_sha256"]!=row["proof_sha256"] or
                    result["theorem"]!="ArchivedResearchCNF.D"+row["cnf_sha256"]+".unsat" or
                    not set(result["axioms"])<=central.engine.COMPILED):
                raise ValueError("Archived theorem index mismatch at "+path.name)
            formulas.add(row["cnf_sha256"])
            proofs.add(row["proof_sha256"])
            completed.add(name)
        counts=dict(verified_lean_formulas=len(completed),historical_complete_runs=len(expected),historical_unfinished_runs=20,
                    distinct_formula_sha256=len(formulas),distinct_proof_sha256=len(proofs))
        sixfold=HERE.parent/"Sixfold octagon cube covers/Complete finite refutations"
        audit=sixfold/"Completed case scratch retirement.json"
        other={}
        if audit.is_file():
            record=json.loads(audit.read_bytes())
            aggregate=sixfold/"Complete finite refutations.json"
            if not record["second_aggregate_import"] or sha(aggregate)!=record["final_report_sha256"]:
                raise ValueError("The independent sixfold import differs from its archive")
            modules=json.loads(aggregate.read_bytes())["cases"]
            for item in record["cases"]:
                module=item["module"]
                case=json.loads((sixfold/"Checked cases"/(module.removeprefix("SixfoldLeaf")+".json")).read_bytes())
                name=case["archived_proof"]
                row=expected[name]
                theorem=module+".unsat"
                if (item["compiled_case_sha256"]!=modules[module] or case["theorem"]!=theorem or
                        set(case["independent_import"])!={theorem} or not set(case["independent_import"][theorem])<=central.engine.COMPILED or
                        row["cnf_sha256"]!=item["cnf_sha256"] or row["cnf_sha256"]!=case["original_cnf_sha256"] or
                        row["proof_sha256"]!=item["raw_proof_sha256"] or row["proof_sha256"]!=case["archived_proof_sha256"] or
                        row["raw_bytes"]!=case["historical_raw_proof_bytes"] or row["raw_bytes"]!=item["raw_proof_bytes"]):
                    raise ValueError("The independent sixfold proof differs from the archived case "+name)
                if name not in completed:other[name]=theorem
        counts.update(additional_cases_from_sixfold_import=other,completed_cases_with_a_matching_lean_proof=len(completed)+len(other))
        previous=json.loads(published.read_bytes()) if published.is_file() else {}
        if any(previous.get(k)!=v for k,v in counts.items()):
            central.save(published,dict(updated=central.now(),**counts))
        return counts

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work",type=Path)
    parser.add_argument("--status",action="store_true",help="Verify the saved case receipts and refresh the coverage count")
    parser.add_argument("--max-raw-bytes",type=int)
    parser.add_argument("--limit",type=int)
    parser.add_argument("--case")
    parser.add_argument("--paged",action="store_true",help="Reuse compiled clause blocks of common base formulas")
    args=parser.parse_args()
    if args.status:
        print(json.dumps(update_coverage()),flush=True)
        return
    if args.work is None:parser.error("--work is required for a replay")
    args.work.mkdir(parents=True,exist_ok=True)
    results=HERE/"Lean cases"
    results.mkdir(exist_ok=True)
    lock=(HERE/".proofs.lock").open("a+")
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    storage.settings()
    cfg=({r["path"]:r for r in storage.inventory()},args.work/"bases")
    records=list(candidates())
    selected=[r for r in records if (not args.case or r["proof"]==args.case)
              and (not args.max_raw_bytes or r["raw_bytes"] and r["raw_bytes"]<=args.max_raw_bytes)]
    selected.sort(key=lambda r:r["raw_bytes"] or r["compressed_bytes"]*6)
    if args.case and len(selected)!=1:
        raise ValueError("Unrecognized proof or size filter")
    with tempfile.TemporaryDirectory(dir=args.work) as folder:
        work=Path(folder)
        lean,env=central.environment(central.PROJECT,work)
        proof_pages.setup(lean,env,work,central)
        for p in [CYC/"CyclicProofSoundness.lean",CENTRAL/"OctoberCNFSoundness.lean"]:
            dst=work/p.name
            shutil.copyfile(p,dst)
            ax=central.engine.run_lean(lean,env,central.PROJECT,work,dst)
            if len(ax)!=1 or not set(next(iter(ax.values())))<=central.STANDARD:
                raise ValueError("Unexpected assumptions in the subset theorem")
        count=0
        common={}
        for row in selected:
            key=hashlib.sha256(row["proof"].encode()).hexdigest()
            result=results/(key+".json")
            old=json.loads(result.read_bytes()) if result.is_file() else None
            if old and not args.case:
                if (old["cnf_sha256"],old["proof_sha256"])!=(row["cnf_sha256"],row["proof_sha256"]):
                    raise ValueError("Stale archived certificate receipt")
                continue
            use_blocks=old.get("representation")=="checked clause blocks" if old else args.paged and row["cnf"].startswith("@replay/")
            size=old.get("lrat_page_bytes",0) if old else -1
            def page_proof(core,compiler,library):
                return proof_pages.prepare(core,compiler,library,central,size)
            if use_blocks:
                name=row["cnf"]
                if name not in common:
                    bases=cfg[1]
                    bases.mkdir(exist_ok=True)
                    if name.startswith("@replay/work/"):
                        source=bases/Path(name).name
                        if not source.exists():
                            subprocess.run(["python3","-I","-B",OLD/"Formula generators/Build bases.py",bases],check=True)
                    else:
                        source=bases/(hashlib.sha256(name.encode()).hexdigest()+".cnf")
                        if not source.exists():
                            with data_stream(name,cfg) as stream, tempfile.NamedTemporaryFile("wb",dir=bases,delete=False) as fp:
                                shutil.copyfileobj(stream,fp,4<<20)
                                tmp=Path(fp.name)
                            tmp.replace(source)
                    common[name]=paging.compile_base(source,args.work/"block-library",lean,env,central)
                base,lib=common[name]
                receipt=paging.proof(row,cfg,work,lean,lib,fetch,base,central,compact=retained_core,page_proof=page_proof)
            else:
                receipt=central.replay(row,cfg,work,lean,env,fetch=fetch,namespace="ArchivedResearchCNF.D",compact=retained_core,page_proof=page_proof)
            if old:
                for k in ("cnf_sha256","proof_sha256","positions_sha256","core_lrat_sha256","generated_source_sha256","theorem","axioms"):
                    if receipt[k]!=old[k]:
                        raise ValueError("Independent certificate readback changed "+k)
                if size:
                    for k in ("lrat_page_sha256","lrat_module_sources","lrat_module_objects"):
                        if receipt[k]!=old[k]:
                            raise ValueError("Independent LRAT page readback changed "+k)
            else:
                central.save(result,receipt)
            print(row["proof"],receipt["initial_clauses_used"],receipt["derived_clauses"],receipt["seconds"],flush=True)
            count+=1
            if args.limit and count>=args.limit:break
    print(update_coverage()["verified_lean_formulas"],"archived proofs checked in Lean",flush=True)
if __name__=="__main__":
    main()
