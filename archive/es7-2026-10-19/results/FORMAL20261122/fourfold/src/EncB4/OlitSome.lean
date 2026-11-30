import EncB.SoundOlit
import EncB4.CutDefs

/-!
# `olit` is defined on distinct valid labels (Std-only)

The clause generator of the cuts (`EncB4.CutDefs.litOf`) takes the literal of every ordered triple. Here: for three
distinct valid labels (`Distinct3`), `olit m (orbVarC m t)` returns a literal, so no literal is lost.
-/

namespace EncB.Cut4
open EncB

/-- `canon` selects one of the three sorted rotations. -/
theorem canon_mem (m : Nat) (P Q R : Pt) :
    ∃ p0 ∈ [P, Q, R], canon m [P, Q, R] = insSort ptLt (rotate m p0.2 [P, Q, R]) := by
  unfold canon
  simp only [List.foldl_cons, List.foldl_nil, List.mem_cons, List.not_mem_nil, or_false]
  by_cases h1 : lexLt ptLt (insSort ptLt (rotate m Q.snd [P, Q, R])) (insSort ptLt (rotate m P.snd [P, Q, R])) = true
  · rw [if_pos h1]
    dsimp only
    split
    · exact ⟨R, Or.inr (Or.inr rfl), rfl⟩
    · exact ⟨Q, Or.inr (Or.inl rfl), rfl⟩
  · rw [if_neg h1]
    dsimp only
    split
    · exact ⟨R, Or.inr (Or.inr rfl), rfl⟩
    · exact ⟨P, Or.inl rfl, rfl⟩

/-- `insSort ptLt` of three valid, pairwise distinct labels: the key of `orb` is valid (`orbKeyOk`). -/
theorem orbKeyOk_insSort {x y z : Pt} (hx : PtOk 4 8 x) (hy : PtOk 4 8 y) (hz : PtOk 4 8 z) (hxy : x ≠ y)
    (hxz : x ≠ z) (hyz : y ≠ z) : orbKeyOk 4 8 (insSort ptLt [x, y, z]) = true := by
  have ox : ptOkB 4 8 x = true := by simp [ptOkB, hx.1, hx.2]
  have oy : ptOkB 4 8 y = true := by simp [ptOkB, hy.1, hy.2]
  have oz : ptOkB 4 8 z = true := by simp [ptOkB, hz.1, hz.2]
  simp only [insSort, List.foldr, insertBy]
  cases h1 : ptLt z y <;> cases h2 : ptLt z x <;> cases h3 : ptLt y x <;> cases h4 : ptLt x z <;>
    cases h5 : ptLt x y <;>
      simp [orbKeyOk, insertBy, h1, h2, h3, h4, h5, ox, oy, oz, hxy, hxz, hyz, hxy.symm, hxz.symm,
        hyz.symm]

theorem rotBy_inj {X Y : Pt} {s : Nat} (hX : X.2 < 4) (hY : Y.2 < 4) (h : rotBy 4 s X = rotBy 4 s Y) : X = Y := by
  obtain ⟨i, k⟩ := X
  obtain ⟨j, l⟩ := Y
  simp only [rotBy, Prod.mk.injEq] at h
  obtain ⟨h1, h2⟩ := h
  have : k = l := by simp only at hX hY; omega
  subst h1
  subst this
  rfl

theorem ptOk_of_rotBy4 {X : Pt} {s : Nat} (hX : PtOk 4 8 X) : PtOk 4 8 (rotBy 4 s X) := ptOk_rotBy hX

/-- `olit` is defined on three distinct valid labels. -/
theorem olit_isSome {P Q R : Pt} (hP : PtOk 4 8 P) (hQ : PtOk 4 8 Q) (hR : PtOk 4 8 R) (hd : Distinct3 P Q R) :
    ∃ l, olit 4 (orbVarC 4 8) P Q R = some l := by
  obtain ⟨p0, hp0, hc⟩ := canon_mem 4 P Q R
  have hfind : ([P, Q, R].find? fun p0 => insSort ptLt (rotate 4 p0.2 [P, Q, R]) == canon 4 [P, Q, R]).isSome := by
    rw [List.find?_isSome]
    exact ⟨p0, hp0, by rw [hc]; simp⟩
  obtain ⟨q, hq⟩ := Option.isSome_iff_exists.1 hfind
  -- the key is three distinct valid labels
  have hkey : orbKeyOk 4 8 (canon 4 [P, Q, R]) = true := by
    rw [hc]
    have hrot : rotate 4 p0.2 [P, Q, R] =
        [rotBy 4 (negMod 4 p0.2) P, rotBy 4 (negMod 4 p0.2) Q, rotBy 4 (negMod 4 p0.2) R] := rfl
    rw [hrot]
    obtain ⟨h1, h2, h3⟩ := hd
    refine orbKeyOk_insSort (ptOk_of_rotBy4 hP) (ptOk_of_rotBy4 hQ) (ptOk_of_rotBy4 hR) ?_ ?_ ?_
    · exact fun e => h1 (rotBy_inj hP.2 hQ.2 e)
    · exact fun e => h2 (rotBy_inj hP.2 hR.2 e)
    · exact fun e => h3 (rotBy_inj hQ.2 hR.2 e)
  have hv : orbVarC 4 8 (canon 4 [P, Q, R]) = some (orbCode 4 8 (canon 4 [P, Q, R])) := by
    simp only [orbVarC, hkey, if_true]
  have hsome : (olit 4 (orbVarC 4 8) P Q R).isSome = true := by
    simp only [olit, hq, hv]
    rfl
  exact Option.isSome_iff_exists.1 hsome

end EncB.Cut4
