import EncB.Render
import N66L16.Formula

/-!
# N66L16.Print: from a campaign certificate to the hypothesis of the end theorem (Std-only)

A certificate is a DIMACS file whose clauses come from the frozen text of a leaf, in any order, each with its literals in
any order. The program reads the clause list `L` of the file and one descriptor per clause (both untrusted), checks with
`certOk` that every clause contains all literals of the clause that its descriptor names, and writes `render nv L`; the
sha256 of that text must be the one that cake_lpr accepted. `leafUnsat_of_text`: then the formula of the leaf is
unsatisfiable. A clause with more literals than the named one would also be sound (it is implied).
-/

namespace N66L16
open N66E15

/-- Which clause of the formula: number k of the eager stream; clause j of a quadruple; unit k; clause k of rows ++ tail. -/
inductive Desc
  | e (k : Nat)
  | q (a b c d : Fin 70) (j : Nat)
  | u (k : Nat)
  | t (k : Nat)

set_option compiler.extract_closed false in
@[irreducible] def eagerArr16 : Array (List SLit) := (eagerStream ()).toArray
set_option compiler.extract_closed false in
@[irreducible] def tailArr16 : Array (List Lit) := (rowS R16 ++ tailS).toArray

def clauseAt (c : Cube) : Desc → Option (List Lit)
  | .e k => (eagerArr16[k]?).map lift
  | .q a b c' d j => if okQuad a b c' d then ((quadClauses a b c' d)[j]?).map lift else none
  | .u k => (unitS c)[k]?
  | .t k => tailArr16[k]?

/-- The clause `cl` of the file contains every literal of the clause named by `d`. -/
def clauseOk (c : Cube) (d : Desc) (cl : List Int) : Bool :=
  match clauseAt c d with
  | some s => (toDimacs16 s).all fun l => cl.contains l
  | none => false

/-- Every literal nonzero with `natAbs ≤ nv` (the hypothesis of `EncB.parseDimacs_render`). -/
def litsBounded (nv : Nat) (F : List (List Int)) : Bool :=
  F.all fun cl => cl.all fun l => decide (l ≠ 0) && decide (l.natAbs ≤ nv)

/-- The whole file: one descriptor per clause, and every literal is nonzero and at most `nv`. -/
def certOk (c : Cube) (nv : Nat) (ds : List Desc) (L : List (List Int)) : Bool :=
  ds.length == L.length && (ds.zip L).all (fun p => clauseOk c p.1 p.2) && litsBounded nv L

/-! Copies of three lemmas of `N66E15.Bridge` (that file would bring November's parsed row text into the program). -/

theorem mem_fr70 (a : Fin 70) : a ∈ fr70 := by
  unfold fr70 List.finRange
  exact List.mem_ofFn.2 ⟨a, rfl⟩

theorem mem_quadStream {a b c d : Fin 70} {cl : List SLit} (h : okQuad a b c d = true)
    (hc : cl ∈ quadClauses a b c d) : cl ∈ quadStream := by
  have h4 : (a, b, c, d) ∈ perm4 := by
    unfold perm4
    simp only [List.mem_flatMap, List.mem_filterMap]
    exact ⟨a, mem_fr70 a, b, mem_fr70 b, c, mem_fr70 c, d, mem_fr70 d, by simp [h]⟩
  unfold quadStream
  exact List.mem_flatMap.2 ⟨(a, b, c, d), h4, hc⟩

theorem litsBounded_spec {nv : Nat} {F : List (List Int)} (h : litsBounded nv F = true) :
    ∀ cl ∈ F, ∀ l ∈ cl, l ≠ 0 ∧ l.natAbs ≤ nv := by
  intro cl hcl l hl
  have h2 := List.all_eq_true.1 (List.all_eq_true.1 h cl hcl) l hl
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h2
  exact h2

theorem clauseAt_mem {c : Cube} {d : Desc} {s : List Lit} (h : clauseAt c d = some s) : s ∈ fullS16 R16 c := by
  unfold fullS16
  simp only [List.mem_append]
  cases d with
  | e k =>
    simp only [clauseAt, eagerArr16, List.getElem?_toArray] at h
    obtain ⟨x, hx, rfl⟩ := Option.map_eq_some_iff.1 h
    exact Or.inl (Or.inl (Or.inl (List.mem_map_of_mem (List.mem_append_left _ (List.mem_of_getElem? hx)))))
  | q a b c' d' j =>
    simp only [clauseAt] at h
    split at h
    · rename_i hq
      obtain ⟨x, hx, rfl⟩ := Option.map_eq_some_iff.1 h
      exact Or.inl (Or.inl (Or.inl (List.mem_map_of_mem
        (List.mem_append_right _ (mem_quadStream hq (List.mem_of_getElem? hx))))))
    · cases h
  | u k => exact Or.inl (Or.inl (Or.inr (List.mem_of_getElem? h)))
  | t k =>
    simp only [clauseAt, tailArr16, List.getElem?_toArray] at h
    rcases List.mem_append.1 (List.mem_of_getElem? h) with h | h
    · exact Or.inl (Or.inr h)
    · exact Or.inr h

/-- **Order of clauses and of literals does not matter**: if every clause of `L` contains all literals of some clause of
`F` and `L` is unsatisfiable, `F` is unsatisfiable. -/
theorem unsat_of_super {L F : List (List Int)} (hs : ∀ cl ∈ L, ∃ f ∈ F, ∀ l ∈ f, l ∈ cl)
    (h : ¬ EncB.DimacsSatisfiable L) : ¬ EncB.DimacsSatisfiable F := by
  rintro ⟨ν, hν⟩
  refine h ⟨ν, fun cl hcl => ?_⟩
  obtain ⟨f, hf, hsub⟩ := hs cl hcl
  obtain ⟨l, hl, hsat⟩ := hν f hf
  exact ⟨l, hsub l hl, hsat⟩

/-- **From the verdict on the bytes of a certificate to the formula of the leaf.** `hv` is cake_lpr's verdict on the file
whose bytes are `render nv L`. -/
theorem leafUnsat_of_text {c : Cube} {nv : Nat} {ds : List Desc} {L : List (List Int)} (hc : certOk c nv ds L = true)
    (hv : ∀ n F, EncB.parseDimacs (EncB.render nv L) = some (n, F) → ¬ EncB.DimacsSatisfiable F) :
    ¬ EncB.DimacsSatisfiable (fullCnf16 R16 c) := by
  simp only [certOk, Bool.and_eq_true, beq_iff_eq, List.all_eq_true] at hc
  obtain ⟨⟨hlen, hall⟩, hb⟩ := hc
  refine unsat_of_super ?_ (hv _ _ (EncB.parseDimacs_render nv L (litsBounded_spec hb)))
  intro cl hcl
  obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hcl
  have hi' : i < ds.length := by omega
  have hz : (ds[i], L[i]) ∈ ds.zip L := by
    have : i < (ds.zip L).length := by simp only [List.length_zip]; omega
    have e : (ds.zip L)[i] = (ds[i], L[i]) := by simp
    exact e ▸ List.getElem_mem this
  have h := hall _ hz
  simp only [clauseOk] at h
  split at h
  · rename_i s hs
    simp only [List.all_eq_true, List.contains_iff_mem] at h
    exact ⟨toDimacs16 s, List.mem_map_of_mem (clauseAt_mem hs), h⟩
  · cases h

/-- **From `CERT_BOUND` and the verdicts to the hypothesis of the end theorem**, for any split tree. -/
theorem leavesUnsat_of_texts {t : SplitTree}
    (h : ∀ c ∈ t.leaves, ∃ (nv : Nat) (ds : List Desc) (L : List (List Int)), certOk c nv ds L = true ∧
      ∀ n F, EncB.parseDimacs (EncB.render nv L) = some (n, F) → ¬ EncB.DimacsSatisfiable F) : LeavesUnsat t := by
  intro c hc
  obtain ⟨nv, ds, L, h1, h2⟩ := h c hc
  exact leafUnsat_of_text h1 h2

end N66L16

#print axioms N66L16.leavesUnsat_of_texts
#print axioms N66L16.leafUnsat_of_text
