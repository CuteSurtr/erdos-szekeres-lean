import OneLetter.Walk

/-!
# Theorem C'

`CondA` and `CondB` are the conditions 𝒜 and ℬ for a set of points with a linear order `lt` (the arrows `x => y`;
"no closed walk" and "one arrow per pair" are the statement that the arrows are a linear order), types `t`
(`true`: type 2) and coordinates `a`, `b` cut to `[0, k]`.
-/

namespace OneLetter

/-- A walk for the order `lt`: no type 1 follows a type 2. -/
def WalkR {V : Type*} (lt : V → V → Prop) (t : V → V → Bool) (f : ℕ → V) (l : ℕ) : Prop :=
  Ch lt (fun x y z => ¬ (t x y = true ∧ t y z = false)) f l

/-- What both conditions contain. -/
structure CondN {V : Type*} (lt : V → V → Prop) (t : V → V → Bool) (a b : V → ℕ) (k : ℕ) : Prop where
  order : IsStrictTotalOrder V lt
  inc1 : ∀ {x y : V}, lt x y → t x y = false → a x < a y ∨ (a x = 0 ∧ a y = 0)
  inc2 : ∀ {x y : V}, lt x y → t x y = true → b x < b y ∨ (b x = k ∧ b y = k)
  /-- every walk has at most 7 entries -/
  walk : ∀ {f : ℕ → V} {l : ℕ}, WalkR lt t f l → l ≤ 7
  /-- Lemma 7(i): no arrow of type 1 ends in the first entry of a 7-walk, none of type 2 starts in the last -/
  first : ∀ {f : ℕ → V}, WalkR lt t f 7 → ∀ x, lt x (f 0) → t x (f 0) = true
  last : ∀ {f : ℕ → V}, WalkR lt t f 7 → ∀ x, lt (f 6) x → t (f 6) x = false

/-- the conclusions of Lemma 6 and Lemma 8(i) for the 7-walk `f` from `p` to `r` -/
def Good {V : Type*} (lt : V → V → Prop) (t : V → V → Bool) (a b : V → ℕ) (f : ℕ → V) : Prop :=
  b (f 0) + 2 ≤ a (f 6) ∧ ∀ (u v : ℕ → V) (i j : ℕ), 1 ≤ i → WalkR lt t u i → WalkR lt t v j → u (i - 1) = f 0 →
    v 0 = f 6 → i + j ≤ 6

/-- **Condition 𝒜** -/
structure CondA {V : Type*} (lt : V → V → Prop) (t : V → V → Bool) (a b : V → ℕ) (k : ℕ) : Prop
    extends CondN lt t a b k where
  good : ∀ f, WalkR lt t f 7 → Good lt t a b f

/-- **Condition ℬ** -/
structure CondB {V : Type*} (lt : V → V → Prop) (t : V → V → Bool) (a b : V → ℕ) (k : ℕ) : Prop
    extends CondN lt t a b k where
  good : ∀ f g, WalkR lt t f 7 → lt (f 0) g → t (f 0) g = true → lt g (f 6) → t g (f 6) = false → Good lt t a b f
  /-- Proposition V(b) -/
  shared : ∀ (u v : ℕ → V) (g : V), WalkR lt t u 6 → WalkR lt t v 6 → lt (u 5) g → t (u 5) g = true → lt g (v 0) →
    t g (v 0) = false → False
  /-- Proposition V(c) -/
  balanced : ∀ f f' : ℕ → V, WalkR lt t f 7 → WalkR lt t f' 7 → a (f 6) ≤ b (f 0) + 1 → a (f' 6) ≤ b (f' 0) + 1 →
    b (f 0) < b (f' 0) → a (f 6) < a (f' 6) → False

section

variable {V : Type*} [LinearOrder V] {chi : V → V → V → Bool} {k : ℕ} {t : V → V → Bool} {a b : V → ℕ}
  (h : Lin (· < ·) chi k t a b) (noOct : ¬ Sys.HasOct chi)
include h noOct

theorem Lin.no_cons {f : ℕ → V} (w : Walk t f 7) {x : V} (xf : x < f 0) : t x (f 0) = true := by
  by_contra hn
  have := h.walk_le noOct (w.cons rfl xf (by simpa using hn)); omega

theorem Lin.no_snoc {f : ℕ → V} (w : Walk t f 7) {x : V} (xf : f 6 < x) : t (f 6) x = false := by
  by_contra hn
  have := h.walk_le noOct (w.snoc (by omega) rfl xf (by simpa using hn)); omega

/-- Proposition V(b), from (N) and (L) -/
theorem Lin.shared {u v : ℕ → V} {g : V} (wu : Walk t u 6) (wv : Walk t v 6) (ug : u 5 < g) (t1 : t (u 5) g = true)
    (gv : g < v 0) (t2 : t g (v 0) = false) : False := by
  have u0 : u 0 < u 5 := ch_strict wu (by omega) (by omega)
  have v5 : v 0 < v 5 := ch_strict wv (by omega) (by omega)
  have a1 : t (u 0) g = true := by
    by_contra hn
    have w1 := wv.cons rfl gv t2
    have := h.walk_le noOct (w1.cons (app_zero le_rfl) (u0.trans ug) (by simpa using hn)); omega
  have a2 : t g (v 5) = false := by
    by_contra hn
    have w1 := wu.snoc (by omega) rfl ug t1
    have := h.walk_le noOct (w1.snoc (by omega) (by simp [app]) (gv.trans v5) (by simpa using hn)); omega
  cases e : t (u 5) (v 0)
  · have w := wv.cons rfl (ug.trans gv) e
    have e0 : app (fun _ => u 5) 1 v 0 = u 5 := rfl
    have e6 : app (fun _ => u 5) 1 v 6 = v 5 := rfl
    have := h.ends noOct (f := app (fun _ => u 5) 1 v) w (g := g) (by rw [e0]; exact ug) (by rw [e6]; exact gv.trans v5)
      (by rw [e0]; exact t1) (by rw [e6]; exact a2) (i := 6) (j := 1) (by omega) wu (Ch.one (v 5)) (by rw [e0]) (by rw [e6])
    omega
  · have w := wu.snoc (by omega) rfl (ug.trans gv) e
    have e0 : app u 6 (fun _ => v 0) 0 = u 0 := rfl
    have e6 : app u 6 (fun _ => v 0) 6 = v 0 := rfl
    have := h.ends noOct (f := app u 6 fun _ => v 0) w (g := g) (by rw [e0]; exact u0.trans ug) (by rw [e6]; exact gv)
      (by rw [e0]; exact a1) (by rw [e6]; exact t2) (i := 1) (j := 6) (by omega) (Ch.one (u 0)) wv (by rw [e0]) (by rw [e6])
    omega

/-- Proposition V(c), from (N) and (L) -/
theorem Lin.balanced {f f' : ℕ → V} (w : Walk t f 7) (w' : Walk t f' 7) (h1 : a (f 6) ≤ b (f 0) + 1)
    (h2 : a (f' 6) ≤ b (f' 0) + 1) (hb : b (f 0) < b (f' 0)) (ha : a (f 6) < a (f' 6)) : False := by
  have pq : f 0 < f' 0 := by
    rcases lt_trichotomy (f 0) (f' 0) with q | q | q
    · exact q
    · rw [q] at hb; exact absurd hb (lt_irrefl _)
    · have := h.inc2 q (h.no_cons noOct w q); omega
  have rs : f 6 < f' 6 := by
    rcases lt_trichotomy (f 6) (f' 6) with q | q | q
    · exact q
    · rw [q] at ha; exact absurd ha (lt_irrefl _)
    · have := h.inc1 q (h.no_snoc noOct w' q); omega
  have t1 := h.no_cons noOct w' pq
  have t2 := h.no_snoc noOct w rs
  rcases lt_trichotomy (f 6) (f' 0) with q | q | q
  · have e1 := h.no_cons noOct w' q
    rw [h.no_snoc noOct w q] at e1; exact Bool.noConfusion e1
  · -- the walk `f` followed by the rest of `f'`
    have tail : Walk t (fun i => f' (i + 1)) 6 :=
      ⟨fun i hi => w'.1 (i + 1) (by omega), fun i hi => w'.2 (i + 1) (by omega)⟩
    have l5 := w.1 5 (by omega)
    have l0 := w'.1 0 (by omega)
    rw [← q] at l0
    by_cases c : t (f 5) (f 6) = true ∧ t (f 6) (f' 1) = false
    · exact h.shared noOct (u := f) (v := fun i => f' (i + 1)) (g := f 6)
        ⟨fun i hi => w.1 i (by omega), fun i hi => w.2 i (by omega)⟩ tail l5 c.1 l0 c.2
    · have := h.walk_le noOct (Ch.glue w tail (by omega) l0 (fun _ => c) fun _ => by
        have := w'.2 0 (by omega); rw [← q] at this; exact this)
      omega
  · cases e : t (f' 0) (f 6)
    · have := h.up' noOct w pq q t1 e; omega
    · have := h.up' noOct w' q rs e t2; omega

theorem Lin.condN : CondN (· < ·) t a b k where
  order := h.order
  inc1 := h.inc1
  inc2 := h.inc2
  walk := h.walk_le noOct
  first w _ hx := h.no_cons noOct w hx
  last w _ hx := h.no_snoc noOct w hx

theorem Lin.condB : CondB (· < ·) t a b k where
  toCondN := h.condN noOct
  good _ _ w pg t1 gr t2 := ⟨h.up' noOct w pg gr t1 t2, fun _ _ _ _ hi wu wv eu ev => h.ends noOct w pg gr t1 t2 hi wu wv eu ev⟩
  shared _ _ _ wu wv ug t1 gv t2 := h.shared noOct wu wv ug t1 gv t2
  balanced _ _ w w' h1 h2 hb ha := h.balanced noOct w w' h1 h2 hb ha

/-- If `o` receives only arrows of type 2 and sends only arrows of type 1, the other points satisfy 𝒜. -/
theorem Lin.condA {o : V} (ho : ∀ x, (x < o → t x o = true) ∧ (o < x → t o x = false)) :
    CondA (fun x y : {x // x ≠ o} => x.1 < y.1) (fun x y => t x.1 y.1) (fun x => a x.1) (fun x => b x.1) k := by
  have up {f : ℕ → {x // x ≠ o}} {l : ℕ} (w : WalkR (fun x y : {x // x ≠ o} => x.1 < y.1) (fun x y => t x.1 y.1) f l) :
      Walk t (fun i => (f i).1) l := ⟨w.1, w.2⟩
  refine
    { order :=
        { trichotomous := fun x y => by
            rcases lt_trichotomy x.1 y.1 with q | q | q
            · exact Or.inl q
            · exact Or.inr (Or.inl (Subtype.ext q))
            · exact Or.inr (Or.inr q)
          irrefl := fun x => lt_irrefl x.1
          trans := fun x y z => lt_trans }
      inc1 := h.inc1
      inc2 := h.inc2
      walk := fun w => h.walk_le noOct (up w)
      first := fun w x hx => h.no_cons noOct (up w) hx
      last := fun w x hx => h.no_snoc noOct (up w) hx
      good := fun f w => ?_ }
  have w' := up w
  have po : (f 0).1 < o := by
    rcases lt_trichotomy (f 0).1 o with q | q | q
    · exact q
    · exact absurd q (f 0).2
    · have e := h.no_cons noOct w' q; rw [(ho _).2 q] at e; exact Bool.noConfusion e
  have ro : o < (f 6).1 := by
    rcases lt_trichotomy (f 6).1 o with q | q | q
    · have e := h.no_snoc noOct w' q; rw [(ho _).1 q] at e; exact Bool.noConfusion e
    · exact absurd q (f 6).2
    · exact q
  have t1 := (ho _).1 po
  have t2 := (ho _).2 ro
  exact ⟨h.up' noOct w' po ro t1 t2, fun u v i j hi wu wv eu ev =>
    h.ends noOct w' po ro t1 t2 hi (up wu) (up wv) (congrArg Subtype.val eu) (congrArg Subtype.val ev)⟩

end

namespace CSys

variable {V : Type*} [LinearOrder V] {k : ℕ} (s : CSys V k)

/-- A walk with four entries that closes: its first entry `o` is the base. -/
def ClosedAt (o : V) : Prop := ∃ x y, s.toSys.Tri o x y ∧ s.ty o x = false ∧ s.ty y o = true

/-- the arrows `x => y` as a relation -/
def rel (x y : V) : Prop := x ≠ y ∧ s.arrow x y = true

/-- **Theorem C'.**  Cases 1 and 2: `o` is `rho` or the base of a closed walk, and the other points satisfy 𝒜.
Case 3: there is no closed walk, and all points satisfy ℬ. -/
theorem theoremC (noOct : ¬ Sys.HasOct s.chi) :
    (∃ o, ((s.e o = true ∧ s.g o = true) ∨ s.ClosedAt o) ∧
      CondA (fun x y : {x // x ≠ o} => s.rel x.1 y.1) (fun x y => s.ty x.1 y.1) (fun x => s.a x.1) (fun x => s.b x.1) k) ∨
    ((∀ o, ¬ s.ClosedAt o) ∧ CondB s.rel s.ty s.a s.b k) := by
  have apply {lt : V → V → Prop} {t : V → V → Bool} {a b : V → ℕ} (h : Lin lt s.chi k t a b) :
      CondB lt t a b k ∧ ∀ o, (∀ x, (lt x o → t x o = true) ∧ (lt o x → t o x = false)) →
        CondA (fun x y : {x // x ≠ o} => lt x.1 y.1) (fun x y => t x.1 y.1) (fun x => a x.1) (fun x => b x.1) k := by
    classical
    haveI := h.order
    exact ⟨@Lin.condB V (linearOrderOfSTO lt) _ _ _ _ _ h noOct,
      fun o ho => @Lin.condA V (linearOrderOfSTO lt) _ _ _ _ _ h noOct o ho⟩
  by_cases hr : ∃ o, s.e o = true ∧ s.g o = true
  · obtain ⟨o, he, hg⟩ := hr
    have base := s.toSys.isBase_of_rho he hg
    exact Or.inl ⟨o, Or.inl ⟨he, hg⟩, (apply (s.lin_of_no_tri fun x y z => s.toSys.no_tri_of_rho he hg)).2 o
      fun x => ⟨fun h => (base x h.1).1 h.2, fun h => (base x (Ne.symm h.1)).2 h.2⟩⟩
  by_cases hc : ∃ o, s.ClosedAt o
  · obtain ⟨o, x, y, tri, t1, t2⟩ := hc
    have ho := tri.isBase s.toSys t1 t2
    have L := (s.rep o ho).lin_of_no_tri fun x y z =>
      (s.rep o ho).toSys.no_tri_of_rho (o := o) (by simp [rep, Sys.rep]) (by simp [rep, Sys.rep])
    have base := (s.rep o ho).toSys.isBase_of_rho (o := o) (by simp [rep, Sys.rep]) (by simp [rep, Sys.rep])
    have A := (apply L).2 o fun x => ⟨fun h => (base x h.1).1 h.2, fun h => (base x (Ne.symm h.1)).2 h.2⟩
    refine Or.inl ⟨o, Or.inr ⟨x, y, tri, t1, t2⟩, ?_⟩
    have e1 : (fun x y : {x // x ≠ o} => x.1 ≠ y.1 ∧ (s.rep o ho).arrow x.1 y.1 = true) = fun x y => s.rel x.1 y.1 := by
      funext x y; simp [rel, Sys.arrow, rep, Sys.rep, x.2, y.2]
    have e2 : (fun x y : {x // x ≠ o} => (s.rep o ho).ty x.1 y.1) = fun x y => s.ty x.1 y.1 := by
      funext x y; simp [Sys.ty, rep, Sys.rep, x.2, y.2]
    have e3 : (fun x : {x // x ≠ o} => (s.rep o ho).a x.1) = fun x => s.a x.1 := by
      funext x; simp [rep, x.2]
    have e4 : (fun x : {x // x ≠ o} => (s.rep o ho).b x.1) = fun x => s.b x.1 := by
      funext x; simp [rep, x.2]
    rw [e1, e2, e3, e4] at A
    exact A
  · push_neg at hc
    refine Or.inr ⟨hc, (apply (s.lin_of_no_tri fun x y z tri => ?_)).1⟩
    obtain ⟨o, x, y, h', t1, t2⟩ := tri.exists_base
    exact hc o ⟨x, y, h', t1, t2⟩

end CSys

end OneLetter

#print axioms OneLetter.CSys.theoremC
