import L13.WordDeletion

/-! The Ferrers boundary read from the actual antitone column heights. -/

namespace L13.Boundary

open WordDeletion

def path (A : Nat) : Nat → (Nat → Nat) → List Bool :=
  Nat.rec (motive := fun _ ↦ Nat → (Nat → Nat) → List Bool)
    (fun B _ ↦ List.replicate B false)
    (fun _ smaller B h ↦ List.replicate (B-h 0) false ++ true :: smaller (h 0) (fun i ↦ h (i+1))) A

@[simp] theorem path_zero (B : Nat) (h : Nat → Nat) :
    path 0 B h = List.replicate B false := rfl

@[simp] theorem path_succ (A B : Nat) (h : Nat → Nat) :
    path (A+1) B h = List.replicate (B-h 0) false ++ true :: path A (h 0) (fun i ↦ h (i+1)) := rfl

theorem counts (A B : Nat) (h : Nat → Nat) (anti : Antitone h) (top : h 0 ≤ B) :
    (path A B h).count true = A ∧ (path A B h).count false = B := by
  induction A generalizing B h with
  | zero => simp [List.count_replicate]
  | succ A ih =>
    have ht := ih (h 0) (fun i ↦ h (i+1)) (fun _ _ ij ↦ anti (by omega)) (anti (by omega))
    simp [ht.1, ht.2, List.count_replicate]
    omega

private theorem x_step (d : Nat) (tail : List Bool) (k : Nat) :
    x (List.replicate d false ++ true :: tail) k =
      if k ≤ d then 0 else 1 + x tail (k-(d+1)) := by
  induction d generalizing k with
  | zero => cases k <;> simp [x, Nat.add_comm]
  | succ d ih =>
    cases k with
    | zero => simp [x]
    | succ k =>
      simpa [x, List.replicate_succ, Nat.succ_sub_succ_eq_sub] using ih k

/-- The right step of zero-based column i occurs in the prefix exactly after
position i+B-h(i). This fixes the orientation and the diagonal convention. -/
theorem prefix_right (A B : Nat) (h : Nat → Nat) (anti : Antitone h) (top : h 0 ≤ B)
    (i k : Nat) (hi : i < A) : i+1 ≤ x (path A B h) k ↔ i+B-h i < k := by
  induction A generalizing B h i k with
  | zero => omega
  | succ A ih =>
    rw [path_succ, x_step]
    cases i with
    | zero => split <;> omega
    | succ i =>
      have dec : h (i+1) ≤ h 0 := anti (Nat.zero_le _)
      split
      · omega
      · have recur :=  ih (h 0) (fun j ↦ h (j+1)) (fun _ _ ij ↦ anti (by omega))
          (anti (by omega)) i (k-(B-h 0+1)) (by omega)
        dsimp at recur
        omega

theorem cell {A B a b : Nat} {h : Nat → Nat} (anti : Antitone h) (top : h 0 ≤ B)
    (ha : 0 < a) (bound : a ≤ A) (hb : b ≤ B) :
    a ≤ x (path A B h) (a+B-b) ↔ b ≤ h (a-1) := by
  have eq : a-1+1=a := by omega
  have reached := prefix_right A B h anti top (a-1) (a+B-b) (by omega)
  rw [eq] at reached
  have hb' : h (a-1) ≤ B := (anti (Nat.zero_le _)).trans top
  omega

theorem first {h : Nat → Nat} (top : h 0 ≤ 6) :
    (path 4 6 h).getD 0 false = decide (h 0 = 6) := by
  by_cases h6 : h 0=6
  · simp [h6]
  · obtain ⟨k,hk⟩ : ∃ k, 6-h 0=k+1 := ⟨6-h 0-1,by omega⟩
    simp [hk, List.replicate_succ, h6]

theorem second_of_high {h : Nat → Nat} (h0 : h 0 = 6) (h1 : h 1 = 6) :
    (path 4 6 h).getD 1 false = true := by simp [h0, h1]

end L13.Boundary
