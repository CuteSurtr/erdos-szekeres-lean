import ErdosSzekeres.Minimal12.OrderType
import Mathlib.GroupTheory.Perm.Basic

/-! The full permutation image of the reorientation group. Two labels are
adjacent in a rank-two contraction when the products of their bracket signs
have one weak sign over all remaining labels. Counting such contractions gives
a relabeling invariant that distinguishes all vertices once two are fixed. -/

namespace ErdosSzekeres.Minimal12

private def unitSign (b : Bool) : ℤ := if b then -1 else 1
private theorem unitSign_sq (b : Bool) : unitSign b ^ 2 = 1 := by cases b <;> decide

/-- An arbitrary global sign and one independent reorientation at each label. -/
def PreservesClass (f : Equiv.Perm Vertex) : Prop :=
  ∃ g : Bool, ∃ e : Vertex → Bool, ∀ a b c : Vertex,
    chi ⟨f a,f b,f c⟩ = unitSign g * unitSign (e a) * unitSign (e b) * unitSign (e c) * chi ⟨a,b,c⟩

private def rayProduct (a b c x : Vertex) := chi ⟨a,b,x⟩ * chi ⟨a,c,x⟩

private def Adjacent (a b c : Vertex) : Prop :=
  a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ ((∀ x, 0 ≤ rayProduct a b c x) ∨ (∀ x, rayProduct a b c x ≤ 0))
private instance (a b c : Vertex) : Decidable (Adjacent a b c) := inferInstanceAs (Decidable (_ ∧ _))

private theorem adjacent_map (f : Equiv.Perm Vertex) (hf : PreservesClass f) (a b c : Vertex) :
    Adjacent a b c ↔ Adjacent (f a) (f b) (f c) := by
  obtain ⟨g,e,h⟩ := hf
  have eq (x : Vertex) : rayProduct (f a) (f b) (f c) (f x) =
      (unitSign (e b) * unitSign (e c)) * rayProduct a b c x := by
    unfold rayProduct
    rw [h,h]
    calc _ = unitSign g ^ 2 * unitSign (e a) ^ 2 * unitSign (e x) ^ 2 *
          (unitSign (e b) * unitSign (e c)) * (chi ⟨a,b,x⟩ * chi ⟨a,c,x⟩) := by ring
         _ = _ := by simp only [unitSign_sq, one_mul, mul_one]
  unfold Adjacent
  simp only [ne_eq, f.injective.eq_iff]
  apply and_congr_right'
  apply and_congr_right'
  apply and_congr_right'
  have hpos : (∀ x, 0 ≤ rayProduct (f a) (f b) (f c) x) ↔
      ∀ x, 0 ≤ rayProduct (f a) (f b) (f c) (f x) :=
    f.surjective.forall
  have hneg : (∀ x, rayProduct (f a) (f b) (f c) x ≤ 0) ↔
      ∀ x, rayProduct (f a) (f b) (f c) (f x) ≤ 0 :=
    f.surjective.forall
  rw [hpos, hneg]
  simp only [eq]
  cases hb : e b <;> cases hc : e c <;> simp [unitSign, or_comm]

private def weight (b c : Vertex) := (Finset.univ.filter fun a => Adjacent a b c).card

private theorem count_map (f : Equiv.Perm Vertex) (P Q : Vertex → Prop)
    [DecidablePred P] [DecidablePred Q] (h : ∀ i, P i ↔ Q (f i)) :
    (Finset.univ.filter P).card = (Finset.univ.filter Q).card := by
  have him : (Finset.univ.filter P).image f = Finset.univ.filter Q := by
    ext v
    obtain ⟨x,rfl⟩ := f.surjective v
    simp only [Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and, f.injective.eq_iff,
      exists_eq_right]
    exact h x
  rw [← him, Finset.card_image_of_injective _ f.injective]

private theorem weight_map (f : Equiv.Perm Vertex) (hf : PreservesClass f) (b c : Vertex) :
    weight b c = weight (f b) (f c) := count_map f _ _ (fun a => adjacent_map f hf a b c)

private def weightTable : Array (Array Nat) := #[
  #[0,0,0,0,6,2,6,0,2,3,0,3], #[0,0,0,2,0,6,2,6,0,3,3,0], #[0,0,0,6,2,0,0,2,6,0,3,3],
  #[0,2,6,0,3,3,0,1,0,0,7,0], #[6,0,2,3,0,3,0,0,1,0,0,7], #[2,6,0,3,3,0,1,0,0,7,0,0],
  #[6,2,0,0,0,1,0,3,3,7,0,0], #[0,6,2,1,0,0,3,0,3,0,7,0], #[2,0,6,0,1,0,3,3,0,0,0,7],
  #[3,3,0,0,0,7,7,0,0,0,1,1], #[0,3,3,7,0,0,0,7,0,1,0,1], #[3,0,3,0,7,0,0,0,7,1,1,0]]

private def W (x y : Vertex) := (weightTable[x.val]!)[y.val]!
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
private theorem weights_correct : ∀ x y : Vertex, W x y = weight x y := by decide +kernel

private def color (x : Vertex) : Nat := if x.val < 3 then 2 else if x.val < 9 then 1 else 0
private theorem color_count : ∀ x : Vertex, color x = (Finset.univ.filter fun y => W x y = 6).card :=
  by decide +kernel

private def signature (a b x : Vertex) := (color x, W x a, W x b)
private def Candidate (a b : Vertex) : Prop :=
  color a = color 3 ∧ color b = color 4 ∧ W a b = W 3 4 ∧
  ∀ x : Vertex, ∃ y : Vertex, signature a b y = signature 3 4 x
private instance (a b : Vertex) : Decidable (Candidate a b) := inferInstanceAs (Decidable (_ ∧ _))

/-- The rotations, followed by the three rotated reflections. -/
def motion (k : Fin 6) (x : Vertex) : Vertex :=
  let y := if k.val < 3 then x else reflect x
  match k.val % 3 with
  | 0 => y
  | 1 => turn y
  | _+2 => turn (turn y)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
private theorem distinguish : ∀ a b : Vertex, Candidate a b → ∃ k : Fin 6,
    ∀ x y : Vertex, signature a b y = signature 3 4 x → y = motion k x := by decide +kernel

/-- The reorientation equations admit exactly the six ordinary dihedral motions. -/
theorem class_permutations (f : Equiv.Perm Vertex) (hf : PreservesClass f) :
    ∃ k : Fin 6, ∀ x, f x = motion k x := by
  have hw (x y : Vertex) : W (f x) (f y) = W x y := by
    rw [weights_correct,weights_correct]; exact (weight_map f hf x y).symm
  have hc (x : Vertex) : color (f x) = color x := by
    rw [color_count,color_count]
    exact (count_map f _ _ (fun y => by rw [hw])).symm
  have hs (x : Vertex) : signature (f 3) (f 4) (f x) = signature 3 4 x := by
    simp only [signature,hc,hw]
  obtain ⟨k,hk⟩ := distinguish (f 3) (f 4) ⟨hc 3,hc 4,hw _ _,fun x => ⟨f x,hs x⟩⟩
  exact ⟨k, fun x => hk x _ (hs x)⟩

private def undo (k : Fin 6) : Fin 6 := if k = 1 then 2 else if k = 2 then 1 else k
private theorem inverse_motion : ∀ k : Fin 6, ∀ x : Vertex,
    motion (undo k) (motion k x) = x ∧ motion k (motion (undo k) x) = x := by decide +kernel

def motionPerm (k : Fin 6) : Equiv.Perm Vertex where
  toFun := motion k
  invFun := motion (undo k)
  left_inv := fun x => (inverse_motion k x).1
  right_inv := fun x => (inverse_motion k x).2

set_option maxRecDepth 10000 in
private theorem motion_signs : ∀ (k : Fin 6) (a b c : Vertex),
    chi ⟨motion k a,motion k b,motion k c⟩ = unitSign (decide (3 ≤ k.val)) * chi ⟨a,b,c⟩ := by
  decide +kernel

theorem motion_preserves_class (k : Fin 6) : PreservesClass (motionPerm k) := by
  refine ⟨decide (3 ≤ k.val),fun _ => false,?_⟩
  intro a b c
  simpa only [unitSign, Bool.false_eq_true, ↓reduceIte, mul_one] using motion_signs k a b c

theorem preservesClass_iff (f : Equiv.Perm Vertex) :
    PreservesClass f ↔ ∃ k : Fin 6, motionPerm k = f := by
  constructor
  · intro hf
    obtain ⟨k,h⟩ := class_permutations f hf
    exact ⟨k, Equiv.ext fun x => (h x).symm⟩
  · rintro ⟨k,rfl⟩
    exact motion_preserves_class k

end ErdosSzekeres.Minimal12
