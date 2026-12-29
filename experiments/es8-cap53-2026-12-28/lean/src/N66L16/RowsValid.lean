import N66L16.ChkAll
import N66L16.Sem

/-!
# N66L16.RowsValid: N11, every row of the frozen formula is valid

A row contains the minimal row that `rowWit` names (`coverOk_all`); the minimal row has a certificate (`minOk_all`), which
November's `chkRow_sound` turns into validity; a superset of a valid row is valid.
-/

namespace N66L16
open ErdosSzekeres ErdosSzekeres.Omission N66E15 N66G15 N66R15Enc N66R15Chk N66R15Geo

theorem mem_cover : ∀ {ms is : List ℕ}, coverOk ms is = true → ∀ m ∈ ms, ∃ i, coverRow m i = true
  | [], [], _, _, h => absurd h List.not_mem_nil
  | m :: ms, i :: is, h, x, hx => by
    simp only [coverOk, Bool.and_eq_true] at h
    rcases List.mem_cons.1 hx with rfl | hx
    · exact ⟨i, h.1⟩
    · exact mem_cover h.2 x hx
  | [], _ :: _, h, _, _ => by simp [coverOk] at h
  | _ :: _, [], h, _, _ => by simp [coverOk] at h

theorem minAt_mem {i m : ℕ} (h : minAt i = some m) : ∃ ch ∈ minChunks, m ∈ ch.1 := by
  unfold minAt at h
  obtain ⟨ch, hc, hm⟩ := Option.bind_eq_some_iff.1 h
  exact ⟨ch, List.mem_of_getElem? hc, List.mem_of_getElem? hm⟩

/-- **N11.** -/
theorem rowsValid16 (h : N66R15Geo.RowCertsUnsat) : RowsValid R16 := by
  intro T hT
  obtain ⟨m, hm, rfl⟩ := List.mem_map.1 hT
  obtain ⟨i, hi⟩ := mem_cover coverOk_all m hm
  unfold coverRow at hi
  split at hi
  · rename_i m' hm'
    have hsub : m' &&& m = m' := by simpa using hi
    obtain ⟨ch, hch, hmem⟩ := minAt_mem hm'
    obtain ⟨hlt, rc, hrc⟩ := chkRows_mem (minOk_all ch hch) (natStates m') (List.mem_map_of_mem hmem)
    refine rowValid_mono (chkRow_sound h hlt hrc) fun x hx => ?_
    obtain ⟨s, hs, rfl⟩ := List.mem_map.1 hx
    have hs70 := hlt s hs
    have hb : m'.testBit s = true := (List.mem_filter.1 hs).2
    refine List.mem_filter.2 ⟨by simp [fr70], ?_⟩
    have hv : (N66R15Enc.toFin70 s).val = s := Nat.mod_eq_of_lt hs70
    rw [hv]
    have := congrArg (fun n => n.testBit s) hsub
    simp only [Nat.testBit_and, hb, Bool.true_and] at this
    exact this
  · cases hi

end N66L16

#print axioms N66L16.rowsValid16
