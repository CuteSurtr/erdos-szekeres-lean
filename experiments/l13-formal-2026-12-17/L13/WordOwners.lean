import L13.Boundary
import Res117.ExtraRows

/-! Actual residual point configurations give admissible Ferrers words on every restriction. -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks
  ErdosSzekeres.Omission.Subsets

namespace L13.WordOwners

open WordDeletion

structure Residual (n : Nat) where
  c : Configuration n
  noCap : ¬ c.HasCap 6
  noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)
  junction : NoJunctionOn c.cup (Finset.range n)

namespace Residual

variable {n : Nat}

noncomputable abbrev height (g : Residual n) (v : Fin n) := ResidualStates.column n g.c.cup v
noncomputable def full (g : Residual n) (v : Fin n) := Boundary.path 4 6 (g.height v)
noncomputable def bit (g : Residual n) (v : Fin n) (t : Fin 10) := (g.full v).getD t false

private theorem capAvoid (g : Residual n) : ¬ (colorConfig g.c.cup true).HasNCap 6 (Finset.range n) :=
  fun h ↦ g.noCap (ListGeometry.hasCap_of_list g.c h)

theorem top (g : Residual n) (v : Fin n) : g.height v 0 ≤ 6 :=
  ResidualStates.column_le_six n g.c.cup g.capAvoid (g.c.residual_avoids_cup g.noOct) v 0 v.isLt

theorem counts (g : Residual n) (v : Fin n) : (g.full v).count true = 4 ∧ (g.full v).count false = 6 :=
  Boundary.counts 4 6 _ (ResidualStates.column_antitone n g.c.cup v) (g.top v)

theorem length (g : Residual n) (v : Fin n) : (g.full v).length=10 := by
  have both (s : List Bool) : s.count true + s.count false = s.length := by
    induction s with
    | nil => rfl
    | cons a s ih => cases a <;> simp_all <;> omega
  have := both (g.full v)
  rw [(g.counts v).1, (g.counts v).2] at this
  exact this.symm

theorem prefix_high (g : Residual n) (v : Fin n) : g.bit v 0 = true ↔ 6 ≤ g.height v 0 := by
  have first := Boundary.first (g.top v)
  change (g.full v).getD 0 false = true ↔ _
  rw [full, first, decide_eq_true_eq]
  have := g.top v
  omega

theorem no_RD (g : Residual n) (v : Fin n) (high : g.bit v 0 = true) : g.bit v 1 = true := by
  have s := ResidualStates.top_cell_constraint n g.c.cup g.capAvoid (g.c.residual_avoids_cup g.noOct)
    (ResidualRanks.noJunction_of_lists n g.c.cup g.junction) v v.isLt
  have hi := (g.prefix_high v).mp high
  have lo := g.top v
  dsimp [height] at hi lo
  exact Boundary.second_of_high (h := g.height v) (by dsimp [height]; omega)
    (by dsimp [height]; omega)

noncomputable abbrev labels (g : Residual n) (u v : Fin n) := ResidualRanks.labels n g.c.cup u v

theorem assignment (g : Residual n) :
    Admissible (· < ·) (fun u v w : Fin n ↦ g.c.cup u v w = false)
      (fun u v w : Fin n ↦ g.c.cup u v w = true) g.full 4 6 g.labels := by
  have inc := ResidualRanks.labels_increasing n g.c.cup g.capAvoid
  refine ⟨g.counts, ?_, fun {u v z} uv vw ↦ (inc u v z uv vw z.isLt).1,
    fun {u v z} uv vw ↦ (inc u v z uv vw z.isLt).2⟩
  · intro u v uv
    let z := g.labels u v
    obtain ⟨ha,hA,hb,hB⟩ := ResidualRanks.label_bounds n g.c.cup g.capAvoid
      (g.c.residual_avoids_cup g.noOct) u v uv v.isLt
    have adm := StateInterface.incoming_admissible n g.c.cup _ inc u v uv v.isLt
    have idx : z.1-1+1=z.1 := by dsimp [z, labels]; omega
    have eq (w : Fin n) : StateInterface.Incoming (ResidualRanks.labels n g.c.cup) w z ↔
        z.1 ≤ x (g.full w) (z.1+6-z.2) := by
      rw [full, Boundary.cell (ResidualStates.column_antitone n g.c.cup w) (g.top w) ha hA hB]
      simpa only [idx, Prod.mk.eta] using ResidualStates.incoming_iff_column n g.c.cup w (z.1-1) z.2 hb
    exact ⟨ha,hA,hb,hB,Nat.lt_of_not_ge (fun h ↦ adm.2 ((eq u).mpr h)), (eq v).mp adm.1⟩

end Residual

private theorem impossible {N : Nat} (r : Fin (N+1) → Nat)
    (bounds : ∀ i, 0 < r i ∧ r i ≤ N) (inc : ∀ i : Fin N, r i.castSucc < r i.succ) : False := by
  let f (i : Fin (N+1)) : Fin N := ⟨r i - 1, by have := bounds i; omega⟩
  have mono : StrictMono f := Fin.strictMono_iff_lt_succ.mpr fun i ↦ by
    change r i.castSucc - 1 < r i.succ - 1
    have := inc i
    have := bounds i.castSucc
    omega
  have := Fintype.card_le_of_injective f mono.injective
  simp at this

theorem cap_free {n A B : Nat} {c : Configuration n} {s f}
    (h : Admissible (· < ·) (fun u v w : Fin n ↦ c.cup u v w = false)
      (fun u v w : Fin n ↦ c.cup u v w = true) s A B f) : ¬ c.HasCap (A+2) := by
  rintro ⟨seq, mono, turn⟩
  apply impossible (fun i : Fin (A+1) ↦ (f (seq i.castSucc) (seq i.succ)).1)
  · intro i
    have e := h.edge (mono i.castSucc_lt_succ)
    exact ⟨e.xpos, e.xbound⟩
  · intro i
    have uv := mono i.castSucc.castSucc_lt_succ
    have vw := mono i.succ.castSucc_lt_succ
    exact h.cap_growth uv vw ((c.cup_false_iff _ _ _ uv vw).mpr
      (turn _ _ _ i.castSucc.castSucc_lt_succ i.succ.castSucc_lt_succ))

theorem cup_free {n A B : Nat} {c : Configuration n} {s f}
    (h : Admissible (· < ·) (fun u v w : Fin n ↦ c.cup u v w = false)
      (fun u v w : Fin n ↦ c.cup u v w = true) s A B f) : ¬ c.HasCup (B+2) := by
  rintro ⟨seq, mono, turn⟩
  apply impossible (fun i : Fin (B+1) ↦ (f (seq i.castSucc) (seq i.succ)).2)
  · intro i
    have e := h.edge (mono i.castSucc_lt_succ)
    exact ⟨e.ypos, e.ybound⟩
  · intro i
    have uv := mono i.castSucc.castSucc_lt_succ
    have vw := mono i.succ.castSucc_lt_succ
    exact h.cup_growth uv vw ((c.cup_true_iff _ _ _).mpr
      (turn _ _ _ i.castSucc.castSucc_lt_succ i.succ.castSucc_lt_succ))

end L13.WordOwners
