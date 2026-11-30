import ES8Geo.Capstone2
import EncB4.CutCompose
import Geo4.CutSound

/-!
# The fourfold heptagon theorem (RESULTS row C5) from one cake_lpr verdict

`N(4-fold) = 28`: every set in general position that is invariant under a rotation of order 4 about a point and has at
least 29 points contains a convex 7-gon. Encoder B at `(m, K, t) = (4, 7, 8)` alone does not decide this (its formula
`encB 4 7 8` is satisfiable): the formula here is `encB 4 7 8` plus the clauses of the valid cuts `EncB4.CutData.cuts`
(1,473 Grassmann-Plücker cuts and 6 biquadratic final polynomials). Nothing else is new mathematics.

* `cut_clause_holds` (Geo4.CutSound): for a polar labelling of a counterexample, every cut clause has a true literal.
* `modelOfLabelling` (ES8Geo, ENCBLEAN): the model of a labelling; `labelling_of_counterexample` gives a labelling.
* `genCut_satisfiable` (EncB4.CutCompose): so the extended formula `encCut.clauses` is satisfiable.
* `parseDimacs_cutText`: the text printed by the exe `cut478` (hypothesis `h` below) parses to it.

Trust items for `h` (as ENCBLEAN E1–E6): E1 the exe printed the certified bytes (recorded SHA-256), E2 cake_lpr printed
`s VERIFIED UNSAT` on the LRAT proof of that file, E3 cake_lpr reads the file as `parseDimacs` does (tested, not proved),
E4 compiler and runtime, E5 kernel, Mathlib and the definitions, E6 SHA-256. The verdicts' certificates (cuts and
checks) are Lean (`cuts_ok`, `cut_clause_holds`).

`Fourfold32` is the statement for exactly 32 points with the centre not in the set; the corollaries use the layer lemma
(`convexNGon_of_layers`, ES8Geo/Capstone2.lean) to reduce any set of at least 29 points to it.
-/

namespace EncB.Cut4
open ErdosSzekeres ErdosSzekeres.LayerLemma EncB.Geo

/-- RESULTS C5, centre not in the set, exactly 32 points: the statement of SYMLEAN's `Fourfold32`
(`SYMLEAN/SymmetricReduction.lean:496`) with the hypotheses in another order, restated here because the two files'
definitions (`Invariant`, `rotAbout`) clash in one environment. -/
def Fourfold32 : Prop :=
  ∀ (T : Finset Point) (c : Point), GeneralPosition T → c ∉ T →
    Invariant (rotAbout c (2 * Real.pi / 4)) T → T.card = 32 → HasConvexNGon 7 T

/-- The numeral side conditions of `(m, K, t) = (4, 7, 8)`. -/
theorem numerals4 : 3 ≤ 4 ∧ 2 ≤ 4 ∧ Even 4 ∧ 4 ≤ 7 ∧ 7 ≤ 2 * 4 ∧ (32 : ℕ) = 4 * 8 := by
  refine ⟨by norm_num, by norm_num, by decide, by norm_num, by norm_num, by norm_num⟩

/-- `Fourfold32` writes the angle with the real numeral `4`; the geometry takes `((4 : ℕ) : ℝ)`. -/
theorem invariant_cast_four {T : Finset Point} {c : Point} (h : Invariant (rotAbout c (2 * Real.pi / 4)) T) :
    Invariant (rotAbout c (2 * Real.pi / ((4 : ℕ) : ℝ))) T := by
  exact_mod_cast h

/-- The kernel-checked cuts, as a membership statement. -/
theorem cut_ok_of_mem {C : Cut} (hC : C ∈ cuts) : C.ok = true := List.all_eq_true.1 cuts_ok C hC

/-- **`Fourfold32` from the verdict on the text** (`cutText`): a 32-point fourfold counterexample gives a `Model 4 7 8`
in which every cut clause has a true literal, so the printed formula would be satisfiable. -/
theorem fourfold32_of_text
    (h : ∀ (nv : ℕ) (G : List (List ℤ)), parseDimacs cutText = some (nv, G) → ¬DimacsSatisfiable G) : Fourfold32 := by
  intro T c hgp hc hinv hcard
  by_contra hno
  obtain ⟨⟨L⟩⟩ : Nonempty (Nonempty (PolarLabelling 4 8 T c)) := ⟨by
    exact labelling_of_counterexample (m := 4) (K := 7) (t := 8) numerals4.2.1 numerals4.2.2.1 numerals4.2.2.2.2.1 hgp
      hc (invariant_cast_four hinv) hno (hcard.trans numerals4.2.2.2.2.2)⟩
  have hM : (modelOfLabelling (m := 4) (K := 7) (t := 8) numerals4.1 numerals4.2.2.1 numerals4.2.2.2.1
      numerals4.2.2.2.2.1 hgp hc (invariant_cast_four hinv) hno L).chi = L.chi := rfl
  exact no_model_of_text h (modelOfLabelling (m := 4) (K := 7) (t := 8) numerals4.1 numerals4.2.2.1 numerals4.2.2.2.1
      numerals4.2.2.2.2.1 hgp hc (invariant_cast_four hinv) hno L)
    (fun C hC => cut_clause_holds hgp hc L _ hM (cut_ok_of_mem hC))

/-- The hypothesis is not vacuous: it is equivalent to the unsatisfiability of the clause list of `encCut`. -/
theorem text478_iff :
    (∀ (nv : ℕ) (G : List (List ℤ)), parseDimacs cutText = some (nv, G) → ¬DimacsSatisfiable G) ↔
      ¬DimacsSatisfiable encCut.clauses :=
  ⟨fun h => h _ _ parseDimacs_cutText, fun hu _nv _G hp => by
    have := (Prod.mk.inj (Option.some.inj (parseDimacs_cutText.symm.trans hp))).2
    exact this ▸ hu⟩

/-! ## Corollaries for sets of at least 29 points -/

/-- A set of points with a point other than the centre, invariant under a rotation of order 4 about the centre, does not
contain the centre. -/
theorem centre_not_mem_four {S : Finset Point} {c : Point} (hgp : GeneralPosition S)
    (hinv : Invariant (rotAbout c (2 * Real.pi / 4)) S) (hcard : 2 ≤ S.card) : c ∉ S := by
  obtain ⟨p, hp, hpc⟩ : ∃ p ∈ S, p ≠ c := by
    by_contra hcon
    push_neg at hcon
    have hsub : S ⊆ {c} := fun y hy => Finset.mem_singleton.2 (hcon y hy)
    have := Finset.card_le_card hsub
    simp at this
    omega
  exact centre_not_mem_of_even (m := 4) (by norm_num) (by decide) (by exact_mod_cast hinv) hgp hp hpc

/-- **`N(4-fold) = 28` from `Fourfold32`**: every set of at least 29 points in general position that is invariant under
the counterclockwise rotation by `π/2` about some point contains a convex 7-gon. -/
theorem fourfold_heptagon (H : Fourfold32) (S : Finset Point) (c : Point) (hgp : GeneralPosition S)
    (hinv : Invariant (rotAbout c (2 * Real.pi / 4)) S) (hcard : 29 ≤ S.card) : HasConvexNGon 7 S := by
  classical
  have hcS : c ∉ S := centre_not_mem_four hgp hinv (by omega)
  refine convexNGon_of_layers (m := 4) (K := 7) (t := 8) (by norm_num) (by norm_num) ?_ S c hgp
    (by exact_mod_cast hinv) ?_
  · intro T c' h1 h2 h3 h4
    exact H T c' h1 h2 (by exact_mod_cast h3) (by simpa using h4)
  · rw [Finset.erase_eq_of_notMem hcS]
    omega

/-- **The fourfold heptagon theorem from the verdict on the text.** Every set of at least 29 points in general
position that is invariant under the rotation by `π/2` about some point has a convex 7-gon, provided the text printed by
`cut478` parses to an unsatisfiable clause list. -/
theorem fourfold_heptagon_of_text
    (h : ∀ (nv : ℕ) (G : List (List ℤ)), parseDimacs cutText = some (nv, G) → ¬DimacsSatisfiable G)
    (S : Finset Point) (c : Point) (hgp : GeneralPosition S)
    (hinv : Invariant (rotAbout c (2 * Real.pi / 4)) S) (hcard : 29 ≤ S.card) : HasConvexNGon 7 S :=
  fourfold_heptagon (fourfold32_of_text h) S c hgp hinv hcard

/-! ## Any rotation of order 4 -/

/-- `rotAbout` is `2π`-periodic in the angle. -/
theorem rotAbout_add_nat_mul_two_pi4 (c : Point) (θ : ℝ) (n : ℕ) :
    rotAbout c (θ + n * (2 * Real.pi)) = rotAbout c θ := by
  funext p
  simp only [rotAbout, Real.cos_add_nat_mul_two_pi, Real.sin_add_nat_mul_two_pi]

/-- Invariance under the rotation by `2π·j/4` gives invariance under the rotation by `2π/4` when `j·j' = 1 + 4n`. -/
theorem invariant_of_inverse4 {S : Finset Point} {c : Point} {j j' n : ℕ} (hjj : j * j' = 1 + 4 * n)
    (h : Invariant (rotAbout c (2 * Real.pi * j / 4)) S) : Invariant (rotAbout c (2 * Real.pi / 4)) S := by
  intro p hp
  have hit := iterate_mem h hp j'
  rw [rotAbout_iterate] at hit
  have e : (j' : ℝ) * (2 * Real.pi * j / 4) = 2 * Real.pi / 4 + (n : ℝ) * (2 * Real.pi) := by
    have : (j : ℝ) * j' = 1 + 4 * n := by exact_mod_cast hjj
    linear_combination (2 * Real.pi / 4) * this
  rwa [e, rotAbout_add_nat_mul_two_pi4] at hit

/-- **Any rotation of order 4** about `c` (by `2π·j/4` with `j = 1` or `j = 3`) gives invariance under the rotation by
`2π/4`. -/
theorem invariant_fourth_of_order4 {S : Finset Point} {c : Point} {j : ℕ} (hj : j = 1 ∨ j = 3)
    (h : Invariant (rotAbout c (2 * Real.pi * j / 4)) S) : Invariant (rotAbout c (2 * Real.pi / 4)) S := by
  rcases hj with rfl | rfl
  · exact invariant_of_inverse4 (j := 1) (j' := 1) (n := 0) (by norm_num) h
  · exact invariant_of_inverse4 (j := 3) (j' := 3) (n := 2) (by norm_num) h

/-- **The fourfold heptagon theorem for any rotation of order 4**, from the verdict on the text. -/
theorem fourfold_heptagon_order4_of_text
    (h : ∀ (nv : ℕ) (G : List (List ℤ)), parseDimacs cutText = some (nv, G) → ¬DimacsSatisfiable G)
    (S : Finset Point) (c : Point) (hgp : GeneralPosition S) (j : ℕ) (hj : j = 1 ∨ j = 3)
    (hinv : Invariant (rotAbout c (2 * Real.pi * j / 4)) S) (hcard : 29 ≤ S.card) : HasConvexNGon 7 S :=
  fourfold_heptagon_of_text h S c hgp (invariant_fourth_of_order4 hj hinv) hcard

end EncB.Cut4

/-! ## Pins: statements and axioms (the build fails if either changes) -/

/--
info: EncB.Cut4.fourfold32_of_text
  (h : ∀ (nv : ℕ) (G : List (List ℤ)), EncB.parseDimacs EncB.Cut4.cutText = some (nv, G) → ¬EncB.DimacsSatisfiable G) :
  EncB.Cut4.Fourfold32
-/
#guard_msgs in #check EncB.Cut4.fourfold32_of_text
/-- info: 'EncB.Cut4.fourfold32_of_text' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms EncB.Cut4.fourfold32_of_text
/-- info: 'EncB.Cut4.fourfold_heptagon_of_text' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms EncB.Cut4.fourfold_heptagon_of_text
/-- info: 'EncB.Cut4.fourfold_heptagon_order4_of_text' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms EncB.Cut4.fourfold_heptagon_order4_of_text
/-- info: 'EncB.Cut4.text478_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms EncB.Cut4.text478_iff
/-- info: 'EncB.Cut4.cut_clause_holds' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms EncB.Cut4.cut_clause_holds
