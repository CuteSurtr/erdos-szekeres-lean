import CapMore
import CapChains
import CapSharpCheck
import Mathlib.Tactic.NormNum

/-!
# Sharpness: eight external orbits occur

Thirty integer points, invariant under the linear map `R(u,v) = (-v, u-v)` of order three (the rotation through
120 degrees in the basis `(1,0), (-1/2, √3/2)`), in general position, without convex heptagon, with exactly eight
orbits external to the pair formed by the first two generators. All checks are kernel computations.
-/

set_option maxRecDepth 100000

namespace ErdosSzekeres.CapOrbit.Sharp

open ErdosSzekeres

/-- The linear map `R(u,v) = (-v, u-v)`. -/
noncomputable def Rob : Point →ₗ[ℝ] Point where
  toFun p := ![-(p 1), p 0 - p 1]
  map_add' := by
    intro p q
    funext i
    fin_cases i
    · change -(p 1 + q 1) = -(p 1) + -(q 1)
      ring
    · change p 0 + q 0 - (p 1 + q 1) = (p 0 - p 1) + (q 0 - q 1)
      ring
  map_smul' := by
    intro c p
    funext i
    fin_cases i
    · change -(c * p 1) = c * -(p 1)
      ring
    · change c * p 0 - c * p 1 = c * (p 0 - p 1)
      ring

theorem Rob_zero (p : Point) : Rob p 0 = -(p 1) := rfl
theorem Rob_one (p : Point) : Rob p 1 = p 0 - p 1 := rfl

/-- The oblique rotation of order three. -/
noncomputable def Tob : TriRot where
  R := Rob
  cube := by
    intro x
    funext i
    fin_cases i
    · change Rob (Rob (Rob x)) 0 = x 0
      simp only [Rob_zero, Rob_one]; ring
    · change Rob (Rob (Rob x)) 1 = x 1
      simp only [Rob_zero, Rob_one]; ring
  sum := by
    intro x
    funext i
    fin_cases i
    · change x 0 + Rob x 0 + Rob (Rob x) 0 = 0
      simp only [Rob_zero, Rob_one]; ring
    · change x 1 + Rob x 1 + Rob (Rob x) 1 = 0
      simp only [Rob_zero, Rob_one]; ring
  ori := by
    intro x y z
    simp only [orient, Rob_zero, Rob_one]; ring
  pos := by
    intro x hx
    have e : orient 0 x (Rob x) = x 0 * x 0 - x 0 * x 1 + x 1 * x 1 := by
      simp only [orient, Pi.zero_apply, Rob_zero, Rob_one]; ring
    rw [e]
    by_contra hn
    rw [not_lt] at hn
    apply hx
    have h0 : x 0 = 0 := by nlinarith [sq_nonneg (x 0 - 2 * x 1), sq_nonneg (x 0), sq_nonneg (x 1), sq_nonneg (2 * x 0 - x 1)]
    have h1 : x 1 = 0 := by nlinarith [sq_nonneg (x 0 - 2 * x 1), sq_nonneg (x 0), sq_nonneg (x 1), sq_nonneg (2 * x 0 - x 1)]
    funext i
    fin_cases i
    · exact h0
    · exact h1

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

noncomputable def rpt (i : Fin 30) : Point := rp (P2 i)

noncomputable def points : Finset Point := Finset.univ.image rpt

theorem increasing : StrictMono fun i : Fin 30 => rpt i 0 := by
  intro i j ij
  have h := of_decide_eq_true (every_of_lt (every_of_lt xs_checked j.isLt) ij)
  change ((P2 i).1 : ℝ) < ((P2 j).1 : ℝ)
  exact_mod_cast h

theorem rpt_injective : Function.Injective rpt := fun _ _ eq => increasing.injective (congrArg (· 0) eq)

theorem orientation {i j k : Fin 30} (ij : i < j) (jk : j < k) :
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
  have asc {a b c : Fin 30} (ab : a < b) (bc : b < c) := (orientation ab bc).1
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

theorem size : points.card = 30 := by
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

def bounds : Chains.Bounds (n := 30) (fun i j k => signAt i j k) 6 where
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

/-! ### The eight external orbits -/

noncomputable def pa : Point := rp (P2 idxA)
noncomputable def pb : Point := rp (P2 idxB)
noncomputable def px (m : Fin 8) : Point := rp (P2 (idxC.getD m 0))

theorem mem_of_idx {i : Nat} (h : i < 30) : rp (P2 i) ∈ points := by
  classical
  exact Finset.mem_image.mpr ⟨⟨i, h⟩, Finset.mem_univ _, rfl⟩

theorem pos_rp {p q r : Int × Int} (h : 0 < ori p q r) : 0 < orient (rp p) (rp q) (rp r) := by
  rw [orient_rp]; exact_mod_cast h

theorem hex : Hx (geo Tob) pa pb := by
  have h := hex_checked
  simp only [hexOK, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
  have k1 := pos_rp h1
  have k2 := pos_rp h2
  have k3 := pos_rp h3
  have k4 := pos_rp h4
  rw [rp_origin] at k1 k2
  rw [← Rob_rp] at k2 k3
  rw [← Rob_rp, ← Rob_rp] at k4
  exact ⟨k1, k2, k3, k4⟩

theorem cap (m : Fin 8) : Ccap (geo Tob) pa pb (px m) ∧ px m ∈ points := by
  obtain ⟨h1, h2, h3, h4⟩ := of_decide_eq_true (every_of_lt cap_checked m.isLt)
  have k1 := pos_rp h1
  have k2 := pos_rp h2
  have k3 := pos_rp h3
  rw [← Rob_rp] at k2
  rw [← Rob_rp, ← Rob_rp] at k3
  exact ⟨⟨k1, k2, k3⟩, mem_of_idx h4⟩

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

theorem config : Config (hullGeo Tob points general_position rot_mem no_heptagon) pa pb :=
  ⟨mem_of_idx (by decide), mem_of_idx (by decide), hex⟩

theorem external (m : Fin 8) : External Tob pa pb (px m) := by
  have hE : Ext (hullGeo Tob points general_position rot_mem no_heptagon) pa pb (px m) :=
    Or.inl ⟨(cap m).2, (cap m).1⟩
  have hout := external_of_ext config hE
  refine ⟨?_, hout.1, hout.2⟩
  have K := config
  have hs := ccap_sector (geo Tob) K.na K.nb K.hab (cap m).1
  have h := (hullGeo Tob points general_position rot_mem no_heptagon).tri2 (u := pa) (v := pb) (x := px m) K.hab.o1
    ((hullGeo Tob points general_position rot_mem no_heptagon).flipO hs.1)
    ((hullGeo Tob points general_position rot_mem no_heptagon).flipO hs.2)
    ((hullGeo Tob points general_position rot_mem no_heptagon).flip (cap m).1.c1)
  exact h

theorem orbits_distinct : Function.Injective fun m : Fin 8 => orbF Tob (px m) := by
  classical
  intro m n h
  by_contra hne
  have hm : Ext (hullGeo Tob points general_position rot_mem no_heptagon) pa pb (px m) :=
    Or.inl ⟨(cap m).2, (cap m).1⟩
  have hn : Ext (hullGeo Tob points general_position rot_mem no_heptagon) pa pb (px n) :=
    Or.inl ⟨(cap n).2, (cap n).1⟩
  have d := config.dis hm hn (fun e => hne (px_injective e))
  have hmem : px n ∈ orbF Tob (px m) := by
    change orbF Tob (px m) = orbF Tob (px n) at h
    rw [h]; simp [orbF]
  simp only [orbF, Finset.mem_insert, Finset.mem_singleton] at hmem
  rcases hmem with e | e | e
  · exact d.1 e.symm
  · exact d.2.1 e.symm
  · exact d.2.2 e.symm

/-- **The bound is attained.** -/
theorem eight_external_orbits : externalCount Tob points pa pb = 8 := by
  classical
  have K := config
  have inc := K.incomp
  apply le_antisymm
  · exact external_orbits_le_eight Tob points general_position rot_mem no_heptagon K.ha K.hb inc.1 inc.2
  · have hc : (Finset.univ.image fun m : Fin 8 => orbF Tob (px m)).card = 8 := by
      rw [Finset.card_image_of_injective _ orbits_distinct]; simp
    rw [← hc]
    apply Finset.card_le_card
    intro o ho
    obtain ⟨m, _, rfl⟩ := Finset.mem_image.mp ho
    exact Finset.mem_image.mpr ⟨px m, Finset.mem_filter.mpr ⟨(cap m).2, external m⟩, rfl⟩

/-- **Sharpness.** Thirty points in general position, invariant under a linear map of order three with the properties
of the rotation, without convex heptagon, and an incomparable pair of orbits with exactly eight external orbits. -/
theorem sharp : ∃ (T : TriRot) (P : Finset Point) (a b : Point), P.card = 30 ∧ GeneralPosition P ∧
    (∀ p ∈ P, T.R p ∈ P) ∧ ¬ HasConvexNGon 7 P ∧ a ∈ P ∧ b ∈ P ∧ b ∉ H1 T a ∧ a ∉ H1 T b ∧
    externalCount T P a b = 8 :=
  ⟨Tob, points, pa, pb, size, general_position, rot_mem, no_heptagon, config.ha, config.hb, config.incomp.1,
    config.incomp.2, eight_external_orbits⟩

#print axioms no_heptagon
#print axioms sharp

end ErdosSzekeres.CapOrbit.Sharp
