import L13.WordSections
import L13.ShortResidual

/-! Two eight-section incidence counts and rigidity at residual population 116. -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets ES301Rows

namespace L13.WordOwners.Residual

variable {n : Nat}

private def tail (j : Fin 8) : Fin 10 := j.succ.succ

private theorem tail_count (g : Residual n) (v : Fin n) (b : Bool) :
    (if g.bit v 0 = b then 1 else 0) + (if g.bit v 1 = b then 1 else 0) +
      (∑ j : Fin 8, if g.bit v (tail j) = b then 1 else 0) = (if b then 4 else 6) := by
  have h := countP_ofFn (g.bit v) (· == b)
  rw [bit_path, ← List.count_eq_countP, Fin.sum_univ_succ, Fin.sum_univ_succ] at h
  have bd := g.counts v
  cases b <;> simpa [tail, Nat.add_assoc, bd] using h.symm

private theorem card_fibre (g : Residual n) (i j : Fin 10) (a b : Bool) :
    (g.fibre i j a b).card = ∑ v, if g.bit v i=a ∧ g.bit v j=b then 1 else 0 := by
  classical simp [fibre]

private theorem incidences (g : Residual n) (i : Fin 10) (a b : Bool) :
    (∑ j : Fin 8, (g.fibre i (tail j) a b).card) =
    ∑ v, if g.bit v i=a then (∑ j : Fin 8, if g.bit v (tail j)=b then 1 else 0) else 0 := by
  simp_rw [card_fibre]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro v _
  by_cases h : g.bit v i=a <;> simp [h]

noncomputable abbrev dd (g : Residual n) := (g.fibre 0 1 false false).card
noncomputable abbrev dr (g : Residual n) := (g.fibre 0 1 false true).card
noncomputable abbrev rr (g : Residual n) := (g.fibre 0 1 true true).card

theorem first_count (g : Residual n) : 4*(g.dd+g.dr) = g.dr +
    ∑ j : Fin 8, (g.fibre 0 (tail j) false true).card := by
  unfold dd dr
  simp_rw [incidences, card_fibre]
  simp only [Nat.mul_add, Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro v _
  have h := tail_count g v true
  cases h0 : g.bit v 0 <;> cases h1 : g.bit v 1 <;> simp_all

theorem crossed_count (g : Residual n) : 5*g.dr+6*g.rr =
    ∑ j : Fin 8, (g.fibre 1 (tail j) true false).card := by
  unfold dr rr
  simp_rw [incidences, card_fibre]
  simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro v _
  have h := tail_count g v false
  cases h0 : g.bit v 0 <;> cases h1 : g.bit v 1 <;> simp_all
  omega

theorem partition (g : Residual n) : g.dd+g.dr+g.rr = n := by
  unfold dd dr rr
  simp_rw [card_fibre]
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  calc
    _ = ∑ _ : Fin n, 1 := by
      apply Finset.sum_congr rfl
      intro v _
      have h := g.no_RD v
      cases h0 : g.bit v 0 <;> cases h1 : g.bit v 1 <;> simp_all
    _ = n := by simp

theorem rr_capacity (g : Residual n) : g.rr ≤ 22 := by
  classical
  apply le_trans (Finset.card_le_card (t := (ShortResidual.low g.c)ᶜ) ?_)
    (ShortResidual.high_capacity g.c g.noCap g.noOct g.junction)
  intro v hv
  have high := (g.prefix_high v).mp (Finset.mem_filter.mp hv).2.1
  simpa [ShortResidual.low, height] using high

theorem bounds {C : Nat} (hC : N857Bound C) (g : Residual n) :
    4*(g.dd+g.dr) ≤ g.dr+8*C ∧ 5*g.dr+6*g.rr ≤ 8*C := by
  have sumCap (k : Fin 10) (a b : Bool) (mix : a ≠ b) (early : k.val < 2) :
      (∑ j : Fin 8, (g.fibre k (tail j) a b).card) ≤ 8*C := by
    calc
      _ ≤ ∑ _ : Fin 8, C := Finset.sum_le_sum fun j _ ↦ g.mixed_capacity hC k (tail j)
        (fun e ↦ by have := congrArg Fin.val e; dsimp [tail] at this; omega) a b mix
      _ = _ := by simp
  rw [g.first_count, g.crossed_count]
  exact ⟨Nat.add_le_add_left (sumCap 0 false true (by decide) (by decide)) _,
    sumCap 1 true false (by decide) (by decide)⟩

/-- Both double counts use the same N857 bound and the second mixes DR and RR. -/
theorem crossed_residual {C : Nat} (hC : N857Bound C) : Partition.ResidualBound ((12*C+77)/5) := by
  intro n c nc no nj
  let g : Residual n := ⟨c,nc,no,nj⟩
  obtain ⟨first, second⟩ := g.bounds hC
  have rr := g.rr_capacity
  have total := g.partition
  omega

theorem residual_113 (h : N857Bound 41) : Partition.ResidualBound 113 := crossed_residual h

theorem residual_116 (h : N857Bound 42) : Partition.ResidualBound 116 := crossed_residual h

theorem rigid_116 (g : Residual 116) (h : N857Bound 42) : g.dd=54 ∧ g.dr=40 ∧ g.rr=22 := by
  obtain ⟨f,s⟩ := g.bounds h
  have := g.rr_capacity
  have := g.partition
  omega

theorem residual_115 (h : N857Bound 42) (m : N66Bound 53) : Partition.ResidualBound 115 := by
  intro n c nc no nj
  let g : Residual n := ⟨c,nc,no,nj⟩
  obtain ⟨f,s⟩ := g.bounds h
  have := g.rr_capacity
  have := g.partition
  have dd : g.dd ≤ 53 := g.dd_capacity m
  omega

end L13.WordOwners.Residual
