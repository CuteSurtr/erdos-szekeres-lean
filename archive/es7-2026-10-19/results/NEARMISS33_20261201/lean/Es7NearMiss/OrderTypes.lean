import Es7NearMiss.Geometry
import Es7NearMiss.OrderSound

/-!
# Order types

`SameOrderType S T`: there is a bijection between the two finite point sets that preserves the
orientations of all ordered triples, or reverses all of them.
-/

namespace NearMiss

open ErdosSzekeres

/-- The same order type up to relabelling and reflection. -/
def SameOrderType (S T : Finset Point) : Prop :=
  ∃ f : Point → Point, Set.BijOn f (S : Set Point) (T : Set Point) ∧
    ((∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, 0 < orient a b c ↔ 0 < orient (f a) (f b) (f c)) ∨
      (∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, 0 < orient a b c ↔ orient (f a) (f b) (f c) < 0))

theorem opos_iff_orient (s : ℕ) (x y z : NP) :
    opos x y z = true ↔ 0 < orient (phi s x) (phi s y) (phi s z) := by
  rw [opos_iff, orient_phi]
  exact Int.cast_pos.symm

theorem orient_swap12 (a b c : Point) : orient b a c = -orient a b c := by
  simp only [orient]
  ring

theorem check_bounds {r : Record} {a : Aux} (h : check r a = true) :
    a.L.length + 1 < a.m ∧ 12 * (a.s * a.s) < 2 ^ a.m := by
  unfold check at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨_, _, _, ⟨h1, h2⟩, _⟩ := h
  rw [Nat.blt_eq] at h1 h2
  exact ⟨h2, h1⟩

theorem coordinate_le {r : Record} {a : Aux} (F : CheckFacts r a) :
    ∀ x ∈ a.L, x.1 ≤ 2 * a.s ∧ x.2 ≤ 2 * a.s := by
  intro x hx
  obtain ⟨q, hq, rfl⟩ := List.mem_map.mp (F.perm.mem_iff.mp hx)
  exact shiftPt_le (F.rows q hq)

theorem key_eq_keyM {r : Record} {a : Aux} (h : check r a = true) : key a.m a.L = keyM a.L := by
  obtain ⟨h1, h2⟩ := check_bounds h
  refine key_eq (M := 2 * a.s) h1 ?_ (coordinate_le (check_sound h))
  have e : 3 * (2 * a.s * (2 * a.s)) = 12 * (a.s * a.s) := by ring
  rw [e]
  exact h2

/-- Sets with the same order type have the same key. -/
theorem keyM_eq_of_sameOrderType {r s : Record} {a b : Aux} (F : CheckFacts r a)
    (G : CheckFacts s b) (h : SameOrderType (pointSet r) (pointSet s)) : keyM a.L = keyM b.L := by
  classical
  obtain ⟨f, hf, hs⟩ := h
  have hin : ∀ x ∈ a.L, phi a.s x ∈ pointSet r := fun x hx => (mem_pointSet F _).mpr ⟨x, hx, rfl⟩
  have hex : ∀ x ∈ a.L, ∃ y ∈ b.L, phi b.s y = f (phi a.s x) := fun x hx =>
    (mem_pointSet G _).mp (Finset.mem_coe.mp (hf.mapsTo (Finset.mem_coe.mpr (hin x hx))))
  choose! g hgL hg using hex
  have hnd : (a.L.map g).Nodup := by
    refine F.nodup.map_on fun x hx y hy hxy => ?_
    have h1 : f (phi a.s x) = f (phi a.s y) := by rw [← hg x hx, ← hg y hy, hxy]
    exact phi_inj (hf.injOn (Finset.mem_coe.mpr (hin x hx)) (Finset.mem_coe.mpr (hin y hy)) h1)
  have hperm : (a.L.map g).Perm b.L := by
    rw [List.perm_ext_iff_of_nodup hnd G.nodup]
    intro y
    rw [List.mem_map]
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact hgL x hx
    · intro hy
      obtain ⟨p, hp, hpy⟩ := hf.surjOn
        (Finset.mem_coe.mpr ((mem_pointSet G (phi b.s y)).mpr ⟨y, hy, rfl⟩))
      obtain ⟨x, hx, rfl⟩ := (mem_pointSet F p).mp (Finset.mem_coe.mp hp)
      exact ⟨x, hx, phi_inj ((hg x hx).trans hpy)⟩
  rw [← keyM_perm hperm]
  symm
  rcases hs with hs | hs
  · refine keyM_map fun x hx y hy z hz => ?_
    rw [Bool.eq_iff_iff, opos_iff_orient b.s, opos_iff_orient a.s, hg x hx, hg y hy, hg z hz]
    exact (hs _ (hin x hx) _ (hin y hy) _ (hin z hz)).symm
  · refine keyM_map_rev fun x hx y hy z hz => ?_
    rw [Bool.eq_iff_iff, opos_iff_orient b.s, opos_iff_orient a.s, hg x hx, hg y hy, hg z hz,
      hs _ (hin y hy) _ (hin x hx) _ (hin z hz), orient_swap12, neg_pos]

theorem mem_of_nodup_lt {l : List ℕ} {n : ℕ} (hnd : l.Nodup) (hlen : l.length = n)
    (hlt : ∀ i ∈ l, i < n) {t : ℕ} (ht : t < n) : t ∈ l := by
  classical
  have h1 : l.toFinset = Finset.range n := by
    apply Finset.eq_of_subset_of_card_le
    · intro i hi
      exact Finset.mem_range.mpr (hlt i (List.mem_toFinset.mp hi))
    · rw [Finset.card_range, List.toFinset_card_of_nodup hnd, hlen]
  rw [← List.mem_toFinset, h1]
  exact Finset.mem_range.mpr ht

/-- A successful member check gives the same order type (orientations preserved). -/
theorem sameOrderType_of_member {r s : Record} {a b : Aux} {perm : List ℕ} (F : CheckFacts r a)
    (G : CheckFacts s b) (M : MemberFacts a b perm) :
    SameOrderType (pointSet r) (pointSet s) := by
  classical
  have hex : ∀ x ∈ a.L, ∃ y : NP, ∃ (i : ℕ) (hi : i < a.L.length), a.L[i] = x ∧
      b.L[perm[i]'(M.length ▸ hi)]'(M.lt _ (List.getElem_mem _)) = y := by
    intro x hx
    obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hx
    exact ⟨_, i, hi, rfl, rfl⟩
  choose! g hg using hex
  have hin : ∀ x ∈ a.L, phi a.s x ∈ pointSet r := fun x hx => (mem_pointSet F _).mpr ⟨x, hx, rfl⟩
  have hgL : ∀ x ∈ a.L, g x ∈ b.L := by
    intro x hx
    obtain ⟨i, hi, _, h2⟩ := hg x hx
    rw [← h2]
    exact List.getElem_mem _
  have hsigns : ∀ x ∈ a.L, ∀ y ∈ a.L, ∀ z ∈ a.L, opos x y z = opos (g x) (g y) (g z) := by
    intro x hx y hy z hz
    obtain ⟨i, hi, h1, h2⟩ := hg x hx
    obtain ⟨j, hj, h3, h4⟩ := hg y hy
    obtain ⟨k, hk, h5, h6⟩ := hg z hz
    rw [← h2, ← h4, ← h6, ← h1, ← h3, ← h5]
    exact M.signs i j k hi hj hk
  have hginj : ∀ x ∈ a.L, ∀ y ∈ a.L, g x = g y → x = y := by
    intro x hx y hy hxy
    obtain ⟨i, hi, h1, h2⟩ := hg x hx
    obtain ⟨j, hj, h3, h4⟩ := hg y hy
    rw [← h2, ← h4] at hxy
    have hij := (List.Nodup.getElem_inj_iff G.nodup).mp hxy
    have hij' := (List.Nodup.getElem_inj_iff M.nodup).mp hij
    subst hij'
    rw [← h1, ← h3]
  have hgsurj : ∀ y ∈ b.L, ∃ x ∈ a.L, g x = y := by
    intro y hy
    obtain ⟨t, ht, rfl⟩ := List.getElem_of_mem hy
    have htp : t ∈ perm := mem_of_nodup_lt M.nodup (M.length.trans M.length'.symm) M.lt ht
    obtain ⟨i, hi, hit⟩ := List.getElem_of_mem htp
    have hi' : i < a.L.length := M.length ▸ hi
    refine ⟨a.L[i], List.getElem_mem _, ?_⟩
    obtain ⟨j, hj, h3, h4⟩ := hg a.L[i] (List.getElem_mem _)
    have hij := (List.Nodup.getElem_inj_iff F.nodup).mp h3
    subst hij
    rw [← h4]
    simp only [hit]
  let f : Point → Point := fun p =>
    if h : ∃ x ∈ a.L, phi a.s x = p then phi b.s (g h.choose) else p
  have hf : ∀ x ∈ a.L, f (phi a.s x) = phi b.s (g x) := by
    intro x hx
    have h : ∃ x' ∈ a.L, phi a.s x' = phi a.s x := ⟨x, hx, rfl⟩
    have h1 : f (phi a.s x) = phi b.s (g h.choose) := dif_pos h
    rw [h1, phi_inj h.choose_spec.2]
  refine ⟨f, ⟨?_, ?_, ?_⟩, Or.inl ?_⟩
  · intro p hp
    obtain ⟨x, hx, rfl⟩ := (mem_pointSet F p).mp (Finset.mem_coe.mp hp)
    rw [hf x hx]
    exact Finset.mem_coe.mpr ((mem_pointSet G _).mpr ⟨g x, hgL x hx, rfl⟩)
  · intro p hp q hq hpq
    obtain ⟨x, hx, rfl⟩ := (mem_pointSet F p).mp (Finset.mem_coe.mp hp)
    obtain ⟨y, hy, rfl⟩ := (mem_pointSet F q).mp (Finset.mem_coe.mp hq)
    rw [hf x hx, hf y hy] at hpq
    rw [hginj x hx y hy (phi_inj hpq)]
  · intro q hq
    obtain ⟨y, hy, rfl⟩ := (mem_pointSet G q).mp (Finset.mem_coe.mp hq)
    obtain ⟨x, hx, rfl⟩ := hgsurj y hy
    exact ⟨phi a.s x, Finset.mem_coe.mpr (hin x hx), hf x hx⟩
  · intro p hp q hq t ht
    obtain ⟨x, hx, rfl⟩ := (mem_pointSet F p).mp hp
    obtain ⟨y, hy, rfl⟩ := (mem_pointSet F q).mp hq
    obtain ⟨z, hz, rfl⟩ := (mem_pointSet F t).mp ht
    rw [hf x hx, hf y hy, hf z hz, ← opos_iff_orient a.s, ← opos_iff_orient b.s, hsigns x hx y hy z hz]

theorem member_sound {q : Member} (h : memberOK q.m q.a q.b q.perm = true)
    (hr : check q.r q.a = true) (hs : check q.s q.b = true) :
    SameOrderType (pointSet q.r) (pointSet q.s) :=
  sameOrderType_of_member (check_sound hr) (check_sound hs)
    (memberOK_sound h (coordinate_le (check_sound hr)) (coordinate_le (check_sound hs)))

theorem not_sameOrderType {r s : Record} {a b : Aux} {k l : ℕ} (hr : check r a = true)
    (hs : check s b = true) (hk : Nat.beq (key a.m a.L) k = true)
    (hl : Nat.beq (key b.m b.L) l = true) (hkl : k ≠ l) :
    ¬ SameOrderType (pointSet r) (pointSet s) := by
  intro h
  have h1 := keyM_eq_of_sameOrderType (check_sound hr) (check_sound hs) h
  rw [Nat.beq_eq, key_eq_keyM hr] at hk
  rw [Nat.beq_eq, key_eq_keyM hs] at hl
  exact hkl (hk.symm.trans (h1.trans hl))

/-! ## Equality of records, by evaluation -/

/-- Equality of rows. -/
def eqRows : List (ℤ × ℤ) → List (ℤ × ℤ) → Bool
  | [], [] => true
  | a :: l, b :: k => decide (a.1 = b.1) && (decide (a.2 = b.2) && eqRows l k)
  | _, _ => false

/-- Equality of lists of label lists. -/
def eqPolys : List (List ℕ) → List (List ℕ) → Bool
  | [], [] => true
  | a :: l, b :: k => eqNat a b && eqPolys l k
  | _, _ => false

/-- Equality of records. -/
def eqRec (r s : Record) : Bool :=
  Nat.beq r.label s.label && (eqPolys r.polys s.polys && eqRows r.rows s.rows)

/-- Equality of lists of records. -/
def eqRecs : List Record → List Record → Bool
  | [], [] => true
  | a :: l, b :: k => eqRec a b && eqRecs l k
  | _, _ => false

theorem eqRows_sound : ∀ l k : List (ℤ × ℤ), eqRows l k = true → l = k
  | [], [], _ => rfl
  | [], _ :: _, h => by simp [eqRows] at h
  | _ :: _, [], h => by simp [eqRows] at h
  | a :: l, b :: k, h => by
    unfold eqRows at h
    rw [Bool.and_eq_true, Bool.and_eq_true, decide_eq_true_eq, decide_eq_true_eq] at h
    rw [eqRows_sound l k h.2.2, Prod.ext h.1 h.2.1]

theorem eqPolys_sound : ∀ l k : List (List ℕ), eqPolys l k = true → l = k
  | [], [], _ => rfl
  | [], _ :: _, h => by simp [eqPolys] at h
  | _ :: _, [], h => by simp [eqPolys] at h
  | a :: l, b :: k, h => by
    unfold eqPolys at h
    rw [Bool.and_eq_true] at h
    rw [eqNat_sound a b h.1, eqPolys_sound l k h.2]

theorem eqRec_sound {r s : Record} (h : eqRec r s = true) : r = s := by
  unfold eqRec at h
  rw [Bool.and_eq_true, Bool.and_eq_true, Nat.beq_eq] at h
  obtain ⟨l, rows, polys⟩ := r
  obtain ⟨l', rows', polys'⟩ := s
  simp only at h
  rw [h.1, eqPolys_sound _ _ h.2.1, eqRows_sound _ _ h.2.2]

theorem eqRecs_sound : ∀ l k : List Record, eqRecs l k = true → l = k
  | [], [], _ => rfl
  | [], _ :: _, h => by simp [eqRecs] at h
  | _ :: _, [], h => by simp [eqRecs] at h
  | a :: l, b :: k, h => by
    unfold eqRecs at h
    rw [Bool.and_eq_true] at h
    rw [eqRec_sound h.1, eqRecs_sound l k h.2]

end NearMiss
