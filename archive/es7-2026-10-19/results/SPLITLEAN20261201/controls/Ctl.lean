import Split.Theorems
open ErdosSzekeres Split

-- splits exist: two points above, two points below, seen from below
example : ZSplit (Far.dir ![0, -1]) ({![0, 0], ![1, 0]} ∪ {![0, -5], ![1, -6]}) {![0, 0], ![1, 0]} {![0, -5], ![1, -6]} where
  union := rfl
  disj := by
    rw [Finset.disjoint_left]
    intro x hx hx'
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx hx'
    rcases hx with rfl | rfl <;> rcases hx' with h | h <;> (have := congrFun h 1; norm_num at this)
  s1 := by
    intro a ha a' ha' hne b hb
    simp only [Finset.mem_insert, Finset.mem_singleton] at ha ha' hb
    rcases ha with rfl | rfl <;> rcases ha' with rfl | rfl <;> rcases hb with rfl | rfl <;>
      first | exact absurd rfl hne | (simp only [orient, Far.orientH, Matrix.cons_val_zero, Matrix.cons_val_one]; norm_num)
  s2 := by
    intro a ha a' ha' hne b hb
    simp only [Finset.mem_insert, Finset.mem_singleton] at ha ha' hb
    rcases ha with rfl | rfl <;> rcases ha' with rfl | rfl <;> rcases hb with rfl | rfl <;>
      first | exact absurd rfl hne | (simp only [orient, Far.orientH, Matrix.cons_val_zero, Matrix.cons_val_one]; norm_num)

-- the same split seen from a point far below
example : ZSplit (Far.pt ![0, -100]) ({![0, 0], ![1, 0]} ∪ {![0, -5], ![1, -6]}) {![0, 0], ![1, 0]} {![0, -5], ![1, -6]} where
  union := rfl
  disj := by
    rw [Finset.disjoint_left]
    intro x hx hx'
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx hx'
    rcases hx with rfl | rfl <;> rcases hx' with h | h <;> (have := congrFun h 1; norm_num at this)
  s1 := by
    intro a ha a' ha' hne b hb
    simp only [Finset.mem_insert, Finset.mem_singleton] at ha ha' hb
    rcases ha with rfl | rfl <;> rcases ha' with rfl | rfl <;> rcases hb with rfl | rfl <;>
      first | exact absurd rfl hne | (simp only [orient, Far.orientH, Matrix.cons_val_zero, Matrix.cons_val_one]; norm_num)
  s2 := by
    intro a ha a' ha' hne b hb
    simp only [Finset.mem_insert, Finset.mem_singleton] at ha ha' hb
    rcases ha with rfl | rfl <;> rcases ha' with rfl | rfl <;> rcases hb with rfl | rfl <;>
      first | exact absurd rfl hne | (simp only [orient, Far.orientH, Matrix.cons_val_zero, Matrix.cons_val_one]; norm_num)

-- seen from below, `z`-caps are the caps in `x`-order
example (X : Finset Point) : ZCap (Far.dir ![0, -1]) X ↔ Cap X := by
  have horH : ∀ a b : Point, (Far.dir ![0, -1]).orientH a b = a 0 - b 0 := by
    intro a b
    simp only [Far.orientH, Matrix.cons_val_zero, Matrix.cons_val_one]
    ring
  have e : ∀ p q r : Point, orient p r q = -orient p q r := fun p q r => by simp only [orient]; ring
  constructor
  · intro h p hp q hq r hr hpq hqr
    have := h p hp q hq r hr (by rw [horH]; linarith) (by rw [horH]; linarith)
    rw [horH, e] at this
    nlinarith
  · intro h p hp q hq r hr hpq hqr
    rw [horH] at hpq hqr
    have := h p hp q hq r hr (by linarith) (by linarith)
    rw [horH, e]
    nlinarith
