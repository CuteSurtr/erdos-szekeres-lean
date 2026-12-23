import Mathlib.Tactic

/-! Simultaneous deletion of any prescribed letters in a family of Ferrers words.
A right step is true and a down step is false. Cuts count preceding letters. -/

namespace L13.WordDeletion

variable {V : Type*}

inductive Slot (V : Type*) where
  | fixed (bit : Bool)
  | keep (bit : V → Bool)

namespace Slot

def read (v : V) : Slot V → Bool
  | .fixed b => b
  | .keep f => f v

def retain (v : V) : Slot V → Option Bool
  | .fixed _ => none
  | .keep f => some (f v)

def isFixed (bit : Bool) : Slot V → Bool
  | .fixed b => b == bit
  | .keep _ => false

def isKept : Slot V → Bool
  | .fixed _ => false
  | .keep _ => true

end Slot

abbrev word (w : List (Slot V)) (v : V) := w.map (Slot.read v)
abbrev shortened (w : List (Slot V)) (v : V) := w.filterMap (Slot.retain v)
abbrev fixed (w : List (Slot V)) (b : Bool) := w.countP (Slot.isFixed b)
abbrev cut (w : List (Slot V)) (k : Nat) := (w.take k).countP Slot.isKept
abbrev x (s : List Bool) (k : Nat) := (s.take k).count true
abbrev y (s : List Bool) (k : Nat) := (s.drop k).count false
abbrev p (w : List (Slot V)) (k : Nat) := fixed (w.take k) true
abbrev q (w : List (Slot V)) (k : Nat) := fixed (w.drop k) false

private theorem count_split (w : List (Slot V)) (v : V) (b : Bool) :
    (word w v).count b = (shortened w v).count b + fixed w b := by
  induction w with
  | nil => simp [word, shortened, fixed]
  | cons s w ih =>
    cases s with
    | fixed a =>
      cases a <;> cases b <;> simp_all [word, shortened, fixed, Slot.read, Slot.retain,
        Slot.isFixed, Nat.add_assoc]
    | keep f =>
      cases h : f v <;> cases b <;> simp_all [word, shortened, fixed, Slot.read, Slot.retain,
        Slot.isFixed] <;> omega

private theorem kept_length (w : List (Slot V)) (v : V) :
    (shortened w v).length = w.countP Slot.isKept := by
  induction w with
  | nil => rfl
  | cons s w ih =>
    cases s <;> simpa [shortened, Slot.retain, Slot.isKept, List.countP_cons] using ih

private theorem cuts (w : List (Slot V)) (v : V) (k : Nat) :
    (shortened w v).take (cut w k) = shortened (w.take k) v ∧
    (shortened w v).drop (cut w k) = shortened (w.drop k) v := by
  have decomp : shortened w v = shortened (w.take k) v ++ shortened (w.drop k) v := by
    rw [shortened, ← List.filterMap_append, List.take_append_drop]
  unfold cut
  rw [decomp, ← kept_length (w.take k) v]
  exact ⟨List.take_left, List.drop_left⟩

private theorem axis_split (w : List (Slot V)) (v : V) (k : Nat) :
    x (word w v) k = x (shortened w v) (cut w k) + p w k ∧
    y (word w v) k = y (shortened w v) (cut w k) + q w k := by
  unfold x y
  rw [(cuts w v k).1, (cuts w v k).2]
  simpa [word, List.map_take, List.map_drop] using
    And.intro (count_split (w.take k) v true) (count_split (w.drop k) v false)

private theorem bits (s : List Bool) : s.count true + s.count false = s.length := by
  induction s with
  | nil => rfl
  | cons b s ih => cases b <;> simp_all <;> omega

private theorem diagonal (s : List Bool) {k : Nat} (hk : k ≤ s.length) :
    y s k + k = x s k + s.count false := by
  have part : (s.take k).count false + (s.drop k).count false = s.count false := by
    rw [← List.count_append, List.take_append_drop]
  have h := bits (s.take k)
  rw [List.length_take_of_le hk] at h
  unfold x y
  omega

private theorem prefix_mono {α : Type*} (f : α → Bool) (w : List α) {k l : Nat} (h : k ≤ l) :
    (w.take k).countP f ≤ (w.take l).countP f := by
  induction w generalizing k l with
  | nil => simp
  | cons a w ih =>
    cases k with
    | zero => simp
    | succ k =>
      cases l with
      | zero => omega
      | succ l =>
        simpa [List.countP_cons] using ih (Nat.le_of_succ_le_succ h)

private theorem suffix_anti {α : Type*} (f : α → Bool) (w : List α) {k l : Nat} (h : k ≤ l) :
    (w.drop l).countP f ≤ (w.drop k).countP f := by
  have total (i) : (w.take i).countP f + (w.drop i).countP f = w.countP f := by
    rw [← List.countP_append, List.take_append_drop]
  have := prefix_mono f w h
  have := total k
  have := total l
  omega

/-- A Ferrers ideal contains the positive cell (a,b) exactly when its prefix at
the diagonal cut a+B-b has at least a right steps. -/
structure Edge (s : V → List Bool) (A B : Nat) (u v : V) (a b : Nat) : Prop where
  xpos : 0 < a
  xbound : a ≤ A
  ypos : 0 < b
  ybound : b ≤ B
  source : x (s u) (a+B-b) < a
  target : a ≤ x (s v) (a+B-b)

structure Admissible (before : V → V → Prop) (cap cup : V → V → V → Prop)
    (s : V → List Bool) (A B : Nat) (label : V → V → Nat × Nat) : Prop where
  counts (v) : (s v).count true = A ∧ (s v).count false = B
  edge {u v} : before u v → Edge s A B u v (label u v).1 (label u v).2
  cap_growth {u v z} : before u v → before v z → cap u v z → (label u v).1 < (label v z).1
  cup_growth {u v z} : before u v → before v z → cup u v z → (label u v).2 < (label v z).2

def project (w : List (Slot V)) (B : Nat) (z : Nat × Nat) : Nat × Nat :=
  let k := z.1 + B - z.2
  (z.1 - p w k, z.2 - q w k)

private structure Crossing (s : V → List Bool) (u v : V) (k a b : Nat) : Prop where
  xs : x (s u) k < a
  xt : a ≤ x (s v) k
  ys : y (s u) k < b
  yt : b ≤ y (s v) k

private theorem crossing {w : List (Slot V)} {A B : Nat} {u v : V} {a b : Nat}
    (h : ∀ t, (word w t).count true = A ∧ (word w t).count false = B)
    (e : Edge (word w) A B u v a b) :
    let k := a+B-b
    Crossing (shortened w) u v (cut w k) (a-p w k) (b-q w k) := by
  let k := a+B-b
  have len (t) : (word w t).length = A+B := by rw [← bits, (h t).1, (h t).2]
  have hk (t) : k ≤ (word w t).length := by rw [len]; dsimp [k]; have := e.xbound; omega
  have du := diagonal _ (hk u)
  have dv := diagonal _ (hk v)
  rw [(h u).2] at du
  rw [(h v).2] at dv
  have ku : k+b = a+B := by dsimp [k]; have := e.ybound; omega
  have eu : x (word w u) k < a := e.source
  have ev : a ≤ x (word w v) k := e.target
  obtain ⟨xu,yu⟩ := axis_split w u k
  obtain ⟨xv,yv⟩ := axis_split w v k
  change Crossing _ _ _ (cut w k) (a-p w k) (b-q w k)
  constructor <;> omega

private theorem short_counts {w : List (Slot V)} {A B : Nat} (v : V)
    (h : (word w v).count true = A ∧ (word w v).count false = B) :
    (shortened w v).count true = A - fixed w true ∧
    (shortened w v).count false = B - fixed w false := by
  have := count_split w v true
  have := count_split w v false
  omega

private theorem axes_bound (s : List Bool) (k : Nat) :
    x s k ≤ s.count true ∧ y s k ≤ s.count false := by
  have total b : (s.take k).count b + (s.drop k).count b = s.count b := by
    rw [← List.count_append, List.take_append_drop]
  have := total true
  have := total false
  unfold x y
  omega

private theorem edge_project {w : List (Slot V)} {A B : Nat} {u v : V} {a b : Nat}
    (h : ∀ t, (word w t).count true = A ∧ (word w t).count false = B)
    (e : Edge (word w) A B u v a b) :
    Edge (shortened w) (A-fixed w true) (B-fixed w false) u v
      (project w B (a,b)).1 (project w B (a,b)).2 := by
  let k := a+B-b
  let j := cut w k
  change Edge _ _ _ _ _ (a-p w k) (b-q w k)
  obtain ⟨xs,xt,ys,yt⟩ : Crossing (shortened w) u v j (a-p w k) (b-q w k) := crossing h e
  have len : (word w u).length = A+B := by rw [← bits, (h u).1, (h u).2]
  have hk : k ≤ (word w u).length := by rw [len]; dsimp [k]; have := e.xbound; omega
  have hj : j ≤ (shortened w u).length := by
    change cut w k ≤ (shortened w u).length
    rw [kept_length]
    have total : cut w k + (w.drop k).countP Slot.isKept = w.countP Slot.isKept := by
      rw [cut, ← List.countP_append, List.take_append_drop]
    omega
  have d₀ := diagonal _ hk
  have d₁ := diagonal _ hj
  rw [(h u).2] at d₀
  rw [(short_counts u (h u)).2] at d₁
  have ku : k+b=a+B := by dsimp [k]; have := e.ybound; omega
  obtain ⟨xu,yu⟩ : x (word w u) k = x (shortened w u) j + p w k ∧
      y (word w u) k = y (shortened w u) j + q w k := axis_split w u k
  have bounds := axes_bound (shortened w v) j
  rw [(short_counts v (h v)).1, (short_counts v (h v)).2] at bounds
  have diag : a - p w k + (B-fixed w false) - (b-q w k) = j := by omega
  exact ⟨by omega, by omega, by omega, by omega, by simpa only [diag] using xs, by simpa only [diag] using xt⟩

/-- Delete every fixed position, including adjacent positions and either endpoint.
The remaining words have A minus the fixed rights and B minus the fixed downs. -/
theorem delete_prescribed {before : V → V → Prop} {cap cup : V → V → V → Prop}
    {w : List (Slot V)} {A B : Nat} {f : V → V → Nat × Nat}
    (h : Admissible before cap cup (word w) A B f) :
    Admissible before cap cup (shortened w) (A-fixed w true) (B-fixed w false)
      (fun u v ↦ project w B (f u v)) := by
  refine ⟨fun v ↦ short_counts v (h.counts v), fun uv ↦ edge_project h.counts (h.edge uv), ?_, ?_⟩
  · intro u v z uv vz turn
    let a := (f u v).1
    let c := (f v z).1
    let k := a+B-(f u v).2
    let l := c+B-(f v z).2
    change a-p w k < c-p w l
    have asc : a < c := h.cap_growth uv vz turn
    have i : a-p w k ≤ x (shortened w v) (cut w k) := (crossing h.counts (h.edge uv)).xt
    have o : x (shortened w v) (cut w l) < c-p w l := (crossing h.counts (h.edge vz)).xs
    by_cases kl : k ≤ l
    · exact lt_of_le_of_lt (i.trans (prefix_mono (· == true) _ (prefix_mono Slot.isKept w kl))) o
    · have := prefix_mono (Slot.isFixed true) w (Nat.le_of_not_ge kl)
      change p w l ≤ p w k at this
      omega
  · intro u v z uv vz turn
    let b := (f u v).2
    let d := (f v z).2
    let k := (f u v).1+B-b
    let l := (f v z).1+B-d
    change b-q w k < d-q w l
    have asc : b < d := h.cup_growth uv vz turn
    have i : b-q w k ≤ y (shortened w v) (cut w k) := (crossing h.counts (h.edge uv)).yt
    have o : y (shortened w v) (cut w l) < d-q w l := (crossing h.counts (h.edge vz)).ys
    by_cases lk : l ≤ k
    · exact lt_of_le_of_lt (i.trans (suffix_anti (· == false) _ (prefix_mono Slot.isKept w lk))) o
    · have := suffix_anti (Slot.isFixed false) w (Nat.le_of_not_ge lk)
      change q w l ≤ q w k at this
      omega

end L13.WordDeletion
