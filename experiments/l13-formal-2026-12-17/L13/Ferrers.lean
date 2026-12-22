import Mathlib.Tactic

/-! Deleting a prescribed right step of the boundary of a Ferrers ideal.
Column indices and word positions start at zero. Cell coordinates start at one. -/

namespace L13.Ferrers

def rightPos (B : Nat) (h : Nat → Nat) (j : Nat) : Nat := j + B - h j

def capLabel (B t a b : Nat) : Nat := if t + b < a + B then a - 1 else a

def deleteColumn (h : Nat → Nat) (j i : Nat) : Nat :=
  if i < j then h i else h (i+1)

/-- An unchanged incoming cell lies strictly to the left of the prescribed column. -/
theorem incoming_left {B t a b j : Nat} {h : Nat → Nat} (anti : Antitone h)
    (height : h j ≤ B) (pos : t = rightPos B h j) (inside : b ≤ h (a-1))
    (uncut : ¬ t+b < a+B) : a ≤ j := by
  by_contra! hj
  have := anti (show j ≤ a-1 by omega)
  unfold rightPos at pos
  omega

/-- A shifted outgoing cell lies strictly to the right of the prescribed column. -/
theorem outgoing_right {B t a b j : Nat} {h : Nat → Nat} (anti : Antitone h)
    (_height : h j ≤ B) (pos : t = rightPos B h j) (outside : h (a-1) < b)
    (cut : t+b < a+B) : j+1 < a := by
  by_contra! hj
  have := anti (show a-1 ≤ j by omega)
  unfold rightPos at pos
  omega

theorem lower {B t a b j : Nat} {h : Nat → Nat} (anti : Antitone h) (height : h j ≤ B)
    (pos : t = rightPos B h j) (ha : 1 ≤ a) (outside : h (a-1) < b) :
    1 ≤ capLabel B t a b := by
  unfold capLabel
  split <;> rename_i hc
  · have := outgoing_right anti height pos outside hc
    omega
  · exact ha

theorem upper {A B t a b j : Nat} {h : Nat → Nat} (anti : Antitone h) (height : h j ≤ B)
    (pos : t = rightPos B h j) (hj : j < A) (ha : a ≤ A) (inside : b ≤ h (a-1)) :
    capLabel B t a b < A := by
  unfold capLabel
  split <;> rename_i hc
  · omega
  · exact Nat.lt_of_le_of_lt (incoming_left anti height pos inside hc) hj

/-- The middle ideal prevents a loss of strict cap growth across the deletion. -/
theorem growth {B t a b c d j : Nat} {h : Nat → Nat} (anti : Antitone h) (height : h j ≤ B)
    (pos : t = rightPos B h j) (inside : b ≤ h (a-1)) (outside : h (c-1) < d)
    (asc : a < c) : capLabel B t a b < capLabel B t c d := by
  by_cases left : t+b < a+B <;> by_cases right : t+d < c+B
  · have := outgoing_right anti height pos outside right
    simp only [capLabel, if_pos left, if_pos right]
    omega
  · simp only [capLabel, if_pos left, if_neg right]
    omega
  · have := incoming_left anti height pos inside left
    have := outgoing_right anti height pos outside right
    simp only [capLabel, if_neg left, if_pos right]
    omega
  · simpa only [capLabel, if_neg left, if_neg right] using asc

/-- The relabelled cell belongs to the shortened target ideal. -/
theorem inside_delete {B t a b j : Nat} {h : Nat → Nat} (anti : Antitone h) (height : h j ≤ B)
    (pos : t = rightPos B h j) (ha : 1 ≤ capLabel B t a b) (inside : b ≤ h (a-1)) :
    b ≤ deleteColumn h j (capLabel B t a b - 1) := by
  by_cases cut : t+b < a+B
  · simp only [capLabel, if_pos cut] at ha
    simp only [capLabel, if_pos cut, deleteColumn]
    split <;> apply le_trans inside (anti (by omega))
  · have := incoming_left anti height pos inside cut
    simp only [capLabel, if_neg cut] at ha
    simp only [capLabel, if_neg cut, deleteColumn]
    split
    · exact inside
    · omega

/-- The relabelled cell stays outside the shortened source ideal. -/
theorem outside_delete {B t a b j : Nat} {h : Nat → Nat} (anti : Antitone h) (height : h j ≤ B)
    (pos : t = rightPos B h j) (outside : h (a-1) < b) :
    deleteColumn h j (capLabel B t a b - 1) < b := by
  by_cases cut : t+b < a+B
  · have := outgoing_right anti height pos outside cut
    simp only [capLabel, if_pos cut, deleteColumn]
    split
    · omega
    · simpa only [show a-1-1+1 = a-1 by omega] using outside
  · simp only [capLabel, if_neg cut, deleteColumn]
    split
    · exact outside
    · exact lt_of_le_of_lt (anti (by omega)) outside

end L13.Ferrers
