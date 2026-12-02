import Model56.GP0
import Model56.GP1
import Model56.GP2
import Model56.GP3

/-!
# RESULTS row D10, the abstract 56-point model
-/

namespace Model56

theorem gp_all : ∀ a : Fin 56, gpOk a = true := by
  intro a
  fin_cases a
  · exact gp_0
  · exact gp_1
  · exact gp_2
  · exact gp_3
  · exact gp_4
  · exact gp_5
  · exact gp_6
  · exact gp_7
  · exact gp_8
  · exact gp_9
  · exact gp_10
  · exact gp_11
  · exact gp_12
  · exact gp_13
  · exact gp_14
  · exact gp_15
  · exact gp_16
  · exact gp_17
  · exact gp_18
  · exact gp_19
  · exact gp_20
  · exact gp_21
  · exact gp_22
  · exact gp_23
  · exact gp_24
  · exact gp_25
  · exact gp_26
  · exact gp_27
  · exact gp_28
  · exact gp_29
  · exact gp_30
  · exact gp_31
  · exact gp_32
  · exact gp_33
  · exact gp_34
  · exact gp_35
  · exact gp_36
  · exact gp_37
  · exact gp_38
  · exact gp_39
  · exact gp_40
  · exact gp_41
  · exact gp_42
  · exact gp_43
  · exact gp_44
  · exact gp_45
  · exact gp_46
  · exact gp_47
  · exact gp_48
  · exact gp_49
  · exact gp_50
  · exact gp_51
  · exact gp_52
  · exact gp_53
  · exact gp_54
  · exact gp_55

/-- **The sign table is a 4-fold symmetric, Grassmann–Plücker consistent sign table, and no 4-fold symmetric set of 56 points has these signs.** -/
theorem model56 :
    (∀ i j k : Fin 56, i < j → j < k → chi (rotLab i) (rotLab j) (rotLab k) = chi i j k) ∧
    (∀ a b c d e : Fin 56, b < c → c < d → d < e → b ≠ a → c ≠ a → d ≠ a → e ≠ a → ∀ s : SignType,
      ¬(chi a b c * chi a d e = s ∧ -(chi a b d * chi a c e) = s ∧ chi a b e * chi a c d = s)) ∧
    ¬∃ P : Fin 56 → ℝ × ℝ, (∀ p, P (rotLab p) = (-(P p).2, (P p).1)) ∧
      ∀ i j k : Fin 56, i < j → j < k → SignType.sign (det (P i) (P j) (P k)) = chi i j k := by
  refine ⟨fun i j k hij hjk => ?_, fun a b c d e hbc hcd hde hb hc hd he s => gp_sound (gp_all a) hbc hcd hde hb hc hd he s, not_realizable⟩
  have h := rot_ok
  simp only [rotOk, List.all_eq_true, Bool.or_eq_true, Bool.not_eq_true', decide_eq_false_iff_not, decide_eq_true_eq] at h
  have h1 := ((h k (List.mem_finRange k) j (List.mem_finRange j)).resolve_left (fun hn => hn hjk) i (List.mem_finRange i)).resolve_left (fun hn => hn hij)
  rw [h1]
  unfold chi
  rw [if_pos (show i.val < j.val from hij), if_pos (show j.val < k.val from hjk)]

end Model56
