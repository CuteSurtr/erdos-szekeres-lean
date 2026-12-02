import GeoAng.Polygons
import Ang.Sound

/-!
# A geometric configuration is a model of the encoder's clauses

`semOf`: an angular configuration without a convex `K`-gon, whose brackets have the signs `p.pos`, gives `Ang.Sem p s`.
-/

namespace Ang.Geo
open ErdosSzekeres Real HT.Geo
open ErdosSzekeres.Omission EncB

theorem hasConvexNGon_le {j k : ℕ} (hjk : j ≤ k) {S : Finset Point} (h : HasConvexNGon k S) : HasConvexNGon j S := by
  obtain ⟨U, hU, hc, hconv⟩ := h
  obtain ⟨V, hV, hVc⟩ := Finset.exists_subset_card_eq (s := U) (n := j) (by omega)
  exact ⟨V, hV.trans hU, hVc, hconv.mono hV⟩

/-- Consecutive triples of a sorted bounded list. -/
theorem chain3'_imp_sorted {R R' : ℕ → ℕ → ℕ → Prop} {z : ℕ}
    (hR : ∀ x y w, x < y → y < w → w ≤ z → R x y w → R' x y w) :
    ∀ {l : List ℕ}, l.IsChain (· < ·) → (∀ x ∈ l, x ≤ z) → l.Chain3' R → l.Chain3' R'
  | [], _, _, _ => by simp
  | [a], _, _, _ => by simp
  | [a, b], _, _, _ => by simp
  | a :: b :: d :: l, hs, hb, h => by
    rw [List.chain3'_cons] at h ⊢
    have hab := (List.isChain_cons_cons.1 hs).1
    have hs' := (List.isChain_cons_cons.1 hs).2
    have hbd := (List.isChain_cons_cons.1 hs').1
    exact ⟨hR a b d hab hbd (hb d (by simp)) h.1,
      chain3'_imp_sorted hR hs' (fun x hx => hb x (List.mem_cons_of_mem _ hx)) h.2⟩

namespace Conf
variable {n t m : ℕ} (C : Conf n t m)

theorem orient_ne_of_lt {a b d : ℕ} (hab : a < b) (hbd : b < d) (hd : d < a + n) :
    orient (C.P a) (C.P b) (C.P d) ≠ 0 := by
  have hz : d - a < n := by omega
  have h := C.orient_win_ne (a := a) (z := d - a) (i := 0) (j := b - a) (l := d - a) hz (by omega) (by omega) le_rfl
  rwa [show a + 0 = a by omega, show a + (b - a) = b by omega, show a + (d - a) = d by omega] at h

/-- The cyclic sequence of a list of labels: `x (i + k) = x i + n`. -/
def cyc (n : ℕ) (l : List ℕ) (i : ℕ) : ℕ := l.getD (i % l.length) 0 + n * (i / l.length)

theorem cyc_lt {l : List ℕ} {i : ℕ} (hi : i < l.length) : cyc n l i = l.getD i 0 := by
  unfold cyc
  rw [Nat.mod_eq_of_lt hi, Nat.div_eq_of_lt hi, Nat.mul_zero, Nat.add_zero]

theorem cyc_add {l : List ℕ} (hl : 0 < l.length) (i : ℕ) : cyc n l (i + l.length) = cyc n l i + n := by
  unfold cyc
  rw [Nat.add_mod_right, Nat.add_div_right _ hl, Nat.mul_succ, Nat.add_assoc]

theorem cyc_mul {l : List ℕ} (hl : 0 < l.length) (i : ℕ) : ∀ j, cyc n l (i + j * l.length) = cyc n l i + j * n
  | 0 => by simp
  | j + 1 => by
    rw [Nat.add_mul, Nat.one_mul, ← Nat.add_assoc, cyc_add hl, cyc_mul hl i j]
    ring

/-- **Closed chains from lists**: an increasing list of labels with positive consecutive brackets and left turns, also
around the end, is a convex polygon. -/
theorem polygon_of_list {l : List ℕ} (h3 : 3 ≤ l.length) (hs : ∀ i, i + 1 < l.length → l.getD i 0 < l.getD (i + 1) 0)
    (hn : l.getD (l.length - 1) 0 < l.getD 0 0 + n)
    (hgap : ∀ i, i < l.length → 0 < br (C.P (cyc n l i : ℕ)) (C.P (cyc n l (i + 1) : ℕ)))
    (hturn : ∀ i, i < l.length → 0 < orient (C.P (cyc n l i : ℕ)) (C.P (cyc n l (i + 1) : ℕ)) (C.P (cyc n l (i + 2) : ℕ)))
    {S : Finset Point} (hS : ∀ q : ℕ, C.P q ∈ S) : HasConvexNGon l.length S := by
  have hl : 0 < l.length := by omega
  have hP : ∀ i j : ℕ, C.P ((cyc n l (i + j * l.length) : ℕ) : ℤ) = C.P (cyc n l i : ℕ) := by
    intro i j
    rw [cyc_mul hl]
    have := C.P_add_mul_n (cyc n l i : ℕ) j
    push_cast at this ⊢
    exact this
  have hstep : ∀ i, cyc n l i < cyc n l (i + 1) := by
    intro i
    rcases Nat.lt_or_ge (i % l.length + 1) l.length with hlt | hge
    · have e1 : (i + 1) % l.length = i % l.length + 1 := by
        rw [Nat.add_mod, Nat.mod_eq_of_lt (show 1 < l.length by omega), Nat.mod_eq_of_lt hlt]
      have e2 : (i + 1) / l.length = i / l.length := by
        have h1 := Nat.div_add_mod i l.length
        have h2 := Nat.div_add_mod (i + 1) l.length
        rw [e1] at h2
        have : l.length * ((i + 1) / l.length) = l.length * (i / l.length) := by omega
        exact Nat.eq_of_mul_eq_mul_left hl this
      unfold cyc
      rw [e1, e2]
      have := hs (i % l.length) hlt
      omega
    · have hm : i % l.length = l.length - 1 := by
        have := Nat.mod_lt i hl
        omega
      have e0 : i + 1 = 0 + (i / l.length + 1) * l.length := by
        have h1 := Nat.div_add_mod i l.length
        rw [hm, Nat.mul_comm] at h1
        rw [Nat.add_mul, Nat.one_mul]
        omega
      have e1 : cyc n l (i + 1) = l.getD 0 0 + (i / l.length + 1) * n := by
        rw [e0, cyc_mul hl, cyc_lt hl]
      rw [e1]
      unfold cyc
      rw [hm, Nat.add_mul, Nat.one_mul, Nat.mul_comm n]
      omega
  have red : ∀ i, i = i % l.length + (i / l.length) * l.length := by
    intro i
    have := Nat.mod_add_div i l.length
    rw [Nat.mul_comm] at this
    exact this.symm
  have hcyc : C.Cycle (fun i => (cyc n l i : ℤ)) l.length := by
    refine ⟨h3, ?_, ?_, ?_, ?_⟩
    · apply strictMono_nat_of_lt_succ
      intro i
      exact_mod_cast hstep i
    · intro i
      have := cyc_add (n := n) hl i
      push_cast [this]
      ring
    · intro i
      have h := hgap (i % l.length) (Nat.mod_lt _ hl)
      have h1 := hP (i % l.length) (i / l.length)
      have h2 := hP (i % l.length + 1) (i / l.length)
      rw [← red i] at h1
      rw [show i % l.length + 1 + i / l.length * l.length = i + 1 by have := red i; omega] at h2
      change 0 < br (C.P ((cyc n l i : ℕ) : ℤ)) (C.P ((cyc n l (i + 1) : ℕ) : ℤ))
      rw [h1, h2]
      exact h
    · intro i
      have h := hturn (i % l.length) (Nat.mod_lt _ hl)
      have h1 := hP (i % l.length) (i / l.length)
      have h2 := hP (i % l.length + 1) (i / l.length)
      have h3 := hP (i % l.length + 2) (i / l.length)
      rw [← red i] at h1
      rw [show i % l.length + 1 + i / l.length * l.length = i + 1 by have := red i; omega] at h2
      rw [show i % l.length + 2 + i / l.length * l.length = i + 2 by have := red i; omega] at h3
      change 0 < orient (C.P ((cyc n l i : ℕ) : ℤ)) (C.P ((cyc n l (i + 1) : ℕ) : ℤ)) (C.P ((cyc n l (i + 2) : ℕ) : ℤ))
      rw [h1, h2, h3]
      exact h
  have hmono : StrictMono (cyc n l) := strictMono_nat_of_lt_succ hstep
  refine hcyc.hasConvexNGon C ?_ (fun i => hS _)
  intro i j h1 h2
  refine C.orient_ne_of_lt (hmono (by omega)) (hmono h1) ?_
  rw [← cyc_add hl]
  exact hmono h2

end Conf

/-- A configuration fits the parameters: the same sizes, and `p.pos` gives the signs of the brackets. -/
structure Fits (p : Par) (C : Conf p.n p.t p.m) : Prop where
  pos : ∀ a b : ℕ, a < p.n → b < p.n → (p.pos a b = true ↔ 0 < br (C.P a) (C.P b))

section Sem
variable {p : Par} (C : Conf p.n p.t p.m) (F : Fits p C)

include F

theorem pos_at {a d : ℕ} (ha : a < p.n) : p.pos a (p.at a d) = true ↔ 0 < br (C.P a) (C.P (a + d : ℕ)) := by
  have hn := C.npos
  rw [F.pos a _ ha (at_lt hn), Par.at, C.P_mod]

/-- The gap of a window. -/
theorem win_gap {a z : ℕ} (ha : a < p.n) (hz : z ∈ p.win a) : C.θ (a + z : ℕ) - C.θ a < π := by
  obtain ⟨h1, h2, h3⟩ := mem_win.1 hz
  rw [pos_at C F ha] at h3
  exact C.gap_lt_pi _ _ (by push_cast; omega) h3

omit F in
theorem T_at {a x y z : ℕ} : C.T (p.at a x) (p.at a y) (p.at a z) ↔ C.T (a + x) (a + y) (a + z) := C.T_mod

/-- Chains in windows as lists of offsets. -/
def ChainC (f : Bool) (k a y z : ℕ) : Prop :=
  ∃ xs : List ℕ, (xs ++ [y, z]).length = k ∧ (xs ++ [y, z]).head? = some 0 ∧ (xs ++ [y, z]).IsChain (· < ·) ∧
    (xs ++ [y, z]).Chain3' (fun u v w => (C.T (a + u) (a + v) (a + w) ↔ f = true))

/-- Chains with given last offset. -/
def ChainG (f : Bool) (k a z : ℕ) : Prop :=
  ∃ l : List ℕ, l.length = k ∧ l.head? = some 0 ∧ l.getLast? = some z ∧ l.IsChain (· < ·) ∧
    l.Chain3' (fun u v w => (C.T (a + u) (a + v) (a + w) ↔ f = true))

omit F in
theorem ChainG_of_C {f : Bool} {k a y z : ℕ} (h : ChainC C f k a y z) : ChainG C f k a z := by
  obtain ⟨xs, h1, h2, h3, h4⟩ := h
  exact ⟨xs ++ [y, z], h1, h2, by simp, h3, h4⟩

omit F in
/-- All entries of a sorted list are at most its last entry. -/
theorem le_last : ∀ {l : List ℕ} {z : ℕ}, l.IsChain (· < ·) → l.getLast? = some z → ∀ x ∈ l, x ≤ z
  | [], _, _, _ => by simp
  | [a], z, _, h => by
    simp at h
    subst h
    simp
  | a :: b :: l, z, hs, h => by
    intro x hx
    have hs' := (List.isChain_cons_cons.1 hs).2
    have hab := (List.isChain_cons_cons.1 hs).1
    rw [List.getLast?_cons_cons] at h
    have ih := le_last hs' h
    rcases List.mem_cons.1 hx with rfl | hx
    · exact hab.le.trans (ih b (by simp))
    · exact ih x hx

/-- **Polygon of a far and a near chain.** -/
theorem polygon_of_chains {k l a z : ℕ} (ha : a < p.n) (hz : z ∈ p.win a) (hk : 2 ≤ k) (hl : 2 ≤ l) (hkl : 6 ≤ k + l)
    (h1 : ChainG C true k a z) (h2 : ChainG C false l a z) {S : Finset Point} (hS : ∀ q : ℕ, C.P q ∈ S) :
    HasConvexNGon (k + l - 2) S := by
  obtain ⟨l₁, hl1, hh1, hlast1, hs1, hc1⟩ := h1
  obtain ⟨l₂, hl2, hh2, hlast2, hs2, hc2⟩ := h2
  have hzn : z < p.n := (mem_win.1 hz).2.1
  have hgap := win_gap C F ha hz
  have b1 := le_last hs1 hlast1
  have b2 := le_last hs2 hlast2
  refine C.window_polygon hzn hgap (l₁ := l₁) (l₂ := l₂) ?_ b1 b2 (by omega) (by omega) (fun i _ => hS _)
  refine ⟨by omega, ⟨hs1, ?_⟩, by omega, ⟨hs2, ?_⟩, by rw [hh1, hh2], by rw [hlast1, hlast2]⟩
  · refine chain3'_imp_sorted ?_ hs1 b1 hc1
    intro x y w hxy hyw hw hT
    rw [iff_true_right rfl] at hT
    rw [cap3_iff, C.winCfg_tri hzn hgap hxy hyw hw, not_lt]
    exact hT.le
  · refine chain3'_imp_sorted ?_ hs2 b2 hc2
    intro x y w hxy hyw hw hT
    rw [iff_false_right (by simp)] at hT
    rw [cup3_iff, C.winCfg_tri hzn hgap hxy hyw hw]
    refine lt_of_le_of_ne (not_lt.1 hT) ?_
    exact C.orient_win_ne hzn hxy hyw hw

/-- Chains around the centre as lists of labels. -/
def ChainW (k a b y z : ℕ) : Prop :=
  ∃ xs : List ℕ, (xs ++ [y, z]).length = k ∧ (xs ++ [y, z]).getD 0 0 = a ∧ (xs ++ [y, z]).getD 1 0 = b ∧
    (xs ++ [y, z]).IsChain (fun u v => u < v ∧ p.pos u v = true) ∧ (xs ++ [y, z]).Chain3' C.T

end Sem
end Ang.Geo
