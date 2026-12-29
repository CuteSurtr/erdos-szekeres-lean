import ES245.Final245
/-! The end theorem of the fresh build: axioms, the statement in plain Mathlib words, the lengths of the lists over which the hypotheses quantify, an environment scan. -/
open Lean Elab Command Meta
set_option maxRecDepth 100000

/-- 245 points of the plane, no three on a line, contain 8 points none of which lies in the convex hull of the other seven -/
def Plain245 : Prop := ∀ s : Finset (Fin 2 → ℝ),
  (∀ a ∈ s, ∀ b ∈ s, ∀ c ∈ s, a ≠ b → a ≠ c → b ≠ c → ¬ Collinear ℝ ({a, b, c} : Set (Fin 2 → ℝ))) → 245 ≤ s.card →
  ∃ t : Finset (Fin 2 → ℝ), t ⊆ s ∧ t.card = 8 ∧ ∀ p ∈ t, p ∉ convexHull ℝ ((t : Set (Fin 2 → ℝ)) \ {p})

theorem plain_iff : ErdosSzekeres.esNumber 8 ≤ 245 ↔ Plain245 := by
  rw [← ErdosSzekeres.forcesConvexNGon_iff_esNumber_le (by norm_num)]
  unfold Plain245 ErdosSzekeres.ForcesConvexNGon ErdosSzekeres.GeneralPosition ErdosSzekeres.HasConvexNGon
  constructor <;> intro h s gp hs <;> obtain ⟨t, a, b, c⟩ := h s gp hs <;> refine ⟨t, a, b, ?_⟩
  · exact (ErdosSzekeres.convexPosition_iff t).mp c
  · exact (ErdosSzekeres.convexPosition_iff t).mpr c

-- the numbers of texts, by the kernel
theorem n_leaves105 : N66E15.leaves105.length = 105 ∧ N66E15.leaves105.Nodup := by decide +kernel
theorem n_templates : N66R15Enc.templates.length = 421 := by decide +kernel
theorem n_cores : N66R15Enc.cores.length = 208 := by decide +kernel
theorem n_l13leaves : L13.leaves.length = 416 := by decide +kernel
theorem n_l13rows : L13.rows.length = 4035 := by decide +kernel
theorem n_five : (B5Text.patterns B5Text.cores4).length = 16 ∧ (B5Text.patterns B5Text.cores5).length = 256 := by decide +kernel
theorem n_mid : (Mid.cubesX Mid.split5).length = 408 := Mid.split5_card.2.2.2
-- template 208 is the 209th element of the list (index 208)
theorem t208_index : N66R15Enc.templates[208]? = some N66R15Enc.tmpl208 := rfl

run_cmd liftTermElabM do
  let env ← getEnv
  let libs := [`Mathlib, `Init, `Std, `Lean, `Batteries, `Qq, `Aesop, `ProofWidgets, `ImportGraph, `LeanSearchClient, `Plausible, `Lake]
  let mut nmod := 0; let mut nc := 0; let mut bad := 0
  for (m, i) in env.header.moduleNames.zipIdx do
    unless libs.contains m.getRoot do
      nmod := nmod + 1
      for ci in env.header.moduleData[i]!.constants do
        nc := nc + 1
        if (ci matches .axiomInfo _) || (ci matches .opaqueInfo _) || ci.isUnsafe || (Compiler.getImplementedBy? env ci.name).isSome || isExtern env ci.name then bad := bad + 1; IO.println s!"SCAN {ci.name} in {m}"
        if ((ci.value? (allowOpaque := true)).bind (·.find? fun e => e.isConstOf ``sorryAx || e.isConstOf ``Lean.ofReduceBool || e.isConstOf ``Lean.ofReduceNat || e.isConstOf ``Lean.trustCompiler)).isSome then bad := bad + 1; IO.println s!"SCAN sorry/ofReduceBool {ci.name} in {m}"
  IO.println s!"SCAN modules {nmod} constants {nc} findings {bad}"
  let ci ← getConstInfo ``ES245.esNumber_eight_le_245_of_texts
  forallTelescope ci.type fun xs b => do
    IO.println s!"HYPOTHESES {xs.size}  CONCLUSION {← ppExpr b}"
    for x in xs do
      let t ← inferType x
      let nm ← x.fvarId!.getUserName
      let body ← forallTelescope t fun _ c => pure c
      IO.println s!"HYP {nm} : {(t.getUsedConstants.filter fun c => !(`Std).isPrefixOf c).toList.map toString |>.toString} ENDS {body.getAppFn.constName?}"
#print axioms plain_iff
#print axioms n_l13rows
#print axioms ES245.forces_245_of_texts
#print axioms ES245.esNumber_eight_le_245_of_texts

/-! own comparison with the public theorem, hypothesis by hypothesis, as Lean terms -/
run_cmd liftTermElabM do
  let a ← getConstInfo ``TwoCase.Split.esNumber_eight_le_246_of_texts
  let b ← getConstInfo ``ES245.esNumber_eight_le_245_of_texts
  let f := fun (e : Expr) => forallTelescope e fun xs c => do return ((← xs.mapM fun x => do return (toString (← x.fvarId!.getUserName), ← inferType x)), c)
  let (xa, ca) ← f a.type
  let (xb, cb) ← f b.type
  IO.println s!"CMP sizes {xa.size} {xb.size} free variables in a hypothesis: {(xa ++ xb).any fun p => p.2.hasFVar}"
  for i in [0:max xa.size xb.size] do
    let p := xa[i]!; let q := xb[i]!
    unless p.2 == q.2 do IO.println s!"CMP DIFF {i}: 246 {p.1} : {← ppExpr p.2}\n   245 {q.1} : {← ppExpr q.2}"
  IO.println s!"CMP conclusions: {← ppExpr ca} | {← ppExpr cb}"
