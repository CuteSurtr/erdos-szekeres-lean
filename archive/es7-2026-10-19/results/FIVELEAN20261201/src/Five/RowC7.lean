import Five.ThmA
import RowC7.Main

/-!
# Row C7 without the fivefold verdict

The statement of `ROWC7LEAN20261201` (`RowC7.rowC7`) with the half-turn, threefold and fourfold verdicts only.
-/

namespace Five
open ErdosSzekeres ErdosSzekeres.SymReduction RowC7

/-- **RESULTS row C7** modulo the half-turn texts (2,345), the threefold texts (387) and the fourfold text (1). -/
theorem rowC7 {d : ℕ} (V : Verdicts d)
    (h4 : ∀ (nv : ℕ) (G : List (List ℤ)), EncB.parseDimacs EncB.Cut4.cutText = some (nv, G) → ¬EncB.DimacsSatisfiable G) :
    IsGreatest (rotSizes (2 * Real.pi / 3)) 31 ∧ IsGreatest (rotSizes (2 * Real.pi / 4)) 28 ∧ IsGreatest (rotSizes (2 * Real.pi / 5)) 31 ∧
    IsGreatest (rotSizes (2 * Real.pi / 6)) 30 ∧ IsGreatest (rotSizes (2 * Real.pi / 2)) 32 ∧ IsGreatest mirSizes 32 ∧
    ∀ n : ℕ, 7 ≤ n → ∀ (c : Point) (S : Finset Point), LeanLB.Invariant (LeanLB.rotAbout c (2 * Real.pi / n)) S → ¬HasConvexNGon 7 S → S ⊆ {c} := by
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
    exact hno (EncB.Cut4.fourfold_heptagon_of_text h4 S c hgp hinv (by omega))
  · rintro m ⟨c, S, hgp, hinv, hno, rfl⟩
    exact upper5 Tri.Geo.fivefold35 hgp hinv hno
  · rintro m ⟨c, S, hgp, hinv, hno, rfl⟩
    exact upper6 h3 hgp hinv hno
  · rintro m ⟨c, S, hgp, hinv, hno, rfl⟩
    exact upper2 (Ang.Geo.halfTurn34_of_verdicts V.half) hgp hinv hno
  · rintro m ⟨n0, n1, c, S, hn, hgp, hinv, hno, rfl⟩
    exact MirrorOdd.mirror_seven_line hn S hgp hinv hno

end Five
