import ErdosSzekeres.HalfTurn.TripleLiterals
import ErdosSzekeres.HalfTurn.Refutation
import ErdosSzekeres.Suk.TriangleMembership

/-! Every normalized half-turn configuration satisfies the final two families of the
archived central-34 CNF. The inputs here are the signed DIMACS rows of those families. -/

namespace ErdosSzekeres.HalfTurn.Encoding
open Std.Sat Certificate

def symmetryCNF := Dimacs.readDimacs (include_str "../../research/c2/geometry/symmetry.dimacs")
def hullCNF := Dimacs.readDimacs (include_str "../../research/c2/geometry/hull.dimacs")

/-- Lean's SAT representation numbers variables from zero; DIMACS numbers them from one. -/
noncomputable def geometricAssignment (c : Point) (r : Fin 17 → Point) (n : Nat) :=
  assignment c r (n + 1)

private def occurs (z : Int) (clause : CNF.Clause Nat) : Bool :=
  decide (z ≠ 0 ∧ (z.natAbs - 1, decide (0 < z)) ∈ clause)

private theorem eval_of_occurs {c r z clause} (found : occurs z clause = true)
    (ok : Holds (assignment c r) z) : clause.eval (geometricAssignment c r) = true := by
  obtain ⟨ne, mem⟩ := of_decide_eq_true found
  have pos := Int.natAbs_pos.mpr ne
  have key : z.natAbs - 1 + 1 = z.natAbs := by omega
  exact List.any_eq_true.mpr ⟨_, mem, by simpa [geometricAssignment, key] using ok.2⟩

private theorem symmetry_table : symmetryCNF.length = 136 ∧
    symmetryCNF.all (fun clause ↦ decide (∃ i j : Fin 17, i < j ∧
       occurs (literal ⟨.center,.even i,.even j⟩) clause = true)) = true := by native_decide

theorem symmetry_satisfied {S c a r} (h : NormalAt S c a r) :
    symmetryCNF.eval (geometricAssignment c r) = true := by
  apply List.all_eq_true.mpr
  intro clause mem
  obtain ⟨i,j,hij,found⟩ := of_decide_eq_true (List.all_eq_true.mp symmetry_table.2 clause mem)
  have live : (⟨.center,.even i,.even j⟩ : Triple).forcedZero = false := by
    simp [Triple.forcedZero, Element.opposite, hij.ne]
  have pos := h.ordered i j hij
  exact eval_of_occurs found ((literal_correct c r _ live pos.ne').2 pos)

private def side (i j : Fin 34) : Triple :=
  ⟨Element.ofIndex i, Element.ofIndex j, Element.ofIndex 0⟩

private theorem side_live : ∀ i j : Fin 34, i ≠ 0 → j ≠ 0 → i ≠ j →
    (side i j).forcedZero = false := by native_decide

private def signedSide (positive : Bool) (t : Triple) :=
  if positive then literal t else -(literal t)

private def witnesses := ((include_str "../../research/c2/geometry/hull-witnesses.txt").splitOn "\n").filterMap String.toNat?

private def iOf (w : Nat) := Fin.ofNat 34 (w / 2 / 1225)
private def jOf (w : Nat) := Fin.ofNat 34 (w / 2 / 35 % 35)
private def kOf (w : Nat) := Fin.ofNat 34 (w / 2 % 35)
private def direction (w : Nat) := w % 2 == 1

private def validHull (clause : CNF.Clause Nat) (w : Nat) : Prop :=
  let i := iOf w
  let j := jOf w
  let k := kOf w
  i ≠ 0 ∧ j ≠ 0 ∧ k ≠ 0 ∧ i ≠ j ∧ j ≠ k ∧ k ≠ i ∧
    occurs (signedSide (direction w) (side i j)) clause = true ∧
    occurs (signedSide (direction w) (side j k)) clause = true ∧
    occurs (signedSide (direction w) (side k i)) clause = true

private instance (clause w) : Decidable (validHull clause w) := by unfold validHull; infer_instance

private theorem hull_table : hullCNF.length = 10880 ∧
    (hullCNF.zip witnesses).map Prod.fst = hullCNF ∧
    (hullCNF.zip witnesses).all (fun p ↦ decide (validHull p.1 p.2)) = true := by native_decide

/-- An exterior point lies on both strict sides of the three directed edges of a triangle. -/
private theorem mixed_sides {u v w p : Point} (outside : p ∉ convexHull ℝ ({u,v,w} : Set Point))
    (nz : orient u v w ≠ 0) :
    (0 < orient u v p ∨ 0 < orient v w p ∨ 0 < orient w u p) ∧
    (orient u v p < 0 ∨ orient v w p < 0 ∨ orient w u p < 0) := by
  have sum := Suk.orient_triangle_sum u v w p
  have inside := (Suk.mem_triangle_iff_orient_products u v w p nz).2
  constructor
  · by_contra! all
    have nonpos : orient u v w ≤ 0 := by linarith [all.1, all.2.1, all.2.2]
    exact outside (inside ⟨mul_nonneg_of_nonpos_of_nonpos nonpos all.1,
      mul_nonneg_of_nonpos_of_nonpos nonpos all.2.1, mul_nonneg_of_nonpos_of_nonpos nonpos all.2.2⟩)
  · by_contra! all
    have nonneg : 0 ≤ orient u v w := by linarith [all.1, all.2.1, all.2.2]
    exact outside (inside ⟨mul_nonneg nonneg all.1, mul_nonneg nonneg all.2.1,
      mul_nonneg nonneg all.2.2⟩)

private theorem holds_neg {v : Nat → Bool} {z : Int} (ne : z ≠ 0) :
    Holds v (-z) ↔ ¬ Holds v z := by
  rcases lt_or_gt_of_ne ne with neg | pos <;> cases eq : v z.natAbs <;>
    simp_all [Holds, Int.natAbs_neg] <;> omega

private theorem clause_of_side {c r t clause dir} (live : t.forcedZero = false)
    (found : occurs (signedSide dir t) clause = true)
    (sign : if dir then 0 < t.area c r else t.area c r < 0) :
    clause.eval (geometricAssignment c r) = true := by
  apply eval_of_occurs found
  cases dir with
  | true =>
    change 0 < t.area c r at sign
    exact (literal_correct c r t live sign.ne').2 sign
  | false =>
    change t.area c r < 0 at sign
    obtain ⟨nz, _⟩ := of_decide_eq_true found
    have nonzero : literal t ≠ 0 := fun e ↦ nz (by simp [signedSide, e])
    exact (holds_neg nonzero).2 (fun h ↦ (not_lt_of_gt sign) ((literal_correct c r t live sign.ne).1 h))

private theorem side_area (c r) (i j : Fin 34) :
    (side i j).area c r = orient (labelledPoint c r i) (labelledPoint c r j) (labelledPoint c r 0) := by
  simp [side, Triple.area, Element.point_ofIndex]

theorem hull_satisfied {S c a r} (gp : GeneralPosition S) (card : S.card = 34)
    (closed : ∀ p ∈ S, reflect c p ∈ S) (h : NormalAt S c a r)
    (extreme : a ∉ convexHull ℝ ((S : Set Point) \ {a})) :
    hullCNF.eval (geometricAssignment c r) = true := by
  let p := labelledPoint c r
  have p0 : p 0 = a := h.first
  have mem (i) : p i ∈ S := h.labelled_mem closed i
  have inj : Function.Injective p := by
    intro i j eq
    exact (h.bijective (center_not_mem gp (by omega) closed) card closed).1 (Subtype.ext eq)
  have apart {i : Fin 34} (nz : i ≠ 0) : p i ∈ (S : Set Point) \ {a} :=
    ⟨mem i, fun he ↦ nz (inj (he.trans p0.symm))⟩
  apply List.all_eq_true.mpr
  intro clause hc
  rw [← hull_table.2.1] at hc
  obtain ⟨⟨_,w⟩, hw, rfl⟩ := List.mem_map.mp hc
  obtain ⟨ni,nj,nk,ij,jk,ki,ab,bc,ca⟩ := of_decide_eq_true
    (List.all_eq_true.mp hull_table.2.2 _ hw)
  let i := iOf w
  let j := jOf w
  let k := kOf w
  have sub : ({p i,p j,p k} : Set Point) ⊆ (S : Set Point) \ {a} := by
    intro x hx
    rcases hx with rfl | rfl | rfl
    · exact apart ni
    · exact apart nj
    · exact apart nk
  have outside : p 0 ∉ convexHull ℝ ({p i,p j,p k} : Set Point) := by
    rw [p0]
    exact fun inside ↦ extreme (convexHull_mono sub inside)
  have nonzero := (generalPosition_iff_orient_ne_zero S).1 gp (p i) (mem i) (p j) (mem j)
    (p k) (mem k) (inj.ne ij) (inj.ne ki.symm) (inj.ne jk)
  obtain ⟨pos,neg⟩ := mixed_sides outside nonzero
  have signs :
      (if direction w then 0 < (side i j).area c r else (side i j).area c r < 0) ∨
      (if direction w then 0 < (side j k).area c r else (side j k).area c r < 0) ∨
      (if direction w then 0 < (side k i).area c r else (side k i).area c r < 0) := by
    cases hd : direction w
    · simpa only [side_area, Bool.false_eq_true, ↓reduceIte] using neg
    · simpa only [side_area, ↓reduceIte] using pos
  rcases signs with first | second | third
  · exact clause_of_side (side_live i j ni nj ij) ab first
  · exact clause_of_side (side_live j k nj nk jk) bc second
  · exact clause_of_side (side_live k i nk ni ki) ca third

/-- The exact 136 angular units and 10,880 hull clauses hold simultaneously for a
geometric assignment arising from any general-position half-turn set of size 34. -/
theorem exists_geometric_tail {S : Finset Point} {c : Point} (gp : GeneralPosition S)
    (card : S.card = 34) (closed : ∀ p ∈ S, reflect c p ∈ S) :
    ∃ a ∈ S, ∃ r, NormalAt S c a r ∧
      (symmetryCNF ++ hullCNF).eval (geometricAssignment c r) = true := by
  obtain ⟨a,ha,extreme,r,hr,_⟩ := exists_hull_normal_form gp card closed
  refine ⟨a,ha,r,hr,?_⟩
  rw [CNF.eval_append, symmetry_satisfied hr, hull_satisfied gp card closed hr extreme]
  rfl

end ErdosSzekeres.HalfTurn.Encoding

assert_no_sorry ErdosSzekeres.HalfTurn.Encoding.exists_geometric_tail
#print axioms ErdosSzekeres.HalfTurn.Encoding.exists_geometric_tail
