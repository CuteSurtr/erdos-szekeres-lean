import ErdosSzekeres.Minimal12.Symmetry
import Mathlib.GroupTheory.OrderOfElement

/-! The permutations preserving the reorientation class act faithfully and
surjectively on the three labels of the first rotation orbit. -/

namespace ErdosSzekeres.Minimal12

private theorem products : ∀ i j : Fin 6, ∃ k : Fin 6, ∀ x : Vertex,
    motion k x = motion i (motion j x) := by decide +kernel

private theorem inverses : ∀ i : Fin 6, ∃ j : Fin 6, ∀ x : Vertex,
    motion i (motion j x) = x := by decide +kernel

/-- The permutation image of the reorientation group. -/
def symmetryGroup : Subgroup (Equiv.Perm Vertex) where
  carrier := Set.range motionPerm
  one_mem' := ⟨0, Equiv.ext (by decide +kernel : ∀ x : Vertex, motion 0 x = x)⟩
  mul_mem' := by
    rintro _ _ ⟨i,rfl⟩ ⟨j,rfl⟩
    obtain ⟨k,h⟩ := products i j
    exact ⟨k,Equiv.ext h⟩
  inv_mem' := by
    rintro _ ⟨i,rfl⟩
    obtain ⟨j,h⟩ := inverses i
    refine ⟨j,Equiv.ext fun x => (motionPerm i).injective ?_⟩
    simpa using h x

theorem mem_symmetryGroup (f : Equiv.Perm Vertex) : f ∈ symmetryGroup ↔ PreservesClass f :=
  (preservesClass_iff f).symm

private def liftLabel (i : Fin 3) : Vertex := ⟨i.val, by omega⟩
private def readLabel (i : Vertex) : Fin 3 := ⟨i.val % 3, Nat.mod_lt _ (by decide)⟩

private theorem read_lift : ∀ i : Fin 3, readLabel (liftLabel i) = i := by decide +kernel

private theorem orbit_closed (f : symmetryGroup) (i : Fin 3) :
    liftLabel (readLabel (f.val (liftLabel i))) = f.val (liftLabel i) := by
  have h : ∀ (k : Fin 6) (j : Fin 3),
      liftLabel (readLabel (motion k (liftLabel j))) = motion k (liftLabel j) := by decide +kernel
  obtain ⟨k,hk⟩ := f.property
  rw [← hk]
  exact h k i

private def action (f : symmetryGroup) : Equiv.Perm (Fin 3) where
  toFun i := readLabel (f.val (liftLabel i))
  invFun i := readLabel (f.val.symm (liftLabel i))
  left_inv i := by
    change readLabel (f.val.symm (liftLabel (readLabel (f.val (liftLabel i))))) = i
    rw [orbit_closed,Equiv.symm_apply_apply,read_lift]
  right_inv i := by
    have h := orbit_closed f⁻¹ i
    change liftLabel (readLabel (f.val.symm (liftLabel i))) = f.val.symm (liftLabel i) at h
    change readLabel (f.val (liftLabel (readLabel (f.val.symm (liftLabel i))))) = i
    rw [h,Equiv.apply_symm_apply,read_lift]

/-- Restriction to the labels 0, 1 and 2. -/
def restrictOrbit : symmetryGroup →* Equiv.Perm (Fin 3) where
  toFun := action
  map_one' := Equiv.ext read_lift
  map_mul' f g := Equiv.ext fun i => by
    change readLabel (f.val (g.val (liftLabel i))) =
      readLabel (f.val (liftLabel (readLabel (g.val (liftLabel i)))))
    rw [orbit_closed]

private theorem faithful : Function.Injective restrictOrbit := by
  have h : ∀ k j : Fin 6, (∀ i : Fin 3, readLabel (motion k (liftLabel i)) =
      readLabel (motion j (liftLabel i))) → k = j := by decide +kernel
  intro f g e
  obtain ⟨k,hk⟩ := f.property
  obtain ⟨j,hj⟩ := g.property
  have eq (i : Fin 3) := DFunLike.congr_fun e i
  have same : k = j := h k j fun i => by
    have q := eq i
    change readLabel (f.val (liftLabel i)) = readLabel (g.val (liftLabel i)) at q
    simpa only [←hk,←hj] using q
  exact Subtype.ext (hk.symm.trans (same ▸ hj))

private theorem full : Function.Surjective restrictOrbit := by
  have complete : ∀ a b c : Fin 3, a ≠ b → a ≠ c → b ≠ c → ∃ k : Fin 6,
      readLabel (motion k (liftLabel 0)) = a ∧ readLabel (motion k (liftLabel 1)) = b ∧
      readLabel (motion k (liftLabel 2)) = c := by decide +kernel
  intro f
  obtain ⟨k,h0,h1,h2⟩ := complete (f 0) (f 1) (f 2)
    (f.injective.ne (by decide)) (f.injective.ne (by decide)) (f.injective.ne (by decide))
  refine ⟨⟨motionPerm k,⟨k,rfl⟩⟩,Equiv.ext fun i => ?_⟩
  fin_cases i <;> assumption

/-- The full permutation image of the reorientation class is the symmetric group on three letters. -/
noncomputable def symmetryEquivS3 : symmetryGroup ≃* Equiv.Perm (Fin 3) :=
  MulEquiv.ofBijective restrictOrbit ⟨faithful,full⟩

/-- Orders of all six permutations, indexed by the rotations and rotated reflections. -/
theorem motion_orders (k : Fin 6) :
    orderOf (motionPerm k) = if k = 0 then 1 else if k.val < 3 then 3 else 2 := by
  have rotation : ∀ k : Fin 6, k.val < 3 → ∀ x : Vertex,
      motion k (motion k (motion k x)) = x := by decide +kernel
  have reflection : ∀ k : Fin 6, 3 ≤ k.val → ∀ x : Vertex,
      motion k (motion k x) = x := by decide +kernel
  have moves : ∀ k : Fin 6, k ≠ 0 → ∃ x : Vertex, motion k x ≠ x := by decide +kernel
  by_cases hk : k = 0
  · subst k
    exact orderOf_eq_one_iff.mpr (Equiv.ext (by decide +kernel : ∀ x : Vertex, motion 0 x = x))
  · have hn : motionPerm k ≠ 1 := by
      obtain ⟨x,hx⟩ := moves k hk
      exact fun e => hx (DFunLike.congr_fun e x)
    rw [if_neg hk]
    split_ifs with rot
    · apply orderOf_eq_prime _ hn
      exact Equiv.ext fun x => by simpa only [pow_succ, pow_zero, one_mul, Equiv.Perm.mul_apply]
                                using rotation k rot x
    · apply orderOf_eq_prime _ hn
      exact Equiv.ext fun x => by simpa only [pow_succ, pow_zero, one_mul, Equiv.Perm.mul_apply]
                                using reflection k (by omega) x

/-- In particular the example cannot carry an order-four or order-six class symmetry. -/
theorem class_orders (f : Equiv.Perm Vertex) (hf : PreservesClass f) :
    orderOf f = 1 ∨ orderOf f = 2 ∨ orderOf f = 3 := by
  obtain ⟨k,rfl⟩ := (preservesClass_iff f).mp hf
  rw [motion_orders]
  split_ifs <;> simp

end ErdosSzekeres.Minimal12
