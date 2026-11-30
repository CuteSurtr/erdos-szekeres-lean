import EncB4.CutCompose

/-!
# A false cut clause forces the cut's orientation signs (Std-only)

`chi_of_clause_false`: in a `Model 4 7 8`, if every literal of `C.clause` is false, every signed triple `(x, y, z, s)`
of the cut `C` (with `C.ok = true`) satisfies `M.chi (lab x) (lab y) (lab z) = s`. `lab x = (x/4, x%4)` are the labels.
-/

namespace EncB.Cut4
open EncB

/-- The triples of a valid cut consist of valid, pairwise distinct codes. -/
theorem trips_ok {C : Cut} (hC : C.ok = true) {x y z : Nat} {s : Bool} (h : (x, y, z, s) ∈ C.trips) :
    x < 32 ∧ y < 32 ∧ z < 32 ∧ x ≠ y ∧ x ≠ z ∧ y ≠ z := by
  cases C with
  | gp a b c d e w =>
    simp only [Cut.ok, gpOk, Bool.and_eq_true] at hC
    obtain ⟨⟨hc, -⟩, -⟩ := hC
    obtain ⟨h1, h2, h3, h4, h5, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10⟩ := codesOk_iff hc
    simp only [Cut.trips, trips, List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ <;> exact ⟨by omega, by omega, by omega, by omega, by omega, by omega⟩
  | bq rows =>
    simp only [Cut.ok, bqOk, Bool.and_eq_true, List.all_eq_true] at hC
    obtain ⟨⟨-, hrows⟩, -⟩ := hC
    simp only [Cut.trips, List.mem_flatMap] at h
    obtain ⟨r, hr, hmem⟩ := h
    have hro := hrows r hr
    simp only [Row.ok, Bool.and_eq_true] at hro
    obtain ⟨⟨⟨⟨⟨⟨hc, -⟩, -⟩, -⟩, -⟩, -⟩, -⟩ := hro
    obtain ⟨h1, h2, h3, h4, h5, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10⟩ := codesOk_iff hc
    simp only [trips, List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at hmem
    rcases hmem with ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ <;> exact ⟨by omega, by omega, by omega, by omega, by omega, by omega⟩

/-- `lab` of distinct codes below 32 are distinct valid labels. -/
theorem lab_ptOk {x : Nat} (h : x < 32) : PtOk 4 8 (lab x) := by
  simp only [PtOk, lab]
  omega

theorem lab_inj {x y : Nat} (hx : x < 32) (hy : y < 32) (h : lab x = lab y) : x = y := by
  simp only [lab, Prod.mk.injEq] at h
  omega

/-- The literal of a triple of valid, distinct codes. -/
theorem litOf_eq {x y z : Nat} {s : Bool} (hx : x < 32) (hy : y < 32) (hz : z < 32) (hxy : x ≠ y) (hxz : x ≠ z)
    (hyz : y ≠ z) : ∃ l : Int, olit 4 (orbVarC 4 8) (lab x) (lab y) (lab z) = some l ∧
      litOf (x, y, z, s) = some (if s then -l else l) := by
  obtain ⟨l, hl⟩ := olit_isSome (lab_ptOk hx) (lab_ptOk hy) (lab_ptOk hz)
    ⟨fun e => hxy (lab_inj hx hy e), fun e => hxz (lab_inj hx hz e), fun e => hyz (lab_inj hy hz e)⟩
  refine ⟨l, hl, ?_⟩
  simp only [litOf, hl, Option.map_some]

/-- If every literal of a cut clause is false under the model, the model has the cut's signs. -/
theorem chi_of_clause_false (M : Model 4 7 8) {C : Cut} (hC : C.ok = true)
    (hf : ∀ l ∈ C.clause, ¬CodeLitHolds M.τc l) {x y z : Nat} {s : Bool} (hmem : (x, y, z, s) ∈ C.trips) :
    M.chi (lab x) (lab y) (lab z) = s := by
  obtain ⟨hx, hy, hz, hxy, hxz, hyz⟩ := trips_ok hC hmem
  obtain ⟨l, hl, hlit⟩ := litOf_eq (s := s) hx hy hz hxy hxz hyz
  have hin : (if s then -l else l) ∈ C.clause := by
    rw [Cut.clause, mem_dedupI, List.mem_filterMap]
    exact ⟨(x, y, z, s), hmem, hlit⟩
  have hno := hf _ hin
  have hspec := olitSpec M (lab x) (lab y) (lab z) l (lab_ptOk hx) (lab_ptOk hy) (lab_ptOk hz) hl
  cases s with
  | false =>
    simp only [Bool.false_eq_true, if_false] at hno
    have h1 : ¬M.chi (lab x) (lab y) (lab z) = true := fun h => hno ((hspec.2).2 h)
    exact Bool.eq_false_iff.2 h1
  | true =>
    simp only [if_true] at hno
    rw [codeLitHolds_neg hspec.1] at hno
    have h1 : CodeLitHolds M.τc l := Classical.byContradiction hno
    exact (hspec.2).1 h1

end EncB.Cut4
