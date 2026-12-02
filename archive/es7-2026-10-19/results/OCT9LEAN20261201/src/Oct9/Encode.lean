import EncB.Satisfiable
import EncB.Compose

/-!
# The encoding of a general list of code clauses (Std-only)

The definitions and proofs of `FORMAL20261122/fourfold/src/EncB4/CutCompose.lean` for an arbitrary clause list: the numbering of `EncB.encode`, normalized clauses (literals deduplicated, tautologies
dropped), the printed text, and the transfer of a model. The assignment is a predicate on codes.
-/

namespace Oct9
open EncB

/-- Remove duplicates of a list of integers. -/
def dedupI : List Int → List Int
  | [] => []
  | x :: l => let r := dedupI l; if x ∈ r then r else x :: r

theorem mem_dedupI {x : Int} : ∀ {l : List Int}, x ∈ dedupI l ↔ x ∈ l
  | [] => Iff.rfl
  | y :: l => by
    have ih := mem_dedupI (x := x) (l := l)
    by_cases h : y ∈ dedupI l
    · simp only [dedupI, h, if_true, List.mem_cons, ih]
      constructor
      · intro hx
        exact Or.inr hx
      · rintro (rfl | hx)
        · exact (mem_dedupI (x := x) (l := l)).1 h
        · exact hx
    · simp only [dedupI, h, if_false, List.mem_cons, ih]

/-- `true` iff the clause contains a literal and its negation. -/
def isTaut (cl : List Int) : Bool := cl.any fun x => decide (-x ∈ cl)

/-- Literals deduplicated, tautologies dropped. -/
def normC (cls : List (List Int)) : List (List Int) :=
  cls.filterMap fun cl => let d := dedupI cl; if isTaut d then none else some d

theorem mem_normC {cls : List (List Int)} {d : List Int} (h : d ∈ normC cls) : ∃ cl ∈ cls, d = dedupI cl := by
  rw [normC, List.mem_filterMap] at h
  obtain ⟨cl, hcl, hd⟩ := h
  simp only at hd
  split at hd
  · exact absurd hd (by simp)
  · exact ⟨cl, hcl, (Option.some.inj hd).symm⟩

/-- The encoding of a list of code clauses. -/
def encodeOf (m K t : Nat) (cls : List (List Int)) : Enc :=
  let codes := allCodesOf m K t cls
  let nm := numberMap codes
  { clauses := (normC cls).map (fun cl => cl.map (renumberLit nm)), nv := codes.length, codes, nmap := nm }

/-- The assignment of DIMACS numbers induced by a predicate on codes. -/
noncomputable def nuC (m K t : Nat) (cls : List (List Int)) (τc : Nat → Prop) (n : Nat) : Bool :=
  @decide (τc (decode (allCodesOf m K t cls) n)) (Classical.propDecidable _)

/-- Model transfer. -/
theorem dimacsSat_encodeOf {m K t : Nat} {cls : List (List Int)} {τc : Nat → Prop} (h : ∀ cl ∈ cls, ∃ x ∈ cl, CodeLitHolds τc x) :
    DimacsSat (encodeOf m K t cls).clauses (nuC m K t cls τc) := by
  intro c hc
  simp only [encodeOf, List.mem_map] at hc
  obtain ⟨d, hd, rfl⟩ := hc
  obtain ⟨cl, hcl, rfl⟩ := mem_normC hd
  obtain ⟨x, hx, hhold⟩ := h cl hcl
  have hxd : x ∈ dedupI cl := mem_dedupI.2 hx
  have hmem : x.natAbs ∈ allCodesOf m K t cls := mem_allCodesOf hcl hx
  have hdec := decode_numberMap hmem
  have hnum := numberMap_getD_le hmem
  refine ⟨renumberLit (numberMap (allCodesOf m K t cls)) x, List.mem_map_of_mem hxd, ?_⟩
  rcases hhold with ⟨hpos, hτ⟩ | ⟨hneg, hτ⟩
  · left
    rw [renumberLit, if_pos hpos]
    refine ⟨by omega, ?_⟩
    rw [Int.natAbs_natCast, nuC, hdec]
    exact @decide_eq_true _ (Classical.propDecidable _) hτ
  · right
    rw [renumberLit, if_neg (by omega)]
    refine ⟨by omega, ?_⟩
    rw [Int.natAbs_neg, Int.natAbs_natCast, nuC, hdec]
    exact @decide_eq_false _ (Classical.propDecidable _) hτ

theorem encodeOf_wf {m K t : Nat} {cls : List (List Int)} :
    ∀ cl ∈ (encodeOf m K t cls).clauses, ∀ l ∈ cl, l ≠ 0 ∧ l.natAbs ≤ (encodeOf m K t cls).nv := by
  intro c hc l hl
  simp only [encodeOf, List.mem_map] at hc
  obtain ⟨d, hd, rfl⟩ := hc
  obtain ⟨cl, hcl, rfl⟩ := mem_normC hd
  rw [List.mem_map] at hl
  obtain ⟨x, hx, rfl⟩ := hl
  have hnum := numberMap_getD_le (mem_allCodesOf (m := m) (K := K) (t := t) hcl (mem_dedupI.1 hx))
  simp only [encodeOf]
  rw [renumberLit]
  split
  · rw [Int.natAbs_natCast]
    exact ⟨by omega, hnum.2⟩
  · rw [Int.natAbs_neg, Int.natAbs_natCast]
    exact ⟨by omega, hnum.2⟩

/-- The printed text of a list of code clauses. -/
def textOf (m K t : Nat) (cls : List (List Int)) : String := cnfText (encodeOf m K t cls) []

/-- "The text is unsatisfiable": every clause list that the reference parser reads from it is. -/
def TextUnsat (s : String) : Prop := ∀ (nv : Nat) (G : List (List Int)), parseDimacs s = some (nv, G) → ¬DimacsSatisfiable G

/-- An unsatisfiable text has no model. -/
theorem no_model_of_text {m K t : Nat} {cls : List (List Int)} (h : TextUnsat (textOf m K t cls)) (τc : Nat → Prop) (hτ : ∀ cl ∈ cls, ∃ x ∈ cl, CodeLitHolds τc x) : False :=
  h _ _ (parseDimacs_renderCube_nil (encodeOf m K t cls).nv (encodeOf m K t cls).clauses encodeOf_wf) ⟨_, dimacsSat_encodeOf hτ⟩

end Oct9
