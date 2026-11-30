"""Verify reconstructed integer weights against all archived sixfold clauses that had no saved witness."""
import argparse
from collections import Counter
from datetime import datetime
import gzip
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

import certbuild as build
import orientation_cuts as archive

ORIENT = build.SOURCES
PACKED = "537169fbc44b507c9ed00930840eca3a2ca18105646c9a448494d1c60ce4e52f"
PLAIN = "57c2e94504aa491f1285baa4130cf87beac2985f4f10ab125d754be3946df6fc"


def inputs():
    file = build.INPUTS/"recovered-integer-witnesses.jsonl.gz"
    if build.sha(file)!=PACKED:raise ValueError("Changed proof collection")
    raw=gzip.decompress(file.read_bytes())
    if archive.digest(raw)!=PLAIN:raise ValueError("Changed exact integer witnesses")
    cuts=build.data("cuts.clauses")
    bindings=build.INPUTS/"arithmetic-cut-witnesses.jsonl.gz"
    if archive.digest(cuts)!=archive.FILES["cuts.clauses"] or build.sha(bindings)!=archive.BINDINGS:
        raise ValueError("The historical cut file or original witness bindings differ")
    old=cuts.splitlines()
    rows=[json.loads(line) for line in raw.splitlines()]
    missing=[r[1] for r in map(json.loads,gzip.open(bindings,"rt")) if r[0]=="cuts.clauses" and r[2]=="no matching saved arithmetic witness"]
    if [r["row"] for r in rows]!=missing or len(set(missing))!=309:
        raise ValueError("The proof collection omits or repeats an original unresolved clause")
    for r in rows:
        source=old[r["row"]-1]
        text=list(map(int,source.split()))
        if archive.digest(source)!=r["source_sha256"] or text[-1]!=0 or 0 in text[:-1]:
            raise ValueError("The recovered certificate identifies a different original clause")
        r["literals"]=text[:-1]
        rec=r["records"]
        if not rec or any(len(v)!=6 or any(type(x)!=int for x in v) or not (0<=v[0]<v[1]<v[2]<60 and 1<=v[3]<=5710 and v[4] in (0,1) and v[5]>0) for v in rec):
            raise ValueError("Invalid exact weight or orientation record")
        if not all((-v[3] if v[4] else v[3]) in r["literals"] for v in rec):
            raise ValueError("The refuted signs do not occur in the original clause")
    return rows


def group(number,items,root,lean,env,project,negative):
    name=f"RecoveredSixfoldGroup{number:02d}"
    with tempfile.TemporaryDirectory(dir=root) as tmp:
        d=Path(tmp);own=dict(env,LEAN_PATH=str(d)+os.pathsep+env["LEAN_PATH"])
        rowtext="".join(f"0 {r['row']} {i} "+" ".join(map(str,r["literals"]))+"\n" for i,r in enumerate(items))
        certtext="".join(",".join(" ".join(map(str,v)) for v in r["records"])+"\n" for r in items)
        (d/"historical-cuts.txt").write_text(rowtext);(d/"witnesses.txt").write_text(certtext)
        source=d/(name+".lean")
        code=(ORIENT/"OrientationGroup.lean.in").read_text().replace("INPUTFILE","witnesses.txt").replace("CHECKEDMODULE",name)
        code=code.replace("CASECOUNT",str(len(items))).replace("ARCHIVECOUNT",str(len(items)))
        names=[name+"."+key for key in ("count","checked","exclusions","clauses","archive_count","linked","original_clauses")]
        if negative:
            broken=items[0]["records"][0].copy();broken[3]=5711
            (d/"damaged.txt").write_text(" ".join(map(str,broken))+"\n")
            control='def damaged := groups (include_str "damaged.txt")\ntheorem reject_changed_id : damaged.length=1 ∧ damaged.all verified=false := by native_decide\n'
            code=code.replace("end "+name,control+"end "+name)
            names.append(name+".reject_changed_id")
        source.write_text(code)
        build.compile_module(source,lean,own,project)
        axioms=build.audit_module(d,name,names,lean,own,project)
        return dict(group=number,rows=[r["row"] for r in items],certificates=len(items),
                    weighted_orientation_terms=sum(len(r["records"]) for r in items),input_sha256=archive.digest(certtext.encode()),
                    historical_literals_sha256=archive.digest(rowtext.encode()),source_sha256=build.sha(source),
                    independent_import=True,axioms=axioms)


def main():
    p=argparse.ArgumentParser(description=__doc__)
    build.add_arguments(p);p.add_argument("--group",type=int)
    args=p.parse_args();lean,deps,proj=build.toolchain(args);args.work.mkdir(exist_ok=True,parents=True)
    rows=inputs();reports=proj/"recovered-groups";reports.mkdir(exist_ok=True)
    packets=[rows[i:i+24] for i in range(0,len(rows),24)]
    if args.group is not None and args.group not in range(len(packets)):p.error("Unknown group")
    caseids=list(range(len(packets))) if args.group is None else [args.group]
    with tempfile.TemporaryDirectory(dir=args.work) as tmp:
        root=Path(tmp).resolve()
        env=dict(os.environ,LEAN_NUM_THREADS="1",LEAN_PATH=os.pathsep.join([str(root),*deps]))
        for name in archive.MODULES:
            dest=root/(name+".lean");shutil.copyfile(ORIENT/dest.name,dest);build.compile_module(dest,lean,env,proj)
        groups=[]
        for i in caseids:
            r=group(i,packets[i],root,lean,env,proj,i==0)
            dest=reports/(f"RecoveredSixfoldGroup{i:02d}.json")
            if dest.is_file() and json.loads(dest.read_bytes())!=r:raise ValueError("Published theorem inputs or conclusions differ")
            build.save(dest,r);groups.append(r)
            print(i+1,"of",len(packets),"groups,",r["certificates"],"original clauses imported",flush=True)
    if args.group is None:
        if [n for g in groups for n in g["rows"]]!=[r["row"] for r in rows]:raise ValueError("Incomplete independent import")
        build.save(proj/"recovered-summary.json",dict(completed=datetime.now().astimezone().isoformat(timespec="seconds"),
           original_clauses=len(rows),weighted_terms=sum(g["weighted_orientation_terms"] for g in groups),numerical_search_methods=dict(Counter(r["method"] for r in rows)),
           witnesses_sha256=PACKED,original_cut_sha256=archive.FILES["cuts.clauses"],missing_bindings_sha256=archive.BINDINGS,
           generic_sha256={n:build.sha(ORIENT/(n+".lean")) for n in archive.MODULES},all_independently_imported=True,
           normalized_sextant_phase_or_radius_assumptions=False,damaged_control_rejected=True))


if __name__=="__main__":main()
