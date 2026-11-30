"""Bind the two C6UPPER bases, all archived sign cubes and their small ordering refutations."""
import os
from collections import defaultdict
import csv
import hashlib
import importlib.util
from itertools import combinations, product
import json
from pathlib import Path
import shutil
import subprocess

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
ARCH = ROOT/"Erdős–Szekeres proofs/Archived SAT formulas"
RESULTS = Path(os.environ["C6UPPER_RECORD"])
spec=importlib.util.spec_from_file_location("historical_archive_sixfold",ARCH/"Check archived formulas.py")
archive=importlib.util.module_from_spec(spec);spec.loader.exec_module(archive)
PINS={"replay-2026-11-06/results.tsv":"b8d4f6e61db28b909f6c1756fa70eb91f0c504328ba947378b9ee3e492cd92fa",
      "noty12-2026-11-06/results.tsv":"19c8065a55a0fef5fddd4e56a4da81fe6aee1bbcf97493d86950ad30100759db",
      "noty12-2026-11-06/cubes.sha256":"51c9ba32d4020be0bb547049e3ca94263ba48a6a726333f47edeb11f8d8b8f1f"}
BASE={"A":"542c8a3a2c4484a7d60b5fdb8efc0f3506d782031fc4b4625604b360211ad51e","B":"479e31a9e8d58d752c86b9abf02fb799c10615a7e61a88f132c49734674f37fc"}
META={"A":"f8bf1cd8b0b1e8ab61ed4ed26439254ef40fdbb0850902f004b5db97ef2f9791","B":"f7f56d2108524d3c3d67dabfbeff6f6085fb426b55bf5aa51263d032a01fbce6"}
COLLECTION="es8-c6c7-review-2026-11-04/"


def history():
    for name,h in PINS.items():
        if archive.sha(RESULTS/name)!=h:raise ValueError("Changed historical replay ledger "+name)
    rows={}
    for kind,name in [("positive","replay-2026-11-06/results.tsv"),("negative","noty12-2026-11-06/results.tsv")]:
        with (RESULTS/name).open() as stream:
            for r in csv.DictReader(stream,delimiter="\t"):
                if r["cadical_rc"]!="20" or r["verdict"]!="ACCEPTED" or r["cake_line"]!="s VERIFIED UNSAT":
                    raise ValueError("Unexpected archived verdict")
                tag=r.get("enc","B");cube=r["cube"];key=(tag,cube)
                if key in rows or cube[0]!=("n" if kind=="negative" else "c"):
                    raise ValueError("Duplicate or malformed historical cube")
                rows[key]=r
    negatives={Path(path).stem:h for h,path in (line.split() for line in (RESULTS/"noty12-2026-11-06/cubes.sha256").read_text().splitlines())}
    if len(rows)!=96 or negatives!={n:r["cnf_sha256"] for (tag,n),r in rows.items() if n.startswith("n")}:
        raise ValueError("Incomplete sign partition in the archived ledgers")
    return rows


def dimacs(cl):
    return (" ".join(map(str,cl))+" 0\n").encode()


def prove(target,clauses,variables):
    path=target.with_suffix(".cnf");raw=target.with_suffix(".lrat")
    path.write_bytes(f"p cnf {variables} {len(clauses)}\n".encode()+b"".join(map(dimacs,clauses)))
    tool=archive.CYC/"tools"
    cad=subprocess.run([tool/"cadical","-q","--lrat","--binary=false",path,raw],capture_output=True)
    check=subprocess.run([tool/"lrat-trim","-S",path,raw],capture_output=True) if cad.returncode==20 else None
    if check is None or check.returncode!=20 or b"s VERIFIED" not in check.stdout.splitlines():
        raise ValueError("Invalid finite order refutation "+target.name)
    return archive.sha(raw)


def prepare(tag,work,cfg,logs):
    work.mkdir(parents=True,exist_ok=True)
    with archive.data_stream(COLLECTION+tag+"6.meta.json.zst",cfg) as stream:info=stream.read()
    if hashlib.sha256(info).hexdigest()!=META[tag]:raise ValueError("Original encoder metadata differs")
    pairs=list(combinations(range(1,5),2));ymap=json.loads(info)["Y"]
    num={x:ymap[str(x[0])+","+str(x[1])] for x in pairs}
    variables=list(num.values())
    if len(set(variables))!=6:raise ValueError("Repeated phase variable")
    wanted={}
    for i,j,k in combinations(range(1,5),3):
        v=(-num[i,j],-num[j,k],num[i,k])
        for clause in (v,tuple(-i for i in v)):wanted[frozenset(clause)]=None
    base=work/"base.cnf"
    with archive.data_stream(COLLECTION+tag+"6.cnf.zst",cfg) as stream,base.open("wb") as out:shutil.copyfileobj(stream,out,4<<20)
    if archive.sha(base)!=BASE[tag]:raise ValueError("Original base SHA-256 differs")
    with base.open("rb") as fp:
        header=fp.readline();words=header.split()
        if words!=[b"p",b"cnf",b"78059",b"2387083"]:raise ValueError("Unexpected phase base header")
        prefix=hashlib.sha256(b"p cnf 78059 2387089\n")
        first={str(i).encode() for v in variables for i in (v,-v)}
        for line_no,line in enumerate(fp):
            prefix.update(line)
            if len(line)<50 and line.split(None,1)[0] in first:
                values=tuple(map(int,line.split()))
                if len(values)==4 and values[-1]==0:
                    clause=frozenset(values[:-1])
                    if clause in wanted and wanted[clause] is None:wanted[clause]=(line_no,values[:-1])
        if line_no+1!=2387083 or not line.endswith(b"\n") or any(v is None for v in wanted.values()):
            raise ValueError("An expected transitivity clause is absent from the original base")
    ordered=sorted(wanted.values());core=[v for pos,v in ordered];pos=[i for i,_ in ordered]
    packed=work/"core.txt";packed.write_bytes(b"".join(map(dimacs,core)))
    groups=defaultdict(list)
    for i in pos:groups[i//archive.paging.PAGE].append(i%archive.paging.PAGE)
    (work/"positions.txt").write_text("".join(" ".join(map(str,[b,*lines]))+"\n" for b,lines in groups.items()))
    possible=[];rejected=[];table=[];source_rows=[]
    for sign in ([1] if tag=="A" else [1,-1]):
        for other in product((0,1),repeat=5):
            name=("c" if sign==1 else "n")+"".join(map(str,other));record=logs[tag,name]
            lits=[variables[0]*sign]+[v if bit else -v for v,bit in zip(variables[1:],other)]
            h=prefix.copy();h.update(b"".join(dimacs([v]) for v in lits));digest=h.hexdigest()
            if digest!=record["cnf_sha256"]:raise ValueError(f"Reconstructed {tag}/{name} differs")
            if sign==1:
                path=COLLECTION+tag+"6_cubes/"+name+".cnf.zst"
                h2=hashlib.sha256()
                with archive.data_stream(path,cfg) as actual:
                    for chunk in iter(lambda:actual.read(4<<20),b""):h2.update(chunk)
                if h2.hexdigest()!=digest:raise ValueError("Archived cube file has different bytes")
            elif list(map(int,record["units"].split()))!=lits:raise ValueError("Negative cube sign order changed")
            bad=any(all(-v in lits for v in cl) for cl in core)
            (rejected if bad else possible).append((name,lits));table.append(lits)
            source_rows.append(dict(cube=name,cnf_sha256=digest,historical_cake_verdict=record["cake_line"]))
    if (len(table),len(possible),len(rejected))!=((32,12,20) if tag=="A" else (64,24,40)):
        raise ValueError("The original strict-order split differs")
    gate=[[variables[0]]] if tag=="A" else []
    (work/"gate.txt").write_bytes(b"".join(map(dimacs,gate)))
    (work/"all.txt").write_bytes(b"".join(map(dimacs,table)))
    (work/"possible.txt").write_bytes(b"".join(dimacs(lits) for _,lits in possible))
    (work/"rejected.txt").write_bytes(b"".join(dimacs(lits) for _,lits in rejected))
    proofs={}
    for name,lits in rejected:proofs[name]=prove(work/name,core+[[v] for v in lits],max(variables))
    proofs["cover"]=prove(work/"cover",gate+[[-v for v in pat] for pat in table],max(variables))
    proofs["orders"]=prove(work/"orders",core+gate+[[-v for v in pat] for _,pat in possible],max(variables))
    return dict(encoder=tag,base_sha256=BASE[tag],metadata_sha256=META[tag],original_variables=78059,
        original_base_clauses=2387083,ordering_variables=variables,transitivity_positions=pos,transitivity_clause_count=8,
        cases=source_rows,locally_stored_cube_files_checked=32,sign_patterns=len(table),possible_orders=len(possible),impossible_patterns=len(rejected),
        rejected_names=[name for name,lits in rejected],small_lrat_sha256=proofs)
