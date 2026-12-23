import Typed.Static

/-!
# Soundness of the walk

`run_spec`: every leaf that `Tr.run` returns has the weight that the digits of `G` claim. `bound_of_walk`: a certificate with a
verified tree for each of the 714 outgoing sides bounds the number of points.
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3

noncomputable section

namespace TwoCase.Typed

/-! ### Bits -/

theorem bit_of_land_eq_zero {M X n : ℕ} (h : Nat.land M X = 0) (hM : M.testBit n = true) : X.testBit n = false := by
  have e : (M &&& X).testBit n = false := by rw [show M &&& X = 0 from h, Nat.zero_testBit]
  rw [Nat.testBit_and, hM, Bool.true_and] at e; exact e

theorem bit_of_land_pow {F i : ℕ} (h : Nat.land F (Nat.pow 2 i) ≠ 0) : F.testBit i = true := by
  by_contra hF
  refine h (Nat.eq_of_testBit_eq fun j => ?_)
  change Nat.testBit (F &&& 2 ^ i) j = _
  rw [Nat.testBit_and, Nat.testBit_two_pow, Nat.zero_testBit]
  by_cases e : i = j
  · subst e; simpa using hF
  · simp [e]

theorem bit_of_beq_land {A X n : ℕ} (h : Nat.beq (Nat.land A X) X = true) (hX : X.testBit n = true) : A.testBit n = true := by
  have e : A &&& X = X := Nat.eq_of_beq_eq_true h
  rw [← e, Nat.testBit_and, Bool.and_eq_true] at hX; exact hX.1

/-! ### Static tables -/

def wordB : List ℕ → Bool
  | [a, b, c, d, e] => Nat.ble a 6 && (Nat.ble b a && (Nat.ble c b && (Nat.ble d c && Nat.ble e d)))
  | _ => false

theorem wordB_spec {w : List ℕ} (h : wordB w = true) : IsWord 5 6 w := by
  match w, h with
  | [a, b, c, d, e], h =>
    simp only [wordB, Bool.and_eq_true, Nat.ble_eq] at h
    have H : ∀ i, hgt [a, b, c, d, e] i = if i = 0 then a else if i = 1 then b else if i = 2 then c else if i = 3 then d else
        if i = 4 then e else 0 := by
      intro i
      obtain rfl | rfl | rfl | rfl | rfl | hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ 5 ≤ i := by omega
      any_goals rfl
      rw [hgt, List.getD_eq_default _ _ (by simpa using hi)]; split_ifs <;> omega
    refine ⟨rfl, fun i j ij => ?_, fun i => ?_⟩
    · rw [H, H]; split_ifs <;> omega
    · rw [H]; split_ifs <;> omega

def okB (e : Cls) : Bool :=
  Nat.ble 1 e.p && (Nat.ble 1 e.ps && (Nat.ble (Nat.add e.p e.ps) 6 && (Nat.ble 1 e.q && (Nat.ble 1 e.qs &&
    (Nat.ble (Nat.add e.q e.qs) 7 && ((!e.k || (Nat.beq e.p 5 && Nat.beq e.q 1)) && (!e.ks || (Nat.beq e.ps 5 && Nat.beq e.qs 1))))))))

def clAll : List Cls :=
  (List.range 6).flatMap fun p => (List.range 7).flatMap fun q => (List.range 6).flatMap fun ps => (List.range 7).flatMap fun qs =>
    [false, true].flatMap fun k => [false, true].map fun ks => ⟨p, q, ps, qs, k, ks⟩

theorem cl_eq : clAll.filter okB = cl := by decide +kernel
theorem cl_len : cl.length = 327 := by decide +kernel

theorem mem_cl {e : Cls} (h : e.Ok) : ∃ m : ℕ, cl[m]? = some e := by
  refine (List.mem_iff_getElem? (l := cl)).mp ?_
  rw [← cl_eq, List.mem_filter]
  obtain ⟨p, q, ps, qs, k, ks⟩ := e
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩ := h
  dsimp only at *
  constructor
  · simp only [clAll, List.mem_flatMap, List.mem_range, List.mem_map]
    exact ⟨p, by omega, q, by omega, ps, by omega, qs, by omega, k, by cases k <;> simp, ks, by cases ks <;> simp, rfl⟩
  · simp only [okB, Bool.and_eq_true, Nat.ble_eq, Bool.or_eq_true, Bool.not_eq_true', Nat.beq_eq]
    refine ⟨h1, h2, h3, h4, h5, h6, ?_, ?_⟩
    · cases k
      · exact .inl rfl
      · exact .inr (h7 rfl)
    · cases ks
      · exact .inl rfl
      · exact .inr (h8 rfl)

def HO : List (HC × Cls) := cl.map (fun e => (.f, e)) ++ cl.map fun e => (.s, e)
def HI : List (HC × Cls) := cl.map (fun e => (.s, e.mir)) ++ cl.map fun e => (.f, e.mir)
def HB : List (HC × Cls) := cl.map (fun e => (.b, e)) ++ cl.map fun e => (.g, e)

theorem lt_of_cl {m : ℕ} {e : Cls} (h : cl[m]? = some e) : m < 327 := cl_len ▸ (List.getElem?_eq_some_iff.mp h).1

theorem half_lo {f g : Cls → HC × Cls} {m : ℕ} {e : Cls} (h : cl[m]? = some e) : (cl.map f ++ cl.map g)[m]? = some (f e) := by
  rw [List.getElem?_append_left (by rw [List.length_map, cl_len]; exact lt_of_cl h), List.getElem?_map, h]; rfl

theorem half_hi {f g : Cls → HC × Cls} {m : ℕ} {e : Cls} (h : cl[m]? = some e) :
    (cl.map f ++ cl.map g)[327 + m]? = some (g e) := by
  rw [List.getElem?_append_right (by rw [List.length_map, cl_len]; omega), List.length_map, cl_len, Nat.add_sub_cancel_left,
    List.getElem?_map, h]; rfl

theorem AO_ok : tableOK atom HO AO = true := by decide +kernel
theorem KO_ok : kindsOK HO KO = true := by decide +kernel
theorem AI_ok : tableOK atom HI AI = true := by decide +kernel
theorem KI_ok : kindsOK HI KI = true := by decide +kernel
theorem AB_ok : tableOK atom HB AB = true := by decide +kernel
theorem SL_ok : sidesOK SL CT CU = true := by decide +kernel
theorem SL_len : SL.length = 714 := by decide +kernel

/-- Conditions of a kind on the outgoing word alone. -/
def okO (k : Kind) (o : List ℕ) : Bool :=
  match k with
  | .o => true
  | .K => Nat.beq (hgt o 0) 5 && Nat.beq (hgt o 4) 0
  | .V => Nat.beq (hgt o 0) 5 && !Nat.beq (hgt o 4) 0
  | .L => Nat.beq (hgt o 0) 6 && !Nat.beq (hgt o 1) 6

theorem SL_eq : ((words 5 6).flatMap fun w => ([.o, .K, .V, .L].filter fun k => okO k w).map fun k => (w, k)) = SL := by
  decide +kernel

theorem mem_SL {o i : List ℕ} {k : Kind} (ho : IsWord 5 6 o) (h : kindOK k i o = true) : ∃ r < 714, SL[r]? = some (o, k) := by
  have : (o, k) ∈ SL := by
    rw [← SL_eq]
    simp only [List.mem_flatMap, List.mem_map, List.mem_filter]
    refine ⟨o, mem_words ho, k, ⟨by cases k <;> simp, ?_⟩, rfl⟩
    cases k <;> simp only [kindOK, okO, Bool.and_eq_true] at h ⊢
    exacts [h.1, h.1, h.1]
  obtain ⟨r, hr⟩ := List.mem_iff_getElem?.mp this
  exact ⟨r, SL_len ▸ (List.getElem?_eq_some_iff.mp hr).1, hr⟩

theorem idx_ok : (words 5 6).map idx = List.range 462 := by decide +kernel

theorem word_idx {w : List ℕ} (h : IsWord 5 6 w) : (words 5 6)[idx w]? = some w := by
  obtain ⟨n, hn⟩ := List.mem_iff_getElem?.mp (mem_words h)
  have e := congrArg (·[n]?) idx_ok
  simp only [List.getElem?_map, hn, Option.map_some] at e
  have hl : n < (List.range 462).length := by
    by_contra hl
    rw [List.getElem?_eq_none (by omega)] at e; simp at e
  rw [List.getElem?_eq_getElem hl, List.getElem_range, Option.some.injEq] at e
  rw [e]; exact hn

def chkW (i : ℕ) (d : WordD) : Bool :=
  Nat.beq (idx d.w) i && (wordB d.w && Nat.beq (Nat.land d.B (and5 AB d.w)) (and5 AB d.w))

theorem WT_ok : ((List.range 462).all fun i => chkW i (WT.get i)) = true := by decide +kernel

/-! ### Sets of types and rows -/

/-- Half class number `n` belongs to the type. -/
def TS (t : PType) (n : ℕ) : Prop := ∃ x y, HO[n]? = some x ∧ HI[n]? = some y ∧ Half x t.o t.k ∧ Half y t.i t.ks

theorem ts_V {m : ℕ} {e : Cls} {t : PType} (h : cl[m]? = some e) (H : condV e t) : TS t m :=
  ⟨_, _, half_lo h, half_lo h, H.2.1, H.2.2⟩

theorem ts_Y {m : ℕ} {e : Cls} {t : PType} (h : cl[m]? = some e) (H : condY e t) : TS t (327 + m) :=
  ⟨_, _, half_hi h, half_hi h, H.2.1, H.2.2⟩

theorem ts_p {n : ℕ} {x y : HC × Cls} (hx : HO[n]? = some x) (hy : HI[n]? = some y) : 1 ≤ x.2.p ∧ 1 ≤ y.2.p := by
  have ok {e : Cls} (h : e ∈ cl) : 1 ≤ e.p ∧ 1 ≤ e.ps := by
    rw [← cl_eq, List.mem_filter] at h
    have := h.2
    simp only [okB, Bool.and_eq_true, Nat.ble_eq] at this
    exact ⟨this.1, this.2.1⟩
  have a := List.mem_of_getElem? hx
  have b := List.mem_of_getElem? hy
  simp only [HO, HI, List.mem_append, List.mem_map] at a b
  constructor
  · rcases a with ⟨e, he, rfl⟩ | ⟨e, he, rfl⟩ <;> exact (ok he).1
  · rcases b with ⟨e, he, rfl⟩ | ⟨e, he, rfl⟩ <;> exact (ok he).2

/-- A family with the set of its words and its capacity. -/
structure FamD where
  fam : Tree.Fam
  F : ℕ
  cap : ℕ

def mkRows (RT : BT RowD) (FT : BT FamD) (R : ℕ) : Rows where
  R := R
  KV p e := ∃ m, cl[m]? = some e ∧ (RT.get p).K.testBit m = true
  KY p e := ∃ m, cl[m]? = some e ∧ (RT.get p).K.testBit (327 + m) = true
  F p w := (RT.get p).F.testBit (idx w)
  cap p := (FT.get (RT.get p).f).cap
  y p := (RT.get p).y

/-- `L` contains the half classes whose class is not killed on the other side (`n = 654`). -/
def chkLn (n : ℕ) (d : RowD) : Bool :=
  Nat.blt d.L (Nat.pow 2 n) && Nat.beq (Nat.land (Nat.lor d.K (Nat.lor (Nat.shiftRight d.L 327) (Nat.shiftLeft d.L 327)))
    (Nat.sub (Nat.pow 2 n) 1)) (Nat.sub (Nat.pow 2 n) 1)

def chkL (d : RowD) : Bool := chkLn 654 d

theorem chkLn_spec {N : ℕ} {d : RowD} (h : chkLn N d = true) {n : ℕ} (hn : n < N) :
    d.K.testBit n = true ∨ d.L.testBit (327 + n) = true ∨ (327 ≤ n ∧ d.L.testBit (n - 327) = true) := by
  simp only [chkLn, Bool.and_eq_true] at h
  have b := bit_of_beq_land (n := n) h.2 (by
    change Nat.testBit (2 ^ N - 1) n = true
    rw [Nat.testBit_two_pow_sub_one]; simpa using hn)
  change Nat.testBit (d.K ||| (d.L >>> 327 ||| d.L <<< 327)) n = true at b
  rw [Nat.testBit_or, Nat.testBit_or, Nat.testBit_shiftRight, Nat.testBit_shiftLeft] at b
  simpa using b

theorem chkLn_lt {N : ℕ} {d : RowD} (h : chkLn N d = true) {n : ℕ} (hn : N ≤ n) : d.L.testBit n = false := by
  simp only [chkLn, Bool.and_eq_true] at h
  exact Nat.testBit_lt_two_pow (lt_of_lt_of_le (Nat.blt_eq.mp h.1) (Nat.pow_le_pow_right (by omega) hn))

theorem chkL_spec {d : RowD} (h : chkL d = true) {n : ℕ} (hn : n < 654) :
    d.K.testBit n = true ∨ d.L.testBit (327 + n) = true ∨ (327 ≤ n ∧ d.L.testBit (n - 327) = true) := chkLn_spec h hn

theorem chkL_hi {d : RowD} (h : chkL d = true) {m : ℕ} (hm : m < 327) (hK : d.K.testBit m ≠ true) : d.L.testBit (327 + m) = true := by
  rcases chkL_spec h (n := m) (by omega) with h | h | h
  exacts [absurd h hK, h, absurd h.1 (by omega)]

theorem chkL_lo {d : RowD} (hd : chkL d = true) {m : ℕ} (hm : m < 327) (hK : d.K.testBit (327 + m) ≠ true) : d.L.testBit m = true := by
  rcases chkL_spec hd (n := 327 + m) (by omega) with h | h | h
  · exact absurd h hK
  · rw [chkLn_lt (N := 654) hd (by omega)] at h; simp at h
  · simpa using h.2

/-- One step `hit`. -/
theorem hit_spec {RT : BT RowD} {FT : BT FamD} {R p i M : ℕ} (hp : chkL (RT.get p) = true) (hi : i < 462)
    (h1 : Nat.land M (Nat.lor (RT.get p).K (Nat.land (RT.get p).L (WT.get i).B)) = 0)
    (h2 : Nat.land (RT.get p).F (Nat.pow 2 i) ≠ 0) {t : PType} (ht : ∀ n, TS t n → M.testBit n = true) :
    (mkRows RT FT R).Hits p t := by
  have W := WT_ok
  simp only [List.all_eq_true, List.mem_range] at W
  have W := W i hi
  simp only [chkW, Bool.and_eq_true, Nat.beq_eq] at W
  obtain ⟨W1, W2, W3⟩ := W
  have hw := wordB_spec W2
  have no {n : ℕ} (h : TS t n) : (RT.get p).K.testBit n = false ∧ ((RT.get p).L.testBit n = true → (WT.get i).B.testBit n = false) := by
    have := bit_of_land_eq_zero h1 (ht n h)
    change ((RT.get p).K ||| ((RT.get p).L &&& (WT.get i).B)).testBit n = false at this
    rw [Nat.testBit_or, Nat.testBit_and, Bool.or_eq_false_iff] at this
    exact ⟨this.1, fun h => by rw [h, Bool.true_and] at this; exact this.2⟩
  have bad {n : ℕ} {x : HC × Cls} (hx : HB[n]? = some x) (hp : 1 ≤ x.2.p) (H : Half x (WT.get i).w .o) (hb : x.1 = .b ∨ x.1 = .g) :
      (WT.get i).B.testBit n = true := by
    refine bit_of_beq_land (Nat.beq_eq.mpr W3) (and5_spec AB_ok hw hx (half_atom hp H).1)
  refine ⟨?_, (WT.get i).w, ⟨hw, fun e hK H => ?_, fun e hK H => ?_⟩, ?_⟩
  · rintro (⟨e, ⟨m, hm, hK⟩, H⟩ | ⟨e, ⟨m, hm, hK⟩, H⟩)
    · rw [(no (ts_V hm H)).1] at hK; simp at hK
    · rw [(no (ts_Y hm H)).1] at hK; simp at hK
  · obtain ⟨m, hm⟩ := mem_cl H.1
    have hK : (RT.get p).K.testBit (327 + m) ≠ true := fun h => hK ⟨m, hm, h⟩
    by_contra hc
    have := bad (half_lo (f := fun e => (.b, e)) (g := fun e => (.g, e)) hm) H.1.p1 (not_lt.mp hc) (.inl rfl)
    rw [(no (ts_V hm H)).2 (chkL_lo hp (lt_of_cl hm) hK)] at this; simp at this
  · obtain ⟨m, hm⟩ := mem_cl H.1
    have hK : (RT.get p).K.testBit m ≠ true := fun h => hK ⟨m, hm, h⟩
    by_contra hc
    have := bad (half_hi (f := fun e => (.b, e)) (g := fun e => (.g, e)) hm) H.1.p1 (not_le.mp hc) (.inr rfl)
    rw [(no (ts_Y hm H)).2 (chkL_hi hp (lt_of_cl hm) hK)] at this; simp at this
  · change (RT.get p).F.testBit (idx (WT.get i).w) = true
    rw [W1]; exact bit_of_land_pow h2

/-! ### The invariant -/

section Walk

variable {RT : BT RowD} {FT : BT FamD} {ST : BT SideD} {R : ℕ}

/-- The type with outgoing side `r` and incoming side `j`. -/
def tyOf (ST : BT SideD) (r j : ℕ) : PType := ⟨(ST.get j).w, (ST.get r).w, (ST.get r).k, (ST.get j).k⟩

/-- What a side must satisfy. `sl`: slack of a word; `x`: weight of the rows on types. -/
def chkS (x : Kind → List ℕ → ℕ) (sl : List ℕ → ℕ) (d : SideD) : Bool :=
  wordB d.w && (Nat.beq (Nat.land d.O (Nat.land (and5 AO d.w) (kmask KO d.k))) (Nat.land (and5 AO d.w) (kmask KO d.k)) &&
    (Nat.beq (Nat.land d.I (Nat.land (and5 AI d.w) (kmask KI d.k))) (Nat.land (and5 AI d.w) (kmask KI d.k)) &&
      (Nat.ble d.E (x d.k d.w) && Nat.ble d.s (sl d.w))))

theorem ts_sides {x : Kind → List ℕ → ℕ} {sl : List ℕ → ℕ} {r j n : ℕ} (hr : chkS x sl (ST.get r) = true)
    (hj : chkS x sl (ST.get j) = true) (h : TS (tyOf ST r j) n) :
    (ST.get r).O.testBit n = true ∧ (ST.get j).I.testBit n = true := by
  simp only [chkS, Bool.and_eq_true] at hr hj
  obtain ⟨u, v, hu, hv, H1, H2⟩ := h
  have hp := ts_p hu hv
  exact ⟨bit_of_beq_land hr.2.1 (half_mask AO_ok KO_ok (wordB_spec hr.1) hu hp.1 H1),
    bit_of_beq_land hj.2.2.1 (half_mask AI_ok KI_ok (wordB_spec hj.1) hv hp.2 H2)⟩

/-- The leaf `j` of the tree `r` is verified. -/
def Reach (X : Rows) (ST : BT SideD) (need r j : ℕ) : Prop :=
  ∃ g, X.Cover (tyOf ST r j) g ∧ d40 (ST.get r).G j ≤ g + (ST.get r).E ∧
    need ≤ g + (ST.get r).E + d40 (ST.get j).G r + (ST.get r).s

/-- Every type whose half classes lie in `M` is hit by different rows out of `A` of weight at least `a - E`. -/
def Inv (X : Rows) (E M A a : ℕ) : Prop := ∀ t : PType, (∀ n, TS t n → M.testBit n = true) →
  ∃ S : Finset ℕ, (∀ p ∈ S, p < X.R ∧ A.testBit p = true ∧ X.Hits p t) ∧ a ≤ E + ∑ p ∈ S, X.y p

theorem rec0 {b : Bool} {x j : ℕ} (h : (Bool.rec (motive := fun _ => ℕ) 0 x b).testBit j = true) :
    b = true ∧ x.testBit j = true := by
  cases b
  · simp at h
  · exact ⟨rfl, h⟩

theorem rec1 {b : Bool} {x j : ℕ} (h : (Bool.rec (motive := fun _ => ℕ) x 0 b).testBit j = true) :
    b = false ∧ x.testBit j = true := by
  cases b
  · exact ⟨rfl, h⟩
  · simp at h

theorem run_spec {x : Kind → List ℕ → ℕ} {sl : List ℕ → ℕ} (hR : ∀ p < R, chkL (RT.get p) = true)
    (hS : ∀ j < 714, chkS x sl (ST.get j) = true) {need r : ℕ} (hr : r < 714) (t : Tr (At RT R) (At WT 462) (At ST 714)) :
    ∀ M A a, Inv (mkRows RT FT R) (ST.get r).E M A a → ∀ j,
      (t.run (ST.get r).O (ST.get r).s (ST.get r).G r need M A a).testBit j = true → Reach (mkRows RT FT R) ST need r j := by
  induction t with
  | leaf i =>
    intro M A a I j h
    obtain ⟨h1, h⟩ := rec0 h
    obtain ⟨h2, h⟩ := rec0 h
    obtain ⟨h3, h⟩ := rec0 h
    change (2 ^ i.i).testBit j = true at h
    rw [Nat.testBit_two_pow, decide_eq_true_eq] at h
    subst h
    rw [Nat.beq_eq] at h1
    rw [Nat.ble_eq] at h2 h3
    rw [← i.ok] at h1 h3
    have sub (n) (hn : TS (tyOf ST r i.i) n) : M.testBit n = true := by
      obtain ⟨a1, a2⟩ := ts_sides (hS r hr) (hS i.i i.lt) hn
      have := bit_of_land_eq_zero h1 a2
      change ((ST.get r).O ^^^ M).testBit n = false at this
      rw [Nat.testBit_xor, a1] at this
      simpa using this
    obtain ⟨S, hSS, ha⟩ := I _ sub
    refine ⟨∑ p ∈ S, (mkRows RT FT R).y p, ⟨S, fun p hp => ⟨(hSS p hp).1, (hSS p hp).2.2⟩, le_rfl⟩, by omega, ?_⟩
    have h3 : need ≤ a + d40 (ST.get i.i).G r + (ST.get r).s := h3
    omega
  | fork a b iha ihb =>
    intro M A g I j h
    have h : (Tr.run (ST.get r).O (ST.get r).s (ST.get r).G r need a M A g |||
        Tr.run (ST.get r).O (ST.get r).s (ST.get r).G r need b M A g).testBit j = true := h
    rw [Nat.testBit_or, Bool.or_eq_true] at h
    exact h.elim (iha M A g I j) (ihb M A g I j)
  | hit p w t ih =>
    intro M A g I j h
    obtain ⟨h1, h⟩ := rec0 h
    obtain ⟨h2, h⟩ := rec1 h
    obtain ⟨h3, h⟩ := rec0 h
    refine ih M (Nat.lor A (Nat.pow 2 p.i)) (Nat.add g p.d.y) (fun t ht => ?_) j h
    rw [Nat.beq_eq] at h1 h3
    have h2 : Nat.land p.d.F (Nat.pow 2 w.i) ≠ 0 := fun e => by rw [Nat.beq_eq.mpr e] at h2; simp at h2
    rw [← p.ok, ← w.ok] at h1
    rw [← p.ok] at h2
    obtain ⟨S, hS, ha⟩ := I t ht
    have hA : A.testBit p.i = false := by
      have : (A &&& 2 ^ p.i).testBit p.i = false := by rw [show A &&& 2 ^ p.i = 0 from h3, Nat.zero_testBit]
      simpa [Nat.testBit_and, Nat.testBit_two_pow_self] using this
    have hn : p.i ∉ S := fun h => by have := (hS _ h).2.1; rw [hA] at this; simp at this
    refine ⟨insert p.i S, fun q hq => ?_, ?_⟩
    · have or : (Nat.lor A (Nat.pow 2 p.i)).testBit q = (A.testBit q || decide (p.i = q)) := by
        change (A ||| 2 ^ p.i).testBit q = _
        rw [Nat.testBit_or, Nat.testBit_two_pow]
      rw [or]
      rcases Finset.mem_insert.mp hq with rfl | hq
      · exact ⟨p.lt, by simp, hit_spec (hR _ p.lt) w.lt h1 h2 ht⟩
      · exact ⟨(hS q hq).1, by simp [(hS q hq).2.1], (hS q hq).2.2⟩
    · rw [Finset.sum_insert hn]
      have e : (mkRows RT FT R).y p.i = p.d.y := congrArg RowD.y p.ok
      rw [e]
      change g + p.d.y ≤ _
      omega
  | node M' t ih =>
    intro M A g I j h
    obtain ⟨h1, h⟩ := rec0 h
    refine ih M' A g (fun t ht => I t fun n hn => ?_) j h
    rw [Nat.beq_eq] at h1
    have h1 : M' &&& M = M' := h1
    have := ht n hn
    rw [← h1, Nat.testBit_and, Bool.and_eq_true] at this
    exact this.2

/-- All incoming sides that go with the outgoing side `r` are verified by some tree. -/
def Done (RT : BT RowD) (ST : BT SideD) (R need r : ℕ) : Prop := ∃ t : Tr (At RT R) (At WT 462) (At ST 714),
  Nat.beq (Nat.land (t.run (ST.get r).O (ST.get r).s (ST.get r).G r need (ST.get r).O 0 (ST.get r).E)
    (allowed CT CU (ST.get r).w (ST.get r).k)) (allowed CT CU (ST.get r).w (ST.get r).k) = true

theorem Done.reach {x : Kind → List ℕ → ℕ} {sl : List ℕ → ℕ} (hR : ∀ p < R, chkL (RT.get p) = true)
    (hS : ∀ j < 714, chkS x sl (ST.get j) = true) {need r : ℕ} (hr : r < 714) (h : Done RT ST R need r) {j : ℕ}
    (hj : (allowed CT CU (ST.get r).w (ST.get r).k).testBit j = true) : Reach (mkRows RT FT R) ST need r j := by
  obtain ⟨t, ht⟩ := h
  refine run_spec hR hS hr t _ _ _ (fun t _ => ⟨∅, by simp, by simp⟩) j (bit_of_beq_land ht hj)

end Walk

/-! ### Families, sums, the final theorem -/

def chkR (FT : BT FamD) (NF : ℕ) (d : RowD) : Bool := chkL d && (Nat.blt d.f NF && Nat.beq (FT.get d.f).F d.F)

def chkF (cp : Tree.Fam → Option ℕ) (e : FamD) : Bool :=
  (match cp e.fam with | some c => Nat.beq c e.cap | none => false) && within (Tree.mem e.fam) (words 5 6) e.F

theorem rows_ok {RT : BT RowD} {FT : BT FamD} {R NF : ℕ} {cp : Tree.Fam → Option ℕ}
    (hv : ∀ r m, cp r = some m → Valid 5 6 (Tree.mem r) m) (hR : ∀ p < R, chkR FT NF (RT.get p) = true)
    (hF : ∀ q < NF, chkF cp (FT.get q) = true) : (mkRows RT FT R).Ok := by
  intro p hp
  have h := hR p hp
  simp only [chkR, Bool.and_eq_true, Nat.beq_eq, Nat.blt_eq] at h
  obtain ⟨_, hf, e⟩ := h
  have g := hF _ hf
  simp only [chkF, Bool.and_eq_true] at g
  obtain ⟨g1, g2⟩ := g
  have hc : cp (FT.get (RT.get p).f).fam = some (FT.get (RT.get p).f).cap := by
    cases hc : cp (FT.get (RT.get p).f).fam with
    | none => rw [hc] at g1; simp at g1
    | some c => rw [hc] at g1; rw [Nat.eq_of_beq_eq_true g1]
  intro n c w f oct S hw
  refine hv _ _ hc n c w f oct S fun v => ?_
  have hb : (RT.get p).F.testBit (idx (w v)) = true := hw v
  rw [← e] at hb
  exact within_spec g2 (word_idx (S.word v)) hb

/-- Sum of `f` over `a, …, a + 2 ^ k - 1`. -/
def dsum (f : ℕ → ℕ) : ℕ → ℕ → ℕ
  | 0, a => f a
  | k + 1, a => Nat.add (dsum f k a) (dsum f k (Nat.add a (Nat.pow 2 k)))

theorem dsum_eq (f : ℕ → ℕ) (k a : ℕ) : dsum f k a = ∑ i ∈ Finset.range (2 ^ k), f (a + i) := by
  induction k generalizing a with
  | zero => simp [dsum]
  | succ k ih =>
    change dsum f k a + dsum f k (a + 2 ^ k) = _
    rw [ih, ih, pow_succ, Nat.mul_two, Finset.sum_range_add]
    simp only [Nat.add_assoc]

/-- Cost of row `p`, zero from `R` on. -/
def cost (RT : BT RowD) (FT : BT FamD) (R p : ℕ) : ℕ :=
  bif Nat.blt p R then Nat.mul (RT.get p).y (FT.get (RT.get p).f).cap else 0

theorem cost_le {RT : BT RowD} {FT : BT FamD} {R k C : ℕ} (hk : R ≤ 2 ^ k) (h : dsum (cost RT FT R) k 0 = C) :
    ∑ p ∈ Finset.range (mkRows RT FT R).R, (mkRows RT FT R).y p * (mkRows RT FT R).cap p ≤ C := by
  rw [← h, dsum_eq]
  refine le_trans (Finset.sum_le_sum fun p hp => ?_) (Finset.sum_le_sum_of_subset (Finset.range_mono hk))
  have : Nat.blt p R = true := Nat.blt_eq.mpr (Finset.mem_range.mp hp)
  simp only [Nat.zero_add, cost, this, cond_true]
  exact le_rfl

theorem compat_comm (i o : List ℕ) : compat i o = compat o i := by
  rw [Bool.eq_iff_iff]
  simp only [compat, Bool.and_eq_true, Nat.ble_eq]
  omega

/-- Weight of the rows on types. -/
def tyw (A : Side) (z : ℕ) (k : Kind) (o : List ℕ) : ℕ := A.ext k o + z * k.lk

/-- **The checker.** All hypotheses but `hv`, `hL`, `h66`, `h67` are computations. -/
theorem bound_of_walk {A : Side} {z q : ℕ} (hL : z = 0 ∨ LockSum q) {RT : BT RowD} {FT : BT FamD} {ST : BT SideD}
    {R NF k C D2 S T N : ℕ} {cp : Tree.Fam → Option ℕ} (hv : ∀ r m, cp r = some m → Valid 5 6 (Tree.mem r) m)
    (hR : ∀ p < R, chkR FT NF (RT.get p) = true) (hF : ∀ f < NF, chkF cp (FT.get f) = true)
    (hk : R ≤ 2 ^ k) (hC : dsum (cost RT FT R) k 0 = C) (hT : ((words 5 6).map (dig T)).sum = S)
    (hw : ((List.range 714).map fun j => ((ST.get j).w, (ST.get j).k)) = SL)
    (hS : ∀ j < 714, chkS (tyw A z) (dig T) (ST.get j) = true) (hD : ∀ r < 714, Done RT ST R (D2 + 2 * A.M) r)
    (num : 2 * (C + 54 * A.yI + 94 * A.yY) + z * q + S < (N + 1) * D2)
    (h66 : N66Bound 54) (h67 : N67Bound 94) : AsymmetricBound N := by
  have hR' (p) (hp : p < R) : chkL (RT.get p) = true := by
    have := hR p hp; simp only [chkR, Bool.and_eq_true] at this; exact this.1
  have hget {j : ℕ} {x : List ℕ × Kind} (h : SL[j]? = some x) (hj : j < 714) : ((ST.get j).w, (ST.get j).k) = x := by
    rw [← hw, List.getElem?_map, List.getElem?_eq_getElem (by simpa using hj), List.getElem_range, Option.map_some,
      Option.some.injEq] at h
    exact h
  refine bound_of_cover (X := mkRows RT FT R) (rows_ok hv hR hF) hL (cost_le hk hC) (sl := dig T) hT.le ?_ num h66 h67
  rintro ⟨i, o, kd, ks⟩ hi ho hc hk1 hk2
  dsimp only at hi ho hc hk1 hk2
  obtain ⟨r, hr, r1⟩ := mem_SL ho hk1
  obtain ⟨j, hj, j1⟩ := mem_SL hi hk2
  have a1 := allowed_spec SL_ok ho j1 hc hk1 hk2
  have a2 := allowed_spec SL_ok hi r1 (by rwa [compat_comm]) hk2 hk1
  have r2 := hget r1 hr
  have j2 := hget j1 hj
  simp only [Prod.mk.injEq] at r2 j2
  rw [← r2.1, ← r2.2] at a1
  rw [← j2.1, ← j2.2] at a2
  obtain ⟨g, c1, _, c3⟩ := (hD r hr).reach (FT := FT) hR' hS hr a1
  obtain ⟨g', d1, d2, _⟩ := (hD j hj).reach (FT := FT) hR' hS hj a2
  have e1 : tyOf ST r j = ⟨i, o, kd, ks⟩ := by simp only [tyOf, r2, j2]
  have e2 : tyOf ST j r = PType.mir ⟨i, o, kd, ks⟩ := by simp only [tyOf, PType.mir, r2, j2]
  rw [e1] at c1
  rw [e2] at d1
  have s1 := hS r hr
  have s2 := hS j hj
  simp only [chkS, Bool.and_eq_true, Nat.ble_eq, r2, j2, tyw] at s1 s2
  refine ⟨g, g', c1, d1, ?_⟩
  have x1 := s1.2.2.2.1
  have x2 := s1.2.2.2.2
  have x3 := s2.2.2.2.1
  dsimp only at x1 x2 x3 ⊢
  omega

/-! ### Joining blocks -/

/-- `P` holds from `a` to `b - 1`. -/
def Seg (P : ℕ → Prop) (a b : ℕ) : Prop := ∀ p, a ≤ p → p < b → P p

theorem Seg.nil {P : ℕ → Prop} {a : ℕ} : Seg P a a := fun _ h h' => absurd h (by omega)

theorem Seg.cons {P : ℕ → Prop} {a b : ℕ} (h : P a) (H : Seg P (a + 1) b) : Seg P a b := fun p h1 h2 => by
  by_cases e : p = a
  · rw [e]; exact h
  · exact H p (by omega) h2

theorem Seg.trans {P : ℕ → Prop} {a b c : ℕ} (H : Seg P a b) (H' : Seg P b c) : Seg P a c := fun p h1 h2 => by
  by_cases e : p < b
  · exact H p h1 e
  · exact H' p (by omega) h2

theorem Seg.of_all {f : ℕ → Bool} {a n : ℕ} (h : (List.range' a n).all f = true) : Seg (fun p => f p = true) a (a + n) := by
  intro p h1 h2
  exact List.all_eq_true.mp h p (List.mem_range'_1.mpr ⟨h1, h2⟩)

end TwoCase.Typed

#print axioms TwoCase.Typed.run_spec
#print axioms TwoCase.Typed.bound_of_walk
