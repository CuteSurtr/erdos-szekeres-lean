"""Rebuild six maximum-size proofs from the archived 60-point data and import the geometric conclusions."""
import argparse
from datetime import datetime
import importlib.util
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
EIGHT = HERE.parent / "Eightfold point configurations"
spec = importlib.util.spec_from_file_location("checked_chain_sizes", EIGHT / "Check convex sizes.py")
sizes = importlib.util.module_from_spec(spec)
spec.loader.exec_module(sizes)
geometry = sizes.geometry

def prepare(record, work, builder):
    name = record["case"]
    folder = work / "cases" / name
    folder.mkdir(exist_ok=True, parents=True)
    path = HERE / "Coordinates" / record["file"]
    if geometry.sha(path) != record["sha256"]:
        raise ValueError("Historical point file differs")
    shutil.copyfile(path, folder / "historical.pts")
    coeffs = [list(map(int, s.split("#",1)[0].split())) for s in path.read_text().splitlines() if s.split("#",1)[0].strip()]
    n = record["n"]
    if n != 60 or len(coeffs) != n or any(len(row) != 6 for row in coeffs):
        raise ValueError("Invalid historical coefficient list")
    def chart(row):
        a,b,c,d,e,f = row
        x,y = a-c-d+f, b+c-e-f
        return x+3*y, y
    coeffs.sort(key=lambda r: chart(r)[0])
    points = [chart(r) for r in coeffs]
    if any(p[0] >= q[0] for p,q in zip(points, points[1:])):
        raise ValueError("The chart did not give strictly increasing horizontal coordinates")
    (folder / "sorted.txt").write_text("".join(" ".join(map(str,row))+"\n" for row in coeffs))
    count = n*(n-1)*(n-2)//6
    table = bytearray((count+3)//4)
    r = 0
    for k,(x2,y2) in enumerate(points):
        for j,(x1,y1) in enumerate(points[:k]):
            for x0,y0 in points[:j]:
                determinant = (x1-x0)*(y2-y1)-(y1-y0)*(x2-x1)
                if not determinant:
                    raise ValueError("Collinear triple in archived point set")
                if determinant > 0:
                    table[r//4] |= 1 << (r%4)
                r += 1
    if r != count:
        raise ValueError("Incomplete orientation traversal")
    bits = folder / "orientations.hex"
    bits.write_bytes(bytes(b"0123456789abcdef"[x] for x in table))
    result = int(subprocess.check_output([builder, str(n), bits, folder/"heights.hex", folder/"ends.hex"], text=True))
    if result != record["maximum"]:
        raise ValueError("Maximum differs from archived result")
    witness = sizes.witnesses.read_witness(folder, n, result)
    source = work / (name+".lean")
    template = (HERE / "Sixty points.lean.in").read_text()
    source.write_text(template.replace("CHECKEDNAME", name).replace("WITNESSES", ", ".join(map(str,witness))))
    return source, witness

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--project", type=Path, default=Path(os.environ["LIBRARY_CHECKOUT"]))
    parser.add_argument("--sysroot", type=Path)
    parser.add_argument("--case")
    args=parser.parse_args()
    project=args.project.resolve()
    args.work.mkdir(exist_ok=True,parents=True)
    records=json.loads((HERE / "Historical sixfold sets.json").read_bytes())
    if args.case:
        records=[r for r in records if r["case"]==args.case]
        if not records:parser.error("Unknown case")
    reports=[]
    with tempfile.TemporaryDirectory(dir=args.work) as temp:
        root=Path(temp).resolve()
        builder,lean,env=sizes.build_tools(root,project,args.sysroot)
        generic=root / "SixfoldCoordinates.lean"
        shutil.copyfile(HERE / generic.name,generic)
        geometry.compile_module(generic,lean,env,project)
        dest=HERE / "Lean cases"
        dest.mkdir(exist_ok=True)
        for record in records:
            with tempfile.TemporaryDirectory(dir=root) as d:
                work=Path(d)
                source,witness=prepare(record,work,builder)
                local=dict(env,LEAN_PATH=str(work)+os.pathsep+env["LEAN_PATH"])
                geometry.compile_module(source,lean,local,project)
                name=record["case"]
                names=[name+"."+s for s in ("original_set","size","gp","upper","attained","no_octagon","rotated","origin_absent")]
                axioms=geometry.audit_module(work,name,names,lean,local,project)
                report=dict(completed=datetime.now().astimezone().isoformat(timespec="seconds"),case=name,
                            file=record["file"],original_sha256=record["sha256"],points=60,maximum=7,
                            increasing_triples=34220,witness_indices_in_chart_order=witness,
                            independent_import=True,axioms=axioms,source_sha256=geometry.sha(source),
                            compiled_sha256=geometry.sha(source.with_suffix(".olean")))
                geometry.save(dest/(name+".json"),report)
                reports.append(report)
                print(name,record["file"],"has 60 points and maximum 7",flush=True)
    if not args.case:
        geometry.save(HERE / "Sixfold configuration verification.json",dict(
            completed=datetime.now().astimezone().isoformat(timespec="seconds"),point_sets=len(reports),
            points_per_set=60,maximum_in_each=7,all_rotation_closed=True,all_avoid_origin=True,
            exact_historical_point_sets=True,distinct_triples_across_files=sum(r["increasing_triples"] for r in reports),
            specialist_source_sha256=geometry.sha(HERE/"SixfoldCoordinates.lean"),
            all_independently_imported=all(r["independent_import"] for r in reports)))
if __name__=="__main__":
    main()
