import Typed.Count

/-!
# Interval systems (Theorem 3 and its Corollary, with arbitrary kill sets)

Abstract part. Points have types, edges have classes. `V e t` is a necessary condition on the type of the first point of an
edge of class `e`, `Y e t` one on the second point. A class has a label `lb e` (height form: cell `(5 - a, 7 - b)`), and the
labels grow along caps and cups (`Classes`).

A system is given by two sets of classes `KV`, `KY`. `Dead t`: some `e ∈ KV` has `V e t` or some `e ∈ KY` has `Y e t`.
`Fits t w`: every class outside `KY` with `V e t` has its label in the down-set of `w`, every class outside `KV` with `Y e t` has
its label outside. So the down-set of `w` lies between `Dmin t` and `Dmax t`.

`interval_system`: points of types that are not dead, each with any word that fits, form a labelled system of the root box.
`interval_row`: a weight `a` on words that is bounded by `m` on labelled systems gives the row `∑ v, g v ≤ m`, where `g v` is
at most `a w` for some fitting `w`, and `0` for the dead types. Every row may use its own `KV`, `KY`.

Real point sets (`real_classes`). The class of an edge `u v` is `(p, q, ps, qs, k, ks)`: `p`, `q` edges of a longest cap and cup
that start with `u v`; `ps`, `qs` the same for chains that end with `u v`; `k`: `p = 5` and `u ∈ K ∪ V`; `ks`: `ps = 5` and `v` is in
`K ∪ V` of the mirror image. The type of a point is the pair of its words and the pair of its kinds.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets ErdosSzekeres.Omission.ResidualRanks
  L13.WordDeletion ES301Rows ES8H3

namespace TwoCase.Typed

variable {n : ℕ}

/-! ### The abstract theorem -/

section Abstract

variable {τ ε : Type*}

structure Classes (c : Configuration n) (ty : Fin n → τ) (cl : Fin n → Fin n → ε) (V Y : ε → τ → Prop) (lb : ε → ℕ × ℕ) :
    Prop where
  fst {u v} : u < v → V (cl u v) (ty u)
  snd {u v} : u < v → Y (cl u v) (ty v)
  cap {u v z : Fin n} : u < v → v < z → c.cup u v z = false → (lb (cl u v)).1 < (lb (cl v z)).1
  cup {u v z : Fin n} : u < v → v < z → c.cup u v z = true → (lb (cl u v)).2 < (lb (cl v z)).2

/-- The types that the kill sets delete. -/
def Dead (V Y : ε → τ → Prop) (KV KY : ε → Prop) (t : τ) : Prop := (∃ e, KV e ∧ V e t) ∨ ∃ e, KY e ∧ Y e t

/-- The word `w` is allowed for the type `t`. -/
structure Fits (V Y : ε → τ → Prop) (lb : ε → ℕ × ℕ) (KV KY : ε → Prop) (t : τ) (w : List ℕ) : Prop where
  word : IsWord 5 6 w
  lo e : ¬ KY e → V e t → hgt w (lb e).1 < (lb e).2
  hi e : ¬ KV e → Y e t → (lb e).2 ≤ hgt w (lb e).1

variable {c : Configuration n} {ty : Fin n → τ} {cl : Fin n → Fin n → ε} {V Y : ε → τ → Prop} {lb : ε → ℕ × ℕ}

/-- **Theorem 3.** -/
theorem interval_system (H : Classes c ty cl V Y lb) (KV KY : ε → Prop) (T : Finset (Fin n)) (w : Fin n → List ℕ)
    (hd : ∀ v ∈ T, ¬ Dead V Y KV KY (ty v)) (hw : ∀ v ∈ T, Fits V Y lb KV KY (ty v) (w v)) :
    LSys (restrict c T) 5 6 (fun v => w (T.orderEmbOfFin rfl v))
      (fun u v => lb (cl (T.orderEmbOfFin rfl u) (T.orderEmbOfFin rfl v))) := by
  have m := (T.orderEmbOfFin rfl).strictMono
  have mem (v) := T.orderEmbOfFin_mem rfl v
  have key {u v : Fin n} (hu : u ∈ T) (hv : v ∈ T) (uv : u < v) : ¬ KV (cl u v) ∧ ¬ KY (cl u v) :=
    ⟨fun h => hd u hu (.inl ⟨_, h, H.fst uv⟩), fun h => hd v hv (.inr ⟨_, h, H.snd uv⟩)⟩
  refine ⟨fun v => (hw _ (mem v)).word, fun uv => ?_, fun uv => ?_, ?_, ?_⟩
  · exact (hw _ (mem _)).lo _ (key (mem _) (mem _) (m uv)).2 (H.fst (m uv))
  · exact (hw _ (mem _)).hi _ (key (mem _) (mem _) (m uv)).1 (H.snd (m uv))
  · intro u v z uv vz h; rw [restrict_cup] at h; exact H.cap (m uv) (m vz) h
  · intro u v z uv vz h; rw [restrict_cup] at h; exact H.cup (m uv) (m vz) h

/-- The same in the form that `WindowCap` uses. -/
theorem interval_admissible (H : Classes c ty cl V Y lb) (KV KY : ε → Prop) (T : Finset (Fin n)) (w : Fin n → List ℕ)
    (hd : ∀ v ∈ T, ¬ Dead V Y KV KY (ty v)) (hw : ∀ v ∈ T, Fits V Y lb KV KY (ty v) (w v)) :
    Admissible (· < ·) (fun u v z : Fin T.card => (restrict c T).cup u v z = false)
      (fun u v z : Fin T.card => (restrict c T).cup u v z = true)
      (fun v => L13.Boundary.path 5 6 (hgt (w (T.orderEmbOfFin rfl v)))) 5 6
      (fun u v => ((lb (cl (T.orderEmbOfFin rfl u) (T.orderEmbOfFin rfl v))).1 + 1,
        (lb (cl (T.orderEmbOfFin rfl u) (T.orderEmbOfFin rfl v))).2)) :=
  (interval_system H KV KY T w hd hw).admissible

/-- What a row with weight `a` gives a type. -/
def Gives (V Y : ε → τ → Prop) (lb : ε → ℕ × ℕ) (KV KY : ε → Prop) (a : List ℕ → ℕ) (t : τ) (g : ℕ) : Prop :=
  g = 0 ∨ ¬ Dead V Y KV KY t ∧ ∃ w, Fits V Y lb KV KY t w ∧ g ≤ a w

/-- **Corollary (interval rows).** -/
theorem interval_row (H : Classes c ty cl V Y lb) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (KV KY : ε → Prop)
    {a : List ℕ → ℕ} {m : ℕ} (ha : WValid a m) {g : Fin n → ℕ} (hg : ∀ v, Gives V Y lb KV KY a (ty v) (g v)) :
    ∑ v, g v ≤ m := by
  classical
  let T : Finset (Fin n) := Finset.univ.filter fun v => g v ≠ 0
  have h (v) (hv : v ∈ T) : ¬ Dead V Y KV KY (ty v) ∧ ∃ w, Fits V Y lb KV KY (ty v) w ∧ g v ≤ a w :=
    (hg v).resolve_left (Finset.mem_filter.mp hv).2
  let w : Fin n → List ℕ := fun v => if hv : v ∈ T then (h v hv).2.choose else []
  have hw (v) (hv : v ∈ T) : Fits V Y lb KV KY (ty v) (w v) ∧ g v ≤ a (w v) := by
    simp only [w, dif_pos hv]; exact (h v hv).2.choose_spec
  calc ∑ v, g v = ∑ v ∈ T, g v := (Finset.sum_filter_ne_zero _).symm
    _ ≤ ∑ v ∈ T, a (w v) := Finset.sum_le_sum fun v hv => (hw v hv).2
    _ ≤ m := ha n c T w _ oct (interval_system H KV KY T w (fun v hv => (h v hv).1) fun v hv => (hw v hv).1)

end Abstract

/-- A valid family as a weight. -/
theorem weight_of_valid {F : List ℕ → Bool} {m : ℕ} (h : Valid 5 6 F m) : WValid (fun w => bif F w then 1 else 0) m := by
  classical
  intro n c T g f oct S
  refine le_trans (le_of_eq ?_) (h.countOn oct T S)
  rw [Finset.card_filter]
  exact Finset.sum_congr rfl fun v _ => by cases hF : F (g v) <;> simp [hF]

/-! ### Edge classes of a real point set -/

structure Cls where
  p : ℕ
  q : ℕ
  ps : ℕ
  qs : ℕ
  k : Bool
  ks : Bool

/-- The class of the edge in the mirror image. -/
def Cls.mir (e : Cls) : Cls := ⟨e.ps, e.qs, e.p, e.q, e.ks, e.k⟩

/-- The 327 classes. -/
structure Cls.Ok (e : Cls) : Prop where
  p1 : 1 ≤ e.p
  s1 : 1 ≤ e.ps
  p6 : e.p + e.ps ≤ 6
  q1 : 1 ≤ e.q
  t1 : 1 ≤ e.qs
  q7 : e.q + e.qs ≤ 7
  hk : e.k = true → e.p = 5 ∧ e.q = 1
  hs : e.ks = true → e.ps = 5 ∧ e.qs = 1

/-- Root label. -/
def Cls.lb (e : Cls) : ℕ × ℕ := (5 - e.p, 7 - e.q)

def Kind.kv : Kind → Bool
  | .K | .V => true
  | _ => false

/-- First point of the edge, outgoing word and kind: the label is in the down-set. -/
def FstA (e : Cls) (w : List ℕ) (k : Kind) : Prop := hgt w (5 - e.p) < 7 - e.q ∧ (e.p = 5 → e.k = k.kv)

/-- Second point of the edge, outgoing word and kind: the label is not in the down-set, the chains go on. -/
def SndA (e : Cls) (w : List ℕ) (k : Kind) : Prop :=
  7 - e.q ≤ hgt w (5 - e.p) ∧ (e.p = 1 ∨ hgt w (6 - e.p) < 6) ∧ (e.q = 1 ∨ hgt w 4 < 8 - e.q) ∧ (e.k = true → k = .L)

/-- Type of a point: incoming and outgoing word, kind in the set and in its mirror image. -/
structure PType where
  i : List ℕ
  o : List ℕ
  k : Kind
  ks : Kind

def condV (e : Cls) (t : PType) : Prop := e.Ok ∧ FstA e t.o t.k ∧ SndA e.mir t.i t.ks
def condY (e : Cls) (t : PType) : Prop := e.Ok ∧ SndA e t.o t.k ∧ FstA e.mir t.i t.ks

noncomputable def ptype (c : Configuration n) (kd kd' : Fin n → Kind) (v : Fin n) : PType :=
  ⟨inWord c v, rootWord c v, kd v, kd' v.rev⟩

noncomputable def cls (c : Configuration n) (kd kd' : Fin n → Kind) (u v : Fin n) : Cls where
  p := rank n c.cup false u v - 1
  q := rank n c.cup true u v - 1
  ps := rank n (horizReflect c).cup false v.rev u.rev - 1
  qs := rank n (horizReflect c).cup true v.rev u.rev - 1
  k := decide (rank n c.cup false u v = 6) && (kd u).kv
  ks := decide (rank n (horizReflect c).cup false v.rev u.rev = 6) && (kd' v.rev).kv

/-- A chain that starts with `u v` goes on from `v`, with the colour of its first triple. -/
theorem next_col {cup : ℕ → ℕ → ℕ → Bool} {col : Bool} {u v m : ℕ} (uv : u < v) (vn : v < n) (hm : 2 ≤ m)
    (h : m + 1 ≤ rank n cup col u v) : ∃ z, v < z ∧ z < n ∧ m ≤ rank n cup col v z ∧ cup u v z = col := by
  have p := truncate (rank_attained n cup col u v uv vn) (m + 1) (by omega) h
  generalize hl : m + 1 = l at p
  cases p with
  | pair => omega
  | @step _ _ w len path _ same =>
    have b := path_bounds path
    exact ⟨w, b.2.2.1, b.2.2.2, by have := rank_ge path; omega, same⟩

/-- Longest chains on both sides of one edge join. -/
theorem edge_glue (c : Configuration n) {col : Bool} {u v : Fin n} (uv : u < v) :
    ∃ a b, a < b ∧ b < n ∧
      rank n (horizReflect c).cup col v.rev u.rev + rank n c.cup col u v ≤ rank n c.cup col a b + 2 := by
  have uv' : u.val < v.val := uv
  have vu : v.rev.val < u.rev.val := by simp only [Fin.val_rev]; omega
  have t := rank_two (cup := (horizReflect c).cup) (col := col) vu u.rev.isLt
  by_cases h : rank n (horizReflect c).cup col v.rev u.rev = 2
  · exact ⟨u, v, uv', v.isLt, by omega⟩
  · obtain ⟨z, uz, zn, hz, same⟩ := next_col (cup := (horizReflect c).cup) (col := col)
      (m := rank n (horizReflect c).cup col v.rev u.rev - 1) vu u.rev.isLt (by omega) (by omega)
    rw [horizReflect_cup_nat c v.rev.isLt u.rev.isLt zn, show n - 1 - u.rev.val = u.val by simp only [Fin.val_rev]; omega,
      show n - 1 - v.rev.val = v.val by simp only [Fin.val_rev]; omega] at same
    obtain ⟨a, b, ab, bn, g⟩ := glue_rank c uz zn uv' v.isLt same
    exact ⟨a, b, ab, bn, by omega⟩

section Real

/-- One side of an edge `u v`: conditions on the outgoing words and kinds. -/
theorem side {c : Configuration n} (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) {kd : Fin n → Kind}
    (t : Typing c kd) {u v : Fin n} (uv : u < v) {e : Cls} (hp : e.p = rank n c.cup false u v - 1)
    (hq : e.q = rank n c.cup true u v - 1) (hk : e.k = (decide (rank n c.cup false u v = 6) && (kd u).kv)) :
    1 ≤ e.p ∧ e.p ≤ 5 ∧ 1 ≤ e.q ∧ e.q ≤ 6 ∧ (e.k = true → e.p = 5 ∧ e.q = 1) ∧ FstA e (rootWord c u) (kd u) ∧
      SndA e (rootWord c v) (kd v) := by
  have uv' : u.val < v.val := uv
  have S := root_system c nc oct
  have s := S.source uv
  have g := S.target uv
  have r1 := start_rank_lt_cap7 c nc uv' v.isLt
  have r2 := start_rank_lt_cup8 c oct uv' v.isLt
  have t1 := rank_two (cup := c.cup) (col := false) uv' v.isLt
  have t2 := rank_two (cup := c.cup) (col := true) uv' v.isLt
  have l1 : (outLabel c u v).1 - 1 = 5 - e.p := by simp only [outLabel]; omega
  have l2 : (outLabel c u v).2 = 7 - e.q := by simp only [outLabel]; omega
  simp only [l1, l2] at s g
  have kq : e.k = true → e.p = 5 ∧ e.q = 1 := by
    intro h
    rw [hk, Bool.and_eq_true, decide_eq_true_eq] at h
    have p5 : e.p = 5 := by omega
    have o := t.ok u
    have h5 : hgt (rootWord c u) 0 = 5 := by
      cases hu : kd u <;> simp only [hu, Kind.kv] at h o
      · simp at h
      · simp only [kindOK, Bool.and_eq_true, Nat.beq_eq] at o; exact o.1.1
      · simp only [kindOK, Bool.and_eq_true, Nat.beq_eq] at o; exact o.1.1
      · simp at h
    rw [p5, Nat.sub_self, h5] at s
    exact ⟨p5, by omega⟩
  refine ⟨by omega, by omega, by omega, by omega, kq, ⟨s, fun h => ?_⟩, g, ?_, ?_, fun h => ?_⟩
  · rw [hk, decide_eq_true (by omega : rank n c.cup false u v = 6), Bool.true_and]
  · by_cases h : e.p = 1
    · exact .inl h
    · obtain ⟨z, vz, zn, hz⟩ := next (m := e.p) uv' v.isLt (by omega) (by omega : e.p + 1 ≤ rank n c.cup false u v)
      exact .inr ((lt_out c v (by omega) (by omega) le_rfl).mpr
        ⟨z, vz, zn, by omega, by have := rank_two (cup := c.cup) (col := true) vz zn; omega⟩)
  · by_cases h : e.q = 1
    · exact .inl h
    · obtain ⟨z, vz, zn, hz⟩ := next (m := e.q) uv' v.isLt (by omega) (by omega : e.q + 1 ≤ rank n c.cup true u v)
      exact .inr ((lt_out c v (by omega) (by omega) (by omega)).mpr
        ⟨z, vz, zn, by have := rank_two (cup := c.cup) (col := false) vz zn; omega, by omega⟩)
  · rw [hk, Bool.and_eq_true, decide_eq_true_eq] at h
    refine t.lock.seam uv (by simp only [lab]; omega) ?_
    cases hu : kd u <;> simp [hu, Kind.kv] at h ⊢

/-- **E1 to E4.** The classes and types of a real point set satisfy the hypotheses of `interval_system`. -/
theorem real_classes {c : Configuration n} (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {kd kd' : Fin n → Kind} (t : Typing c kd) (t' : Typing (horizReflect c) kd') :
    Classes c (ptype c kd kd') (cls c kd kd') condV condY Cls.lb := by
  have nc' : ¬ (horizReflect c).HasCap 7 := fun h => nc ((horizReflect_hasCap_iff c).mp h)
  have oct' := horizReflect_no_gon c oct
  have E {u v : Fin n} (uv : u < v) : condV (cls c kd kd' u v) (ptype c kd kd' u) ∧
      condY (cls c kd kd' u v) (ptype c kd kd' v) := by
    have A := side nc oct t uv (e := cls c kd kd' u v) rfl rfl rfl
    have B := side nc' oct' t' (Fin.rev_lt_rev.mpr uv) (e := (cls c kd kd' u v).mir) rfl rfl rfl
    simp only [rootWord_mirror] at B
    obtain ⟨a, b, ab, bn, g1⟩ := edge_glue c (col := false) uv
    obtain ⟨a', b', ab', bn', g2⟩ := edge_glue c (col := true) uv
    have r1 := start_rank_lt_cap7 c nc ab bn
    have r2 := start_rank_lt_cup8 c oct ab' bn'
    have ok : (cls c kd kd' u v).Ok := by
      refine ⟨A.1, B.1, ?_, A.2.2.1, B.2.2.1, ?_, A.2.2.2.2.1, B.2.2.2.2.1⟩
      · have := A.1; have := B.1; simp only [cls, Cls.mir] at *; omega
      · have := A.2.2.1; have := B.2.2.1; simp only [cls, Cls.mir] at *; omega
    exact ⟨⟨ok, A.2.2.2.2.2.1, B.2.2.2.2.2.2⟩, ⟨ok, A.2.2.2.2.2.2, B.2.2.2.2.2.1⟩⟩
  refine ⟨fun uv => (E uv).1, fun uv => (E uv).2, fun {u v z} uv vz h => ?_, fun {u v z} uv vz h => ?_⟩
  · have g := rank_growth n c.cup false _ _ _ (show u.val < v.val from uv) (show v.val < z.val from vz) z.isLt h
    have := (E uv).1.1.p6; have := (E vz).1.1.p1; have := (E uv).1.1.s1
    simp only [Cls.lb, cls] at *; omega
  · have g := rank_growth n c.cup true _ _ _ (show u.val < v.val from uv) (show v.val < z.val from vz) z.isLt h
    have := (E uv).1.1.q7; have := (E vz).1.1.q1; have := (E uv).1.1.t1
    simp only [Cls.lb, cls] at *; omega

end Real

end TwoCase.Typed

#print axioms TwoCase.Typed.interval_system
#print axioms TwoCase.Typed.interval_admissible
#print axioms TwoCase.Typed.interval_row
#print axioms TwoCase.Typed.real_classes
