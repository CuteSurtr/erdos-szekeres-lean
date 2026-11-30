import SixfoldOrbitClauses
open SixfoldOrientationCuts CheckedQuadratic

namespace SixfoldCutControls

def variableId := orbitKeys.toList.idxOf (key 0 6 12)+1
def feasible : Record := ⟨0,6,12,variableId,true,1⟩
theorem enumeration : orbitKeys.size=5710 := by native_decide
theorem genuine_variable : boundVariable feasible=true := by native_decide
theorem either_sign_possible_in_test :
    verified [feasible]=false ∧ verified [{feasible with positive:=false}]=false := by native_decide
theorem invalid_inputs :
    verified []=false ∧ verified [{feasible with weight:=0}]=false ∧
    boundVariable {feasible with variableId:=0}=false := by native_decide

def symmetricForm : Box 3 := pack (fun i j ↦ if i=0 ∨ j=0 then 0 else if i=j then 1 else -1)
def crossOnly : Box 2 := pack (fun i j ↦ if i=j then 0 else 1)
def wrongSign : Box 2 := pack (fun i j ↦ if i=j then -1 else 0)
def asymmetric : Box 2 := pack (fun i j ↦ if i=j then 2 else if i=0 then 1 else 0)
theorem elimination_controls : check 3 symmetricForm 1=true ∧ check 2 crossOnly 1=false ∧
    check 2 wrongSign 1=false ∧ check 2 asymmetric 1=false := by native_decide

end SixfoldCutControls

assert_no_sorry SixfoldCutControls.either_sign_possible_in_test
assert_no_sorry SixfoldCutControls.elimination_controls
