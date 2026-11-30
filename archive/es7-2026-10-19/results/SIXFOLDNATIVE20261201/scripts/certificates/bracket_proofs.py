"""Rebuild the exact sixfold Grassmann–Plücker and final-polynomial certificates and verify the historical model blocks."""
import argparse
from collections import Counter,defaultdict
from datetime import datetime
from functools import cache
import hashlib
from itertools import combinations
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

import certbuild as build

HERE=ORIENT=build.SOURCES
HISTORICAL="1473eeb225259952c5821212909c6b67592f10a48989f868bee1c6fa4649d3e3"
BLOCKFILE="ffdb434ed42a89c4042b34c367217353fda1ef2f78f55d652615ae0c0c2587b2"
SHARED=("CheckedQuadratic","SixfoldOrientationCuts","SixfoldOrbitClauses","SixfoldArchiveCuts")
LOCAL=("SixfoldBrackets","SixfoldPluecker","SixfoldFinalPolynomial","SixfoldArchivedBrackets")

def digest(raw):
    return hashlib.sha256(raw).hexdigest()

def lines(raw):
    return [s for s in raw.splitlines() if s.strip()]

def dimacs(line):
    ints=list(map(int,line.split()))
    if not ints or ints[-1]!=0 or not ints[:-1] or 0 in ints[:-1]:
        raise ValueError("Malformed historical DIMACS clause")
    return ints[:-1]

def rotated(t,k):
    return tuple(6*(v//6)+(v%6+k)%6 for v in t)

@cache
def orbit_ids():
    reps={min(tuple(sorted(rotated(t,k))) for k in range(6)) for t in combinations(range(60),3)}
    if len(reps)!=5710:
        raise ValueError("Unexpected historical orbit count")
    return {t:i+1 for i,t in enumerate(sorted(reps))}

@cache
def geometry_label(t):
    if len(set(t))!=3 or min(t)<0 or max(t)>=60:
        raise ValueError("Invalid bracket")
    canon,k=min((tuple(sorted(rotated(t,k))),k) for k in range(6))
    u=rotated(t,k)
    for cyc in range(3):
        if u==canon:
            return [orbit_ids()[canon],k,cyc,0]
        if (u[0],u[2],u[1])==canon:
            return [orbit_ids()[canon],k,cyc,1]
        u=(u[1],u[2],u[0])
    raise ValueError("Failed to identify bracket parity")

def row_fields(quint,clause,seen):
    if len(quint)!=5 or len(set(quint))!=5 or not all(type(q) is int and 0<=q<60 for q in quint):
        raise ValueError("Invalid quintuple")
    a,b,c,d,e=quint
    fields=list(quint)
    for t in ((a,b,c),(a,d,e),(a,b,d),(a,c,e),(a,b,e),(a,c,d)):
        frame=geometry_label(t)
        v=frame[0]
        if (v in clause)==(-v in clause):
            raise ValueError("Ambiguous or absent bracket sign")
        seen.add(v)
        fields.extend([*frame,int(-v in clause)])
    return fields

def archive_inputs(results):
    audit=build.INPUTS/"construction-and-cluster-checks.json"
    if build.sha(audit)!=HISTORICAL:
        raise ValueError("Earlier input hash ledger differs")
    checked=json.loads(audit.read_bytes())
    certs=results/"SIX10LINUX20261105/certs"
    gpfile=certs/"gp/gp_all_witness.jsonl"
    if build.sha(gpfile)!=checked["gp"]["sha256"]:
        raise ValueError("Archived Grassmann–Plücker witnesses differ")
    clausefile=certs/"gp/altcert_gp.clauses"
    gpraw=lines(clausefile.read_bytes())
    gp=[json.loads(s) for s in lines(gpfile.read_bytes())]
    if len(gp)!=436 or [v["clause"] for v in gp]!=[dimacs(s) for s in gpraw]:
        raise ValueError("Grassmann–Plücker witnesses and actual clause file differ")
    clusters=results/"SIX10CEGAR/hard_models"
    models={}
    projected={}
    for cid,v in checked["source_clusters"].items():
        path=clusters/("cluster_"+cid+".json")
        if build.sha(path)!=v["sha256"]:
            raise ValueError("Cluster input differs")
        g=json.loads(path.read_bytes())
        for member in g["members"]:
            model=set(g["representative_true_vars"]).symmetric_difference(member["flips"])
            h=member["model_file_sha256"]
            name=cid+"_"+h[:8]
            key=frozenset(i for i in model if i<=5710)
            if key in projected or name in models:
                raise ValueError("Duplicate projected historical model")
            models[name]=model
            projected[key]=h
    ps=sorted((certs/"altcert/bfp_certs").glob("*.json"))
    if {p.name for p in ps}!=set(checked["final_polynomials"]):
        raise ValueError("The historical polynomial inventory differs")
    records=[]
    def add(kind,name,sha,cl,body,original_line):
        ss=set(cl)
        if len(set(map(abs,cl)))!=len(cl) or not all(type(v) is int and 0<abs(v)<=5710 for v in cl):
            raise ValueError("Unexpected or repeated literal")
        seen=set()
        rows=[]
        for cmp in body:
            data=row_fields(cmp["quintuple"],ss,seen)
            if kind=="final":
                k,j,w=cmp["minority"],cmp["other"],cmp["weight"]
                if type(w) is not int or w<=0 or k not in range(3) or j not in range(3) or j==k:
                    raise ValueError("Invalid weighted comparison")
                data.extend((k,j,3-k-j,w))
            rows.append(data)
        if seen!=set(map(abs,cl)):
            raise ValueError("The clause has extraneous or missing variables")
        records.append(dict(kind=kind,name=name,sha=sha,clause=cl,original_line=original_line,rows=rows))
    for i,(g,line,raw) in enumerate(zip(gp,gpraw,lines(gpfile.read_bytes()))):
        add("gp",f"gp_all_witness.jsonl#{i+1}",digest(raw),g["clause"],[g],line.decode())
    for p in ps:
        sha=build.sha(p);r=checked["final_polynomials"][p.name]
        if sha!=r["sha256"]:
            raise ValueError("Historical polynomial differs")
        g=json.loads(p.read_bytes()); cl=g["clause"]; model=models[g["model"]]
        if any(((abs(v) in model)==(v>0)) for v in cl):
            raise ValueError("The named model does not falsify its polynomial clause")
        add("final",p.name,sha,cl,g["comparisons"]," ".join(map(str,[*cl,0])))
    blocked=build.data("blocked.clauses")
    if digest(blocked)!=BLOCKFILE:
        raise ValueError("Historical blocked clauses differ")
    blocks=defaultdict(list)
    seen=set()
    lookup=sorted([(idx,frozenset(r["clause"])) for idx,r in enumerate(records)],key=lambda pair:(len(pair[1]),pair[0]))
    for number,raw in enumerate(lines(blocked),1):
        cl=dimacs(raw)
        if [abs(i) for i in cl]!=list(range(1,5711)):
            raise ValueError("The blocked row is not the advertised complete orientation model")
        key=frozenset(-lit for lit in cl if lit<0)
        if key in seen or key not in projected:
            raise ValueError("Blocked row does not represent its historical cluster member")
        seen.add(key)
        full=set(cl)
        match=next((idx for idx,part in lookup if part<=full),None)
        if match is None:
            raise ValueError("A historical blocked assignment has no covering certificate")
        blocks[match].append(dict(row=number,model_sha256=projected[key],sha256=digest(raw),line=raw.decode()))
    if len(records)!=491 or len(seen)!=101 or set(projected)!=seen:
        raise ValueError("Incomplete historical bracket inventory")
    return records,blocks,dict(gp_witness_sha256=build.sha(gpfile),gp_clause_file_sha256=build.sha(clausefile),
                               historical_hash_ledger=HISTORICAL,blocked_file_sha256=BLOCKFILE)

def body(r):
    return "\n".join([r["kind"],r["original_line"],*[" ".join(map(str,row)) for row in r["rows"]]])

def check(number,indices,records,blocks,root,lean,env,project,pilot):
    name="SixfoldHistoricalBracketPilot" if pilot else f"SixfoldHistoricalBracket{number:03d}"
    with tempfile.TemporaryDirectory(dir=root) as folder:
        work=Path(folder)
        selected=[records[i] for i in indices]
        (work/"certificates.txt").write_text("\n\n".join(map(body,selected))+"\n")
        linked=[(local,b) for local,i in enumerate(indices) for b in blocks[i]]
        (work/"blocked.txt").write_text("".join(f"{b['row']} {i} {b['line']}\n" for i,b in linked))
        controls=""
        if pilot:
            corrupted=[]
            for r in selected:
                bad=dict(r,rows=[row.copy() for row in r["rows"]])
                if r["kind"]=="gp":
                    bad["rows"][0][5]=0
                else:
                    for row in bad["rows"]:
                        ids=[row[i] for i in (5,10,15,20,25,30)]
                        k,j=row[35:37]
                        if sorted(ids[2*k:2*k+2])!=sorted(ids[2*j:2*j+2]):
                            row[-1]+=1
                            break
                    else:
                        raise ValueError("No unequal factor pairs for weight control")
                corrupted.append(bad)
            (work/"corrupt.txt").write_text("\n\n".join(map(body,corrupted))+"\n")
            controls='def corrupt := readCertificates (include_str "corrupt.txt")\ntheorem rejects : corrupt.length=2 ∧ corrupt.all (fun v ↦ !v.check)=true := by native_decide'
        template=(HERE/"BracketGroup.lean.in").read_text()
        text=template.replace("GROUPNAME",name).replace("CERTCOUNT",str(len(selected))).replace("BLOCKCOUNT",str(len(linked))).replace("CONTROLPROOFS",controls)
        source=work/(name+".lean");source.write_text(text)
        local=dict(env,LEAN_PATH=str(work)+os.pathsep+env["LEAN_PATH"])
        build.compile_module(source,lean,local,project)
        fields=["counts","valid","bindings","geometric_clauses","blocked_clauses","excluded_models"]
        if pilot:fields.append("rejects")
        axioms=build.audit_module(work,name,[name+"."+f for f in fields],lean,local,project)
        receipt=dict(completed=datetime.now().astimezone().isoformat(timespec="seconds"),module=name,independent_import=True,
                     input_sha256=build.sha(work/"certificates.txt"),blocked_input_sha256=build.sha(work/"blocked.txt"),
                     source_sha256=build.sha(source),compiled_sha256=build.sha(source.with_suffix(".olean")),axioms=axioms,
                     certificates=[dict(name=r["name"],kind=r["kind"],historical_sha256=r["sha"],
                                        comparisons=len(r["rows"]),clause_sha256=digest(r["original_line"].encode())) for r in selected],
                     blocked_rows=[{**{k:v for k,v in b.items() if k!="line"},"certificate":selected[i]["name"]} for i,b in linked])
        dest=project/"bracket-groups"
        dest.mkdir(exist_ok=True)
        build.save((project/"bracket-pilot-and-controls.json") if pilot else dest/(name+".json"),receipt)
        print(name,"checked",len(selected),"certificates and",len(linked),"original blocked rows",flush=True)
        return receipt

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    build.add_arguments(parser)
    parser.add_argument("--results",type=Path,default=build.PUBLIC,help="copy of the public result records")
    parser.add_argument("--group",type=int)
    parser.add_argument("--pilot",action="store_true")
    args=parser.parse_args()
    if args.pilot and args.group is not None:parser.error("Choose a group or a pilot")
    args.work.mkdir(parents=True,exist_ok=True)
    lean,deps,project=build.toolchain(args)
    records,blocks,pins=archive_inputs(args.results.resolve())
    groups=[list(range(i,min(i+64,436))) for i in range(0,436,64)]
    groups.extend(list(range(i,min(i+4,len(records)))) for i in range(436,len(records),4))
    if args.group is not None and not 0<=args.group<len(groups):parser.error("Unknown group")
    with tempfile.TemporaryDirectory(dir=args.work) as tmp:
        root=Path(tmp).resolve()
        env=dict(os.environ,LEAN_NUM_THREADS="1",LEAN_PATH=os.pathsep.join(map(str,[root,*deps])))
        source_pins={}
        for name in (*SHARED,*LOCAL):
            origin=(ORIENT if name in SHARED else HERE)/(name+".lean")
            dest=root/origin.name
            shutil.copyfile(origin,dest)
            source_pins[name]=build.sha(dest)
            build.compile_module(dest,lean,env,project)
        if args.group is None:
            g=min((i for i in range(436) if blocks[i]),key=lambda i:i)
            f=min((i for i in range(436,len(records)) if blocks[i]),key=lambda i:len(records[i]["rows"]))
            check(-1,[g,f],records,blocks,root,lean,env,project,True)
            if args.pilot:return
        ids=range(len(groups)) if args.group is None else [args.group]
        outcomes=[check(i,groups[i],records,blocks,root,lean,env,project,False) for i in ids]
        if args.group is None:
            proved=[v for o in outcomes for v in o["certificates"]];bound=[v for o in outcomes for v in o["blocked_rows"]]
            if len({v["name"] for v in proved})!=491 or {v["row"] for v in bound}!=set(range(1,102)):
                raise ValueError("Incomplete independent import")
            build.save(project/"bracket-summary.json",dict(
                completed=datetime.now().astimezone().isoformat(timespec="seconds"),
                certificates_by_kind=dict(Counter(v["kind"] for v in proved)),weighted_comparisons=sum(v["comparisons"] for v in proved if v["kind"]=="final"),
                blocked_rows=len(bound),distinct_historical_models=len({v["model_sha256"] for v in bound}),
                full_orientation_literals_per_model=5710,independent_groups=len(outcomes),input_pins=pins,generic_sources=source_pins,
                checker_sha256=build.sha(Path(__file__)),group_template_sha256=build.sha(HERE/"BracketGroup.lean.in"),
                lean_version=subprocess.check_output([lean,"--version"],text=True).strip()))
if __name__=="__main__":main()
