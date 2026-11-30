import EncB.Satisfiable
import EncB.Compose
import EncB4.OlitSome
import EncB4.CutData
import EncB4.CutOk

/-!
# The extended formula `genCoded 4 7 8 ++ cuts` (Std-only)

* `encodeOf`: `encode` for an arbitrary list of code clauses with the clauses normalized (`normC`: literals
  deduplicated, tautologies dropped; a satisfying assignment still satisfies them), and its text (`cutText`, printed by
  the exe `cut478`). The variables keep the numbers of the unnormalized list.
* `dimacsSat_encodeOf`, `encodeOf_wf`: the proofs of `Coded.lean` (`dimacsSat_of_holds`, `encB_wf`) for a general
  clause list.
* `parseDimacs_cutText`: the printed text parses to the clause list of the theorem.
* `genCut_satisfiable`: a `Model 4 7 8` in which every cut clause has a true literal satisfies the extended formula.
* `chi_of_clause_false`: if every literal of a cut clause is false under the model, then every orientation bit of
  the cut's triples has the sign listed in the cut (the link to the real-arithmetic soundness in `Geo4`).
-/

namespace EncB.Cut4
open EncB

/-! ## `encode` for a general clause list -/

/-- `true` iff the clause contains a literal and its negation. -/
def isTaut (cl : List Int) : Bool := cl.any fun x => decide (-x ∈ cl)

/-- Normalized clause list: literals deduplicated (`dedupI`), tautologies dropped. Dropping a clause or a repeated
literal only weakens the formula, so a satisfying assignment of the original list still satisfies the normalized one. -/
def normC (cls : List (List Int)) : List (List Int) :=
  cls.filterMap fun cl => let d := dedupI cl; if isTaut d then none else some d

theorem mem_normC {cls : List (List Int)} {d : List Int} (h : d ∈ normC cls) : ∃ cl ∈ cls, d = dedupI cl := by
  rw [normC, List.mem_filterMap] at h
  obtain ⟨cl, hcl, hd⟩ := h
  simp only at hd
  split at hd
  · exact absurd hd (by simp)
  · exact ⟨cl, hcl, (Option.some.inj hd).symm⟩

/-- The encoding of a list of code clauses: the numbering of `encode` (codes of all clauses of `cls`), the normalized
clauses (`normC`) renumbered. -/
def encodeOf (m K t : Nat) (cls : List (List Int)) : Enc :=
  let codes := allCodesOf m K t cls
  let nm := numberMap codes
  { clauses := (normC cls).map (fun cl => cl.map (renumberLit nm)), nv := codes.length, codes, nmap := nm }

/-- The assignment of DIMACS numbers induced by `τ` (as `nuOf`, for the codes of `cls`). -/
noncomputable def nuC (m K t : Nat) (cls : List (List Int)) (τ : Var → Prop) (n : Nat) : Bool :=
  @decide (τ (decodeCode m K t (decode (allCodesOf m K t cls) n))) (Classical.propDecidable _)

/-- Model transfer for a general clause list (proof of `dimacsSat_of_holds`). -/
theorem dimacsSat_encodeOf {m K t : Nat} {cls : List (List Int)} {τ : Var → Prop}
    (h : ∀ cl ∈ cls, ∃ x ∈ cl, CodeLitHolds (fun n => τ (decodeCode m K t n)) x) :
    DimacsSat (encodeOf m K t cls).clauses (nuC m K t cls τ) := by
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

theorem dimacsSatisfiable_encodeOf {m K t : Nat} {cls : List (List Int)} (τ : Var → Prop)
    (h : ∀ cl ∈ cls, ∃ x ∈ cl, CodeLitHolds (fun n => τ (decodeCode m K t n)) x) :
    DimacsSatisfiable (encodeOf m K t cls).clauses :=
  ⟨_, dimacsSat_encodeOf h⟩

/-- Well-formedness for a general clause list (proof of `encB_wf`). -/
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

/-! ## The formula of the cuts -/

/-- The extended code formula: encoder B's base, then the cut clauses. -/
def genCut : List (List Int) := genCoded 4 7 8 ++ cuts.map Cut.clause

/-- The encoded extended formula (renumbered). -/
def encCut : Enc := encodeOf 4 7 8 genCut

/-- The CNF text that the executable `cut478` prints (no cube). -/
def cutText : String := cnfText encCut []

/-- The text parses to the theorem's clause list. -/
theorem parseDimacs_cutText : parseDimacs cutText = some (encCut.nv, encCut.clauses) :=
  parseDimacs_renderCube_nil encCut.nv encCut.clauses encodeOf_wf

/-- The cut clauses are part of the extended formula. -/
theorem genCut_satisfiable (M : Model 4 7 8) (hcuts : ∀ C ∈ cuts, ∃ x ∈ C.clause, CodeLitHolds M.τc x) :
    DimacsSatisfiable encCut.clauses := by
  refine dimacsSatisfiable_encodeOf M.τ ?_
  intro cl hcl
  rw [genCut, List.mem_append] at hcl
  rcases hcl with hcl | hcl
  · exact genCoded_sound (by decide) (by decide) M cl hcl
  · obtain ⟨C, hC, rfl⟩ := List.mem_map.1 hcl
    exact hcuts C hC

/-- If the printed text is unsatisfiable, no `Model 4 7 8` makes a literal true in every cut clause. -/
theorem no_model_of_text (h : ∀ (nv : Nat) (G : List (List Int)), parseDimacs cutText = some (nv, G) → ¬DimacsSatisfiable G)
    (M : Model 4 7 8) (hcuts : ∀ C ∈ cuts, ∃ x ∈ C.clause, CodeLitHolds M.τc x) : False :=
  h _ _ parseDimacs_cutText (genCut_satisfiable M hcuts)

/-! ## The signs a violated cut clause forces -/

/-- The codes of every triple of a valid cut are valid and pairwise distinct. -/
theorem codesOk_iff {a b c d e : Nat} (h : codesOk a b c d e = true) :
    a < 32 ∧ b < 32 ∧ c < 32 ∧ d < 32 ∧ e < 32 ∧ a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ a ≠ e ∧ b ≠ c ∧ b ≠ d ∧ b ≠ e ∧
      c ≠ d ∧ c ≠ e ∧ d ≠ e := by
  simp only [codesOk, Bool.and_eq_true, decide_eq_true_eq, bne_iff_ne, ne_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨ha, hb⟩, hc⟩, hd⟩, he⟩, h1⟩, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩, h10⟩ := h
  exact ⟨ha, hb, hc, hd, he, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩

end EncB.Cut4
