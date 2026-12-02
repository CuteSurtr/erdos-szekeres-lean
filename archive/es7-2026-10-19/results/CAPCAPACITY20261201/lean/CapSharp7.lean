import CapParentPlane
import CapSharp
import CapSharp7Check

/-!
# Sharpness of parent width seven

Twenty-four integer points, invariant under `R(u,v) = (-v, u-v)`, in general position, without convex heptagon, with seven
pairwise incomparable orbits inside the triangle of the eighth. All checks are kernel computations.
-/

set_option maxRecDepth 100000

namespace ErdosSzekeres.CapOrbit.Sharp7

open ErdosSzekeres

open Sharp (Rob Tob Rob_zero Rob_one)

/-! ### Integer data -/

/-- Integer point in the real plane. -/
noncomputable def rp (p : Int × Int) : Point := ![(p.1 : ℝ), (p.2 : ℝ)]

theorem rp_zero (p : Int × Int) : rp p 0 = (p.1 : ℝ) := rfl
theorem rp_one (p : Int × Int) : rp p 1 = (p.2 : ℝ) := rfl

theorem orient_rp (p q r : Int × Int) : orient (rp p) (rp q) (rp r) = ((ori p q r : Int) : ℝ) := by
  simp only [orient, rp_zero, rp_one, ori]
  push_cast
  ring

theorem rp_origin : rp (0, 0) = 0 := by
  funext i
  fin_cases i
  · change ((0 : Int) : ℝ) = 0; exact Int.cast_zero
  · change ((0 : Int) : ℝ) = 0; exact Int.cast_zero

theorem Rob_rp (p : Int × Int) : Rob (rp p) = rp (rotI p) := by
  funext i
  fin_cases i
  · change Rob (rp p) 0 = rp (rotI p) 0
    rw [Rob_zero, rp_one, rp_zero]; simp [rotI]
  · change Rob (rp p) 1 = rp (rotI p) 1
    rw [Rob_one, rp_zero, rp_one, rp_one]; simp [rotI]

/-! ### The point set -/

noncomputable def rpt (i : Fin 24) : Point := rp (P2 i)

noncomputable def points : Finset Point := Finset.univ.image rpt

theorem increasing : StrictMono fun i : Fin 24 => rpt i 0 := by
  intro i j ij
  have h := of_decide_eq_true (every_of_lt (every_of_lt xs_checked j.isLt) ij)
  change ((P2 i).1 : ℝ) < ((P2 j).1 : ℝ)
  exact_mod_cast h

theorem rpt_injective : Function.Injective rpt := fun _ _ eq => increasing.injective (congrArg (· 0) eq)

theorem orientation {i j k : Fin 24} (ij : i < j) (jk : j < k) :
    orient (rpt i) (rpt j) (rpt k) ≠ 0 ∧ Chains.turn (rpt i) (rpt j) (rpt k) = signAt i j k := by
  have hm := every_of_lt (every_of_lt (every_of_lt signs_checked k.isLt) jk) ij
  unfold matching at hm
  simp only [rpt, Chains.turn, orient_rp]
  cases e : signAt i j k with
  | true =>
    simp only [e, if_true, decide_eq_true_eq] at hm
    have h : (0 : ℝ) < ((ori (P2 i) (P2 j) (P2 k) : Int) : ℝ) := by exact_mod_cast hm
    exact ⟨h.ne', decide_eq_true h⟩
  | false =>
    simp only [e, Bool.false_eq_true, if_false, decide_eq_true_eq] at hm
    have h : ((ori (P2 i) (P2 j) (P2 k) : Int) : ℝ) < 0 := by exact_mod_cast hm
    exact ⟨h.ne, decide_eq_false h.not_gt⟩

theorem general_position : GeneralPosition points := by
  classical
  apply (generalPosition_iff_orient_ne_zero _).2
  intro u hu v hv w hw uv uw vw
  obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hu
  obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hv
  obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp hw
  have ij : i ≠ j := fun eq => uv (congrArg rpt eq)
  have ik : i ≠ k := fun eq => uw (congrArg rpt eq)
  have jk : j ≠ k := fun eq => vw (congrArg rpt eq)
  have asc {a b c : Fin 24} (ab : a < b) (bc : b < c) := (orientation ab bc).1
  have rot {a b c : Point} (h : orient a b c ≠ 0) : orient b c a ≠ 0 := by rwa [orient_cycle]
  have flip {a b c : Point} (h : orient a b c ≠ 0) : orient a c b ≠ 0 := by
    rw [orient_swap]; exact neg_ne_zero.mpr h
  rcases lt_or_gt_of_ne ij with a | a
  · rcases lt_or_gt_of_ne jk with b | b
    · exact asc a b
    · rcases lt_or_gt_of_ne ik with c | c
      · exact flip (asc c b)
      · exact rot (asc c a)
  · rcases lt_or_gt_of_ne ik with c | c
    · exact flip (rot (asc a c))
    · rcases lt_or_gt_of_ne jk with b | b
      · exact rot (rot (asc b c))
      · exact flip (rot (rot (asc b a)))

theorem size : points.card = 24 := by
  classical
  simp [points, Finset.card_image_of_injective _ rpt_injective]

theorem rot_mem : ∀ p ∈ points, Tob.R p ∈ points := by
  classical
  intro p hp
  obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hp
  obtain ⟨h1, h2⟩ := of_decide_eq_true (every_of_lt rot_checked i.isLt)
  refine Finset.mem_image.mpr ⟨⟨rotIdx.getD i 0, h2⟩, Finset.mem_univ _, ?_⟩
  change rp (P2 (rotIdx.getD i 0)) = Rob (rp (P2 i))
  rw [Rob_rp, h1]

def bounds : Chains.Bounds (n := 24) (fun i j k => signAt i j k) 6 where
  height v h i j := height v h i j
  endpoint v h j := endpoint v h j
  pair v h j hj := by
    have row := of_decide_eq_true (every_of_lt (every_of_lt pairs_checked j.isLt) hj)
    cases v with
    | false => exact row.1
    | true => exact row.2
  step h i j k hi ij jk v eq pos := by
    subst v
    have row := every_of_lt (every_of_lt (every_of_lt (every_of_lt steps_checked k.isLt) jk) ij) (Nat.lt_succ_of_le hi)
    exact (of_decide_eq_true row).resolve_left (Nat.ne_of_gt pos)
  finish h i j hi ij v := by
    have row := of_decide_eq_true (every_of_lt (every_of_lt (every_of_lt ends_checked j.isLt) ij) (Nat.lt_succ_of_le hi))
    cases v with
    | false => exact row.1
    | true => exact row.2
  total h e he := of_decide_eq_true (every_of_lt (every_of_lt totals_checked e.isLt) he)

theorem no_heptagon : ¬ HasConvexNGon 7 points :=
  LowerBound.not_hasConvexNGon_of_convexBound
    (Chains.convex_upper bounds (by decide) increasing general_position (fun _ _ _ ij jk => (orientation ij jk).2))
    (by decide)

/-! ### Seven incomparable orbits in one triangle -/

theorem mem_of_idx {i : Nat} (h : i < 24) : rp (P2 i) ∈ points := by
  classical
  exact Finset.mem_image.mpr ⟨⟨i, h⟩, Finset.mem_univ _, rfl⟩

theorem pos_rp {p q r : Int × Int} (h : 0 < ori p q r) : 0 < orient (rp p) (rp q) (rp r) := by
  rw [orient_rp]; exact_mod_cast h

noncomputable def py : Point := rp (P2 idxY)
noncomputable def px (m : Fin 7) : Point := rp (P2 (idxS.getD m 0))

theorem rp_injective : Function.Injective rp := by
  intro p q h
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  rw [rp_zero, rp_zero] at h0
  rw [rp_one, rp_one] at h1
  exact Prod.ext (Int.cast_injective h0) (Int.cast_injective h1)

theorem px_injective : Function.Injective px := by
  intro m n h
  by_contra hne
  exact idx_distinct m n hne (rp_injective h)

theorem nc_y : py ≠ 0 := by
  have h := nc_checked
  simp only [ncOK, Bool.and_eq_true, decide_eq_true_eq] at h
  intro e
  have k := pos_rp h.1
  rw [rp_origin] at k
  change 0 < orient 0 py (rp (rotI (P2 idxY))) at k
  rw [e] at k
  simp [orient] at k

theorem nc_x (m : Fin 7) : px m ≠ 0 := by
  have h := nc_checked
  simp only [ncOK, Bool.and_eq_true] at h
  have h2 := of_decide_eq_true (every_of_lt h.2 m.isLt)
  intro e
  have k := pos_rp h2
  rw [rp_origin] at k
  change 0 < orient 0 (px m) (rp (rotI (P2 (idxS.getD m 0)))) at k
  rw [e] at k
  simp [orient] at k

theorem inside (m : Fin 7) : px m ∈ H1 Tob py ∧ px m ∈ points := by
  have h := every_of_lt inside_checked m.isLt
  simp only [tri3, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨h1, h2, h3⟩, h4⟩ := h
  refine ⟨?_, mem_of_idx h4⟩
  have k1 := pos_rp h1
  have k2 := pos_rp h2
  have k3 := pos_rp h3
  simp only [← Rob_rp] at k1 k2 k3
  refine tri_three Tob (Tob.pos py nc_y) ?_ ?_ ?_
  · exact flip_nonneg (le_of_lt k1)
  · exact flip_nonneg (le_of_lt k2)
  · exact flip_nonneg (le_of_lt k3)

theorem outside {m n : Fin 7} (hne : m ≠ n) : px n ∉ H1 Tob (px m) := by
  have h := every_of_lt (every_of_lt out_checked m.isLt) n.isLt
  have hmn : ((m : Nat) == (n : Nat)) = false := by
    simp only [beq_eq_false_iff_ne, ne_eq]
    exact fun e => hne (Fin.ext e)
  change (((m : Nat) == (n : Nat)) || out3 (P2 (idxS.getD m 0)) (P2 (idxS.getD n 0))) = true at h
  rw [hmn, Bool.false_or] at h
  simp only [out3, decide_eq_true_eq] at h
  have tp := tpos_plane Tob (Tob.pos (px m) (nc_x m))
  have key : ∀ w : Point, w ∈ H1 Tob (px m) → 0 ≤ orient (px m) (Tob.R (px m)) w := by
    intro w hw
    refine nonneg_of_mem (S := orb Tob (px m)) ?_ hw
    refine orb_cases (T := Tob) (Q := fun s => 0 ≤ orient (px m) (Tob.R (px m)) s) ?_ ?_ tp.le
    · exact le_of_eq (by unfold orient; ring)
    · exact le_of_eq (by unfold orient; ring)
  intro hin
  have r0 := key _ hin
  have r1 := key _ (R_mem_H1 hin)
  have r2 := key _ (R_mem_H1 (R_mem_H1 hin))
  rcases h with h | h | h
  · have k := pos_rp h
    rw [← Rob_rp, orient_swap] at k
    change 0 ≤ orient (rp (P2 (idxS.getD m 0))) (Rob (rp (P2 (idxS.getD m 0)))) (rp (P2 (idxS.getD n 0))) at r0
    linarith
  · have k := pos_rp h
    rw [← Rob_rp, ← Rob_rp, orient_swap] at k
    change 0 ≤ orient (rp (P2 (idxS.getD m 0))) (Rob (rp (P2 (idxS.getD m 0)))) (Rob (rp (P2 (idxS.getD n 0)))) at r1
    linarith
  · have k := pos_rp h
    rw [← Rob_rp, ← Rob_rp, ← Rob_rp, orient_swap] at k
    change 0 ≤ orient (rp (P2 (idxS.getD m 0))) (Rob (rp (P2 (idxS.getD m 0)))) (Rob (Rob (rp (P2 (idxS.getD n 0))))) at r2
    linarith

/-- **Parent width seven is attained.** -/
theorem sharp : ∃ (T : TriRot) (P S : Finset Point) (y : Point), P.card = 24 ∧ GeneralPosition P ∧
    (∀ p ∈ P, T.R p ∈ P) ∧ ¬ HasConvexNGon 7 P ∧ y ∈ P ∧ S ⊆ P ∧ S.card = 7 ∧ (0 : Point) ∉ S ∧
    (∀ u ∈ S, ∀ v ∈ S, u ≠ v → v ∉ H1 T u) ∧ ∀ u ∈ S, u ∈ H1 T y := by
  classical
  refine ⟨Tob, points, Finset.univ.image px, py, size, general_position, rot_mem, no_heptagon,
    mem_of_idx (by decide), ?_, ?_, ?_, ?_, ?_⟩
  · intro u hu
    obtain ⟨m, _, rfl⟩ := Finset.mem_image.mp hu
    exact (inside m).2
  · rw [Finset.card_image_of_injective _ px_injective]; simp
  · intro h
    obtain ⟨m, _, e⟩ := Finset.mem_image.mp h
    exact nc_x m e
  · intro u hu v hv hne
    obtain ⟨m, _, rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨n, _, rfl⟩ := Finset.mem_image.mp hv
    exact outside (fun e => hne (by rw [e]))
  · intro u hu
    obtain ⟨m, _, rfl⟩ := Finset.mem_image.mp hu
    exact (inside m).1

#print axioms sharp

end ErdosSzekeres.CapOrbit.Sharp7
