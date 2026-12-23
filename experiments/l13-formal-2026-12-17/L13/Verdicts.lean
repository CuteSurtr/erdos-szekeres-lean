import L13.Render
import L13.Rows
import L13.Tree
import E3.N857Bridge

/-! Sufficient certificate hypotheses for each actual L13 row and leaf. -/

namespace L13

open N857Enc

/-- One checked text for each leaf. A leaf may use a proper prefix of the coupled rows. -/
def CubeVerdicts (accept : String → Prop) : Prop :=
  ∀ c ∈ leaves, ∃ k ds t, cubeText 13 rows c k ds = some t ∧ accept t

/-- One checked text for every coupled row, in the same support representation as the encoder. -/
def RowVerdicts (accept : String → Prop) : Prop :=
  ∀ s ∈ rows, ∃ t, rowText s = some t ∧ accept t

theorem cubes_of_verdicts {accept} (sound : ∀ t, accept t → TextUnsat t)
    (h : CubeVerdicts accept) : CubesUnsat 13 rows leaves := fun c hc ↦
  let ⟨_, _, t, hp, hu⟩ := h c hc
  cube_unsat_of_print hp (sound t hu)

theorem rows_of_verdicts {accept} (sound : ∀ t, accept t → TextUnsat t)
    (h : RowVerdicts accept) : RowsUnsat rows := fun s hs ↦
  let ⟨t, hp, hu⟩ := h s hs
  row_unsat_of_print hp (sound t hu)

/-- A successful core LRAT check with the exact DIMACS body and a decimal header. -/
def LeanLratVerdict (text : String) : Prop :=
  ∃ (cnf : Std.Sat.CNF Nat) (proof : Array Std.Tactic.BVDecide.LRAT.IntAction) (nv nc : Nat),
    E3.lrBody cnf.dimacs = E3.lrBody text ∧ E3.lrHead text = s!"p cnf {nv} {nc}" ∧
      Std.Tactic.BVDecide.LRAT.check proof cnf = true

theorem leanLrat_sound (t : String) (h : LeanLratVerdict t) : TextUnsat t :=
  let ⟨cnf, proof, nv, nc, hb, hh, hl⟩ := h
  E3.textUnsat_of_leanlrat2 cnf proof nv nc t hb hh hl

end L13
