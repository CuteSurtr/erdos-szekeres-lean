"""Check a full common DIMACS base in clause-aligned blocks and reuse its checked representation."""
from collections import defaultdict
import fcntl
import hashlib
import inspect
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import time

PAGE=8192
MODULE_PAGES=24

def compile_base(raw,cache,lean,env,central):
    sha=central.sha
    digest=sha(raw)
    proof_source=Path(__file__).resolve().with_name("PagedFormula.lean")
    signature=[inspect.getsource(_compile_base),str(PAGE),str(MODULE_PAGES),sha(proof_source),
               sha(lean),subprocess.check_output([lean,"--version"],text=True).strip()]
    fingerprint=hashlib.sha256("\n".join(signature).encode()).hexdigest()
    cache=cache/("layout-"+fingerprint[:20])/digest
    cache.mkdir(parents=True,exist_ok=True)
    with (cache/".compile.lock").open("a+") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX)
        return _compile_base(raw,cache,lean,env,central,digest,proof_source,fingerprint)

def _compile_base(raw,cache,lean,env,central,digest,proof_source,fingerprint):
    sha=central.sha
    base_name="ArchivedBase"+digest[:20]
    state=cache/(base_name+".json")
    library=dict(env,LEAN_PATH=os.pathsep.join([str(cache),env["LEAN_PATH"]]))
    if state.exists():
        r=json.loads(state.read_bytes())
        if r["compiler_script"]!=fingerprint or r["soundness"]!=sha(proof_source) or r["base_sha256"]!=digest:
            raise ValueError("Compiled base identity differs")
        if not all((cache/(name+".olean")).is_file() and sha(cache/(name+".olean"))==checksum for name,checksum in r["objects"].items()):
            raise ValueError("Compiled base cache checksum differs")
        if not all(sha(cache/(name+".lean"))==checksum for name,checksum in r["sources"].items()):
            raise ValueError("Generated base module source differs")
        return r,library
    generic=cache/proof_source.name
    shutil.copyfile(proof_source,generic)
    ax=central.engine.run_lean(lean,library,central.PROJECT,cache,generic)
    if set(ax)!={"ArchivedResearchCNF.unsat_of_checked_blocks"} or not set(next(iter(ax.values())))<=central.STANDARD:
        raise ValueError("Unexpected assumptions for block selection")
    n=0
    pages=0
    header=None
    objects={"PagedFormula":sha(generic.with_suffix(".olean"))}
    arrays=[]
    names=[]
    bytes_in_page=bytearray()
    line_pattern=re.compile(rb" *(?:-?[1-9][0-9]* +)*0 *\n?")
    def page():
        nonlocal pages
        if not bytes_in_page: return
        text=cache/(base_name+"Text"+str(pages)+".txt")
        text.write_bytes(bytes_in_page)
        names.append(text)
        bytes_in_page.clear()
        pages+=1
    def group():
        if not names:return
        name=base_name+"Part"+str(len(arrays))
        path=cache/(name+".lean")
        path.write_text("import Init\nnamespace "+name+"\ndef pages : Array String := #[\n"+
                        ",\n".join('(include_str "'+p.name+'")' for p in names)+"\n]\nend "+name+"\n")
        central.engine.run_lean(lean,library,central.PROJECT,cache,path)
        objects[name]=sha(path.with_suffix(".olean"))
        arrays.append(name)
        for p in names:p.unlink()
        names.clear()
    with raw.open("rb") as fp:
        for line in fp:
            bytes_in_page.extend(line)
            if line.startswith(b"c") or line==b"\n":
                continue
            if line.startswith(b"p"):
                match=re.fullmatch(rb"p +cnf +([0-9]+) +([0-9]+) *\n?",line)
                if not match or header is not None or n:raise ValueError("Unexpected DIMACS header")
                header=tuple(map(int,match.groups()))
                continue
            if header is None or not line_pattern.fullmatch(line):
                raise ValueError("Noncanonical or incomplete DIMACS clause")
            n+=1
            if n%PAGE==0:
                page()
                if len(names)==MODULE_PAGES:group()
    page()
    group()
    if header is None or n!=header[1] or not arrays or pages!=(n+PAGE-1)//PAGE:
        raise ValueError("Unexpected base dimensions or trailing clause layout")
    src=cache/(base_name+".lean")
    src.write_text("\n".join("import "+name for name in arrays)+"\nnamespace "+base_name+
                   "\ndef pages : Array String := "+" ++ ".join(name+".pages" for name in arrays)+"\nend "+base_name+"\n")
    central.engine.run_lean(lean,library,central.PROJECT,cache,src)
    objects[base_name]=sha(src.with_suffix(".olean"))
    result=dict(module=base_name,base_sha256=digest,pages=pages,clauses=n,variables=header[0],page_size=PAGE,
                objects=objects,sources={name:sha(cache/(name+".lean")) for name in objects},
                compiler_script=fingerprint,soundness=sha(proof_source))
    central.save(state,result)
    print("Checked block layout",base_name,n,"clauses in",pages,"blocks",flush=True)
    return result,library

def proof(row,config,work,lean,env,fetch,base,central,compact=None,page_proof=None):
    start=time.monotonic()
    sha=central.sha
    with tempfile.TemporaryDirectory(dir=work,prefix="paged-leaf-") as folder:
        dest=Path(folder)
        orig=dest/"input.cnf"
        # The common base was independently checked. The full hash binds each added cube.
        row=dict(row,block_base=base)
        trim=central.CYCLIC/"tools/lrat-trim"
        where,raw_sha,count,additions=central.prepare_refutation(row,config,dest,orig,fetch,compact)
        if raw_sha!=row["proof_sha256"]:raise ValueError("Historical trace identity differs")
        positions=list(map(int,(dest/"positions.txt").read_text().split()))
        grouped=defaultdict(list)
        for x in positions:
            if x<base["clauses"]:key,i=divmod(x,base["page_size"])
            else:key,i=base["pages"],x-base["clauses"]
            grouped[key].append(i)
        reference=dest/"selection.txt"
        reference.write_text("\n".join(" ".join(map(str,[k,*v])) for k,v in grouped.items())+"\n")
        cube=dest/"cube.txt"
        cube.write_text("".join(" ".join(map(str,c))+(" 0\n" if c else "0\n") for c in row["clauses"]))
        name="ArchivedResearchCNF.D"+row["cnf_sha256"]
        src=dest/"ArchivedPagedLeaf.lean"
        pages=page_proof(dest/"core.lrat",lean,env) if page_proof else None
        prefix="import PagedFormula\n"+(pages["imports"] if pages else "")
        derivation=pages["definition"] if pages else 'private def derivation : Array LRAT.IntAction := (LRAT.parseLRATProof (include_str "core.lrat").toUTF8).toOption.getD #[]\n'
        rule="unsat_of_selected_pages _ groups proofPages" if pages else "unsat_of_checked_blocks _ groups derivation"
        src.write_text(prefix+"import "+base["module"]+"\nnamespace "+name+
                       "\nopen Std.Sat Std.Tactic.BVDecide ArchivedResearchCNF\n"+
                       'def blocks : Array String := '+base["module"]+'.pages ++ #[(include_str "cube.txt")]\n'+
                       'private def groups := readPositions (include_str "selection.txt")\n'+
                       derivation+'theorem unsat : CNF.Unsat (formula blocks) := by\n  apply '+rule+'\n  native_decide\n'+
                       'end '+name+'\nassert_no_sorry '+name+'.unsat\n#print axioms '+name+'.unsat\n')
        audit=central.engine.run_lean(lean,pages["env"] if pages else env,central.PROJECT,dest,src)
        theorem=name+".unsat"
        if set(audit)!={theorem} or not set(audit[theorem])<=central.EVAL:
            raise ValueError("Unexpected block-proof assumptions")
        sources=[Path(__file__).resolve(),Path(__file__).resolve().with_name("PagedFormula.lean"),
                 central.CYCLIC/"Select LRAT core.py",central.PROJECT/"SixteenPointCertificate.lean",trim]
        return dict(cnf=row["cnf"],proof=row["proof"],cnf_sha256=row["cnf_sha256"],proof_sha256=row["proof_sha256"],
                    original_locations=where,initial_clauses_used=count,derived_clauses=additions,
                    positions_sha256=sha(dest/"positions.txt"),grouped_positions_sha256=sha(reference),core_lrat_sha256=sha(dest/"core.lrat"),
                    generated_source_sha256=sha(src),theorem=theorem,axioms=audit[theorem],completed=central.now(),
                    checker_sources={p.name:sha(p) for p in sources},seconds=round(time.monotonic()-start,2),
                    representation="checked clause blocks",base_sha256=base["base_sha256"],base_clauses=base["clauses"],
                    cube_sha256=sha(cube),base_blocks=base["pages"],selected_blocks=len(grouped),**(pages["fields"] if pages else {}))
