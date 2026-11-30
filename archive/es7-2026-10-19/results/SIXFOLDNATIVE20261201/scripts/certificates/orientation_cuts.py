"""Verify the original sixfold witnesses and independently import their Euclidean exclusions and signed clauses."""
import argparse
from collections import Counter, defaultdict
from datetime import datetime
import gzip
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tarfile
import tempfile

import certbuild as build

HERE = build.SOURCES
PINS = {
    "Contents.json": "9ca4fa21791a46612d1ddf151096d42cfbbb2134b65cea50986d396976cf586f",
    "Witness and model index.jsonl.gz": "d13655a88dae6ed12a33f5cb10e8308d66ba57c0fdb2983934e69cd095b368fb",
    "Original paths.jsonl.gz": "5e4009953f7267c2ac9423cbd252ab866bb244bfee2670d2ceb2c561a9084466",
}
MODULES = ("CheckedQuadratic", "SixfoldOrientationCuts", "SixfoldOrbitClauses", "SixfoldArchiveCuts")
FILES = {
    "cuts.clauses": "bb7ba1a26632812dcdf0f9b5706117c20d2fd0399c5e3db0024c0863dc36d24f",
    "cuts_verified.clauses": "15af5987640300d87788119982f277100371b499b6519121668592e6084c6cad",
}
BLOCKED = "ffdb434ed42a89c4042b34c367217353fda1ef2f78f55d652615ae0c0c2587b2"
BINDINGS = "a845196bdc771ae4a62c09a7c7b4672e6ff067d3ea1dece16cd9c0316905ce63"
GROUP = 64
ORBIT_VARIABLES = 5710

def digest(data):
    return hashlib.sha256(data).hexdigest()

def archive_members(path, expected, kind):
    if path.stat().st_size != expected["bytes"] or build.sha(path) != expected["sha256"]:
        raise ValueError(f"Archive differs at {path.name}")
    seen = set()
    with subprocess.Popen(["zstd", "-qdc", "--", path], stdout=subprocess.PIPE) as proc:
        with tarfile.open(fileobj=proc.stdout, mode="r|", bufsize=1<<20) as tar:
            for item in tar:
                if not item.isfile() or not re.fullmatch(kind + r"/[0-9a-f]{64}\.json", item.name):
                    raise ValueError("Unexpected portable member")
                h = Path(item.name).stem
                body = tar.extractfile(item).read()
                if h in seen or digest(body) != h:
                    raise ValueError("Duplicate or altered archived member")
                seen.add(h)
                yield h, body
        while proc.stdout.read(1<<20):
            pass
        if proc.wait() or len(seen) != expected["members"]:
            raise ValueError("Incomplete portable archive")

def inputs(portable):
    for name, required in PINS.items():
        if build.sha(portable / name) != required:
            raise ValueError("Portable inventory changed at " + name)
    index = json.loads((portable / "Contents.json").read_bytes())
    with gzip.open(portable / "Witness and model index.jsonl.gz", "rt") as fp:
        old = {}
        for line in fp:
            h, model, kind, status = json.loads(line)
            if h in old or status not in ("verified with model", "verified inequality only"):
                raise ValueError("Invalid witness ledger")
            old[h] = (model, kind, status)
    models = {}
    for name, record in sorted(index["archives"].items()):
        if name.startswith("models-"):
            for h, raw in archive_members(portable / name, record, "model"):
                if h in models:
                    raise ValueError("Repeated model in the portable collection")
                values = json.loads(raw)
                if not isinstance(values,list) or any(type(v) is not int for v in values):
                    raise ValueError("Unrecognized historical model format")
                positive = bytearray((ORBIT_VARIABLES+8)//8)
                for v in values:
                    if 1 <= v <= ORBIT_VARIABLES:
                        positive[v//8] |= 1 << (v%8)
                models[h] = bytes(positive)
    if len(models) != index["available_models"]:
        raise ValueError("Model inventory incomplete")
    rows = {}
    for name, record in sorted(index["archives"].items()):
        if name.startswith("witnesses-"):
            for h, raw in archive_members(portable / name, record, "witness"):
                model, kind, status = old[h]
                data = json.loads(raw)
                bound = model in models
                if h in rows or data["model_sha256"] != model or bound != (status=="verified with model"):
                    raise ValueError("Archive witness/model binding differs")
                normalized, clause = [], []
                for r in data["records"]:
                    triple, v, sign, weight = r["triple"], r["variable"], r["required_sign"], r["weight"]
                    if (len(triple)!=3 or any(type(i) is not int for i in triple)
                            or not 0<=triple[0]<triple[1]<triple[2]<60 or type(v) is not int
                            or not 1<=v<=ORBIT_VARIABLES or type(weight) is not int or weight<=0 or sign not in (-1,1)):
                        raise ValueError("Invalid orientation record")
                    if bound and bool(models[model][v//8] & (1 << (v%8))) != (sign==1):
                        raise ValueError("Required sign differs from the retained historical assignment")
                    normalized.append(" ".join(map(str, (*triple,v,int(sign==1),weight))))
                    clause.append(-v*sign)
                clause.sort(key=abs)
                if not normalized or ("candidate_clause" in data and data["candidate_clause"] != clause):
                    raise ValueError("Archived candidate clause differs")
                line = ",".join(normalized)
                rows[h] = (line, dict(witness=h,model=model,kind=kind,model_bound=bound,
                                     records=len(normalized),required_signs_sha256=digest(line.encode()),
                                     clause_sha256=digest(" ".join(map(str,clause)).encode())))
    if len(rows) != index["witnesses"] or set(rows) != set(old):
        raise ValueError("Witness inventory incomplete")
    locations=Counter()
    with gzip.open(portable/"Original paths.jsonl.gz","rt") as fp:
        for line in fp:
            _,_,h=json.loads(line)
            if h not in rows:raise ValueError("Unknown historic path")
            locations[h]+=1
    for h,(_,r) in rows.items():r["historical_locations"]=locations[h]
    if set(locations)!=set(rows):raise ValueError("Unbound historical sources")
    print(f"Read {len(rows):,} exact witnesses and {len(models):,} retained model files",flush=True)
    return rows

def historical_rows(witnesses):
    files = {}
    for number, (name, pin) in enumerate(FILES.items()):
        raw = build.data(name)
        if digest(raw) != pin:
            raise ValueError("Original SAT file differs at " + name)
        lines = raw.decode().splitlines()
        files[name] = (number, lines)
    blocks = build.data("blocked.clauses")
    if digest(blocks) != BLOCKED:
        raise ValueError("Saved additional assumptions differ")
    bindings = build.INPUTS / "arithmetic-cut-witnesses.jsonl.gz"
    if build.sha(bindings) != BINDINGS:
        raise ValueError("Old clause-to-witness index differs")
    by_witness = defaultdict(list)
    unmatched = defaultdict(list)
    seen = set()
    with gzip.open(bindings, "rt") as fp:
        for name, row, status, choices in map(json.loads, fp):
            number, lines = files[name]
            if (name,row) in seen or not 1 <= row <= len(lines):
                raise ValueError("Duplicate or invalid archived row")
            seen.add((name,row))
            values = list(map(int,lines[row-1].split()))
            if not values or values[-1] != 0 or 0 in values[:-1]:
                raise ValueError("Invalid signed clause")
            if not choices:
                if status != "no matching saved arithmetic witness":
                    raise ValueError("Old coverage status differs")
                unmatched[name].append(row)
                continue
            chosen = min(choices)
            body, info = witnesses[chosen]
            signed = []
            for record in body.split(","):
                _,_,_,var,pos,_ = map(int, record.split())
                signed.append(-var if pos else var)
            if not set(signed).issubset(values[:-1]):
                raise ValueError("The selected sign clause does not imply its historical row")
            by_witness[chosen].append((number,row," ".join(map(str,values[:-1]))))
    if len(seen) != sum(len(lines) for _,lines in files.values()):
        raise ValueError("Historical SAT row inventory incomplete")
    summary = dict(source_pins=FILES, binding_index_sha256=BINDINGS,
                   rows_per_file={name:len(lines) for name,(_,lines) in files.items()},
                   unmatched_rows=dict(unmatched),additional_assumptions=len(blocks.decode().splitlines()),
                   additional_assumptions_sha256=BLOCKED)
    return by_witness, summary

def group_proof(number, keys, rows, historical, root, env, lean, project, fingerprint, resume):
    module = f"SixfoldCutGroup{number:03d}"
    reports = project / "orientation-groups"
    reports.mkdir(exist_ok=True)
    output = reports / (module+".json")
    body = ("\n".join(rows[h][0] for h in keys)+"\n").encode()
    records = [rows[h][1] for h in keys]
    archive_lines = []
    historic_ids = defaultdict(list)
    names = list(FILES)
    for i, h in enumerate(keys):
        for family, row, literals in historical[h]:
            archive_lines.append(f"{family} {row} {i} {literals}")
            historic_ids[names[family]].append(row)
    original = ("\n".join(archive_lines)+"\n").encode()
    if resume and output.exists():
        previous = json.loads(output.read_bytes())
        if (previous.get("independent_import") and previous.get("inputs_sha256")==digest(body)
                and previous.get("source_fingerprints")==fingerprint and previous.get("certificates")==records
                and previous.get("historical_input_sha256")==digest(original)):
            return previous
    with tempfile.TemporaryDirectory(dir=root) as temp:
        folder=Path(temp)
        local=dict(env,LEAN_PATH=str(folder)+os.pathsep+env["LEAN_PATH"])
        (folder/"witnesses.txt").write_bytes(body)
        (folder/"historical-cuts.txt").write_bytes(original)
        template=(HERE/"OrientationGroup.lean.in").read_text()
        source=folder/(module+".lean")
        source.write_text(template.replace("INPUTFILE","witnesses.txt").replace("CHECKEDMODULE",module)
                          .replace("CASECOUNT",str(len(keys))).replace("ARCHIVECOUNT",str(len(archive_lines))))
        build.compile_module(source,lean,local,project)
        decls=[module+"."+s for s in ("count","checked","exclusions","clauses","archive_count","linked","original_clauses")]
        axioms=build.audit_module(folder,module,decls,lean,local,project)
        report=dict(completed=datetime.now().astimezone().isoformat(timespec="seconds"),group=number,independent_import=True,
                    inputs_sha256=digest(body),source_fingerprints=fingerprint,certificates=records,axioms=axioms,
                    historical_input_sha256=digest(original),historical_rows=dict(historic_ids),
                    source_sha256=build.sha(source),compiled_sha256=build.sha(source.with_suffix(".olean")))
        build.save(output,report)
        print(module,len(keys),"certificates",sum(r["records"] for r in records),"weighted records",flush=True)
        return report

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    build.add_arguments(parser)
    parser.add_argument("--portable",type=Path,required=True,help="the portable-arithmetic pack (see inputs/certificates/README.txt)")
    parser.add_argument("--group",type=int)
    parser.add_argument("--resume",action="store_true")
    args=parser.parse_args()
    rows=inputs(args.portable.resolve());keys=sorted(rows)
    historical,coverage=historical_rows(rows)
    groups=[keys[i:i+GROUP] for i in range(0,len(keys),GROUP)]
    if args.group is not None and not 0<=args.group<len(groups):parser.error("Unknown group")
    lean,deps,project=build.toolchain(args)
    args.work.mkdir(exist_ok=True,parents=True)
    fingerprint={name:build.sha(HERE/name) for name in ("OrientationGroup.lean.in",*(m+".lean" for m in MODULES))}
    with tempfile.TemporaryDirectory(dir=args.work) as temp:
        root=Path(temp).resolve()
        env=dict(os.environ,LEAN_NUM_THREADS="1",LEAN_PATH=os.pathsep.join([str(root),*deps]))
        for name in MODULES:
            file=root/(name+".lean")
            shutil.copyfile(HERE/file.name,file)
            build.compile_module(file,lean,env,project)
        reports=[]
        for number,part in enumerate(groups):
            if args.group is None or number==args.group:
                reports.append(group_proof(number,part,rows,historical,root,env,lean,project,fingerprint,args.resume))
    if args.group is None:
        proven=[row for group in reports for row in group["certificates"]]
        if [r["witness"] for r in proven]!=keys:raise ValueError("A witness is missing from final coverage")
        for name,total in coverage["rows_per_file"].items():
            ids=[row for r in reports for row in r["historical_rows"].get(name,[])]
            missing=coverage["unmatched_rows"].get(name,[])
            if sorted(ids+missing)!=list(range(1,total+1)):
                raise ValueError("Final historic clause coverage differs")
        coverage["proved_rows"]={name:n-len(coverage["unmatched_rows"].get(name,[])) for name,n in coverage["rows_per_file"].items()}
        build.save(project/"orientation-summary.json",dict(
            completed=datetime.now().astimezone().isoformat(timespec="seconds"),groups=len(groups),distinct_witnesses=len(proven),
            retained_model_bindings=sum(r["model_bound"] for r in proven),distinct_models=len({r["model"] for r in proven if r["model_bound"]}),
            historical_locations=sum(r["historical_locations"] for r in proven),signed_records=sum(r["records"] for r in proven),
            sources=fingerprint,index_pins=PINS,historical_clauses=coverage,all_independently_imported=True))
if __name__=="__main__":
    main()
