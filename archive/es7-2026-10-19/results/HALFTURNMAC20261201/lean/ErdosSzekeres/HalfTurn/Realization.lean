import ErdosSzekeres.HalfTurn.TripleLiterals

namespace ErdosSzekeres.HalfTurn.Encoding

private theorem center_or_index : ∀ e : Element, e = .center ∨ ∃ i : Fin 34, e = .ofIndex i := by
  native_decide

private theorem index_ne_center : ∀ i : Fin 34, Element.ofIndex i ≠ .center := by native_decide

/-- Repeated points and diameters through the centre have zero signed area. -/
private theorem area_of_forced (c r) (t : Triple) (forced : t.forcedZero = true) :
    t.area c r = 0 := by
  obtain ⟨a,b,d⟩ := t
  simp only [Triple.forcedZero, decide_eq_true_eq] at forced
  rcases forced with rfl | rfl | rfl | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;>
    simp only [Triple.area, Element.point_opposite] <;> simp [Element.point, reflect, orient] <;> ring

/-- The general-position hypothesis rules out every other zero, including triples
containing the additional centre label. -/
theorem area_zero_iff {S c a r} (gp : GeneralPosition S) (card : S.card = 34)
    (closed : ∀ p ∈ S, reflect c p ∈ S) (h : NormalAt S c a r) (t : Triple) :
    t.area c r = 0 ↔ t.forcedZero = true := by
  refine ⟨?_, area_of_forced c r t⟩
  have hc := center_not_mem gp (by omega) closed
  have mem {e : Element} (ne : e ≠ .center) : Element.point c r e ∈ S := by
    obtain eq | ⟨i,rfl⟩ := center_or_index e
    · exact (ne eq).elim
    · simpa only [Element.point_ofIndex] using h.labelled_mem closed i
  have inj : Function.Injective (Element.point c r) := by
    intro e f eq
    rcases center_or_index e with rfl | ⟨i,rfl⟩ <;> rcases center_or_index f with rfl | ⟨j,rfl⟩
    · rfl
    · change c = Element.point c r (Element.ofIndex j) at eq
      exact (hc (eq.symm ▸ mem (index_ne_center j))).elim
    · change Element.point c r (Element.ofIndex i) = c at eq
      exact (hc (eq ▸ mem (index_ne_center i))).elim
    · simp only [Element.point_ofIndex] at eq
      exact congrArg Element.ofIndex ((h.bijective hc card closed).1 (Subtype.ext eq))
  have diameter {e f : Element} (he : e ≠ .center) (hf : f ≠ .center) (ne : e ≠ f)
      (zero : orient c (Element.point c r e) (Element.point c r f) = 0) :
      f = e.opposite := by
    have eq := (center_zero_iff gp hc closed (mem he) (mem hf) (inj.ne ne)).1 zero
    exact inj (eq.trans (Element.point_opposite c r e).symm)
  obtain ⟨x,y,z⟩ := t
  intro zero
  change orient (Element.point c r x) (Element.point c r y) (Element.point c r z) = 0 at zero
  apply decide_eq_true
  by_cases xy : x = y
  · exact Or.inl xy
  by_cases xz : x = z
  · exact Or.inr (Or.inl xz)
  by_cases yz : y = z
  · exact Or.inr (Or.inr (Or.inl yz))
  by_cases ex : x = .center
  · subst x
    exact Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, diameter (Ne.symm xy) (Ne.symm xz) yz zero⟩)))
  by_cases ey : y = .center
  · subst y
    have hz : orient c (Element.point c r x) (Element.point c r z) = 0 := by
      change orient (Element.point c r x) c (Element.point c r z) = 0 at zero
      rw [← orient_cycle] at zero
      rwa [orient_swap, neg_eq_zero] at zero
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, diameter ex (Ne.symm yz) xz hz⟩))))
  by_cases ez : z = .center
  · subst z
    have hz : orient c (Element.point c r x) (Element.point c r y) = 0 := by
      exact (orient_cycle (Element.point c r y) c (Element.point c r x)).trans
        ((orient_cycle (Element.point c r x) (Element.point c r y) c).trans zero)
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl, diameter ex ey xy hz⟩))))
  exact ((generalPosition_iff_orient_ne_zero S).1 gp _ (mem ex) _ (mem ey) _ (mem ez)
    (inj.ne xy) (inj.ne xz) (inj.ne yz) zero).elim

/-- Every one of the encoder's 35³ ordered triples has its correct geometric value. -/
theorem realizes_orientations {S c a r} (gp : GeneralPosition S) (card : S.card = 34)
    (closed : ∀ p ∈ S, reflect c p ∈ S) (h : NormalAt S c a r) (t : Triple) :
    (Certificate.literal t = 0 ↔ t.area c r = 0) ∧
    (Certificate.Holds (Certificate.assignment c r) (Certificate.literal t) ↔ 0 < t.area c r) := by
  have hz := area_zero_iff gp card closed h t
  cases eq : t.forcedZero with
  | true => simp [Certificate.literal_zero eq, hz.2 eq, Certificate.Holds]
  | false =>
    have nonzero : t.area c r ≠ 0 := fun e ↦ by simpa [eq] using hz.1 e
    exact ⟨iff_of_false (Certificate.literal_ne_zero eq) nonzero, Certificate.literal_correct _ _ _ eq nonzero⟩

end ErdosSzekeres.HalfTurn.Encoding

assert_no_sorry ErdosSzekeres.HalfTurn.Encoding.realizes_orientations
