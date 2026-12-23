import L13.Masks

/-! An ordered subset of the 56 selectors encodes each L13 row support. -/

namespace L13

def support (mask : Nat) : List (Fin 56) :=
  (List.finRange 56).filter fun i ↦ mask.testBit i.val

def rows : List (List (Fin 56)) := masks.map support

theorem rows_length : rows.length = 4035 := by
  simpa only [rows, List.length_map] using (show masks.length = 4035 by decide +kernel)

theorem support_nodup (mask : Nat) : (support mask).Nodup :=
  List.Nodup.sublist List.filter_sublist (by decide +kernel : (List.finRange 56).Nodup)

theorem rows_nodup : ∀ T ∈ rows, T.Nodup := fun _ h ↦
  (List.mem_map.mp h).elim fun mask ⟨_, eq⟩ ↦ eq ▸ support_nodup mask

end L13
