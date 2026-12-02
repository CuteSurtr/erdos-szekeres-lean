import GeoAng.SemOf

/-!
# Closed chains, symmetric polygons, hull edges; the model `semOf`
-/

namespace Ang.Geo
open ErdosSzekeres Real HT.Geo
open ErdosSzekeres.Omission EncB

theorem isChain_getD {R : ℕ → ℕ → Prop} : ∀ {l : List ℕ}, l.IsChain R → ∀ i, i + 1 < l.length →
    R (l.getD i 0) (l.getD (i + 1) 0)
  | [], _, i, h => by simp at h
  | [a], _, i, h => by simp at h
  | a :: b :: l, hc, i, h => by
    cases i with
    | zero => exact (List.isChain_cons_cons.1 hc).1
    | succ i =>
      have := isChain_getD (List.isChain_cons_cons.1 hc).2 i (by simpa using h)
      simpa using this

theorem chain3'_getD {R : ℕ → ℕ → ℕ → Prop} : ∀ {l : List ℕ}, l.Chain3' R → ∀ i, i + 2 < l.length →
    R (l.getD i 0) (l.getD (i + 1) 0) (l.getD (i + 2) 0)
  | [], _, i, h => by simp at h
  | [a], _, i, h => by simp at h
  | [a, b], _, i, h => by simp at h
  | a :: b :: d :: l, hc, i, h => by
    rw [List.chain3'_cons] at hc
    cases i with
    | zero => exact hc.1
    | succ i =>
      have := chain3'_getD hc.2 i (by simpa using h)
      simpa using this

namespace Conf
variable {n t m : ℕ} (C : Conf n t m)

theorem cyc_step {N : ℕ} {l : List ℕ} (h2 : 2 ≤ l.length) (hs : ∀ i, i + 1 < l.length → l.getD i 0 < l.getD (i + 1) 0)
    (hn : l.getD (l.length - 1) 0 < l.getD 0 0 + N) (i : ℕ) : cyc N l i < cyc N l (i + 1) := by
  have hl : 0 < l.length := by omega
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
    have e1 : cyc N l (i + 1) = l.getD 0 0 + (i / l.length + 1) * N := by
      rw [e0, cyc_mul hl, cyc_lt hl]
    rw [e1]
    unfold cyc
    rw [hm, Nat.add_mul, Nat.one_mul, Nat.mul_comm N]
    omega

/-- **Closed chains**: an increasing list of labels below `n`, with positive brackets and left turns, also around the
end. -/
theorem polygon_of_closed {l : List ℕ} (h3 : 3 ≤ l.length) (hlt : ∀ x ∈ l, x < n)
    (hs : ∀ i, i + 1 < l.length → l.getD i 0 < l.getD (i + 1) 0)
    (hpos : ∀ i, i + 1 < l.length → 0 < br (C.P (l.getD i 0 : ℕ)) (C.P (l.getD (i + 1) 0 : ℕ)))
    (hturn : ∀ i, i + 2 < l.length → C.T (l.getD i 0) (l.getD (i + 1) 0) (l.getD (i + 2) 0))
    (c1 : 0 < br (C.P (l.getD (l.length - 1) 0 : ℕ)) (C.P (l.getD 0 0 : ℕ)))
    (c2 : C.T (l.getD (l.length - 2) 0) (l.getD (l.length - 1) 0) (l.getD 0 0))
    (c3 : C.T (l.getD (l.length - 1) 0) (l.getD 0 0) (l.getD 1 0))
    {S : Finset Point} (hS : ∀ q : ℕ, C.P q ∈ S) : HasConvexNGon l.length S := by
  have hl : 0 < l.length := by omega
  have hPn : ∀ q : ℕ, C.P ((q + n : ℕ) : ℤ) = C.P q := by
    intro q
    push_cast
    exact C.P_add_n q
  have e0 : cyc n l l.length = l.getD 0 0 + n := by
    have := cyc_add (n := n) hl 0
    rwa [Nat.zero_add, cyc_lt hl] at this
  have e1 : cyc n l (l.length + 1) = l.getD 1 0 + n := by
    have := cyc_add (n := n) hl 1
    rw [Nat.add_comm 1 l.length] at this
    rw [this, cyc_lt (show 1 < l.length by omega)]
  refine C.polygon_of_list h3 hs ?_ ?_ ?_ hS
  · have : l.getD (l.length - 1) 0 < n := hlt _ (Ang.getD_mem (by omega))
    omega
  · intro i hi
    rcases Nat.lt_or_ge (i + 1) l.length with h | h
    · rw [cyc_lt hi, cyc_lt h]
      exact hpos i h
    · obtain rfl : i = l.length - 1 := by omega
      rw [cyc_lt hi, show l.length - 1 + 1 = l.length by omega, e0, hPn]
      exact c1
  · intro i hi
    rcases Nat.lt_or_ge (i + 2) l.length with h | h
    · rw [cyc_lt hi, cyc_lt (by omega), cyc_lt h]
      exact hturn i h
    · rcases Nat.lt_or_ge (i + 1) l.length with h' | h'
      · obtain rfl : i = l.length - 2 := by omega
        rw [cyc_lt hi, cyc_lt h', show l.length - 2 + 2 = l.length by omega, e0, hPn,
          show l.length - 2 + 1 = l.length - 1 by omega]
        exact c2
      · obtain rfl : i = l.length - 1 := by omega
        rw [cyc_lt hi, show l.length - 1 + 1 = l.length by omega, show l.length - 1 + 2 = l.length + 1 by omega, e0, e1,
          hPn, hPn]
        exact c3

theorem orient_add_mul_t (a b d : ℤ) : ∀ j : ℕ,
    orient (C.P (a + j * t)) (C.P (b + j * t)) (C.P (d + j * t)) = orient (C.P a) (C.P b) (C.P d)
  | 0 => by simp
  | j + 1 => by
    have e : ∀ q : ℤ, q + ((j + 1 : ℕ) : ℤ) * t = (q + j * t) + t := by intro q; push_cast; ring
    rw [e, e, e, C.orient_add_t, orient_add_mul_t a b d j]

theorem br_add_mul_t (a b : ℤ) (j : ℕ) : br (C.P (a + j * t)) (C.P (b + j * t)) = br (C.P a) (C.P b) := by
  rw [br_P, br_P, C.θ_mul, C.θ_mul, C.r_mul, C.r_mul]
  congr 2
  ring

/-- **Symmetric polygons**: increasing representatives `L` whose turns are left turns give a convex polygon with
`m |L|` vertices. -/
theorem polygon_of_sym (hm : 2 ≤ m) {L : List ℕ} (h2 : 2 ≤ L.length) (hk : 3 ≤ m * L.length) (hlt : ∀ x ∈ L, x < t)
    (hs : ∀ i, i + 1 < L.length → L.getD i 0 < L.getD (i + 1) 0)
    (hturn : ∀ i, i < L.length → C.T (cyc t L i) (cyc t L (i + 1)) (cyc t L (i + 2)))
    {S : Finset Point} (hS : ∀ q : ℕ, C.P q ∈ S) : HasConvexNGon (m * L.length) S := by
  have hl : 0 < L.length := by omega
  have hlast : L.getD (L.length - 1) 0 < t := hlt _ (Ang.getD_mem (by omega))
  have hstep := cyc_step (N := t) h2 hs (by omega)
  have hmono : StrictMono (cyc t L) := strictMono_nat_of_lt_succ hstep
  have red : ∀ i, i = i % L.length + (i / L.length) * L.length := by
    intro i
    have := Nat.mod_add_div i L.length
    rw [Nat.mul_comm] at this
    exact this.symm
  have hmul : ∀ i j, (cyc t L (i + j * L.length) : ℤ) = (cyc t L i : ℤ) + j * t := by
    intro i j
    rw [cyc_mul hl]
    push_cast
    ring
  have hcyc : C.Cycle (fun i => (cyc t L i : ℤ)) (m * L.length) := by
    refine ⟨hk, ?_, ?_, ?_, ?_⟩
    · intro i j hij
      change (cyc t L i : ℤ) < (cyc t L j : ℤ)
      exact_mod_cast hmono hij
    · intro i
      rw [hmul i m, C.n_cast]
    · intro i
      refine C.br_pos_of _ _ (by exact_mod_cast hstep i) ?_
      -- consecutive labels differ by less than `t`, so the gap is below `2π/m ≤ π`
      have hlt' : cyc t L (i + 1) < cyc t L i + t := by
        rw [← cyc_add hl]
        exact hmono (by omega)
      have h1 : C.θ (cyc t L (i + 1) : ℕ) < C.θ ((cyc t L i : ℕ) + t) := C.mono (by exact_mod_cast hlt')
      rw [C.θt] at h1
      have h2 : 2 * π / m ≤ π := by
        rw [div_le_iff₀ (by exact_mod_cast C.mpos)]
        have : (2 : ℝ) ≤ m := by exact_mod_cast hm
        nlinarith [pi_pos]
      linarith
    · intro i
      have h := hturn (i % L.length) (Nat.mod_lt _ hl)
      have h1 := hmul (i % L.length) (i / L.length)
      have h2 := hmul (i % L.length + 1) (i / L.length)
      have h3 := hmul (i % L.length + 2) (i / L.length)
      rw [← red i] at h1
      rw [show i % L.length + 1 + i / L.length * L.length = i + 1 by have := red i; omega] at h2
      rw [show i % L.length + 2 + i / L.length * L.length = i + 2 by have := red i; omega] at h3
      change 0 < orient (C.P ((cyc t L i : ℕ) : ℤ)) (C.P ((cyc t L (i + 1) : ℕ) : ℤ)) (C.P ((cyc t L (i + 2) : ℕ) : ℤ))
      rw [h1, h2, h3, C.orient_add_mul_t]
      exact h
  refine hcyc.hasConvexNGon C ?_ (fun i => hS _)
  intro i j h1 h2
  refine C.orient_ne_of_lt (hmono (by omega)) (hmono h1) ?_
  have h := hmul i m
  rw [← C.n_cast] at h
  have : cyc t L (i + m * L.length) = cyc t L i + n := by exact_mod_cast h
  rw [← this]
  exact hmono h2

end Conf

section Sem
variable {p : Par} (C : Conf p.n p.t p.m) (F : Fits p C)

/-- `T` on labels, with the window labels reduced. -/
theorem T_at0 {a y z : ℕ} (ha : a < p.n) : C.T a (p.at a y) (p.at a z) ↔ C.T (a + 0) (a + y) (a + z) := by
  rw [← T_at C, at_zero ha]

/-- **The model of a configuration.** -/
noncomputable def semOf (s : ℕ) (hm : 2 ≤ p.m) (hs : 2 ≤ s) (hK : 5 ≤ p.K) (hsK : p.K ≤ p.m * s) (F : Fits p C)
    {S : Finset Point} (hS : ∀ q : ℕ, C.P q ∈ S) (hno : ¬HasConvexNGon p.K S) : Sem p s where
  T := C.T
  cyc := fun h => C.T_cyc h
  swap := fun ha hb hd hab had hbd => C.T_swap ha hb hd hab had hbd
  shift := fun _ _ _ => C.T_shift
  ins := by
    intro a b d ha hb hd hab had hbd h1 h2 h3
    have b1 : ¬0 < br (C.P b) (C.P a) := by rw [← F.pos b a hb ha, h1]; simp
    have b2 : ¬0 < br (C.P d) (C.P b) := by rw [← F.pos d b hd hb, h2]; simp
    have b3 : ¬0 < br (C.P a) (C.P d) := by rw [← F.pos a d ha hd, h3]; simp
    rw [br_swap] at b1 b2 b3
    have hne := C.gp' ha hb hd hab had hbd
    have hge : 0 ≤ orient (C.P a) (C.P b) (C.P d) := by
      rw [orient_eq]
      linarith
    exact lt_of_le_of_ne hge (Ne.symm hne)
  gp := by
    intro a b d e ha hb hd he hab had hae hbd hbe hde pb pd pe
    have id := gp_identity (C.P a) (C.P b) (C.P d) (C.P e)
    have n1 := C.not_T_iff ha hd he had hae hde
    have n2 := C.not_T_iff ha hb he hab hae hbe
    have n3 := C.not_T_iff ha hb hd hab had hbd
    have q1 : C.T a d e ↔ 0 < orient (C.P a) (C.P d) (C.P e) := Iff.rfl
    have q2 : C.T a b e ↔ 0 < orient (C.P a) (C.P b) (C.P e) := Iff.rfl
    have q3 : C.T a b d ↔ 0 < orient (C.P a) (C.P b) (C.P d) := Iff.rfl
    have sgn : ∀ x : ℕ, x < p.n → (p.pos a x || p.pos x a) = true →
        (p.pos a x = true ∧ 0 < br (C.P a) (C.P x)) ∨ (p.pos a x = false ∧ br (C.P a) (C.P x) < 0) := by
      intro x hx h
      cases hax : p.pos a x with
      | true => exact Or.inl ⟨rfl, (F.pos a x ha hx).1 hax⟩
      | false =>
        rw [hax, Bool.false_or] at h
        refine Or.inr ⟨rfl, ?_⟩
        have := (F.pos x a hx ha).1 h
        rw [br_swap] at this
        linarith
    have key : ∀ {X Y : ℝ} {B : Bool} {Q : Prop}, ((B = true ∧ 0 < X) ∨ (B = false ∧ X < 0)) → (Q ↔ 0 < Y) →
        (¬Q ↔ Y < 0) → ((B = true ↔ Q) → 0 < X * Y) ∧ (¬(B = true ↔ Q) → X * Y < 0) := by
      intro X Y B Q hB hQ hQ'
      constructor
      · intro h
        rcases hB with ⟨rfl, hX⟩ | ⟨rfl, hX⟩
        · exact mul_pos hX (hQ.1 (h.1 rfl))
        · refine mul_pos_of_neg_of_neg hX (hQ'.1 ?_)
          intro hq
          exact absurd (h.2 hq) (by simp)
      · intro h
        rcases hB with ⟨rfl, hX⟩ | ⟨rfl, hX⟩
        · refine mul_neg_of_pos_of_neg hX (hQ'.1 ?_)
          intro hq
          exact h ⟨fun _ => hq, fun _ => rfl⟩
        · refine mul_neg_of_neg_of_pos hX (hQ.1 ?_)
          by_contra hq
          exact h ⟨fun h' => absurd h' (by simp), fun h' => absurd h' hq⟩
    obtain ⟨k1, k1'⟩ := key (sgn b hb pb) q1 n1
    obtain ⟨k2, k2'⟩ := key (sgn d hd pd) q2 n2
    obtain ⟨k3, k3'⟩ := key (sgn e he pe) q3 n3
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
    intro f a y z ha hy hz hyz hT
    have hn : p.t ≤ p.n := by have := C.nt; have := Nat.le_mul_of_pos_left p.t C.mpos; omega
    have hy1 := (mem_win.1 hy).1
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
    intro f k a y z w ha hy hz hw hyz hzw hk3 hkK hC hT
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
    intro f k a y z w ha hy hz hw hyz hzw hk3 hkK hC hT
    have hn : p.t ≤ p.n := by have := C.nt; have := Nat.le_mul_of_pos_left p.t C.mpos; omega
    obtain ⟨xs, h1, h2, h3, h4⟩ := hC
    have hw1 := (mem_win.1 hw).1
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
    · have := polygon_of_chains C F (k := 2) (l := p.K) (by omega) hw (by omega) (by omega) (by omega) (hshort true) hlong
        hS
      rwa [show 2 + p.K - 2 = p.K by omega] at this
    · have := polygon_of_chains C F (k := p.K) (l := 2) (by omega) hw (by omega) (by omega) (by omega) hlong
        (hshort false) hS
      rwa [show p.K + 2 - 2 = p.K by omega] at this
  G := ChainG C
  cend := fun f k a y z _ _ _ _ h => ChainG_of_C C h
  comb := by
    intro k l a z hk hl hkl ha hz h1 h2
    have hn : p.t ≤ p.n := by have := C.nt; have := Nat.le_mul_of_pos_left p.t C.mpos; omega
    have := polygon_of_chains C F (by omega) hz (by omega) (by omega) (by omega) h1 h2 hS
    rw [show k + l - 2 = p.K by omega] at this
    exact hno this
  W := ChainW (p := p) C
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
    intro k a b x y z ha hk4 hkK hab hbx hxy hyz hz pab pxy pyz hW hT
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
    intro k a b x y z ha hkK hab hbx hxy hyz hz pab pxy pyz pza hW t1 t2 t3
    obtain ⟨xs, h1, h2, h2', h3, h4⟩ := hW
    have hn : p.t ≤ p.n := by have := C.nt; have := Nat.le_mul_of_pos_left p.t C.mpos; omega
    set l := xs ++ [x, y] with hldef
    have hlen : (l ++ [z]).length = p.K := by simp [h1, hkK]
    have e : l ++ [z] = xs ++ x :: y :: z :: [] := by simp [hldef]
    have hchain : (l ++ [z]).IsChain (fun u v => u < v ∧ p.pos u v = true) := by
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
    refine C.polygon_of_closed (by omega) hlt (fun i hi => (hsorted i hi).1) ?_ (chain3'_getD hc3) ?_ ?_ ?_ hS
    · intro i hi
      have hi1 := hlt _ (Ang.getD_mem (L := l ++ [z]) (i := i) (by omega))
      have hi2 := hlt _ (Ang.getD_mem (L := l ++ [z]) hi)
      exact (F.pos _ _ hi1 hi2).1 (hsorted i hi).2
    · rw [gz, g0]
      exact (F.pos z a hz (by omega)).1 pza
    · rw [gy, gz, g0]; exact t2
    · rw [gz, g0, g1]; exact t3
  sym := by
    intro L hL hT
    obtain ⟨hlen, hb, hpw⟩ := mem_combos hL
    have hlt : ∀ x ∈ L, x < p.t := fun x hx => (hb x hx).2
    apply hno
    have hmL : p.K ≤ p.m * L.length := by rw [hlen]; exact hsK
    refine hasConvexNGon_le hmL (C.polygon_of_sym hm (by omega) (by omega) hlt ?_ ?_ hS)
    · intro i hi
      exact getD_lt hpw (by omega) hi
    · intro i hi
      have hseq : ∀ j, j < 2 * L.length → (L ++ L.map (· + p.t)).getD j 0 = Conf.cyc p.t L j := by
        intro j hj
        rw [seq_getD hlt hj]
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
end Ang.Geo
