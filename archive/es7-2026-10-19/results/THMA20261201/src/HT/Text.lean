import EncB.Compose

/-!
# Texts of code formulas (Std-only)

* `encodeL cls`: the DIMACS formula of a list of code clauses: literals deduplicated, tautologies dropped, codes
  numbered densely in order of appearance. `textOf cls` is the text printed by the executable.
* `satisfiable_text`: if every clause has a true literal, the text parses to a satisfiable formula.
-/

namespace HT
open EncB

/-! ## Literals of codes -/

theorem holds_pos {τ : Nat → Prop} {x : Nat} (hx : 0 < x) : CodeLitHolds τ (x : Int) ↔ τ x := by
  unfold CodeLitHolds
  constructor
  · rintro (⟨-, h⟩ | ⟨h, -⟩)
    · simpa using h
    · omega
  · intro h
    exact Or.inl ⟨by omega, by simpa using h⟩

theorem holds_neg {τ : Nat → Prop} {x : Int} (hx : x ≠ 0) : CodeLitHolds τ (-x) ↔ ¬CodeLitHolds τ x := by
  unfold CodeLitHolds
  rw [Int.natAbs_neg]
  constructor
  · rintro (⟨h, h1⟩ | ⟨h, h1⟩) (⟨h', h1'⟩ | ⟨h', h1'⟩)
    · omega
    · exact h1' h1
    · exact h1 h1'
    · omega
  · intro h
    rcases Int.lt_trichotomy x 0 with hlt | heq | hgt
    · by_cases ht : τ x.natAbs
      · exact Or.inl ⟨by omega, ht⟩
      · exact absurd (Or.inr ⟨hlt, ht⟩) h
    · exact absurd heq hx
    · by_cases ht : τ x.natAbs
      · exact absurd (Or.inl ⟨hgt, ht⟩) h
      · exact Or.inr ⟨by omega, ht⟩

/-! ## Normalized clauses, texts -/

/-- `true` iff the clause contains a literal and its negation. -/
def isTaut (cl : List Int) : Bool := cl.any fun x => decide (-x ∈ cl)

/-- Remove repeated literals (keeping the last occurrence). -/
def dedupL : List Int → List Int
  | [] => []
  | x :: l => if x ∈ l then dedupL l else x :: dedupL l

theorem mem_dedupL {x : Int} : ∀ {l : List Int}, x ∈ dedupL l ↔ x ∈ l
  | [] => Iff.rfl
  | y :: l => by
    unfold dedupL
    split
    · rename_i h
      rw [mem_dedupL, List.mem_cons]
      constructor
      · exact Or.inr
      · rintro (rfl | h')
        · exact h
        · exact h'
    · rw [List.mem_cons, List.mem_cons, mem_dedupL]

/-- Normalized clauses: literals deduplicated, tautologies dropped. -/
def normC (cls : List (List Int)) : List (List Int) :=
  cls.filterMap fun cl => let d := dedupL cl; if isTaut d then none else some d

theorem mem_normC {cls : List (List Int)} {d : List Int} (h : d ∈ normC cls) : ∃ cl ∈ cls, d = dedupL cl := by
  rw [normC, List.mem_filterMap] at h
  obtain ⟨cl, hcl, hd⟩ := h
  simp only at hd
  split at hd
  · exact absurd hd (by simp)
  · exact ⟨cl, hcl, (Option.some.inj hd).symm⟩

/-- The codes of the clauses in order of first appearance (`bound`: size of the marking array). -/
def codesOf (bound : Nat) (cls : List (List Int)) : List Nat :=
  (cls.foldl clauseStep (Array.replicate bound false, [])).2.reverse

theorem mem_codesOf {bound : Nat} {cls : List (List Int)} {cl : List Int} {x : Int} (hcl : cl ∈ cls) (hx : x ∈ cl) :
    x.natAbs ∈ codesOf bound cls := by
  rw [codesOf, List.mem_reverse]
  exact (mem_dedup_clauses cls _ (seenInv_init bound)).2.1 cl hcl x hx

/-- The encoding of a list of code clauses. -/
def encodeL (bound : Nat) (cls : List (List Int)) : Enc :=
  let codes := codesOf bound cls
  let nm := numberMap codes
  { clauses := (normC cls).map (fun cl => cl.map (renumberLit nm)), nv := codes.length, codes, nmap := nm }

/-- The text the executable prints. -/
def textOf (bound : Nat) (cls : List (List Int)) : String := cnfText (encodeL bound cls) []

/-- The assignment of DIMACS numbers induced by a predicate on codes. -/
noncomputable def nuL (bound : Nat) (cls : List (List Int)) (τ : Nat → Prop) (m : Nat) : Bool :=
  @decide (τ (decode (codesOf bound cls) m)) (Classical.propDecidable _)

theorem dimacsSat_encodeL {bound : Nat} {cls : List (List Int)} {τ : Nat → Prop}
    (h : ∀ cl ∈ cls, ∃ x ∈ cl, CodeLitHolds τ x) :
    DimacsSat (encodeL bound cls).clauses (nuL bound cls τ) := by
  intro c hc
  simp only [encodeL, List.mem_map] at hc
  obtain ⟨d, hd, rfl⟩ := hc
  obtain ⟨cl, hcl, rfl⟩ := mem_normC hd
  obtain ⟨x, hx, hhold⟩ := h cl hcl
  have hxd : x ∈ dedupL cl := mem_dedupL.2 hx
  have hmem : x.natAbs ∈ codesOf bound cls := mem_codesOf hcl hx
  have hdec := decode_numberMap hmem
  have hnum := numberMap_getD_le hmem
  refine ⟨renumberLit (numberMap (codesOf bound cls)) x, List.mem_map_of_mem hxd, ?_⟩
  rcases hhold with ⟨hpos, hτ⟩ | ⟨hneg, hτ⟩
  · left
    rw [renumberLit, if_pos hpos]
    refine ⟨by omega, ?_⟩
    rw [Int.natAbs_natCast, nuL, hdec]
    exact @decide_eq_true _ (Classical.propDecidable _) hτ
  · right
    rw [renumberLit, if_neg (by omega)]
    refine ⟨by omega, ?_⟩
    rw [Int.natAbs_neg, Int.natAbs_natCast, nuL, hdec]
    exact @decide_eq_false _ (Classical.propDecidable _) hτ

theorem encodeL_wf {bound : Nat} {cls : List (List Int)} :
    ∀ cl ∈ (encodeL bound cls).clauses, ∀ l ∈ cl, l ≠ 0 ∧ l.natAbs ≤ (encodeL bound cls).nv := by
  intro c hc l hl
  simp only [encodeL, List.mem_map] at hc
  obtain ⟨d, hd, rfl⟩ := hc
  obtain ⟨cl, hcl, rfl⟩ := mem_normC hd
  rw [List.mem_map] at hl
  obtain ⟨x, hx, rfl⟩ := hl
  have hnum := numberMap_getD_le (mem_codesOf (bound := bound) hcl (mem_dedupL.1 hx))
  simp only [encodeL]
  rw [renumberLit]
  split
  · rw [Int.natAbs_natCast]
    exact ⟨by omega, hnum.2⟩
  · rw [Int.natAbs_neg, Int.natAbs_natCast]
    exact ⟨by omega, hnum.2⟩

/-- The text parses to the clause list of the theorem. -/
theorem parseDimacs_textOf (bound : Nat) (cls : List (List Int)) :
    parseDimacs (textOf bound cls) = some ((encodeL bound cls).nv, (encodeL bound cls).clauses) :=
  parseDimacs_renderCube_nil _ _ encodeL_wf

/-- A text denotes an unsatisfiable formula (the form of a verdict hypothesis). -/
def TextUnsat (s : String) : Prop :=
  ∀ (nv : Nat) (G : List (List Int)), parseDimacs s = some (nv, G) → ¬DimacsSatisfiable G

/-- If the text is unsatisfiable, no predicate makes a literal true in every clause. -/
theorem no_model_of_text {bound : Nat} {cls : List (List Int)} (h : TextUnsat (textOf bound cls)) (τ : Nat → Prop)
    (hτ : ∀ cl ∈ cls, ∃ x ∈ cl, CodeLitHolds τ x) : False :=
  h _ _ (parseDimacs_textOf bound cls) ⟨_, dimacsSat_encodeL hτ⟩

end HT
