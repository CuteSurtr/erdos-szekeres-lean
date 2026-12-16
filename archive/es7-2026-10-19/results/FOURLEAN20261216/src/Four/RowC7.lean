import Five.ThmA
import Four.Main
import RowC7.Main

/-!
# RESULTS row C7 without the fourfold or fivefold verdicts

The statement of `ROWC7LEAN20261201` (`RowC7.rowC7`) and `FIVELEAN20261201` (`Five.rowC7`) with **only** the
2,732 Theorem A verdicts (`Five.Verdicts d`: 2,345 half-turn and 387 threefold). Both the fourfold (`Four.Main`)
and fivefold (`Five.Main`) upper bounds are proved inside Lean's kernel with zero SAT verdicts.
-/

namespace Four
open ErdosSzekeres ErdosSzekeres.SymReduction RowC7

/-- **RESULTS row C7** modulo only the 2,732 Theorem A verdicts (`Five.Verdicts d`: 2,345 half-turn + 387 threefold);
fourfold (C5), fivefold (C4), mirror (C6), and orders ≥ 7 need no SAT verdict. -/
theorem rowC7 {d : ℕ} (V : Five.Verdicts d) :
    IsGreatest (rotSizes (2 * Real.pi / 3)) 31 ∧ IsGreatest (rotSizes (2 * Real.pi / 4)) 28 ∧
    IsGreatest (rotSizes (2 * Real.pi / 5)) 31 ∧ IsGreatest (rotSizes (2 * Real.pi / 6)) 30 ∧
    IsGreatest (rotSizes (2 * Real.pi / 2)) 32 ∧ IsGreatest mirSizes 32 ∧
    ∀ n : ℕ, 7 ≤ n → ∀ (c : Point) (S : Finset Point),
      LeanLB.Invariant (LeanLB.rotAbout c (2 * Real.pi / n)) S → ¬HasConvexNGon 7 S → S ⊆ {c} := by
  have h3 := Tri.Geo.threefold33_of_verdicts (Tri.verdicts_of_texts V.three)
  refine ⟨⟨⟨0, _, LeanLB.threefold31.2.1, LeanLB.threefold31.2.2.1, LeanLB.threefold31.2.2.2, LeanLB.threefold31.1⟩, ?_⟩,
    ⟨⟨0, _, LeanLB.fourfold28.2.1, LeanLB.fourfold28.2.2.1, LeanLB.fourfold28.2.2.2, LeanLB.fourfold28.1⟩, ?_⟩,
    ⟨⟨0, _, LeanLB.fivefold31.2.1, LeanLB.fivefold31.2.2.1, LeanLB.fivefold31.2.2.2, LeanLB.fivefold31.1⟩, ?_⟩,
    ⟨⟨0, _, LeanLB.sixfold30.2.1, LeanLB.sixfold30.2.2.1, LeanLB.sixfold30.2.2.2, LeanLB.sixfold30.1⟩, ?_⟩,
    ⟨⟨0, _, LeanLB.halfturn32.2.1, LeanLB.halfturn32.2.2.1, LeanLB.halfturn32.2.2.2, LeanLB.halfturn32.1⟩, ?_⟩,
    ⟨⟨1, 0, 0, _, by norm_num, LeanLB.mirror32.2.1, LeanLB.mirror32.2.2.1, LeanLB.mirror32.2.2.2, LeanLB.mirror32.1⟩, ?_⟩,
    fun n hn c S hinv hno => upper_big hn hinv hno⟩
  · rintro m ⟨c, S, hgp, hinv, hno, rfl⟩
    exact upper3 h3 hgp hinv hno
  · rintro m ⟨c, S, hgp, hinv, hno, rfl⟩
    by_contra hgt
    exact hno (Four.fourfold_heptagon S c hgp hinv (by omega))
  · rintro m ⟨c, S, hgp, hinv, hno, rfl⟩
    exact upper5 Tri.Geo.fivefold35 hgp hinv hno
  · rintro m ⟨c, S, hgp, hinv, hno, rfl⟩
    exact upper6 h3 hgp hinv hno
  · rintro m ⟨c, S, hgp, hinv, hno, rfl⟩
    exact upper2 (Ang.Geo.halfTurn34_of_verdicts V.half) hgp hinv hno
  · rintro m ⟨n0, n1, c, S, hn, hgp, hinv, hno, rfl⟩
    exact MirrorOdd.mirror_seven_line hn S hgp hinv hno

end Four
