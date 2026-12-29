import N66E15.Alloc
import N66E15.DecodeB

/-!
# N66L16.Atoms: variables and numbering of the frozen formula "at most 16 unused" (Std-only)

November's atoms (`N66E15.Atom`) stay as they are; the 478 auxiliary variables of the two counters are added beside them.
So every clause of November (geometry, units, rows, colour-exchange block) is lifted literally, and its soundness lemma is
used unchanged. New is only the allocation order: geometry variables 1..1647026 (as in November), 314 counter variables,
the 26 variables of the colour-exchange block, 164 variables of the mirror block; 1647530 in total.
The numbers are never trusted: `litSat_iff16` holds for every numbering of this form; bytes are compared with the frozen text.
-/

namespace N66L16
open N66E15 N66E15.Atom

inductive Var
  | old (a : Atom)
  | aux (k : Nat)

abbrev Lit := Bool × Var

def Lit.neg (l : Lit) : Lit := (!l.1, l.2)

def lift (cl : List SLit) : List Lit := cl.map fun l => (l.1, .old l.2)

/-- November's codes end at 28533858 + 26. -/
def auxBase : Nat := 28533885

def Var.code : Var → Nat
  | .old a => a.code
  | .aux k => auxBase + k

def Var.ofCode (c : Nat) : Var := if c < auxBase then .old (Atom.ofCode c) else .aux (c - auxBase)

theorem atom_code_lt (a : Atom) : a.code < auxBase := by
  unfold auxBase
  cases a <;> simp only [Atom.code] <;> omega

theorem Var.ofCode_code (v : Var) : Var.ofCode v.code = v := by
  cases v with
  | old a => simp only [Var.ofCode, Var.code, atom_code_lt a, if_true, N66E15.ofCode_code]
  | aux k => simp [Var.ofCode, Var.code]

/-- The allocation order (codes). -/
@[irreducible] def pyAlloc16 (_ : Unit) : List Nat :=
  (pairAtoms () ++ orientAtoms () ++ convexAtoms () ++ selAtoms ++ chainAtoms () ++ ceueAtoms ()).map Atom.code ++
    (List.range 314).map (auxBase + ·) ++ sbeAtoms.map Atom.code ++ (List.range 164).map (auxBase + 314 + ·)

@[irreducible] def pyMap16 : Array Nat := EncB.numberMap (pyAlloc16 ())
@[irreducible] def nAlloc16 : Nat := (pyAlloc16 ()).length

/-- Number of a code through the table `M` of an allocation of length `N` (as `N66E15.numWith`, on codes). -/
def numC (M : Array Nat) (N c : Nat) : Nat :=
  let m := M.getD c 0
  if m = 0 then N + 1 + c else m

/-- The DIMACS number of a variable. -/
def num16 (v : Var) : Nat := numC pyMap16 nAlloc16 v.code

def litInt16 (l : Lit) : Int := if l.1 then (num16 l.2 : Int) else -(num16 l.2 : Int)

def toDimacs16 (cl : List Lit) : List Int := cl.map litInt16

/-- The header variable count of the frozen texts. -/
def nvHeader16 : Nat := 1647530

/-! ## Model transfer (generic in the allocation list, as `N66E15.DecodeB`) -/

def decodeC (L : List Nat) (f : Nat → Bool) (v : Nat) : Bool :=
  if 1 ≤ v ∧ v ≤ L.length then f (EncB.decode L v) else f (v - (L.length + 1))

theorem decodeC_numC (L : List Nat) (f : Nat → Bool) (c : Nat) :
    decodeC L f (numC (EncB.numberMap L) L.length c) = f c := by
  by_cases ha : c ∈ L
  · have hm := EncB.numberMap_getD ha
    have hle := EncB.numberMap_getD_le ha
    have hdec := EncB.decode_numberMap ha
    have hnum : numC (EncB.numberMap L) L.length c = (EncB.numberMap L).getD c 0 := by
      simp only [numC, hm, Nat.add_one_ne_zero, if_false]
    rw [hnum, decodeC, if_pos hle, hdec]
  · have h0 := numberMap_getD_of_not_mem ha
    have hnum : numC (EncB.numberMap L) L.length c = L.length + 1 + c := by
      simp only [numC, h0, if_true]
    have hout : ¬ (1 ≤ L.length + 1 + c ∧ L.length + 1 + c ≤ L.length) := by omega
    rw [hnum, decodeC, if_neg hout, Nat.add_sub_cancel_left]

theorem numC_pos (L : List Nat) (c : Nat) : 0 < numC (EncB.numberMap L) L.length c := by
  unfold numC
  by_cases h : (EncB.numberMap L).getD c 0 = 0
  · simp only [h, if_true]; omega
  · simp only [h, if_false]; omega

theorem num16_eq (v : Var) : num16 v = numC (EncB.numberMap (pyAlloc16 ())) (pyAlloc16 ()).length v.code := by
  unfold num16 pyMap16 nAlloc16
  rfl

/-- The assignment of DIMACS variables induced by a meaning of the variables. -/
def decode16 (m : Var → Bool) : Nat → Bool := decodeC (pyAlloc16 ()) fun c => m (Var.ofCode c)

theorem decode16_num (m : Var → Bool) (v : Var) : decode16 m (num16 v) = m v := by
  rw [num16_eq]
  exact (decodeC_numC (pyAlloc16 ()) _ _).trans (by rw [Var.ofCode_code])

theorem num16_pos (v : Var) : 0 < num16 v := by
  rw [num16_eq]
  exact numC_pos (pyAlloc16 ()) _

theorem litSat_iff16 (m : Var → Bool) (l : Lit) : EncB.LitSat (decode16 m) (litInt16 l) ↔ m l.2 = l.1 := by
  obtain ⟨b, a⟩ := l
  cases b with
  | true =>
    simp only [litInt16, if_true]
    rw [litSat_pos _ _ (num16_pos a), decode16_num]
  | false =>
    simp only [litInt16, Bool.false_eq_true, if_false]
    rw [litSat_neg' _ _ (num16_pos a), decode16_num]

/-- **Model transfer for clause lists.** -/
theorem dimacsSat_of_holds16 (m : Var → Bool) (F : List (List Lit))
    (h : ∀ cl ∈ F, ∃ l ∈ cl, m l.2 = l.1) : EncB.DimacsSat (F.map toDimacs16) (decode16 m) := by
  intro cl hcl
  obtain ⟨s, hs, rfl⟩ := List.mem_map.1 hcl
  obtain ⟨l, hl, hm⟩ := h s hs
  exact ⟨litInt16 l, List.mem_map_of_mem hl, (litSat_iff16 m l).2 hm⟩

end N66L16

#print axioms N66L16.dimacsSat_of_holds16
