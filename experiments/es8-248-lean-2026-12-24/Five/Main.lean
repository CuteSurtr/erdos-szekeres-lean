import Five.Sit

/-!
# At most five lock points in a configuration and its mirror image

`nl` blocks and `6 - nl` reflected blocks give a `Sit` (`not_six`). With at most four on each side, six together would contain 4 + 2, 3 + 3 or 2 + 4.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks ES8H3
open LockPts (Ch lockText lock_card_le_four)
open SixPts (Blk ll ml)

namespace Five

variable {n : ℕ} {c : Configuration n}

theorem not_six {nl : ℕ} (pos : 1 ≤ nl) (lt6 : nl < 6) {rows : List Row} (V : N857Enc.TextUnsat (text nl rows)) (Vl : N857Enc.TextUnsat ll.text)
    (Vm : N857Enc.TextUnsat ml.text) {nc : ¬ c.HasCap 7} {oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)}
    (nc' : ¬ (horizReflect c).HasCap 7) (oct' : ¬ HasConvexNGon 8 (Finset.univ.image (horizReflect c).point))
    (hL : nl ≤ (lockSet c nc oct).card) (hM : 6 - nl ≤ (lockSet (horizReflect c) nc' oct').card) : False := by
  obtain ⟨s, e, A, next⟩ := SixPts.row hL
  obtain ⟨s', e', A', next'⟩ := SixPts.row hM
  choose b hb b0 b6 using fun i => (A i).cup7
  choose d D d0 d6 using fun i => (A' i).mir.1
  obtain ⟨R, hR, R0, R1⟩ := (A ⟨nl - 1, by omega⟩).cap6
  obtain ⟨Z, hZ, Z4, Z5⟩ := (A' ⟨5 - nl, by omega⟩).mir.2.1
  let B : ℕ → ℕ → Fin n := fun i => if h : i < nl then b ⟨i, h⟩ else if h' : i < 6 then d ⟨5 - i, by omega⟩ else fun _ => e ⟨0, pos⟩
  have BL (i) (h : i < nl) : B i = b ⟨i, h⟩ := dif_pos h
  have BM (i) (h : nl ≤ i) (h' : i < 6) : B i = d ⟨5 - i, by omega⟩ := (dif_neg (by omega)).trans (dif_pos h')
  refine no_sit (B := B) (R := R) (Z := Z) V nc oct ⟨pos, lt6, fun i hi => ?_, fun i j ij hj => ?_, hR, ?_, ?_, hZ, ?_, ?_, fun i hi y z h1 h2 h3 => ?_,
    fun i hi hi' y z h1 h2 h3 => ?_, fun i hi => ?_, fun i hi hi' => ?_, fun i hi => ?_, fun i hi hi' => ?_⟩
  · rcases Nat.lt_or_ge i nl with h | h
    · rw [BL i h]; exact hb _
    · rw [BM i h hi]; exact D _
  · rcases Nat.lt_or_ge i nl with h | h <;> rcases Nat.lt_or_ge j nl with h' | h'
    · rw [BL i h, BL j h', b6, b0]; exact next _ _ ij
    · rw [BL i h, BM j h' hj, b6, d0]; exact SixPts.sep (nc := nc) (oct := oct) Vl Vm nc' oct' (A _) (A' _)
    · omega
    · rw [BM i h (by omega), BM j h' hj, d6, d0]; exact Fin.rev_lt_rev.mpr (next' _ _ (show 5 - j < 5 - i by omega))
  · rw [R0, BL _ (by omega), b0]
  · rw [R1, BL _ (by omega), b6]
  · rw [Z4, BM _ le_rfl lt6, d0]
  · rw [Z5, BM _ le_rfl lt6, d6]
  · rw [BL i hi, b6] at h2 h3 ⊢
    rw [BL i hi, b0] at h1
    exact (A _).lock y z h1 h2 h3
  · rw [BM i hi hi', d0] at h1 h3 ⊢
    rw [BM i hi hi', d6] at h2
    have := (A' ⟨5 - i, by omega⟩).lock y.rev z.rev (by rw [← Fin.rev_le_rev, Fin.rev_rev]; exact h2) (by rw [← Fin.rev_lt_rev, Fin.rev_rev]; exact h1)
      (by rw [← Fin.rev_lt_rev, Fin.rev_rev]; exact h3)
    rwa [horizReflect_cup, Fin.rev_rev, Fin.rev_rev] at this
  · obtain ⟨g, C, -, g1⟩ := (A ⟨i, hi⟩).cap6
    exact ⟨g, C, by rw [g1, BL i hi, b6]⟩
  · obtain ⟨g, C, g4, -⟩ := (A' ⟨5 - i, by omega⟩).mir.2.1
    exact ⟨g, C, by rw [g4, BM i hi hi', d0]⟩
  · obtain ⟨g, C, g5⟩ := (A ⟨i, hi⟩).cup6
    exact ⟨g, C, by rw [g5, BL i hi, b0]⟩
  · obtain ⟨g, C, g0⟩ := (A' ⟨5 - i, by omega⟩).mir.2.2.1
    exact ⟨g, C, by rw [g0, BM i hi hi', d6]⟩

/-- **At most five lock points in a configuration and its mirror image together**, from the solver verdicts on five texts. -/
theorem lock_sum_le_five (V5 : N857Enc.TextUnsat lockText) (Vl : N857Enc.TextUnsat ll.text) (Vm : N857Enc.TextUnsat ml.text)
    (V42 : N857Enc.TextUnsat l4m2) (V33 : N857Enc.TextUnsat l3m3) (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (nc' : ¬ (horizReflect c).HasCap 7) (oct' : ¬ HasConvexNGon 8 (Finset.univ.image (horizReflect c).point)) :
    (lockSet c nc oct).card + (lockSet (horizReflect c) nc' oct').card ≤ 5 := by
  have h1 := lock_card_le_four nc oct V5
  have h2 := lock_card_le_four nc' oct' V5
  have h42 : ¬ (4 ≤ (lockSet c nc oct).card ∧ 2 ≤ (lockSet (horizReflect c) nc' oct').card) :=
    fun h => not_six (nl := 4) (by omega) (by omega) V42 Vl Vm nc' oct' h.1 h.2
  have h33 : ¬ (3 ≤ (lockSet c nc oct).card ∧ 3 ≤ (lockSet (horizReflect c) nc' oct').card) :=
    fun h => not_six (nl := 3) (by omega) (by omega) V33 Vl Vm nc' oct' h.1 h.2
  have h24 : ¬ (4 ≤ (lockSet (horizReflect c) nc' oct').card ∧ 2 ≤ (lockSet c nc oct).card) := fun h => by
    have back (d : Configuration n) (hd : d = c) (a : ¬ d.HasCap 7) (b : ¬ HasConvexNGon 8 (Finset.univ.image d.point)) :
        2 ≤ (lockSet d a b).card := by subst hd; exact h.2
    exact not_six (c := horizReflect c) (nl := 4) (by omega) (by omega) V42 Vl Vm (by rwa [horizReflect_horizReflect]) (by rwa [horizReflect_horizReflect]) h.1
      (back _ (horizReflect_horizReflect c) _ _)
  omega

end Five

#print axioms Five.lock_sum_le_five
