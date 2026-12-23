import OneLetter.Formula
import Std.Tactic.BVDecide.LRAT

/-! A successful run of the LRAT checker of the Lean core library on `Enc.cnf k m` gives the verdict. -/

namespace OneLetter

open Std.Tactic.BVDecide

def LeanLrat (k m : ℕ) : Prop := ∃ proof : Array LRAT.IntAction, LRAT.check proof (Enc.cnf k m) = true

theorem verdict_of_leanLrat {k m : ℕ} (h : LeanLrat k m) : Verdict k m :=
  let ⟨proof, hp⟩ := h
  LRAT.check_sound proof (Enc.cnf k m) hp

end OneLetter

#print axioms OneLetter.verdict_of_leanLrat
