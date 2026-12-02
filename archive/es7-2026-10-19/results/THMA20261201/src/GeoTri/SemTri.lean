import GeoAng.Edges
import Tri.Sound2

/-!
# A generic geometric configuration is a model of the threefold encoder's clauses
-/

namespace Tri.Geo
open ErdosSzekeres Real HT.Geo Ang.Geo
open ErdosSzekeres.Omission EncB

/-- A configuration fits the parameters: the known brackets have the stated signs and no bracket is zero. -/
structure Fits (p : Par) (C : Conf p.n p.t p.m) : Prop where
  kn : ∀ (a b : ℕ) (v : Bool), a < p.n → b < p.n → p.kn a b = some v → (0 < br (C.P a) (C.P b) ↔ v = true)
  ne : ∀ a b : ℕ, a < p.n → b < p.n → a ≠ b → br (C.P a) (C.P b) ≠ 0

section Chains
variable {n t m : ℕ} (C : Conf n t m)

/-- Chains in windows as lists of offsets. -/
def ChainC (f : Bool) (k a y z : ℕ) : Prop :=
  ∃ xs : List ℕ, (xs ++ [y, z]).length = k ∧ (xs ++ [y, z]).head? = some 0 ∧ (xs ++ [y, z]).IsChain (· < ·) ∧
    (xs ++ [y, z]).Chain3' (fun u v w => (C.T (a + u) (a + v) (a + w) ↔ f = true))

/-- Chains with given last offset. -/
def ChainG (f : Bool) (k a z : ℕ) : Prop :=
  ∃ l : List ℕ, l.length = k ∧ l.head? = some 0 ∧ l.getLast? = some z ∧ l.IsChain (· < ·) ∧
    l.Chain3' (fun u v w => (C.T (a + u) (a + v) (a + w) ↔ f = true))

theorem ChainG_of_C {f : Bool} {k a y z : ℕ} (h : ChainC C f k a y z) : ChainG C f k a z := by
  obtain ⟨xs, h1, h2, h3, h4⟩ := h
  exact ⟨xs ++ [y, z], h1, h2, by simp, h3, h4⟩

/-- **Polygon of a far and a near chain.** -/
theorem polygon_of_chains {k l a z : ℕ} (hzn : z < n) (hgap : C.θ (a + z : ℕ) - C.θ a < π) (hk : 2 ≤ k) (hl : 2 ≤ l)
    (hkl : 6 ≤ k + l) (h1 : ChainG C true k a z) (h2 : ChainG C false l a z) {S : Finset Point}
    (hS : ∀ q : ℕ, C.P q ∈ S) : HasConvexNGon (k + l - 2) S := by
  obtain ⟨l₁, hl1, hh1, hlast1, hs1, hc1⟩ := h1
  obtain ⟨l₂, hl2, hh2, hlast2, hs2, hc2⟩ := h2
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
    (xs ++ [y, z]).IsChain (fun u v : ℕ => u < v ∧ 0 < br (C.P u) (C.P v)) ∧ (xs ++ [y, z]).Chain3' C.T

end Chains

section Sem
variable {p : Par} (C : Conf p.n p.t p.m) (F : Fits p C)

theorem T_at {a x y z : ℕ} : C.T (p.at a x) (p.at a y) (p.at a z) ↔ C.T (a + x) (a + y) (a + z) := C.T_mod

theorem T_at0 {a y z : ℕ} (ha : a < p.n) : C.T a (p.at a y) (p.at a z) ↔ C.T (a + 0) (a + y) (a + z) := by
  rw [← T_at C, at_zero ha]

theorem P_at (a d : ℕ) : C.P (p.at a d : ℕ) = C.P (a + d : ℕ) := C.P_mod (a + d)

/-- The gap of a window. -/
theorem win_gap {a z : ℕ} (hz : z < p.n) (_ : 1 ≤ z) (h : 0 < br (C.P a) (C.P (p.at a z : ℕ))) :
    C.θ (a + z : ℕ) - C.θ a < π := by
  rw [P_at] at h
  exact C.gap_lt_pi _ _ (by push_cast; omega) h

/-- **The model of a configuration.** -/
noncomputable def semOf (s : ℕ) (hm : 2 ≤ p.m) (hs : 2 ≤ s) (hK : 5 ≤ p.K) (hsK : p.K ≤ p.m * s) (F : Fits p C)
    {S : Finset Point} (hS : ∀ q : ℕ, C.P q ∈ S) (hno : ¬HasConvexNGon p.K S) : Sem p s where
  T := C.T
  O := fun a b => 0 < br (C.P a) (C.P b)
  cyc := fun h => C.T_cyc h
  swap := fun ha hb hd hab had hbd => C.T_swap ha hb hd hab had hbd
  shift := fun _ _ _ => C.T_shift
  oShift := by
    intro a b _ _
    rw [C.P_mod, C.P_mod]
    have := C.br_add_mul_t a b 1
    push_cast at this ⊢
    rw [one_mul] at this
    rw [this]
  oSwap := by
    intro a b ha hb hab
    rw [br_swap]
    have := F.ne a b ha hb hab
    rw [neg_pos, not_lt]
    exact ⟨fun h => h.le, fun h => lt_of_le_of_ne h this⟩
  oKn := fun ha hb hk => F.kn _ _ _ ha hb hk
  mono1 := by
    intro a d ha h2 hd hO
    have hgap := win_gap C hd (by omega) hO
    rw [P_at]
    refine C.br_pos_of _ _ (by push_cast; omega) ?_
    have : C.θ (a + (d - 1) : ℕ) < C.θ (a + d : ℕ) := C.mono (by push_cast; omega)
    linarith
  mono2 := by
    intro a d ha h2 hd hO
    have hgap := win_gap C hd (by omega) hO
    rw [P_at, P_at]
    refine C.br_pos_of _ _ (by push_cast; omega) ?_
    have : C.θ a < C.θ (a + 1 : ℕ) := C.mono (by push_cast; omega)
    linarith
  ins := by
    intro a b d ha hb hd hab had hbd h1 h2 h3
    change 0 < orient _ _ _
    rw [orient_eq]
    linarith
  gp := by
    intro a b d e ha hb hd he hab had hae hbd hbe hde
    have id := gp_identity (C.P a) (C.P b) (C.P d) (C.P e)
    have n1 := C.not_T_iff ha hd he had hae hde
    have n2 := C.not_T_iff ha hb he hab hae hbe
    have n3 := C.not_T_iff ha hb hd hab had hbd
    have q1 : C.T a d e ↔ 0 < orient (C.P a) (C.P d) (C.P e) := Iff.rfl
    have q2 : C.T a b e ↔ 0 < orient (C.P a) (C.P b) (C.P e) := Iff.rfl
    have q3 : C.T a b d ↔ 0 < orient (C.P a) (C.P b) (C.P d) := Iff.rfl
    have key : ∀ {X Y : ℝ} {Q : Prop}, X ≠ 0 → (Q ↔ 0 < Y) → (¬Q ↔ Y < 0) →
        ((0 < X ↔ Q) → 0 < X * Y) ∧ (¬(0 < X ↔ Q) → X * Y < 0) := by
      intro X Y Q hX hQ hQ'
      rcases lt_or_gt_of_ne hX with h | h
      · constructor
        · intro hi
          refine mul_pos_of_neg_of_neg h (hQ'.1 ?_)
          intro hq
          exact absurd (hi.2 hq) (not_lt.2 h.le)
        · intro hi
          refine mul_neg_of_neg_of_pos h (hQ.1 ?_)
          by_contra hq
          exact hi ⟨fun h' => absurd h' (not_lt.2 h.le), fun h' => absurd h' hq⟩
      · constructor
        · intro hi
          exact mul_pos h (hQ.1 (hi.1 h))
        · intro hi
          refine mul_neg_of_pos_of_neg h (hQ'.1 ?_)
          intro hq
          exact hi ⟨fun _ => hq, fun _ => h⟩
    obtain ⟨k1, k1'⟩ := key (F.ne a b ha hb hab) q1 n1
    obtain ⟨k2, k2'⟩ := key (F.ne a d ha hd had) q2 n2
    obtain ⟨k3, k3'⟩ := key (F.ne a e ha he hae) q3 n3
    constructor
    · by_contra hcon
      rw [not_or, not_or, not_not] at hcon
      have := k1' hcon.1
      have := k2 hcon.2.1
      have := k3' hcon.2.2
      linarith
    · by_contra hcon
      rw [not_or, not_or, not_not, not_not] at hcon
      have := k1 hcon.1
      have := k2' hcon.2.1
      have := k3 hcon.2.2
      linarith
  acyc := by
    intro a b d e ha hb hd he hab had hae hbd hbe hde
    have id := acyc_identity (C.P a) (C.P b) (C.P d) (C.P e)
    have n1 := C.not_T_iff ha hb hd hab had hbd
    have n2 := C.not_T_iff ha hb he hab hae hbe
    have n3 := C.not_T_iff ha hd he had hae hde
    have n4 := C.not_T_iff hb hd he hbd hbe hde
    have q : ∀ x y z : ℕ, C.T x y z ↔ 0 < orient (C.P x) (C.P y) (C.P z) := fun _ _ _ => Iff.rfl
    constructor
    · by_contra hcon
      rw [not_or, not_or, not_or, not_not, not_not] at hcon
      obtain ⟨h1, h2, h3, h4⟩ := hcon
      rw [n1] at h1; rw [q] at h2; rw [n3] at h3; rw [q] at h4
      linarith
    · by_contra hcon
      rw [not_or, not_or, not_or, not_not, not_not] at hcon
      obtain ⟨h1, h2, h3, h4⟩ := hcon
      rw [q] at h1; rw [n2] at h2; rw [q] at h3; rw [n4] at h4
      linarith
  C := ChainC C
  c3 := by
    intro f a y z ha hy1 hyz hz hT
    have hn : p.t ≤ p.n := by have := C.nt; have := Nat.le_mul_of_pos_left p.t C.mpos; omega
    refine ⟨[0], rfl, rfl, ?_, ?_⟩
    · change [0, y, z].IsChain (· < ·)
      simp only [List.isChain_cons_cons, List.IsChain.singleton, and_true]
      omega
    · change [0, y, z].Chain3' _
      rw [List.chain3'_cons]
      refine ⟨?_, by simp⟩
      rw [← T_at0 C (by omega)]
      exact hT
  cext := by
    intro f k a y z w ha hy1 hyz hzw hw hk3 hkK hC hT
    obtain ⟨xs, h1, h2, h3, h4⟩ := hC
    refine ⟨xs ++ [y], ?_, ?_, ?_, ?_⟩
    · simp only [List.length_append, List.length_cons, List.length_nil] at h1 ⊢
      omega
    · cases xs with
      | nil => simpa using h2
      | cons x xs => simpa using h2
    · have e : xs ++ [y] ++ [z, w] = (xs ++ [y, z]) ++ [w] := by simp
      rw [e, List.isChain_append]
      refine ⟨h3, List.IsChain.singleton _, ?_⟩
      intro u hu v hv
      simp at hu hv
      subst hu; subst hv
      exact hzw
    · have e : xs ++ [y] ++ [z, w] = xs ++ y :: z :: w :: [] := by simp
      rw [e, List.chain3'_append_cons3]
      refine ⟨h4, ?_, by simp⟩
      rw [← T_at C]
      exact hT
  clast := by
    intro f k a y z w ha hy1 hyz hzw hw hk3 hkK hC hO hT
    obtain ⟨xs, h1, h2, h3, h4⟩ := hC
    have hgap := win_gap C hw (by omega) hO
    have hlong : ChainG C f p.K a w := by
      refine ⟨xs ++ [y] ++ [z, w], ?_, ?_, by simp, ?_, ?_⟩
      · simp only [List.length_append, List.length_cons, List.length_nil] at h1 ⊢
        omega
      · cases xs with
        | nil => simpa using h2
        | cons x xs => simpa using h2
      · have e : xs ++ [y] ++ [z, w] = (xs ++ [y, z]) ++ [w] := by simp
        rw [e, List.isChain_append]
        refine ⟨h3, List.IsChain.singleton _, ?_⟩
        intro u hu v hv
        simp at hu hv
        subst hu; subst hv
        exact hzw
      · have e : xs ++ [y] ++ [z, w] = xs ++ y :: z :: w :: [] := by simp
        rw [e, List.chain3'_append_cons3]
        refine ⟨h4, ?_, by simp⟩
        rw [← T_at C]
        exact hT
    have hshort : ∀ g : Bool, ChainG C g 2 a w := by
      intro g
      refine ⟨[0, w], rfl, rfl, rfl, ?_, by simp⟩
      simp only [List.isChain_cons_cons, List.IsChain.singleton, and_true]
      omega
    apply hno
    cases f
    · have := polygon_of_chains C (k := 2) (l := p.K) hw hgap (by omega) (by omega) (by omega) (hshort true) hlong hS
      rwa [show 2 + p.K - 2 = p.K by omega] at this
    · have := polygon_of_chains C (k := p.K) (l := 2) hw hgap (by omega) (by omega) (by omega) hlong (hshort false) hS
      rwa [show p.K + 2 - 2 = p.K by omega] at this
  G := ChainG C
  cend := fun f k a y z _ _ _ _ h => ChainG_of_C C h
  comb := by
    intro k l a z hk hl hkl ha hz1 hz hO h1 h2
    have hgap := win_gap C hz hz1 hO
    have := polygon_of_chains C hz hgap (by omega) (by omega) (by omega) h1 h2 hS
    rw [show k + l - 2 = p.K by omega] at this
    exact hno this
  W := ChainW C
  w4 := by
    intro a b y z ha hab hby hyz hz pab pby pyz t1 t2
    refine ⟨[a, b], rfl, rfl, rfl, ?_, ?_⟩
    · change [a, b, y, z].IsChain _
      simp only [List.isChain_cons_cons, List.IsChain.singleton, and_true]
      exact ⟨⟨hab, pab⟩, ⟨hby, pby⟩, hyz, pyz⟩
    · change [a, b, y, z].Chain3' _
      simp only [List.chain3'_cons, List.chain3'_pair, and_true]
      exact ⟨t1, t2⟩
  wext := by
    intro k a b x y z ha hk4 hkK hab hbx hxy hyz hz hW pyz hT
    obtain ⟨xs, h1, h2, h2', h3, h4⟩ := hW
    have hlen : (xs ++ [x] ++ [y, z]).length = k + 1 := by
      simp only [List.length_append, List.length_cons, List.length_nil] at h1 ⊢
      omega
    have e : xs ++ [x] ++ [y, z] = (xs ++ [x, y]) ++ [z] := by simp
    refine ⟨xs ++ [x], hlen, ?_, ?_, ?_, ?_⟩
    · rw [e, List.getD_append _ _ _ _ (by omega)]; exact h2
    · rw [e, List.getD_append _ _ _ _ (by omega)]; exact h2'
    · rw [e, List.isChain_append]
      refine ⟨h3, List.IsChain.singleton _, ?_⟩
      intro u hu v hv
      simp at hu hv
      subst hu; subst hv
      exact ⟨hyz, pyz⟩
    · have e' : xs ++ [x] ++ [y, z] = xs ++ x :: y :: z :: [] := by simp
      rw [e', List.chain3'_append_cons3]
      exact ⟨h4, hT, by simp⟩
  wlast := by
    intro k a b x y z ha hkK hab hbx hxy hyz hz hW pyz pza t1 t2 t3
    obtain ⟨xs, h1, h2, h2', h3, h4⟩ := hW
    have hn : p.t ≤ p.n := by have := C.nt; have := Nat.le_mul_of_pos_left p.t C.mpos; omega
    set l := xs ++ [x, y] with hldef
    have hlen : (l ++ [z]).length = p.K := by simp [h1, hkK]
    have e : l ++ [z] = xs ++ x :: y :: z :: [] := by simp [hldef]
    have hchain : (l ++ [z]).IsChain (fun u v : ℕ => u < v ∧ 0 < br (C.P u) (C.P v)) := by
      rw [List.isChain_append]
      refine ⟨h3, List.IsChain.singleton _, ?_⟩
      intro u hu v hv
      simp [hldef] at hu hv
      subst hu; subst hv
      exact ⟨hyz, pyz⟩
    have hc3 : (l ++ [z]).Chain3' C.T := by
      rw [e, List.chain3'_append_cons3]
      exact ⟨h4, t1, by simp⟩
    have g0 : (l ++ [z]).getD 0 0 = a := by rw [List.getD_append _ _ _ _ (by omega)]; exact h2
    have g1 : (l ++ [z]).getD 1 0 = b := by rw [List.getD_append _ _ _ _ (by omega)]; exact h2'
    have gz : (l ++ [z]).getD ((l ++ [z]).length - 1) 0 = z := by
      rw [List.getD_append_right _ _ _ _ (by simp)]
      simp
    have gy : (l ++ [z]).getD ((l ++ [z]).length - 2) 0 = y := by
      have hl2 : l.length = xs.length + 2 := by simp [hldef]
      have e2 : (l ++ [z]).length - 2 = xs.length + 1 := by simp; omega
      rw [e2, List.getD_append _ _ _ _ (by omega), hldef, List.getD_append_right _ _ _ _ (by omega)]
      simp
    have hsorted := isChain_getD hchain
    have hlt : ∀ u ∈ l ++ [z], u < p.n := by
      have hc' : (l ++ [z]).IsChain (· < ·) := hchain.imp fun _ _ h => h.1
      intro u hu
      have := le_last hc' (z := z) (by simp) u hu
      omega
    apply hno
    rw [← hlen]
    refine C.polygon_of_closed (by omega) hlt (fun i hi => (hsorted i hi).1) (fun i hi => (hsorted i hi).2)
      (chain3'_getD hc3) ?_ ?_ ?_ hS
    · rw [gz, g0]; exact pza
    · rw [gy, gz, g0]; exact t2
    · rw [gz, g0, g1]; exact t3
  sym := by
    intro L hL hT
    obtain ⟨hlen, hb, hpw⟩ := Ang.mem_combos hL
    have hlt : ∀ x ∈ L, x < p.t := fun x hx => (hb x hx).2
    apply hno
    have hmL : p.K ≤ p.m * L.length := by rw [hlen]; exact hsK
    refine hasConvexNGon_le hmL (C.polygon_of_sym hm (by omega) (by omega) hlt ?_ ?_ hS)
    · intro i hi
      exact Ang.getD_lt hpw (by omega) hi
    · intro i hi
      have hseq : ∀ j, j < 2 * L.length → (L ++ L.map (· + p.t)).getD j 0 = Conf.cyc p.t L j := by
        intro j hj
        rw [Ang.seq_getD hlt hj]
        split
        · rename_i h
          rw [Conf.cyc_lt h]
        · rename_i h
          have := Conf.cyc_add (n := p.t) (l := L) (by omega) (j - L.length)
          rw [Nat.sub_add_cancel (by omega)] at this
          rw [this, Conf.cyc_lt (by omega)]
      have h := hT ((L ++ L.map (· + p.t)).getD i 0, (L ++ L.map (· + p.t)).getD (i + 1) 0,
        (L ++ L.map (· + p.t)).getD (i + 2) 0) (by
          simp only [Par.symTurns, List.mem_map, List.mem_range]
          exact ⟨i, hi, rfl⟩)
      simp only at h
      rwa [hseq i (by omega), hseq (i + 1) (by omega), hseq (i + 2) (by omega)] at h

end Sem
end Tri.Geo
