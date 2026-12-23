import OneLetter.Finite
import ErdosSzekeres.Omission.Baek
import ErdosSzekeres.Suk.TransitiveColoring

/-!
# The transitive case

A finite set with a strict total order `lt` and an alternating orientation `chi`, such that every increasing 4-set
obeys the four-point rule and has no two consecutive negative triples, is a `Config` without 4-caps.
If no eight points are positively oriented in some cyclic order, Baek's theorem gives at most 22 points.
-/

open ErdosSzekeres

namespace OneLetter

theorem sig_first {a b c d : Bool} (h : sigOk a b c d = true) (ha : a = true) (hd : d = true) :
    b = true ∧ c = true := by
  subst ha hd; revert h; cases b <;> cases c <;> decide

theorem sig_a {a b c d : Bool} (h : sigOk a b c d = true) (hb : b = true) (hc : c = false) :
    a = true ∧ d = false := by
  subst hb hc; revert h; cases a <;> cases d <;> decide

theorem sig_b {a b c d : Bool} (h : sigOk a b c d = true) (hb : b = false) (hc : c = true) :
    a = false ∧ d = true := by
  subst hb hc; revert h; cases a <;> cases d <;> decide

theorem sig_c {a b c d : Bool} (h : sigOk a b c d = true) (hb : b = true) (hc : c = false) (_hd : d = false) :
    a = true := (sig_a h hb hc).1

theorem sig_d {a b c d : Bool} (h : sigOk a b c d = true) (ha : a = true) (hc : c = false) : d = false := by
  subst ha hc; revert h; cases b <;> cases d <;> decide

theorem sig_e {a b c d : Bool} (h : sigOk a b c d = true) (ha : a = false) (hc : c = true) : d = true := by
  subst ha hc; revert h; cases b <;> cases d <;> decide

section

variable {V : Type*} [LinearOrder V] (chi : V → V → V → Bool)

/-- Hypotheses of the transitive case, for the order of the instance. -/
structure Signs : Prop where
  swap12 : ∀ {x y z : V}, x ≠ y → y ≠ z → x ≠ z → chi y x z = !chi x y z
  swap23 : ∀ {x y z : V}, x ≠ y → y ≠ z → x ≠ z → chi x z y = !chi x y z
  four : ∀ {x y z w : V}, x < y → y < z → z < w →
    sigOk (chi x y z) (chi x y w) (chi x z w) (chi y z w) = true ∧ (chi x y z || chi y z w) = true

variable {chi}

theorem chain3_get {α : Type*} {R : α → α → α → Prop} {xs : List α} (h : xs.Chain3' R) (i : ℕ)
    (hi : i + 2 < xs.length) : R xs[i] xs[i + 1] xs[i + 2] := by
  induction i generalizing xs with
  | zero =>
    obtain ⟨a, b, c, xs, rfl⟩ := List.takeHead3 (show 3 ≤ xs.length by omega)
    exact (List.chain3'_cons.mp h).1
  | succ i ih =>
    cases xs with
    | nil => simp at hi
    | cons a xs =>
      have hi' : i + 2 < xs.length := by simp only [List.length_cons] at hi; omega
      simpa [Nat.add_assoc] using ih h.tail hi'

/-- All triples of a chain of positive triples are positive. -/
theorem Signs.all (s : Signs chi) {n : ℕ} (f : Fin n → V) (hf : StrictMono f)
    (path : ∀ i (h : i + 2 < n), chi (f ⟨i, by omega⟩) (f ⟨i + 1, by omega⟩) (f ⟨i + 2, h⟩) = true) :
    ∀ i j k, i < j → j < k → chi (f i) (f j) (f k) = true := by
  apply Suk.transitive_path_clique (fun i j k => chi (f i) (f j) (f k) = true) _ path
  intro a b c d ab bc cd h1 h2
  exact sig_first (s.four (hf ab) (hf bc) (hf cd)).1 h1 h2

/-- Seven increasing points in a positive chain and one more point on the other side of the line of the two ends. -/
theorem Signs.close (s : Signs chi) (f : Fin 7 → V) (hf : StrictMono f)
    (all : ∀ i j k, i < j → j < k → chi (f i) (f j) (f k) = true) (g : V) (h0 : f 0 < g) (h6 : g < f 6)
    (neg : chi (f 0) g (f 6) = false) :
    ∃ e : Fin 8 → V, Function.Injective e ∧ ∀ i j k, i < j → j < k → chi (e i) (e j) (e k) = true := by
  -- position of `g` relative to the interior points
  have left (j : Fin 7) (hj : 0 < j) (jg : f j < g) : chi (f 0) (f j) g = true ∧ chi (f j) g (f 6) = false := by
    have j6 : j < 6 := hf.lt_iff_lt.mp (jg.trans h6)
    exact sig_a (s.four (hf hj) jg h6).1 (all 0 j 6 hj j6) neg
  have right (j : Fin 7) (hj : j < 6) (gj : g < f j) : chi (f 0) g (f j) = false ∧ chi g (f j) (f 6) = true := by
    have j0 : 0 < j := hf.lt_iff_lt.mp (h0.trans gj)
    exact sig_b (s.four h0 gj (hf hj)).1 neg (all 0 j 6 j0 hj)
  have ne (i : Fin 7) : f i ≠ g := by
    intro h
    rcases lt_trichotomy i 0 with h' | rfl | h'
    · exact absurd h' (by simp)
    · exact absurd h h0.ne
    · rcases lt_trichotomy i 6 with h'' | rfl | h''
      · have := all 0 i 6 h' h''; rw [h, neg] at this; exact Bool.noConfusion this
      · exact absurd h.symm h6.ne
      · omega
  have gmid (i j : Fin 7) (ij : i < j) (ig : f i < g) (gj : g < f j) : chi (f i) g (f j) = false := by
    rcases eq_or_lt_of_le (Fin.zero_le i) with rfl | i0
    · rcases eq_or_lt_of_le (show j ≤ 6 by omega) with rfl | j6
      · exact neg
      · exact (right j j6 gj).1
    · exact sig_d (s.four (hf i0) ig gj).1 (left i i0 ig).1
        (by
          rcases eq_or_lt_of_le (show j ≤ 6 by omega) with rfl | j6
          · exact neg
          · exact (right j j6 gj).1)
  have key (i j : Fin 7) (ij : i < j) : chi (f i) (f j) g = true := by
    rcases lt_or_gt_of_ne (ne j) with jg | gj
    · -- both before g
      rcases eq_or_lt_of_le (Fin.zero_le i) with rfl | i0
      · exact (left j ij jg).1
      · have j6 : j < 6 := hf.lt_iff_lt.mp (jg.trans h6)
        exact (sig_a (s.four (hf ij) jg h6).1 (all i j 6 ij j6) (left i i0 ((hf ij).trans jg)).2).1
    · have := s.swap23 (ne i) gj.ne (hf ij).ne
      rw [this]
      rcases lt_or_gt_of_ne (ne i) with ig | gi
      · rw [gmid i j ij ig gj]; rfl
      · -- both after g : chi g fi fj = true, two swaps
        have i0 : 0 < i := hf.lt_iff_lt.mp (h0.trans gi)
        have i6 : i < 6 := lt_of_lt_of_le ij (by omega)
        have h1 : chi g (f i) (f j) = true :=
          sig_e (s.four h0 gi (hf ij)).1 (right i i6 gi).1 (all 0 i j i0 ij)
        rw [s.swap12 gi.ne (hf ij).ne (gi.trans (hf ij)).ne, h1]; rfl
  refine ⟨Fin.snoc f g, ?_, ?_⟩
  · intro a b
    refine Fin.lastCases ?_ (fun a => ?_) a <;> refine Fin.lastCases ?_ (fun b => ?_) b
    · simp
    · simp only [Fin.snoc_last, Fin.snoc_castSucc]; intro h; exact absurd h.symm (ne b)
    · simp only [Fin.snoc_last, Fin.snoc_castSucc]; intro h; exact absurd h (ne a)
    · simp only [Fin.snoc_castSucc]; intro h; rw [hf.injective h]
  · intro a b c
    refine Fin.lastCases ?_ (fun a => ?_) a <;> refine Fin.lastCases ?_ (fun b => ?_) b <;>
      refine Fin.lastCases ?_ (fun c => ?_) c
    all_goals simp only [Fin.snoc_last, Fin.snoc_castSucc]; intro h1 h2
    all_goals first
      | exact absurd h1 (lt_irrefl _)
      | exact absurd h2 (lt_irrefl _)
      | exact absurd h1 (not_lt_of_ge (Fin.le_last _))
      | exact absurd h2 (not_lt_of_ge (Fin.le_last _))
      | exact key _ _ (by simpa using h1)
      | exact all _ _ _ (by simpa using h1) (by simpa using h2)

/-- **Transitive case.**  At most 22 points, by Baek's theorem. -/
theorem Signs.card_le [Fintype V] (s : Signs chi)
    (noOct : ¬ ∃ e : Fin 8 → V, Function.Injective e ∧
      ∀ i j k, i < j → j < k → chi (e i) (e j) (e k) = true) : Fintype.card V ≤ 22 := by
  classical
  let C : Config V := ⟨fun x y z => chi x y z = true, fun _ _ _ => inferInstance⟩
  have cupAll {xs : List V} (h : C.Cup xs) : StrictMono xs.get ∧
      ∀ i j k, i < j → j < k → chi (xs.get i) (xs.get j) (xs.get k) = true := by
    have mono : StrictMono xs.get := by
      intro i j ij
      exact List.pairwise_iff_get.mp (List.isChain_iff_pairwise.mp h.1) i j ij
    refine ⟨mono, s.all xs.get mono ?_⟩
    intro i hi
    exact chain3_get (R := C.Cup3) h.2 i hi
  rw [← Finset.card_univ]
  apply ErdosSzekeres.Omission.Baek.capacity22 C
  · rintro ⟨l, ⟨cap, len⟩, -⟩
    match l, len with
    | [a, b, c, d], _ =>
      simp only [Config.Cap.cons3, Config.Cap.pair] at cap
      obtain ⟨ab, h1, bc, h2, cd⟩ := cap
      have := (s.four ab bc cd).2
      simp only [Config.Cap3, C, Bool.not_eq_true] at h1 h2
      simp [h1, h2] at this
  · rintro ⟨l1, l2, ⟨⟨len1, cap, len2, cup, hd, lst⟩, len⟩, -, -⟩
    obtain ⟨mono, all⟩ := cupAll cup
    match l1, len1 with
    | [a, b], _ =>
      have l8 : l2.length = 8 := by simp only [List.length_cons, List.length_nil] at len; omega
      refine noOct ⟨fun i => l2.get (i.cast l8.symm), ?_, ?_⟩
      · intro i j h; simpa using mono.injective h
      · intro i j k ij jk; exact all _ _ _ (by simpa using ij) (by simpa using jk)
    | [a, g, b], _ =>
      have l7 : l2.length = 7 := by simp only [List.length_cons, List.length_nil] at len; omega
      simp only [Config.Cap.cons3, Config.Cap.pair] at cap
      obtain ⟨ag, h1, gb⟩ := cap
      let f : Fin 7 → V := fun i => l2.get (i.cast l7.symm)
      have f0 : f 0 = a := by
        have : l2.head? = some a := by simpa using hd.symm
        rw [List.head?_eq_getElem?, List.getElem?_eq_getElem (by omega)] at this
        simpa [f] using this
      have f6 : f 6 = b := by
        have : l2.getLast? = some b := by simpa using lst.symm
        rw [List.getLast?_eq_getElem?, List.getElem?_eq_getElem (by omega)] at this
        simpa [f, l7] using this
      refine noOct (s.close f (fun i j h => mono (by simpa using h))
        (fun i j k ij jk => all _ _ _ (by simpa using ij) (by simpa using jk)) g (f0 ▸ ag) (f6 ▸ gb) ?_)
      rw [f0, f6]
      simpa only [Config.Cap3, C, Bool.not_eq_true] using h1
    | a :: g :: b :: d :: rest, _ =>
      simp only [Config.Cap.cons3] at cap
      obtain ⟨ab, h1, bc, h2, cd⟩ := cap
      have cd' : b < d := by
        have := cd.1; simp only [List.isChain_cons_cons] at this; exact this.1
      have := (s.four ab bc cd').2
      simp only [Config.Cap3, C, Bool.not_eq_true] at h1 h2
      simp [h1, h2] at this

end

end OneLetter
