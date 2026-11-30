"""Rebuild the archived real-coordinate orientation proofs and restore a table or lexicographic order."""
import argparse
from datetime import datetime
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location("eightfold_exact_files",HERE/"Exact coordinate files.py")
exact=importlib.util.module_from_spec(spec);spec.loader.exec_module(exact)
def sha(p):
    with p.open("rb") as f:return hashlib.file_digest(f,"sha256").hexdigest()
def save(path,record):
    with tempfile.NamedTemporaryFile("w",dir=path.parent,delete=False) as out:
        json.dump(record,out,indent=2);out.write("\n");out.flush();os.fsync(out.fileno())
    os.replace(out.name,path)
def regenerate(rec):
    source=HERE/"Coordinates"/(rec["case"]+".txt")
    raw=source.read_bytes()
    if exact.digest(raw)!=rec["sorted_rows_sha256"]:raise ValueError("Stored point coefficients differ")
    data=[list(map(int,line.split())) for line in raw.splitlines()]
    n=len(data);order=rec["sorted_to_original"]
    if n!=rec["n"] or any(len(row)!=8 for row in data) or sorted(order)!=list(range(n)):raise ValueError("Invalid point inventory")
    orig=[None]*n
    for i,row in zip(order,data):orig[i]=row
    canonical=b"\n".join(" ".join(map(str,row)).encode() for row in orig)
    if exact.digest(canonical)!=rec["rows_sha256"]:raise ValueError("Original coefficient order differs")
    positions,sortedrows,bits,full,lex=exact.encode(orig)
    if positions!=order or sortedrows!=raw or exact.digest(bits)!=rec["orientation_bits_sha256"] or exact.digest(full)!=rec["historical_otab_sha256"] or exact.digest(lex)!=rec["historical_lex_sha256"]:
        raise ValueError("An original direction, orientation byte, or ordering differs")
    return raw,bits,full,lex

def install(target,data):
    p=target.absolute()
    if p.is_symlink() or p.parent.resolve()!=p.parent or not p.parent.is_dir():raise ValueError("Unexpected output path")
    if not p.exists():
        with tempfile.NamedTemporaryFile(dir=p.parent,delete=False) as out:
            tmp=Path(out.name);out.write(data);out.flush();os.fsync(out.fileno())
        try:
            try:os.link(tmp,p)
            except FileExistsError:pass
        finally:tmp.unlink(missing_ok=True)
    if p.is_symlink() or p.read_bytes()!=data:raise ValueError("An existing destination differs")

def historical_points(record, name):
    if name not in record["names"]:
        raise ValueError("Unknown point filename for this coefficient list")
    layout = json.loads((HERE/"Historical point headers.json").read_bytes())[name]
    raw = (HERE/"Coordinates"/(record["case"]+".txt")).read_bytes()
    if exact.digest(raw) != record["sorted_rows_sha256"]:
        raise ValueError("Sorted point coordinates differ")
    order = record["sorted_to_original"]
    if len(order) != record["n"] or sorted(order) != list(range(record["n"])):
        raise ValueError("Invalid original point order")
    coeffs = raw.splitlines(keepends=True)
    if len(coeffs) != len(order):raise ValueError("Point count differs")
    original = [None]*len(order)
    for i, row in zip(order, coeffs):
        original[i] = row
    result = layout["header"].encode()+b"".join(original)
    if len(result)!=layout["bytes"] or exact.digest(result)!=layout["sha256"]:
        raise ValueError("Historical point file differs")
    return result

def compile_module(source, lean, env, project):
    subprocess.run([lean, "-j1", "-s", "65536", "-M", "6500", "-DwarningAsError=true",
                    "--root=" + str(source.parent), "-o", source.with_suffix(".olean"), source],
                   cwd=project, env=env, check=True)

def audit_module(work, module, names, lean, env, project):
    audit = work / "IndependentImport.lean"
    audit.write_text("import " + module + "\n" + "\n".join(
        "assert_no_sorry " + name + "\n#print axioms " + name for name in names) + "\n")
    result = subprocess.run([lean, "-j1", "-DwarningAsError=true", audit],
                            cwd=project, env=env, capture_output=True, text=True)
    if result.returncode:
        raise RuntimeError(result.stdout + result.stderr)
    axioms = {name: sorted(x.strip() for x in entries.split(","))
              for name, entries in re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]+)\]", result.stdout)}
    allowed = {"propext", "Classical.choice", "Quot.sound", "Lean.ofReduceBool", "Lean.trustCompiler"}
    if set(axioms) != set(names) or any(set(entries) - allowed for entries in axioms.values()):
        raise ValueError(axioms)
    return axioms

def check_group(rec,work,lean,env,project):
    name=rec["case"];module="Eightfold"+name
    with tempfile.TemporaryDirectory(dir=work) as temp:
        loc=Path(temp).resolve();case=loc/"cases"/name;case.mkdir(parents=True)
        coords,bits,_,_=regenerate(rec)
        (case/"points.txt").write_bytes(coords);(case/"orientations.hex").write_bytes(bits)
        src=loc/(module+".lean");src.write_text((HERE/"Case.lean.in").read_text().replace("CHECKEDNAME",name).replace("POINTCOUNT",str(rec["n"])))
        local=dict(env,LEAN_PATH=str(loc)+os.pathsep+env["LEAN_PATH"])
        obj=src.with_suffix(".olean")
        compile_module(src,lean,local,project)
        names=[module+"."+d for d in ("row_count","valid","size","gp")]
        axioms=audit_module(loc,module,names,lean,local,project)
        report=dict(completed=datetime.now().astimezone().isoformat(timespec="seconds"),case=name,n=rec["n"],historical_files=rec["names"],
            distinct_index_triples=rec["n"]*(rec["n"]-1)*(rec["n"]-2)//6,row_sha256=rec["rows_sha256"],
            sorted_rows_sha256=rec["sorted_rows_sha256"],orientation_sha256=rec["historical_otab_sha256"],lex_sha256=rec["historical_lex_sha256"],
            table_bits_sha256=rec["orientation_bits_sha256"],source_sha256=sha(src),compiled_sha256=sha(obj),
            geometry_source_sha256=sha(HERE/"EightfoldCoordinates.lean"),independent_import=True,axioms=axioms)
        dest=HERE/"Lean orientations";dest.mkdir(exist_ok=True);save(dest/(name+".json"),report)
        print(name,rec["n"],"real points and",report["distinct_index_triples"],"exact orientation signs verified",flush=True)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--case",help="One configured case, for example Case00")
    parser.add_argument("--work",type=Path)
    parser.add_argument("--project",type=Path,default=Path(os.environ["LIBRARY_CHECKOUT"]))
    parser.add_argument("--restore",type=Path,help="Historical .pts, .otab or .lex filename")
    parser.add_argument("--output",type=Path,help="Destination for the restored bytes")
    args=parser.parse_args();records=json.loads((HERE/"Point configurations.json").read_bytes())
    if args.restore:
        if not args.output or args.case:parser.error("Use --restore with --output")
        name=args.restore.name;ext=args.restore.suffix
        match=[r for r in records if Path(name).with_suffix(".pts").name in r["names"]]
        if len(match)!=1 or ext not in (".pts",".otab",".lex"):raise ValueError("Unknown historical point file or table")
        if ext==".pts":
            install(args.output,historical_points(match[0],name))
        else:
            _,_,table,lex=regenerate(match[0]);install(args.output,table if ext==".otab" else lex)
        print("Restored the complete original bytes of",name,flush=True);return
    if not args.work or args.output:parser.error("Use --work to provide a scratch directory for Lean")
    args.work.mkdir(exist_ok=True,parents=True)
    if args.case:
        records=[r for r in records if r["case"]==args.case]
        if not records:raise ValueError("Unknown case")
    project=args.project.resolve()
    lake="lake";lean=Path(subprocess.check_output([lake,"env","which","lean"],cwd=project,text=True).strip())
    leanpath=subprocess.check_output([lake,"env","printenv","LEAN_PATH"],cwd=project,text=True).strip().split(os.pathsep)
    with tempfile.TemporaryDirectory(dir=args.work) as folder:
        scratch=Path(folder).resolve()
        env=dict(os.environ,LEAN_NUM_THREADS="1",LEAN_PATH=os.pathsep.join([str(scratch),*(str((project/p).resolve()) for p in leanpath if p)]))
        source=scratch/"EightfoldCoordinates.lean";shutil.copyfile(HERE/source.name,source)
        compile_module(source,lean,env,project)
        for record in records:check_group(record,scratch,lean,env,project)
        if not args.case:
            save(HERE/"Orientation coverage.json",dict(completed=datetime.now().astimezone().isoformat(timespec="seconds"),
                 independent_point_sets=len(records),historical_point_files=sum(len(r["names"]) for r in records),
                 distinct_index_triples=sum(r["n"]*(r["n"]-1)*(r["n"]-2)//6 for r in records),every_case_imported=True))
if __name__=="__main__":main()
