import L13.Rows
import L13.MaskBuckets
import Mathlib.Data.List.Nodup
import Mathlib.Data.List.FinRange

/-! Distinctness across the whole ordered list of 4,035 supports. -/

namespace L13

private theorem masks_distinct : masks.Nodup := by
  apply List.nodup_iff_count.mpr
  intro x
  have h := List.nodup_iff_count.mp (MaskBuckets.verified (x % 61) (Nat.mod_lt _ (by decide))) x
  simpa [MaskBuckets.bucket, List.count_filter] using h

set_option maxRecDepth 65536 in
private theorem small : ∀ x ∈ masks, x < 2^56 := by
  simpa using List.all_eq_true.mp (by decide +kernel : masks.all (· < 2^56) = true)

private theorem support_inj {x y : Nat} (hx : x < 2^56) (hy : y < 2^56)
    (e : support x = support y) : x = y := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i < 56
  · have h := congrArg (fun s : List (Fin 56) ↦ (⟨i,hi⟩ : Fin 56) ∈ s) e
    simpa [support, List.mem_finRange] using h
  · have p : 2^56 ≤ 2^i := Nat.pow_le_pow_right (by decide) (by omega)
    rw [Nat.testBit_lt_two_pow (hx.trans_le p), Nat.testBit_lt_two_pow (hy.trans_le p)]

theorem distinct_rows : rows.Nodup :=
  List.Nodup.map_on (fun x hx y hy eq ↦ support_inj (small x hx) (small y hy) eq) masks_distinct

end L13
