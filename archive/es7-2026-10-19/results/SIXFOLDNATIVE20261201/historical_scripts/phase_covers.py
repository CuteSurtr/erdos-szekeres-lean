"""Check the complete historical sixfold phase partitions against two original SAT encodings in Lean."""
import argparse
from datetime import datetime
import importlib.util
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
PROJECT=Path(os.environ["HALL_PROJECT"])


def module(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m


prepare=module("sixfold_exact_cubes",HERE/"Reconstruct phase cubes.py")
arch=prepare.archive
central=arch.central


def verify_group(tag,row,work,library,base,lean,project):
    name="HistoricalSixfoldPhase"+tag
    ns=base["module"]+".pages"
    proofs=",\n".join('proof (include_str "'+n+'.lrat")' for n in row["rejected_names"])
    source=f'''import {base["module"]}
import HistoricalSixfoldCubes
open Std.Sat Std.Tactic.BVDecide ArchivedResearchCNF Erdos810.CyclicFrontier HistoricalSixfoldCubes
namespace {name}
def base := {ns}
def positions := readPositions (include_str "positions.txt")
def core := Erdos810.SixteenCertificate.readDimacs (include_str "core.txt")
def gate := Erdos810.SixteenCertificate.readDimacs (include_str "gate.txt")
def cases := Erdos810.SixteenCertificate.readDimacs (include_str "all.txt")
def possible := Erdos810.SixteenCertificate.readDimacs (include_str "possible.txt")
def impossibleCases := Erdos810.SixteenCertificate.readDimacs (include_str "rejected.txt")
private def evidence : List (CNF.Clause Nat × Array LRAT.IntAction) :=
  impossibleCases.zip [
{proofs}]
private theorem chosen : selected base positions = core := by native_decide
private theorem original_cases : evidence.map Prod.fst = impossibleCases := by native_decide
private theorem checks : evidence.all (fun e ↦ LRAT.check e.2 (core ++ units e.1))=true := by native_decide
private theorem partition_check : LRAT.check (proof (include_str "cover.lrat"))
    (([] : CNF Nat) ++ gate ++ blockers cases)=true := by native_decide
private theorem order_check : LRAT.check (proof (include_str "orders.lrat"))
    (core ++ gate ++ blockers possible)=true := by native_decide
theorem counts : cases.length={row["sign_patterns"]} ∧ possible.length={row["possible_orders"]} ∧
    impossibleCases.length={row["impossible_patterns"]} ∧ core.length=8 ∧ gate.length={1 if tag=="A" else 0} := by native_decide
theorem covers (a : Nat → Bool) (agrees : CNF.eval a gate=true) :
    ∃ cube∈cases,CNF.eval a (units cube)=true :=
  HistoricalSixfoldCubes.covered partition_check a rfl agrees
theorem covers_by_phase_orders (a : Nat → Bool) (model : CNF.eval a (formula base)=true)
    (agrees : CNF.eval a gate=true) : ∃ cube∈possible,CNF.eval a (units cube)=true := by
  have hc : CNF.eval a core=true := by
    rw [← chosen]
    exact selected_true a model
  exact HistoricalSixfoldCubes.covered order_check a hc agrees
theorem impossible_cases (c : CNF.Clause Nat) (member : c∈impossibleCases) :
    CNF.Unsat (formula base ++ units c) := by
  rw [← original_cases] at member
  obtain ⟨e,belongs,rfl⟩ := List.mem_map.mp member
  exact HistoricalSixfoldCubes.rejected chosen checks e belongs
end {name}
'''
    src=work/(name+".lean");src.write_text(source)
    local=dict(library,LEAN_PATH=str(work)+os.pathsep+library["LEAN_PATH"])
    central.engine.run_lean(lean,local,project,work,src)
    names=[name+"."+k for k in ("counts","covers","covers_by_phase_orders","impossible_cases")]
    check=work/"IndependentPhaseImport.lean"
    check.write_text("import "+name+"\n"+"".join(f"assert_no_sorry {n}\n#print axioms {n}\n" for n in names))
    axioms=central.engine.run_lean(lean,local,project,work,check)
    if set(axioms)!=set(names) or any(set(a)-central.EVAL for a in axioms.values()):
        raise ValueError("Unexpected assumptions in the independently imported phase cover")
    return dict(row,base_module=base["module"],base_pages=base["pages"],axioms=axioms,source_sha256=central.sha(src),
                independent_import=True)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work",type=Path,required=True)
    parser.add_argument("--project",type=Path,default=PROJECT)
    a=parser.parse_args();a.work.mkdir(exist_ok=True,parents=True);project=a.project.resolve()
    history=prepare.history();results=[]
    with tempfile.TemporaryDirectory(dir=a.work) as tmp:
        folder=Path(tmp).resolve();lean,env=central.environment(project,folder)
        generic_files=[arch.HERE/"PagedFormula.lean",arch.CYC/"CyclicProofSoundness.lean",
                       ROOT/"Cyclic coverage/CyclicFrontierSoundness.lean",HERE/"HistoricalSixfoldCubes.lean"]
        for f in generic_files:
            src=folder/f.name;shutil.copyfile(f,src)
            axioms=central.engine.run_lean(lean,env,project,folder,src)
            if not axioms or any(set(ls)-central.STANDARD for ls in axioms.values()):raise ValueError("Unexpected generic theorem assumptions")
        cfg=({r["path"]:r for r in arch.storage.inventory()},folder)
        for tag in "AB":
            work=folder/tag;row=prepare.prepare(tag,work,cfg,history)
            base,library=arch.paging.compile_base(work/"base.cnf",folder/"bases",lean,env,central)
            if base["clauses"]!=row["original_base_clauses"] or base["base_sha256"]!=row["base_sha256"]:raise ValueError("Original formula representation differs")
            result=verify_group(tag,row,work,library,base,lean,project);results.append(result)
            print(tag,result["sign_patterns"],"sign patterns,",result["impossible_patterns"],"refuted,",result["possible_orders"],"remaining total orders",flush=True)
        identity=dict(encoder_checks=results,original_results_sha256=prepare.PINS,
                      generic_sha256={f.name:central.sha(f) for f in generic_files},
                      lean_version=subprocess.check_output([lean,"--version"],text=True).strip())
    receipt=HERE/"Historical phase cube verification.json"
    if receipt.is_file():
        old=json.loads(receipt.read_bytes())
        if any(old[k]!=v for k,v in identity.items()):raise ValueError("Independent replay differs from the published proof")
    else:central.save(receipt,dict(identity,completed=datetime.now().astimezone().isoformat(timespec="seconds")))
    print("Independent imports passed for both encodings",flush=True)


if __name__=="__main__":main()
