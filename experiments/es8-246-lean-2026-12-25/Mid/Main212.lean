import Mid.Reduce
import Mid.T212a
import Mid.T212b

/-!
# The twelve root windows of class (2,1,2) from the verdict of one run

`PP`: a list of cubes for the six rows; it may be any list that covers all cases (checked by `covers`), so patterns with stars and
splits by further names are allowed. The bound 246 uses only `win212` and `tab212`; its run has rule H5 (`MidH.Main212`). `mid212` needs no helper cap; `mid212_27_square` uses a further cap 20 for the
rows 13, 14, 23, 24 from its own run (no verdict here).
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3 TwoCase

namespace Mid

open B5Text (Rows R4 R6 caps0)

theorem Cls.Le.refl (κ : Cls) : κ.Le κ := ⟨le_rfl, le_rfl, le_rfl, le_rfl⟩

/-- the windows `D ⊂ {2,3,4,5}`, `F = {6,7,8,9}` -/
def win212 : List (List ℕ) := [[2, 3], [2, 4], [2, 5], [3, 4], [3, 5], [4, 5]]

theorem tab212 : ∀ D ∈ win212, Tab 5 6 D 6 ∧ clsOf 11 D 6 = ⟨2, 1, 2, 0⟩ := by
  simp only [win212, List.forall_mem_cons]
  exact ⟨⟨tab5_2_3_6, by decide⟩, ⟨tab5_2_4_6, by decide⟩, ⟨tab5_2_5_6, by decide⟩, ⟨tab5_3_4_6, by decide⟩, ⟨tab5_3_5_6, by decide⟩,
    ⟨tab5_4_5_6, by decide⟩, by simp⟩

/-- the cap `m` for the twelve windows of the class (2,1,2) in every labelled system: `F = {6,7,8,9}` with `D ⊂ {2,…,5}`, and the mirror
images `F = {3,4,5,6}` with `D ⊂ {7,…,10}` -/
def Caps212 (m : ℕ) : Prop := ∀ D ∈ win212, Valid 5 6 (inMid 11 D 6) m ∧ Valid 5 6 (inMid 11 (D.map (12 - ·)) 3) m

theorem filter_nil (PP : List (List (ℕ × Bool))) : (PP.map fun P => P.filter fun x => !([] : List (ℕ × Bool)).contains x) = PP := by simp

/-- **Class (2,1,2).** `K` is `caps0` or a longer list of proved caps. -/
theorem mid212 {K : List (Rows × ℕ)} {m : ℕ} {vs : List ℕ} {PP : List (List (ℕ × Bool))} (hc : covers vs PP = true)
    (hK : ∀ D ∈ win212, ∀ q ∈ K, ProvedCap 5 6 D 6 q) (V : Run ⟨2, 1, 2, 0⟩ R6 K m PP) : Caps212 m := by
  intro D hD
  obtain ⟨T, hκ⟩ := tab212 D hD
  refine window (by decide) (by decide) T V (by decide +kernel) (hκ ▸ .refl _) (vs := vs) ?_ (hK D hD)
  show covers vs (PP.map fun P => P.filter fun x => !(known (clsOf 11 D 6) ⟨2, 1, 2, 0⟩ R6).contains x) = true
  rw [hκ, show known ⟨2, 1, 2, 0⟩ ⟨2, 1, 2, 0⟩ R6 = [] by decide, filter_nil]
  exact hc

/-- **The run without helper caps at 28 points gives the cap 27.** -/
theorem mid212_27 (h2 : WindowCap 2 12) (h3 : WindowCap 3 16) {vs : List ℕ} {PP : List (List (ℕ × Bool))} (hc : covers vs PP = true)
    (V : Run ⟨2, 1, 2, 0⟩ R6 caps0 27 PP) : Caps212 27 :=
  mid212 hc (fun D hD => (tab212 D hD).1.builtin h2 h3) V

/-- A run for a row set `R` in the class gives a helper cap. -/
theorem helper212 {R : Rows} (hN : (names ⟨2, 1, 2, 0⟩ R).Nodup) (hR : ∀ r ∈ R, r ∈ R6) {K : List (Rows × ℕ)} {m : ℕ} {vs : List ℕ}
    {PP : List (List (ℕ × Bool))} (hc : covers vs PP = true) (hb : known ⟨2, 1, 2, 0⟩ ⟨2, 1, 2, 0⟩ R = [])
    (hK : ∀ D ∈ win212, ∀ q ∈ K, ProvedCap 5 6 D 6 q) (V : Run ⟨2, 1, 2, 0⟩ R K m PP) : ∀ D ∈ win212, ProvedCap 5 6 D 6 (R, m) := by
  intro D hD
  obtain ⟨T, hκ⟩ := tab212 D hD
  refine provedCap_of_capacity (capacity (by decide) (by decide) T V hN (hκ ▸ .refl _) hR (vs := vs) ?_ (hK D hD))
  show covers vs (PP.map fun P => P.filter fun x => !(known (clsOf 11 D 6) ⟨2, 1, 2, 0⟩ R).contains x) = true
  rw [hκ, hb, filter_nil]
  exact hc

/-- **With the square**: the run at 21 points for the rows 13, 14, 23, 24 and the run for six rows with the further cap 20 for these four rows -/
theorem mid212_27_square (h2 : WindowCap 2 12) (h3 : WindowCap 3 16) {vs vs' : List ℕ} {PP PP' : List (List (ℕ × Bool))}
    (hc' : covers vs' PP' = true) (V' : Run ⟨2, 1, 2, 0⟩ R4 (caps R4) 20 PP')
    (hc : covers vs PP = true) (V : Run ⟨2, 1, 2, 0⟩ R6 (caps0 ++ [(R4, 20)]) 27 PP) : Caps212 27 :=
  mid212 hc (fun D hD q hq => by
    have b := (tab212 D hD).1.builtin h2 h3
    rcases List.mem_append.mp hq with hq | hq
    · exact b q hq
    · rw [List.mem_singleton.mp hq]
      exact helper212 (by decide +kernel) (by decide) hc' (by decide) (fun D hD q hq => (tab212 D hD).1.builtin h2 h3 q (List.mem_filter.mp hq).1)
        V' D hD) V

end Mid

#print axioms Mid.mid212_27
#print axioms Mid.mid212_27_square
