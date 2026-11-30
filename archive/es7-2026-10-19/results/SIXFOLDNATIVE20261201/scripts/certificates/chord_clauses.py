"""Prove the archived sixfold chord and facial inequalities together with the earlier clauses they cover."""
import argparse
from collections import Counter,defaultdict
from datetime import datetime
import gzip
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

import bracket_proofs as support
import certbuild as build

HERE=build.SOURCES
MODULES=("SixfoldNormalForms","SixfoldChordCertificates")
EARLIER_CLAUSES="bb7ba1a26632812dcdf0f9b5706117c20d2fd0399c5e3db0024c0863dc36d24f"
BINDINGS="a845196bdc771ae4a62c09a7c7b4672e6ff067d3ea1dece16cd9c0316905ce63"
PAIRS={pair:v for v,pair in enumerate(((i,j) for i in range(1,10) for j in range(i+1,10)),5711)}
GROUP=96

def rule(r):
    w=r["weight"]
    if type(w) is not int or w<=0:
        raise ValueError("Invalid integer weight")
    kind=r["kind"]
    if kind=="triple":
        tri=r["triple"];v=r["var"];s=r["sign"]
        if len(tri)!=3 or sorted(set(tri))!=tri or not 0<=tri[0]<tri[2]<60 or s not in (-1,1):
            raise ValueError("Invalid canonical bracket")
        return [0,*tri,v,int(s>0),w],-s*v
    i,j=r["pair"]
    if not 0<=i<j<10:raise ValueError("Invalid pair of seeds")
    if kind=="phase_sign":
        s=r["sign"]
        if s not in (-1,1) or (i==0 and s!=1):raise ValueError("Invalid phase sign")
        return [1,i,j,int(s>0),w],-s*PAIRS[i,j] if i else None
    if kind in ("phase_plus","phase_minus"):
        return [2,i,j,int(kind=="phase_plus"),w],None
    if kind=="radius":return [3,i,j,w],None
    raise ValueError("Unknown quadratic relation")

def inputs(results):
    audit=build.INPUTS/"construction-and-cluster-checks.json"
    if build.sha(audit)!=support.HISTORICAL:raise ValueError("Original verification ledger differs")
    ledger=json.loads(audit.read_bytes())
    items=[]
    def add(raw,name,source):
        value=json.loads(raw);clause=value["clause"];rs=[];used=set()
        for r in value["records"]:
            fields,lit=rule(r);rs.append(fields)
            if lit is not None:used.add(lit)
        if used!=set(clause) or len(clause)!=len(set(map(abs,clause))) or not rs:
            raise ValueError("Original clause and signed certificate terms differ")
        items.append(dict(name=name,kind=source,raw_sha256=support.digest(raw),clause=clause,rules=rs))
    pins={}
    for relative,rec in sorted(ledger["chord_rules"].items()):
        path=results/relative
        if build.sha(path)!=rec["sha256"]:raise ValueError("Original chord file differs")
        pins[relative]=rec["sha256"]
        for k,raw in enumerate(support.lines(path.read_bytes()),1):add(raw,f"{relative}#{k}","chord")
    for relative,rec in sorted(ledger["facials"].items()):
        path=results/"SIX10LINUX20261105/certs"/relative
        if not rec["passed"] or build.sha(path)!=rec["sha256"]:raise ValueError("Original facial certificate differs")
        pins[relative]=rec["sha256"];add(path.read_bytes(),relative,"facial")
    raw_file=build.data("cuts.clauses")
    mapping=build.INPUTS/"arithmetic-cut-witnesses.jsonl.gz"
    if build.sha(mapping)!=BINDINGS or support.digest(raw_file)!=EARLIER_CLAUSES:
        raise ValueError("Earlier missing-row inventory differs")
    old=support.lines(raw_file)
    missing=[row[1] for row in map(json.loads,gzip.open(mapping,"rt")) if row[0]=="cuts.clauses" and row[2]=="no matching saved arithmetic witness"]
    if len(missing)!=309 or len(old)!=10917:raise ValueError("Earlier clause counts differ")
    covered=defaultdict(list)
    clauses=sorted(((i,frozenset(v["clause"])) for i,v in enumerate(items)),key=lambda pair:(len(pair[1]),pair[0]))
    for i in missing:
        text=old[i-1];clause=set(support.dimacs(text))
        match=next((k for k,v in clauses if v<=clause),None)
        if match is not None:covered[match].append((i,text.decode(),support.digest(text)))
    return items,covered,pins,missing

def body(r):
    head=" ".join(map(str,[*r["clause"],0]))
    return "\n".join([head,*[" ".join(map(str,line)) for line in r["rules"]]])

def group(number,idx,items,covers,root,lean,env,project,pilot=False):
    name="SixfoldChordPilot" if pilot else f"SixfoldChordGroup{number:03d}"
    with tempfile.TemporaryDirectory(dir=root) as folder:
        work=Path(folder)
        selected=[items[i] for i in idx]
        (work/"certificates.txt").write_text("\n\n".join(map(body,selected))+"\n")
        inherited=[(n,i,line,h) for i,k in enumerate(idx) for n,line,h in covers[k]]
        (work/"rows.txt").write_text("".join(f"{n} {i} {line}\n" for n,i,line,h in inherited))
        control=""
        if pilot:
            (work/"corrupt.txt").write_text("-1 0\n0 0 1 2 1 1 1\n\n1 0\n0 0 1 2 5711 0 1\n")
            control='def damaged := certList (include_str "corrupt.txt")\ntheorem rejects : damaged.length=2 ∧ damaged.all (fun c ↦ !c.valid)=true := by native_decide'
        code=(HERE/"ChordGroup.lean.in").read_text().replace("GROUPNAME",name).replace("CERTNUMBER",str(len(idx)))
        code=code.replace("ROWNUMBER",str(len(inherited))).replace("CONTROL",control)
        source=work/(name+".lean");source.write_text(code)
        local=dict(env,LEAN_PATH=str(work)+os.pathsep+env["LEAN_PATH"])
        build.compile_module(source,lean,local,project)
        fields=["counts","valid","covered","original","earlier"]+(["rejects"] if pilot else [])
        axs=build.audit_module(work,name,[name+"."+f for f in fields],lean,local,project)
        data=dict(completed=datetime.now().astimezone().isoformat(timespec="seconds"),module=name,independent_import=True,
                  input_sha256=build.sha(work/"certificates.txt"),earlier_input_sha256=build.sha(work/"rows.txt"),
                  source_sha256=build.sha(source),compiled_sha256=build.sha(source.with_suffix(".olean")),axioms=axs,
                  checked=[dict(original=r["name"],kind=r["kind"],sha256=r["raw_sha256"],weighted_terms=len(r["rules"])) for r in selected],
                  earlier_clauses=[dict(row=n,witness=selected[i]["name"],historical_line_sha256=h) for n,i,line,h in inherited])
        dest=project/"chord-groups";dest.mkdir(exist_ok=True)
        build.save((project/"chord-pilot-and-controls.json") if pilot else dest/(name+".json"),data)
        print(name,len(selected),"geometric clauses,",len(inherited),"formerly unmatched rows",flush=True)
        return data

def main():
    p=argparse.ArgumentParser(description=__doc__)
    build.add_arguments(p)
    p.add_argument("--results",type=Path,default=build.PUBLIC,help="copy of the public result records")
    p.add_argument("--pilot",action="store_true")
    p.add_argument("--group",type=int)
    a=p.parse_args()
    lean,deps,project=build.toolchain(a);a.work.mkdir(parents=True,exist_ok=True)
    items,covers,pins,missing=inputs(a.results)
    ids=[list(range(i,min(i+GROUP,len(items)))) for i in range(0,len(items),GROUP)]
    if a.group is not None and (a.pilot or not 0<=a.group<len(ids)):p.error("Select one available group or use --pilot")
    with tempfile.TemporaryDirectory(dir=a.work) as folder:
        root=Path(folder).resolve()
        env=dict(os.environ,LEAN_NUM_THREADS="1",LEAN_PATH=os.pathsep.join(map(str,[root,*deps])))
        sources={}
        for name in (*support.SHARED,*MODULES):
            src=(support.ORIENT if name in support.SHARED else HERE)/(name+".lean");dst=root/src.name
            sources[name]=build.sha(src);shutil.copyfile(src,dst);build.compile_module(dst,lean,env,project)
        if a.group is None:
            pick=[next(i for i,r in enumerate(items) if any(y[0]==k for y in r["rules"])) for k in range(4)]
            pick+= [next(i for i,r in enumerate(items) if r["kind"]=="facial"),next(iter(covers))]
            group(-1,sorted(set(pick)),items,covers,root,lean,env,project,True)
            if a.pilot:return
        done=[group(n,ids[n],items,covers,root,lean,env,project) for n in (range(len(ids)) if a.group is None else [a.group])]
        if a.group is None:
            records=[x for g in done for x in g["checked"]];inherited=[x["row"] for g in done for x in g["earlier_clauses"]]
            if len({r["original"] for r in records})!=4264 or len(inherited)!=len(set(inherited)):raise ValueError("Incomplete coverage")
            build.save(project/"chord-summary.json",dict(completed=datetime.now().astimezone().isoformat(timespec="seconds"),
                certificates=dict(Counter(r["kind"] for r in records)),weighted_terms=sum(r["weighted_terms"] for r in records),
                inherited_original_rows=sorted(inherited),previously_unmatched=len(missing),still_unmatched=sorted(set(missing)-set(inherited)),
                input_pins=pins,cut_file_sha256=EARLIER_CLAUSES,prior_bindings_sha256=BINDINGS,
                checker_sha256=build.sha(Path(__file__)),template_sha256=build.sha(HERE/"ChordGroup.lean.in"),generic_sources=sources,
                lean_version=subprocess.check_output([lean,"--version"],text=True).strip()))
if __name__=="__main__":main()
