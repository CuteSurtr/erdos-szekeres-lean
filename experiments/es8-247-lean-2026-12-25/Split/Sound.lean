import Split.Cover
import Split.Masks

/-!
# Soundness of the walk with split classes

`Stat`: the data that belong to one list of entries: facts, trees, number `N` of entries, tables of masks. `Stat.Ok`: what the kernel checks
of them. Half class `m < N` stands for "entry `m` has `V`", half class `N + m` for "entry `m` has `Y`". The mask of a side is the mask
of the parents (with F1 and F2, `Split.Masks`), cut by the tags (`cut`): for each fact three masks, of the half classes that allow that the end has `P`,
that it does not have `P`, and that it does not have `Q`. The rest is the text of `Wide.Sound` for these entries.
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3 TwoCase.Typed

noncomputable section

namespace TwoCase.Split

structure Stat where
  Fs : List Fact
  T : List Sp
  N : ℕ
  AO : List (List ℕ)
  OA : List (List ℕ)
  OB : List (List ℕ)
  KO : List ℕ
  AI : List (List ℕ)
  IA : List (List ℕ)
  IB : List (List ℕ)
  KI : List ℕ
  AB : List (List ℕ)
  Z : List (ℕ × ℕ × ℕ)
  WT : BT WordD

/-! ### Masks for the tags -/

/-- The half class with the tags `x.2` (`x.1`: the point is the first one) allows that `P` of the fact `g` has the value `b` at the point. -/
def zP (Fs : List Fact) (g : ℕ) (b : Bool) (x : Bool × Tags) : Bool :=
  x.2.all fun y => !(Nat.beq y.1 g && ((Fs.getD g triv).fst == x.1)) || y.2 == b

/-- It allows that `Q` of the fact `g` does not hold at the point. -/
def zQ (Fs : List Fact) (g : ℕ) (x : Bool × Tags) : Bool :=
  x.2.all fun y => !(Nat.beq y.1 g && !((Fs.getD g triv).fst == x.1)) || !y.2

def zok (Fs : List Fact) (Z : List (ℕ × ℕ × ℕ)) (l : List (Bool × Tags)) (g : ℕ) : Bool :=
  covers (zP Fs g true) l (Z.getD g (0, 0, 0)).1 && (covers (zP Fs g false) l (Z.getD g (0, 0, 0)).2.1 &&
    covers (zQ Fs g) l (Z.getD g (0, 0, 0)).2.2)

/-- The mask `r` cut by the tags of the fact `g`; `io`: the side with word `w` and kind `k` is the incoming one. -/
def cut (Fs : List Fact) (Z : List (ℕ × ℕ × ℕ)) (io : Bool) (w : List ℕ) (k : Kind) (r g : ℕ) : ℕ :=
  (fun r1 => bif (Fs.getD g triv).qin == io && !(Fs.getD g triv).Q w k then Nat.land r1 (Z.getD g (0, 0, 0)).2.2 else r1)
    (bif (Fs.getD g triv).pin == io then
      Nat.land r (bif (Fs.getD g triv).P w k then (Z.getD g (0, 0, 0)).1 else (Z.getD g (0, 0, 0)).2.1) else r)

theorem side_eq {t : PType} {io : Bool} {f : List ℕ → Kind → Bool} : side t io f = f (bif io then t.i else t.o) (bif io then t.ks else t.k) := by
  cases io <;> rfl

theorem cut_spec {Fs : List Fact} {Z : List (ℕ × ℕ × ℕ)} {l : List (Bool × Tags)} {g : ℕ} (hz : zok Fs Z l g = true) {n : ℕ} {x : Bool × Tags}
    (hx : l[n]? = some x) {t : PType} (ht : ∀ y ∈ x.2, tag Fs x.1 t y = true) {io : Bool} {r : ℕ} (hr : r.testBit n = true) :
    (cut Fs Z io (bif io then t.i else t.o) (bif io then t.ks else t.k) r g).testBit n = true := by
  simp only [zok, Bool.and_eq_true] at hz
  obtain ⟨z1, z2, z3⟩ := hz
  have hP (h : (Fs.getD g triv).pin = io) : zP Fs g ((Fs.getD g triv).P (bif io then t.i else t.o) (bif io then t.ks else t.k)) x = true := by
    rw [zP, List.all_eq_true]
    intro y hy
    have := ht y hy
    by_cases e : y.1 = g
    · subst e
      cases hf : (Fs.getD y.1 triv).fst == x.1
      · simp
      · simp only [tag, Fact.bit, hf, cond_true, h, side_eq, beq_iff_eq] at this
        rw [this]; simp
    · have : Nat.beq y.1 g = false := by rw [← Bool.not_eq_true, Nat.beq_eq]; exact e
      simp [this]
  have hQ (h : (Fs.getD g triv).qin = io) (q : (Fs.getD g triv).Q (bif io then t.i else t.o) (bif io then t.ks else t.k) = false) :
      zQ Fs g x = true := by
    rw [zQ, List.all_eq_true]
    intro y hy
    have := ht y hy
    by_cases e : y.1 = g
    · subst e
      cases hf : (Fs.getD y.1 triv).fst == x.1
      · simp only [tag, Fact.bit, hf, cond_false, h, side_eq, q, Bool.or_false] at this
        simp [this]
      · simp
    · have : Nat.beq y.1 g = false := by rw [← Bool.not_eq_true, Nat.beq_eq]; exact e
      simp [this]
  have land {a b : ℕ} (ha : a.testBit n = true) (hb : b.testBit n = true) : (Nat.land a b).testBit n = true := by
    change (a &&& b).testBit n = true
    rw [Nat.testBit_and, ha, hb]; rfl
  have r1 : (bif (Fs.getD g triv).pin == io then Nat.land r (bif (Fs.getD g triv).P (bif io then t.i else t.o) (bif io then t.ks else t.k)
      then (Z.getD g (0, 0, 0)).1 else (Z.getD g (0, 0, 0)).2.1) else r).testBit n = true := by
    cases hp : (Fs.getD g triv).pin == io
    · exact hr
    · have h := hP (beq_iff_eq.mp hp)
      refine land hr ?_
      cases p : (Fs.getD g triv).P (bif io then t.i else t.o) (bif io then t.ks else t.k) <;> rw [p] at h
      exacts [covers_spec z2 hx h, covers_spec z1 hx h]
  unfold cut
  dsimp only
  cases hq : (Fs.getD g triv).qin == io && !(Fs.getD g triv).Q (bif io then t.i else t.o) (bif io then t.ks else t.k)
  · exact r1
  · rw [Bool.and_eq_true, beq_iff_eq, Bool.not_eq_true'] at hq
    exact land r1 (covers_spec z3 hx (hQ hq.1 hq.2))

theorem cuts_spec {Fs : List Fact} {Z : List (ℕ × ℕ × ℕ)} {l : List (Bool × Tags)} {n : ℕ} {x : Bool × Tags}
    (hx : l[n]? = some x) {t : PType} (ht : ∀ y ∈ x.2, tag Fs x.1 t y = true) {io : Bool} {gs : List ℕ} (hz : gs.all (zok Fs Z l) = true) {r : ℕ}
    (hr : r.testBit n = true) : (gs.foldl (cut Fs Z io (bif io then t.i else t.o) (bif io then t.ks else t.k)) r).testBit n = true := by
  induction gs generalizing r with
  | nil => exact hr
  | cons g gs ih =>
    simp only [List.all_cons, Bool.and_eq_true] at hz
    exact ih hz.2 (cut_spec hz.1 hx ht hr)

/-! ### The entries and the checks -/

namespace Stat

variable (E : Stat)

def EL : List Ent := ents Wide.cl E.T
def HO : List (HC × Wide.Cls) := E.EL.map (fun e => (.f, e.1)) ++ E.EL.map fun e => (.s, e.1)
def HI : List (HC × Wide.Cls) := E.EL.map (fun e => (.s, e.1.mir)) ++ E.EL.map fun e => (.f, e.1.mir)
def HB : List (HC × Wide.Cls) := E.EL.map (fun e => (.b, e.1)) ++ E.EL.map fun e => (.g, e.1)
def HT : List (Bool × Tags) := E.EL.map (fun e => (true, e.2)) ++ E.EL.map fun e => (false, e.2)

def chkW (i : ℕ) (d : WordD) : Bool :=
  Nat.beq (idx d.w) i && (wordB d.w && Nat.beq (Nat.land d.B (and5 E.AB d.w)) (and5 E.AB d.w))

/-- Everything the kernel checks of the list of entries and of its tables. -/
structure Ok : Prop where
  len : E.EL.length = E.N
  sp : Wide.cl.length ≤ E.T.length ∧ ((Wide.cl.zip E.T).all fun x => x.2.ok E.Fs x.1) = true
  ao : tableOK Wide.Facts.atom E.HO E.AO = true
  oa : tableOK Wide.Facts.atomA E.HO E.OA = true
  ob : tableOK Wide.Facts.atomB E.HO E.OB = true
  ko : Wide.kindsOK E.HO E.KO = true
  ai : tableOK Wide.Facts.atom E.HI E.AI = true
  ia : tableOK Wide.Facts.atomA E.HI E.IA = true
  ib : tableOK Wide.Facts.atomB E.HI E.IB = true
  ki : Wide.kindsOK E.HI E.KI = true
  ab : tableOK Wide.atom E.HB E.AB = true
  z : (List.range E.Fs.length).all (zok E.Fs E.Z E.HT) = true
  wt : ((List.range 462).all fun i => E.chkW i (E.WT.get i)) = true

/-- The classes of the certificate. -/
def G : Sys Ent := ⟨condV E.Fs E.EL, condY E.Fs E.EL, fun e => e.1.lb⟩

/-- Mask of a side. -/
def mO (w : List ℕ) (k : Kind) : ℕ := (List.range E.Fs.length).foldl (cut E.Fs E.Z false w k) (Wide.Facts.sm E.AO E.OA E.OB E.KO w k)
def mI (w : List ℕ) (k : Kind) : ℕ := (List.range E.Fs.length).foldl (cut E.Fs E.Z true w k) (Wide.Facts.sm E.AI E.IA E.IB E.KI w k)

variable {E}

theorem Ok.real (h : E.Ok) (hF : ∀ F ∈ E.Fs, F.Holds) : E.G.Real :=
  fun c _ _ _ _ kd kd' S S' => (real_split hF (fun _ => Wide.mem_cl) h.sp.1 h.sp.2 S S').imp fun _ H =>
    ⟨H.1, h5_congr H.2 (Wide.real_h5 c kd kd')⟩

theorem lt_of_EL (h : E.Ok) {m : ℕ} {e : Ent} (hm : E.EL[m]? = some e) : m < E.N := h.len ▸ (List.getElem?_eq_some_iff.mp hm).1

theorem half_lo {α : Type} {f g : Ent → α} {m : ℕ} {e : Ent} (h : E.EL[m]? = some e) :
    (E.EL.map f ++ E.EL.map g)[m]? = some (f e) := by
  rw [List.getElem?_append_left (by rw [List.length_map]; exact (List.getElem?_eq_some_iff.mp h).1), List.getElem?_map, h]; rfl

theorem half_hi (hE : E.Ok) {α : Type} {f g : Ent → α} {m : ℕ} {e : Ent} (h : E.EL[m]? = some e) :
    (E.EL.map f ++ E.EL.map g)[E.N + m]? = some (g e) := by
  rw [List.getElem?_append_right (by rw [List.length_map, hE.len]; omega), List.length_map, hE.len, Nat.add_sub_cancel_left,
    List.getElem?_map, h]; rfl

/-! ### Sets of types and rows -/

/-- Half class number `n` belongs to the type. -/
def TS (E : Stat) (t : PType) (n : ℕ) : Prop := ∃ x y s, E.HO[n]? = some x ∧ E.HI[n]? = some y ∧ E.HT[n]? = some s ∧
  Wide.Facts.Half x t.o t.k ∧ Wide.Facts.Half y t.i t.ks ∧ ∀ z ∈ s.2, tag E.Fs s.1 t z = true

theorem ts_V {m : ℕ} {e : Ent} {t : PType} (h : E.EL[m]? = some e) (H : condV E.Fs E.EL e t) : E.TS t m :=
  ⟨_, _, _, half_lo h, half_lo h, half_lo h, H.2.1.2.1, H.2.1.2.2, H.2.2⟩

theorem ts_Y (hE : E.Ok) {m : ℕ} {e : Ent} {t : PType} (h : E.EL[m]? = some e) (H : condY E.Fs E.EL e t) : E.TS t (E.N + m) :=
  ⟨_, _, _, half_hi hE h, half_hi hE h, half_hi hE h, H.2.1.2.1, H.2.1.2.2, H.2.2⟩

theorem ts_p {n : ℕ} {x y : HC × Wide.Cls} (hx : E.HO[n]? = some x) (hy : E.HI[n]? = some y) : 1 ≤ x.2.p ∧ 1 ≤ y.2.p := by
  have ok {e : Ent} (h : e ∈ E.EL) : 1 ≤ e.1.p ∧ 1 ≤ e.1.ps := by
    obtain ⟨z, hz, h⟩ := List.mem_flatMap.mp h
    obtain ⟨l, _, rfl⟩ := List.mem_map.mp h
    have := (List.of_mem_zip hz).1
    rw [← Wide.cl_eq, List.mem_filter] at this
    have := this.2
    simp only [Wide.okB, Bool.and_eq_true, Nat.ble_eq] at this
    exact ⟨this.1, this.2.1⟩
  have a := List.mem_of_getElem? hx
  have b := List.mem_of_getElem? hy
  simp only [HO, HI, List.mem_append, List.mem_map] at a b
  constructor
  · rcases a with ⟨e, he, rfl⟩ | ⟨e, he, rfl⟩ <;> exact (ok he).1
  · rcases b with ⟨e, he, rfl⟩ | ⟨e, he, rfl⟩ <;> exact (ok he).2

theorem ts_mask (hE : E.Ok) {t : PType} (ho : IsWord 5 6 t.o) (hi : IsWord 5 6 t.i) {n : ℕ} (h : E.TS t n) :
    (E.mO t.o t.k).testBit n = true ∧ (E.mI t.i t.ks).testBit n = true := by
  obtain ⟨u, v, s, hu, hv, hs, H1, H2, H3⟩ := h
  have hp := ts_p hu hv
  exact ⟨cuts_spec (io := false) hs H3 hE.z (Wide.Facts.half_mask hE.ao hE.oa hE.ob hE.ko ho hu hp.1 H1),
    cuts_spec (io := true) hs H3 hE.z (Wide.Facts.half_mask hE.ai hE.ia hE.ib hE.ki hi hv hp.2 H2)⟩

end Stat

variable {E : Stat}

def mkRows (E : Stat) (RT : BT RowD) (FT : BT FamD) (R : ℕ) : Rows E.G where
  R := R
  KV p e := ∃ m : ℕ, E.EL[m]? = some e ∧ (RT.get p).K.testBit m = true
  KY p e := ∃ m : ℕ, E.EL[m]? = some e ∧ (RT.get p).K.testBit (E.N + m) = true
  F p w := (RT.get p).F.testBit (idx w)
  cap p := (FT.get (RT.get p).f).cap
  y p := (RT.get p).y

/-- `L` contains the half classes whose class is not killed on the other side. -/
def chkL (N : ℕ) (d : RowD) : Bool :=
  Nat.blt d.L (Nat.pow 2 (Nat.mul 2 N)) && Nat.beq (Nat.land (Nat.lor d.K (Nat.lor (Nat.shiftRight d.L N) (Nat.shiftLeft d.L N)))
    (Nat.sub (Nat.pow 2 (Nat.mul 2 N)) 1)) (Nat.sub (Nat.pow 2 (Nat.mul 2 N)) 1)

theorem chkL_spec {N : ℕ} {d : RowD} (h : chkL N d = true) {n : ℕ} (hn : n < 2 * N) :
    d.K.testBit n = true ∨ d.L.testBit (N + n) = true ∨ (N ≤ n ∧ d.L.testBit (n - N) = true) := by
  simp only [chkL, Bool.and_eq_true] at h
  have b := bit_of_beq_land (n := n) h.2 (by
    change Nat.testBit (2 ^ (2 * N) - 1) n = true
    rw [Nat.testBit_two_pow_sub_one]; simpa using hn)
  change Nat.testBit (d.K ||| (d.L >>> N ||| d.L <<< N)) n = true at b
  rw [Nat.testBit_or, Nat.testBit_or, Nat.testBit_shiftRight, Nat.testBit_shiftLeft] at b
  simpa using b

theorem chkL_hi {N : ℕ} {d : RowD} (h : chkL N d = true) {m : ℕ} (hm : m < N) (hK : d.K.testBit m ≠ true) : d.L.testBit (N + m) = true := by
  rcases chkL_spec h (n := m) (by omega) with h | h | h
  exacts [absurd h hK, h, absurd h.1 (by omega)]

theorem chkL_lo {N : ℕ} {d : RowD} (hd : chkL N d = true) {m : ℕ} (hm : m < N) (hK : d.K.testBit (N + m) ≠ true) : d.L.testBit m = true := by
  rcases chkL_spec hd (n := N + m) (by omega) with h | h | h
  · exact absurd h hK
  · simp only [chkL, Bool.and_eq_true] at hd
    have := Nat.testBit_lt_two_pow (lt_of_lt_of_le (Nat.blt_eq.mp hd.1) (Nat.pow_le_pow_right (by omega) (by omega : 2 * N ≤ N + (N + m))))
    rw [h] at this; simp at this
  · simpa using h.2

/-- One step `hit`. -/
theorem hit_spec (hE : E.Ok) {RT : BT RowD} {FT : BT FamD} {R p i M : ℕ} (hp : chkL E.N (RT.get p) = true) (hi : i < 462)
    (h1 : Nat.land M (Nat.lor (RT.get p).K (Nat.land (RT.get p).L (E.WT.get i).B)) = 0)
    (h2 : Nat.land (RT.get p).F (Nat.pow 2 i) ≠ 0) {t : PType} (ht : ∀ n, E.TS t n → M.testBit n = true) :
    (mkRows E RT FT R).Hits p t := by
  have W := hE.wt
  simp only [List.all_eq_true, List.mem_range] at W
  have W := W i hi
  simp only [Stat.chkW, Bool.and_eq_true, Nat.beq_eq] at W
  obtain ⟨W1, W2, W3⟩ := W
  have hw := wordB_spec W2
  have no {n : ℕ} (h : E.TS t n) : (RT.get p).K.testBit n = false ∧ ((RT.get p).L.testBit n = true → (E.WT.get i).B.testBit n = false) := by
    have := bit_of_land_eq_zero h1 (ht n h)
    change ((RT.get p).K ||| ((RT.get p).L &&& (E.WT.get i).B)).testBit n = false at this
    rw [Nat.testBit_or, Nat.testBit_and, Bool.or_eq_false_iff] at this
    exact ⟨this.1, fun h => by rw [h, Bool.true_and] at this; exact this.2⟩
  have bad {n : ℕ} {x : HC × Wide.Cls} (hx : E.HB[n]? = some x) (hp : 1 ≤ x.2.p) (H : Wide.Half x (E.WT.get i).w .o) (hb : x.1 = .b ∨ x.1 = .g) :
      (E.WT.get i).B.testBit n = true := by
    refine bit_of_beq_land (Nat.beq_eq.mpr W3) (and5_spec hE.ab hw hx (Wide.half_atom hp H).1)
  refine ⟨?_, (E.WT.get i).w, ⟨hw, fun e hK H => ?_, fun e hK H => ?_⟩, ?_⟩
  · rintro (⟨e, ⟨m, hm, hK⟩, H⟩ | ⟨e, ⟨m, hm, hK⟩, H⟩)
    · rw [(no (Stat.ts_V hm H)).1] at hK; simp at hK
    · rw [(no (Stat.ts_Y hE hm H)).1] at hK; simp at hK
  · obtain ⟨m, hm⟩ := List.mem_iff_getElem?.mp H.1
    have hK : (RT.get p).K.testBit (E.N + m) ≠ true := fun h => hK ⟨m, hm, h⟩
    by_contra hc
    have := bad (Stat.half_lo (f := fun e => (HC.b, e.1)) (g := fun e => (HC.g, e.1)) hm) H.2.1.1.p1 (show Wide.Half (.b, e.1) _ _ from not_lt.mp hc) (.inl rfl)
    rw [(no (Stat.ts_V hm H)).2 (chkL_lo hp (Stat.lt_of_EL hE hm) hK)] at this; simp at this
  · obtain ⟨m, hm⟩ := List.mem_iff_getElem?.mp H.1
    have hK : (RT.get p).K.testBit m ≠ true := fun h => hK ⟨m, hm, h⟩
    by_contra hc
    have := bad (Stat.half_hi hE (f := fun e => (HC.b, e.1)) (g := fun e => (HC.g, e.1)) hm) H.2.1.1.p1 (show Wide.Half (.g, e.1) _ _ from not_le.mp hc) (.inr rfl)
    rw [(no (Stat.ts_Y hE hm H)).2 (chkL_hi hp (Stat.lt_of_EL hE hm) hK)] at this; simp at this
  · change (RT.get p).F.testBit (idx (E.WT.get i).w) = true
    rw [W1]; exact bit_of_land_pow h2

/-! ### The invariant -/

section Walk

variable {RT : BT RowD} {FT : BT FamD} {ST : BT SideD} {R : ℕ}

/-- What a side must satisfy. `sl`: slack of a word; `x`: weight of the rows on types. -/
def chkS (E : Stat) (x : Kind → List ℕ → ℕ) (sl : List ℕ → ℕ) (d : SideD) : Bool :=
  wordB d.w && (Nat.beq (Nat.land d.O (E.mO d.w d.k)) (E.mO d.w d.k) &&
    (Nat.beq (Nat.land d.I (E.mI d.w d.k)) (E.mI d.w d.k) &&
      (Nat.ble d.E (x d.k d.w) && Nat.ble d.s (sl d.w))))

theorem ts_sides (hE : E.Ok) {x : Kind → List ℕ → ℕ} {sl : List ℕ → ℕ} {r j n : ℕ} (hr : chkS E x sl (ST.get r) = true)
    (hj : chkS E x sl (ST.get j) = true) (h : E.TS (tyOf ST r j) n) :
    (ST.get r).O.testBit n = true ∧ (ST.get j).I.testBit n = true := by
  simp only [chkS, Bool.and_eq_true] at hr hj
  have m := Stat.ts_mask hE (wordB_spec hr.1) (wordB_spec hj.1) h
  exact ⟨bit_of_beq_land hr.2.1 m.1, bit_of_beq_land hj.2.2.1 m.2⟩

/-- The leaf `j` of the tree `r` is verified. -/
def Reach (X : Rows E.G) (ST : BT SideD) (need r j : ℕ) : Prop :=
  ∃ g, X.Cover (tyOf ST r j) g ∧ d40 (ST.get r).G j ≤ g + (ST.get r).E ∧
    need ≤ g + (ST.get r).E + d40 (ST.get j).G r + (ST.get r).s

/-- Every type whose half classes lie in `M` is hit by different rows out of `A` of weight at least `a - e₀`. -/
def Inv (X : Rows E.G) (e₀ M A a : ℕ) : Prop := ∀ t : PType, (∀ n, E.TS t n → M.testBit n = true) →
  ∃ S : Finset ℕ, (∀ p ∈ S, p < X.R ∧ A.testBit p = true ∧ X.Hits p t) ∧ a ≤ e₀ + ∑ p ∈ S, X.y p

theorem run_spec (hE : E.Ok) {x : Kind → List ℕ → ℕ} {sl : List ℕ → ℕ} (hR : ∀ p < R, chkL E.N (RT.get p) = true)
    (hS : ∀ j < 714, chkS E x sl (ST.get j) = true) {need r : ℕ} (hr : r < 714) (t : Tr (At RT R) (At E.WT 462) (At ST 714)) :
    ∀ M A a, Inv (mkRows E RT FT R) (ST.get r).E M A a → ∀ j,
      (t.run (ST.get r).O (ST.get r).s (ST.get r).G r need M A a).testBit j = true → Reach (mkRows E RT FT R) ST need r j := by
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
    have sub (n) (hn : E.TS (tyOf ST r i.i) n) : M.testBit n = true := by
      obtain ⟨a1, a2⟩ := ts_sides hE (hS r hr) (hS i.i i.lt) hn
      have := bit_of_land_eq_zero h1 a2
      change ((ST.get r).O ^^^ M).testBit n = false at this
      rw [Nat.testBit_xor, a1] at this
      simpa using this
    obtain ⟨S, hSS, ha⟩ := I _ sub
    refine ⟨∑ p ∈ S, (mkRows E RT FT R).y p, ⟨S, fun p hp => ⟨(hSS p hp).1, (hSS p hp).2.2⟩, le_rfl⟩, by omega, ?_⟩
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
      · exact ⟨p.lt, by simp, hit_spec hE (hR _ p.lt) w.lt h1 h2 ht⟩
      · exact ⟨(hS q hq).1, by simp [(hS q hq).2.1], (hS q hq).2.2⟩
    · rw [Finset.sum_insert hn]
      have e : (mkRows E RT FT R).y p.i = p.d.y := congrArg RowD.y p.ok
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
def Done (E : Stat) (RT : BT RowD) (ST : BT SideD) (R need r : ℕ) : Prop := ∃ t : Tr (At RT R) (At E.WT 462) (At ST 714),
  Nat.beq (Nat.land (t.run (ST.get r).O (ST.get r).s (ST.get r).G r need (ST.get r).O 0 (ST.get r).E)
    (allowed CT CU (ST.get r).w (ST.get r).k)) (allowed CT CU (ST.get r).w (ST.get r).k) = true

theorem Done.reach (hE : E.Ok) {x : Kind → List ℕ → ℕ} {sl : List ℕ → ℕ} (hR : ∀ p < R, chkL E.N (RT.get p) = true)
    (hS : ∀ j < 714, chkS E x sl (ST.get j) = true) {need r : ℕ} (hr : r < 714) (h : Done E RT ST R need r) {j : ℕ}
    (hj : (allowed CT CU (ST.get r).w (ST.get r).k).testBit j = true) : Reach (mkRows E RT FT R) ST need r j := by
  obtain ⟨t, ht⟩ := h
  refine run_spec hE hR hS hr t _ _ _ (fun t _ => ⟨∅, by simp, by simp⟩) j (bit_of_beq_land ht hj)

end Walk

/-! ### Families, sums, the final theorem -/

def chkR (N : ℕ) (FT : BT FamD) (NF : ℕ) (d : RowD) : Bool := chkL N d && (Nat.blt d.f NF && Nat.beq (FT.get d.f).F d.F)

theorem rows_ok {RT : BT RowD} {FT : BT FamD} {R NF : ℕ} {cp : Tree.Fam → Option ℕ}
    (hv : ∀ r m, cp r = some m → Valid 5 6 (Tree.mem r) m) (hR : ∀ p < R, chkR E.N FT NF (RT.get p) = true)
    (hF : ∀ q < NF, chkF cp (FT.get q) = true) : (mkRows E RT FT R).Ok := by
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
  intro n c w f oct S _ hw
  refine hv _ _ hc n c w f oct S fun v => ?_
  have hb : (RT.get p).F.testBit (idx (w v)) = true := hw v
  rw [← e] at hb
  exact within_spec g2 (word_idx (S.word v)) hb

theorem cost_le {RT : BT RowD} {FT : BT FamD} {R k C : ℕ} (hk : R ≤ 2 ^ k) (h : dsum (cost RT FT R) k 0 = C) :
    ∑ p ∈ Finset.range (mkRows E RT FT R).R, (mkRows E RT FT R).y p * (mkRows E RT FT R).cap p ≤ C := by
  rw [← h, dsum_eq]
  refine le_trans (Finset.sum_le_sum fun p hp => ?_) (Finset.sum_le_sum_of_subset (Finset.range_mono hk))
  have : Nat.blt p R = true := Nat.blt_eq.mpr (Finset.mem_range.mp hp)
  simp only [Nat.zero_add, cost, this, cond_true]
  exact le_rfl

/-- The count for families whose capacities are proved in any way (`hO`). -/
theorem bound_of_ok (hE : E.Ok) (hG : ∀ F ∈ E.Fs, F.Holds) {A : Side} {z q : ℕ} (hL : z = 0 ∨ LockSum q) {RT : BT RowD} {FT : BT FamD} {ST : BT SideD}
    {R NF k C D2 S T N : ℕ} (hO : (mkRows E RT FT R).Ok)
    (hR : ∀ p < R, chkR E.N FT NF (RT.get p) = true)
    (hk : R ≤ 2 ^ k) (hC : dsum (cost RT FT R) k 0 = C) (hT : ((words 5 6).map (dig T)).sum = S)
    (hw : ((List.range 714).map fun j => ((ST.get j).w, (ST.get j).k)) = SL)
    (hS : ∀ j < 714, chkS E (tyw A z) (dig T) (ST.get j) = true) (hD : ∀ r < 714, Done E RT ST R (D2 + 2 * A.M) r)
    (num : 2 * (C + 54 * A.yI + 94 * A.yY) + z * q + S < (N + 1) * D2)
    (h66 : N66Bound 54) (h67 : N67Bound 94) : AsymmetricBound N := by
  have hR' (p) (hp : p < R) : chkL E.N (RT.get p) = true := by
    have := hR p hp; simp only [chkR, Bool.and_eq_true] at this; exact this.1
  have hget {j : ℕ} {x : List ℕ × Kind} (h : SL[j]? = some x) (hj : j < 714) : ((ST.get j).w, (ST.get j).k) = x := by
    rw [← hw, List.getElem?_map, List.getElem?_eq_getElem (by simpa using hj), List.getElem_range, Option.map_some,
      Option.some.injEq] at h
    exact h
  refine bound_of_cover (hE.real hG) (X := mkRows E RT FT R) hO hL (cost_le hk hC) (sl := dig T) hT.le ?_ num h66 h67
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
  obtain ⟨g, c1, _, c3⟩ := (hD r hr).reach hE (FT := FT) hR' hS hr a1
  obtain ⟨g', d1, d2, _⟩ := (hD j hj).reach hE (FT := FT) hR' hS hj a2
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

/-- **The checker.** `hG`: the facts that the list of entries uses. All hypotheses but `hG`, `hv`, `hL`, `h66`, `h67` are
computations. -/
theorem bound_of_walk (hE : E.Ok) (hG : ∀ F ∈ E.Fs, F.Holds) {A : Side} {z q : ℕ} (hL : z = 0 ∨ LockSum q) {RT : BT RowD} {FT : BT FamD} {ST : BT SideD}
    {R NF k C D2 S T N : ℕ} {cp : Tree.Fam → Option ℕ} (hv : ∀ r m, cp r = some m → Valid 5 6 (Tree.mem r) m)
    (hR : ∀ p < R, chkR E.N FT NF (RT.get p) = true) (hF : ∀ f < NF, chkF cp (FT.get f) = true)
    (hk : R ≤ 2 ^ k) (hC : dsum (cost RT FT R) k 0 = C) (hT : ((words 5 6).map (dig T)).sum = S)
    (hw : ((List.range 714).map fun j => ((ST.get j).w, (ST.get j).k)) = SL)
    (hS : ∀ j < 714, chkS E (tyw A z) (dig T) (ST.get j) = true) (hD : ∀ r < 714, Done E RT ST R (D2 + 2 * A.M) r)
    (num : 2 * (C + 54 * A.yI + 94 * A.yY) + z * q + S < (N + 1) * D2)
    (h66 : N66Bound 54) (h67 : N67Bound 94) : AsymmetricBound N :=
  bound_of_ok hE hG hL (rows_ok hv hR hF) hR hk hC hT hw hS hD num h66 h67

end TwoCase.Split

#print axioms TwoCase.Split.run_spec
#print axioms TwoCase.Split.bound_of_walk
