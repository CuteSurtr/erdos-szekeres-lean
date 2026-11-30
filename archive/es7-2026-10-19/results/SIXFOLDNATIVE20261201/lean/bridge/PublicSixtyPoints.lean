import LeanLB.Check.C6N60

/-! # The kernel-checked 60-point set of the public records

Statement and proof of the public `LeanLB.sixfold60` (record LEANLB20261111), copied verbatim from `LeanLB/Main.lean`,
which would also import the checks of six other sets. Standard axioms only. -/

set_option autoImplicit false

namespace SixfoldPublicBridge
open ErdosSzekeres Real LeanLB

/-- 6-fold, 60 points (`SIX60/sets/c6_60pts_D.pts`). -/
theorem sixfold60 :
    setC6N60.card = 60 ∧ GeneralPosition setC6N60 ∧
      Invariant (rotAbout 0 (2 * Real.pi / 6)) setC6N60 ∧ ¬ HasConvexNGon 8 setC6N60 := by
  have hlink : c6N60Rows.map (cycPoint 6) =
      c6N60Nat.map (embed (1, 0) (1 / 2, Real.sqrt 3 / 2) c6N60Shift) :=
    map_eq_of_link (lat := lat6) (g := unshift c6N60Shift) _ _ cycPoint_six (fun _ => rfl)
      c6N60_link
  obtain ⟨hc, hg, hn⟩ := lowerBound_of_check (B := 6) (by norm_num) (by rw [c6N60_len]; norm_num)
    c6N60_gp c6N60_dp (embed_scaling (1, 0) (1 / 2, Real.sqrt 3 / 2) c6N60Shift
      (by simp only [one_mul, zero_mul, sub_zero]; positivity))
  have hinv := invariant_of_rows (f := rotAbout 0 (2 * π / 6)) (P := cycPoint 6) (R := shift6) c6N60Rows
    (fun w => by rw [cycPoint_six, cycPoint_six, rot_six, lat6_shift6]) c6N60_closed
  unfold setC6N60
  refine ⟨?_, ?_, hinv, ?_⟩
  · rw [hlink, hc, c6N60_len]
  · rw [hlink]; exact hg
  · rw [hlink]; exact hn

end SixfoldPublicBridge
