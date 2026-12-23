import OneLetter.Coord
import OneLetter.Order

/-!
# Walks in the linear form

A walk is an increasing sequence of points in which no type 1 follows a type 2.  Without eight points in convex position:
(N) a walk has at most 7 entries; (L) for a walk `p -> r` with 7 entries and a point `g` with `p => g` of type 2 and
`g => r` of type 1: `a r ≥ b p + 2`, and `i + j ≤ 6` for walks with `i` entries ending in `p` and `j` entries
starting in `r`.
-/

namespace OneLetter

/-- `f 0, ..., f (l-1)` is a chain for a relation on consecutive pairs and one on consecutive triples. -/
def Ch {V : Type*} (R : V → V → Prop) (T : V → V → V → Prop) (f : ℕ → V) (l : ℕ) : Prop :=
  (∀ i, i + 1 < l → R (f i) (f (i + 1))) ∧ ∀ i, i + 2 < l → T (f i) (f (i + 1)) (f (i + 2))

def app {V : Type*} (f : ℕ → V) (l : ℕ) (h : ℕ → V) : ℕ → V := fun i => if i < l then f i else h (i - l)

section chains

variable {V : Type*} {R R' : V → V → Prop} {T T' : V → V → V → Prop} {f h : ℕ → V} {l m : ℕ}

theorem Ch.mono (c : Ch R T f l) (hR : ∀ {x y}, R x y → R' x y) (hT : ∀ {x y z}, R x y → R y z → T x y z → T' x y z) :
    Ch R' T' f l :=
  ⟨fun i hi => hR (c.1 i hi), fun i hi => hT (c.1 i (by omega)) (c.1 (i + 1) (by omega)) (c.2 i hi)⟩

theorem Ch.one (x : V) : Ch R T (fun _ => x) 1 := ⟨fun i hi => by omega, fun i hi => by omega⟩

theorem Ch.glue (c : Ch R T f l) (d : Ch R T h m) (hl : 1 ≤ l) (e : R (f (l - 1)) (h 0))
    (e1 : 2 ≤ l → T (f (l - 2)) (f (l - 1)) (h 0)) (e2 : 2 ≤ m → T (f (l - 1)) (h 0) (h 1)) :
    Ch R T (app f l h) (l + m) := by
  constructor
  · intro i hi
    unfold app
    rcases lt_trichotomy (i + 1) l with h1 | h1 | h1
    · rw [if_pos (by omega), if_pos h1]; exact c.1 i h1
    · rw [if_pos (by omega), if_neg (by omega), h1, Nat.sub_self, show i = l - 1 by omega]; exact e
    · rw [if_neg (by omega), if_neg (by omega), show i + 1 - l = i - l + 1 by omega]; exact d.1 _ (by omega)
  · intro i hi
    unfold app
    by_cases h1 : i + 2 < l
    · rw [if_pos (by omega), if_pos (by omega), if_pos h1]; exact c.2 i h1
    by_cases h2 : i + 2 = l
    · rw [if_pos (by omega), if_pos (by omega), if_neg (by omega), h2, Nat.sub_self, show i = l - 2 by omega,
        show l - 2 + 1 = l - 1 by omega]
      exact e1 (by omega)
    by_cases h3 : i + 1 = l
    · rw [if_pos (by omega), if_neg (by omega), if_neg (by omega), h3, Nat.sub_self, show i + 2 - l = 1 by omega,
        show i = l - 1 by omega]
      exact e2 (by omega)
    · rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), show i + 1 - l = i - l + 1 by omega,
        show i + 2 - l = i - l + 2 by omega]
      exact d.2 _ (by omega)

theorem app_zero (hl : 1 ≤ l) : app f l h 0 = f 0 := by unfold app; rw [if_pos (by omega)]

theorem app_last (hm : 1 ≤ m) : app f l h (l + m - 1) = h (m - 1) := by
  unfold app; rw [if_neg (by omega), show l + m - 1 - l = m - 1 by omega]

end chains

section

variable {V : Type*} [LinearOrder V] {chi : V → V → V → Bool} {k : ℕ} {t : V → V → Bool} {a b : V → ℕ}

/-- A walk. -/
def Walk (t : V → V → Bool) (f : ℕ → V) (l : ℕ) : Prop :=
  Ch (· < ·) (fun x y z => ¬ (t x y = true ∧ t y z = false)) f l

/-- A walk with all arrows of type `s`. -/
def Mono (t : V → V → Bool) (s : Bool) (f : ℕ → V) (l : ℕ) : Prop :=
  Ch (fun x y => x < y ∧ t x y = s) (fun _ _ _ => True) f l

theorem Mono.walk {s : Bool} {f : ℕ → V} {l : ℕ} (h : Mono t s f l) : Walk t f l := by
  refine h.mono (fun h => h.1) fun h1 h2 _ h3 => ?_
  rw [h1.2, h2.2] at h3
  exact Bool.noConfusion (h3.1.symm.trans h3.2)

/-- Append an arrow of type 2. -/
theorem Walk.snoc {f : ℕ → V} {l : ℕ} (h : Walk t f l) (hl : 1 ≤ l) {x y : V} (e : f (l - 1) = x) (xy : x < y)
    (ty : t x y = true) : Walk t (app f l fun _ => y) (l + 1) := by
  subst e
  exact h.glue (Ch.one y) hl xy (fun _ h => by rw [ty] at h; exact Bool.noConfusion h.2) (fun h => by omega)

/-- Put an arrow of type 1 in front. -/
theorem Walk.cons {f : ℕ → V} {l : ℕ} (h : Walk t f l) {x y : V} (e : f 0 = y) (xy : x < y)
    (ty : t x y = false) : Walk t (app (fun _ => x) 1 f) (1 + l) := by
  subst e
  exact (Ch.one x).glue h le_rfl xy (fun h => by omega) (fun _ h => by rw [ty] at h; exact Bool.noConfusion h.1)

/-- A walk of type 1 that ends in `z` followed by a walk of type 2 that starts in `z`. -/
theorem Mono.join {f h : ℕ → V} {i j : ℕ} (c : Mono t false f (i + 1)) (d : Mono t true h (j + 1)) (e : f i = h 0) :
    Walk t (app f i h) (i + (j + 1)) := by
  rcases Nat.eq_zero_or_pos i with rfl | hi
  · have : app f 0 h = h := by funext n; simp [app]
    rw [this, Nat.zero_add]; exact d.walk
  · have c' : Walk t f i := ⟨fun n hn => (c.1 n (by omega)).1, fun n hn => c.walk.2 n (by omega)⟩
    have last := c.1 (i - 1) (by omega)
    rw [show i - 1 + 1 = i by omega, e] at last
    refine c'.glue d.walk hi last.1 (fun _ h => ?_) (fun _ h => ?_)
    · rw [last.2] at h
      have := (c.1 (i - 2) (by omega)).2
      rw [show i - 2 + 1 = i - 1 by omega] at this
      rw [this] at h; exact Bool.noConfusion h.1
    · rw [last.2] at h; exact Bool.noConfusion h.1

variable (h : Lin (· < ·) chi k t a b)
include h

theorem Lin.signs : Signs chi := ⟨h.swap12, h.swap23, h.four⟩

theorem Lin.positive {f : ℕ → V} {l : ℕ} (w : Walk t f l) : Ch (· < ·) (fun x y z => chi x y z = true) f l :=
  w.mono (fun h => h) h.pos

omit h in
theorem ch_strict {T : V → V → V → Prop} {f : ℕ → V} {l : ℕ} (c : Ch (· < ·) T f l) {i j : ℕ} (ij : i < j) (jl : j < l) :
    f i < f j := by
  induction j, ij using Nat.le_induction with
  | base => exact c.1 i jl
  | succ j hj ih => exact (ih (by omega)).trans (c.1 j jl)

omit h in
theorem ch_all (s : Signs chi) {f : ℕ → V} {l : ℕ} (c : Ch (· < ·) (fun x y z => chi x y z = true) f l) :
    ∀ i j k : Fin l, i < j → j < k → chi (f i) (f j) (f k) = true :=
  s.all (fun i : Fin l => f i) (fun i j ij => ch_strict c ij j.isLt) fun i hi => c.2 i hi

omit h in
theorem ch_le (s : Signs chi) (noOct : ¬ Sys.HasOct chi) {f : ℕ → V} {l : ℕ}
    (c : Ch (· < ·) (fun x y z => chi x y z = true) f l) : l ≤ 7 := by
  by_contra hl
  refine noOct ⟨fun i => f i, fun i j e => ?_, fun i j m ij jm => ?_⟩
  · rcases lt_trichotomy i j with q | q | q
    · exact absurd e (ch_strict c q (by omega)).ne
    · exact q
    · exact absurd e.symm (ch_strict c q (by omega)).ne
  · exact ch_all s c ⟨i, by omega⟩ ⟨j, by omega⟩ ⟨m, by omega⟩ ij jm

/-- **Condition (N)** (Lemma 4). -/
theorem Lin.walk_le (noOct : ¬ Sys.HasOct chi) {f : ℕ → V} {l : ℕ} (w : Walk t f l) : l ≤ 7 :=
  ch_le h.signs noOct (h.positive w)

/-- Lemma 6, first part: the triple `p g r` is positive. -/
theorem Lin.close (noOct : ¬ Sys.HasOct chi) {f : ℕ → V} (w : Walk t f 7) {g : V} (pg : f 0 < g) (gr : g < f 6) :
    chi (f 0) g (f 6) = true := by
  by_contra hn
  have c := h.positive w
  exact noOct (h.signs.close (fun i => f i) (fun i j ij => ch_strict c ij j.isLt) (ch_all h.signs c) g pg gr
    (by simpa using hn))

/-- **Condition (L)**, second part (Lemma 6). -/
theorem Lin.up' (noOct : ¬ Sys.HasOct chi) {f : ℕ → V} (w : Walk t f 7) {g : V} (pg : f 0 < g) (gr : g < f 6)
    (t1 : t (f 0) g = true) (t2 : t g (f 6) = false) : b (f 0) + 2 ≤ a (f 6) :=
  h.up pg gr t1 t2 (h.close noOct w pg gr)

/-- **Condition (L)**, first part (Lemma 8(i)). -/
theorem Lin.ends (noOct : ¬ Sys.HasOct chi) {f : ℕ → V} (w : Walk t f 7) {g : V} (pg : f 0 < g) (gr : g < f 6)
    (t1 : t (f 0) g = true) (t2 : t g (f 6) = false) {u v : ℕ → V} {i j : ℕ} (hi : 1 ≤ i) (wu : Walk t u i)
    (wv : Walk t v j) (eu : u (i - 1) = f 0) (ev : v 0 = f 6) : i + j ≤ 6 := by
  have c := h.positive wu
  have d := h.positive (wv.cons ev gr t2)
  have := c.glue d hi (by rw [eu, app_zero le_rfl]; exact pg)
    (fun hi => by
      rw [eu, app_zero le_rfl]
      have := wu.1 (i - 2) (by omega)
      rw [show i - 2 + 1 = i - 1 by omega, eu] at this
      exact h.pos this pg (fun h => by rw [t1] at h; exact Bool.noConfusion h.2))
    (fun hj => by
      rw [eu, app_zero le_rfl]
      simp only [app, Nat.lt_irrefl, if_false, Nat.sub_self, ev]
      exact h.close noOct w pg gr)
  have := ch_le h.signs noOct this
  omega

end

/-! ### Levels -/

section level

variable {V : Type*} [Fintype V] {R : V → V → Prop}

/-- The largest number of steps of an `R`-chain that ends in `x`. -/
noncomputable def lev (wf : WellFounded R) : V → ℕ := by
  classical exact wf.fix fun x ih => Finset.univ.sup fun y => if h : R y x then ih y h + 1 else 0

theorem lev_eq (wf : WellFounded R) [DecidableRel R] (x : V) :
    lev wf x = Finset.univ.sup fun y => if R y x then lev wf y + 1 else 0 := by
  unfold lev; rw [wf.fix_eq]
  refine Finset.sup_congr rfl fun y _ => ?_
  by_cases h : R y x <;> simp [h]

theorem lev_lt (wf : WellFounded R) {x y : V} (h : R y x) : lev wf y < lev wf x := by
  classical
  rw [lev_eq wf x]
  have := Finset.le_sup (f := fun y => if R y x then lev wf y + 1 else 0) (Finset.mem_univ y)
  simp only [h, if_true] at this; omega

theorem lev_pred (wf : WellFounded R) {x : V} (h : lev wf x ≠ 0) : ∃ y, R y x ∧ lev wf y + 1 = lev wf x := by
  classical
  obtain ⟨y, _, hy⟩ := Finset.exists_mem_eq_sup Finset.univ ⟨x, Finset.mem_univ x⟩
    fun y => if R y x then lev wf y + 1 else 0
  rw [← lev_eq wf x] at hy
  by_cases r : R y x
  · exact ⟨y, r, by rw [hy]; simp [r]⟩
  · simp [r] at hy; exact absurd hy h

end level

section labels

variable {V : Type*} [LinearOrder V] [Fintype V] (t : V → V → Bool)

theorem wf1 : WellFounded fun y x : V => y < x ∧ t y x = false :=
  Subrelation.wf (fun h => h.1) (wellFounded_lt (α := V))

theorem wf2 : WellFounded fun y x : V => x < y ∧ t x y = true :=
  Subrelation.wf (fun h => h.1) (wellFounded_gt (α := V))

/-- `al x + 1` is the number of entries of the longest walk of type 1 that ends in `x`. -/
noncomputable def al : V → ℕ := lev (wf1 t)

/-- `be x + 1` is the number of entries of the longest walk of type 2 that starts in `x`. -/
noncomputable def be : V → ℕ := lev (wf2 t)

variable {t}

theorem al_lt {x y : V} (xy : x < y) (h : t x y = false) : al t x < al t y := lev_lt (wf1 t) ⟨xy, h⟩

theorem be_lt {x y : V} (xy : x < y) (h : t x y = true) : be t y < be t x := lev_lt (wf2 t) ⟨xy, h⟩

theorem al_pred {x : V} (h : al t x ≠ 0) : ∃ y, y < x ∧ t y x = false ∧ al t y + 1 = al t x := by
  obtain ⟨y, hy, e⟩ := lev_pred (wf1 t) h; exact ⟨y, hy.1, hy.2, e⟩

theorem be_succ {x : V} (h : be t x ≠ 0) : ∃ y, x < y ∧ t x y = true ∧ be t y + 1 = be t x := by
  obtain ⟨y, hy, e⟩ := lev_pred (wf2 t) h; exact ⟨y, hy.1, hy.2, e⟩

theorem al_walk (n : ℕ) : ∀ x : V, al t x = n → ∃ f, Mono t false f (n + 1) ∧ f n = x := by
  induction n with
  | zero => exact fun x _ => ⟨fun _ => x, Ch.one x, rfl⟩
  | succ n ih =>
    intro x hx
    obtain ⟨y, yx, ty, e⟩ := al_pred (t := t) (x := x) (by omega)
    obtain ⟨f, w, hf⟩ := ih y (by omega)
    refine ⟨app f (n + 1) fun _ => x, w.glue (Ch.one x) (by omega) (by simpa [hf] using ⟨yx, ty⟩) (fun _ => trivial)
      (fun _ => trivial), by simp [app]⟩

theorem be_walk (n : ℕ) : ∀ x : V, be t x = n → ∃ f, Mono t true f (n + 1) ∧ f 0 = x := by
  induction n with
  | zero => exact fun x _ => ⟨fun _ => x, Ch.one x, rfl⟩
  | succ n ih =>
    intro x hx
    obtain ⟨y, yx, ty, e⟩ := be_succ (t := t) (x := x) (by omega)
    obtain ⟨f, w, hf⟩ := ih y (by omega)
    refine ⟨app (fun _ => x) 1 f, ?_, app_zero le_rfl⟩
    rw [Nat.add_comm (n + 1) 1]
    exact (Ch.one x).glue w le_rfl (by simpa [hf] using ⟨yx, ty⟩) (fun _ => trivial) (fun _ => trivial)

/-- Lemma L(iii). -/
theorem al_add_be {chi : V → V → V → Bool} {k : ℕ} {a b : V → ℕ} (h : Lin (· < ·) chi k t a b)
    (noOct : ¬ Sys.HasOct chi) (x : V) : al t x + be t x ≤ 6 := by
  obtain ⟨f, c, hf⟩ := al_walk (t := t) _ x rfl
  obtain ⟨g, d, hg⟩ := be_walk (t := t) _ x rfl
  have := h.walk_le noOct (c.join d (hf.trans hg.symm))
  omega

/-- Lemma L(ii). -/
theorem label_inj {x y : V} (h1 : al t x = al t y) (h2 : be t x = be t y) : x = y := by
  rcases lt_trichotomy x y with h | h | h
  · cases e : t x y
    · have := al_lt h e; omega
    · have := be_lt h e; omega
  · exact h
  · cases e : t y x
    · have := al_lt h e; omega
    · have := be_lt h e; omega

end labels

end OneLetter
