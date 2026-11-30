import EightfoldCoordinates
import EightfoldChains
import ErdosSzekeres.OrientationObstructions

/-! # Verified finite checks for the chain-height certificate -/

set_option autoImplicit false
namespace EightfoldVerifiedChains
open ErdosSzekeres ErdosSzekeres.LowerBound EightfoldCoordinates EightfoldChains

private def digit (xs : ByteArray) (i : Nat) : Nat :=
  let x := (xs[i]?.getD 48).toNat
  if x ≤ 57 then x-48 else x-87

def height (xs : ByteArray) (v : Bool) (h i j : Nat) : Nat :=
  if h=i then 2 else digit xs (2*rank h i j+v.toNat)

def endpoint (n : Nat) (xs : ByteArray) (v : Bool) (h e : Nat) : Nat :=
  digit xs (2*(h*n+e)+v.toNat)

private def every (n : Nat) (p : Nat → Bool) := (List.range n).all p

private theorem every_get {n i : Nat} {p : Nat → Bool} (all : every n p=true) (hi : i < n) : p i=true :=
  List.all_eq_true.mp all i (List.mem_range.mpr hi)

def steps (n : Nat) (bits heights : ByteArray) := every n fun k ↦ every k fun j ↦ every j fun i ↦
  let v := tableBit bits i j k
  every (i+1) fun h ↦
    let prev := height heights v h i j
    decide (prev=0 ∨ prev+1 ≤ height heights v h j k)

def ends (n : Nat) (hi en : ByteArray) := every n fun j ↦ every j fun i ↦ every (i+1) fun h ↦
  decide (height hi false h i j ≤ endpoint n en false h j ∧ height hi true h i j ≤ endpoint n en true h j)

def totals (n limit : Nat) (en : ByteArray) := every n fun e ↦ every e fun h ↦
  decide (endpoint n en true h e+endpoint n en false h e ≤ limit+2)

def valid (n limit : Nat) (bits hi en : ByteArray) := steps n bits hi && (ends n hi en && totals n limit en)

def certificate {n limit : Nat} {bits hi en : ByteArray} (ok : valid n limit bits hi en=true) :
    Bounds (n:=n) (fun i j k ↦ tableBit bits i j k) limit where
  height v h i j := height hi v h i j
  endpoint v h e := endpoint n en v h e
  pair v h j _ := by simp [height]
  step h i j k hle ij jk v sign pos := by
    obtain rfl := sign
    have actual := every_get (every_get (every_get (every_get (Bool.and_eq_true_iff.mp ok).1 k.isLt) jk) ij)
       (Nat.lt_succ_of_le hle)
    exact (of_decide_eq_true actual).resolve_left (Nat.ne_of_gt pos)
  finish h i j hle ij v := by
    have all := (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp ok).2).1
    have actual := every_get (every_get (every_get all j.isLt) ij) (Nat.lt_succ_of_le hle)
    have checked := of_decide_eq_true actual
    cases v with
    | false => exact checked.1
    | true => exact checked.2
  total h e he := by
    have all := (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp ok).2).2
    exact of_decide_eq_true (every_get (every_get all e.isLt) he)

theorem convex_bound {n limit : Nat} {a : Fin n → Fin 2 → Quad} {bits hi en : ByteArray}
    (small : 2 ≤ limit) (points : checked a bits) (bounds : valid n limit bits hi en=true) :
    ConvexBound limit (Finset.univ.image (fun i ↦ point (a i))) := by
  apply convex_upper (certificate bounds) small (sorted_x points) (general_position points)
  intro i j k ij jk
  have h := (table_orientation points ij jk).2
  unfold ConvexBoundaryChains.turn
  cases v : tableBit bits i j k with
  | false => simp [h,v]
  | true => simp [h,v]

/-- A finite test of every increasing quadruple in a proposed convex witness. -/
def convexSigns {n : Nat} (b : ByteArray) (S : Finset (Fin n)) : Prop :=
  ∀ i ∈ S, ∀ j ∈ S, ∀ k ∈ S, ∀ l ∈ S, i < j → j < k → k < l →
    QuadConvexSigns (tableBit b i j k) (tableBit b i j l) (tableBit b i k l) (tableBit b j k l)

instance {n : Nat} (b : ByteArray) (S : Finset (Fin n)) : Decidable (convexSigns b S) := by
  unfold convexSigns; infer_instance

theorem convex_witness {n m : Nat} {a : Fin n → Fin 2 → Quad} {bits : ByteArray}
    (points : checked a bits) {S : Finset (Fin n)} (size : S.card=m) (enough : 4 ≤ m)
    (good : convexSigns bits S) :
    HasConvexNGon m (Finset.univ.image (fun i ↦ point (a i))) := by
  classical
  let P := fun i ↦ point (a i)
  have inj : Function.Injective P := fun i j eq ↦ (sorted_x points).injective (congrArg (fun q : Point ↦ q 0) eq)
  refine ⟨S.image P,Finset.image_subset_image (Finset.subset_univ S),?_,?_⟩
  · simpa [Finset.card_image_of_injective _ inj] using size
  apply convexPosition_image_of_increasing_quadruples P inj S (size ▸ enough)
  intro i hi j hj k hk l hl ij jk kl
  have signEq {x y z : Fin n} (xy : x < y) (yz : y < z) :
      decide (0 < orient (P x) (P y) (P z))=tableBit bits x y z := by
    have s := (table_orientation points xy yz).2
    cases v : tableBit bits x y z <;> simp [P,s,v]
  apply (convexPosition_four_iff_signs _ _ _ _
    (table_orientation points ij jk).1 (table_orientation points ij (jk.trans kl)).1
    (table_orientation points (ij.trans jk) kl).1 (table_orientation points jk kl).1).2
  rw [signEq ij jk,signEq ij (jk.trans kl),signEq (ij.trans jk) kl,signEq jk kl]
  exact good i hi j hj k hk l hl ij jk kl

end EightfoldVerifiedChains

assert_no_sorry EightfoldVerifiedChains.convex_bound
assert_no_sorry EightfoldVerifiedChains.convex_witness
