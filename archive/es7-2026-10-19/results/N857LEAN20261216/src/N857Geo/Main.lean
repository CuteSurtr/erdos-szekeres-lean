import N857Geo.CapCup46
import N857Geo.SoundSub
import Res117.Main

/-!
# N857Geo.Main: headline theorems of `N857LEAN20261216`

Closes the SAT-encoder formalization gap for `N(8, 5, 7) ≤ 43` (`ES301N20261216`) and upgrades `ES(8) ≤ 301`
to Lean-checked modulo SAT verdicts:
- `N857Geo.n857_bound_of_verdicts`: parametric in hole budget `L` (`55 - L`), coupled-row list `R`, and cube cover `leaves`
  (applies directly to `L = 12` for `N(8,5,7) ≤ 43`, and to `L = 13` for `N(8,5,7) ≤ 42`).
- `N857Geo.n857_bound_43 : CubesUnsat96 → RowsUnsat2364 → ES301Rows.N857Bound 43`
- `N857Geo.forces_301_of_verdicts : Partition.BalancedBound 182 → Res117.Base2650Valid → ES301Rows.N66Bound 54 →
    CubesUnsat96 → RowsUnsat2364 → ForcesConvexNGon 301 8`
- `N857Geo.avoiding_300_of_verdicts`
-/

namespace N857Geo
open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks
  N857Enc ES301Rows Res117

/-- Lift a 5-cap-free, 7-cup-free, 8-gon-free ordered planar configuration to a combinatorial `Model`. -/
noncomputable def modelOf {n : ℕ} (c : Configuration n)
    (noCap5 : ¬ c.HasCap 5) (noCup7 : ¬ c.HasCup 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) : Model where
  n := n
  cup := c.cup
  noCap5 := c.avoids_of_noCap noCap5
  noCup7 := c.avoids_of_noCup noCup7
  signotope := signotope_of_config c
  noCapCup46 := capCup46_holds c noOct

theorem holds_baseS (M : Model) (Lstop : ℕ) (R : List (List (Fin 56)))
    (hn : 2 ≤ M.n) (hbig : 56 - Lstop ≤ M.n)
    (hR_nodup : ∀ T ∈ R, T.Nodup) (hrows : RowsUnsat R) :
    M.Holds (baseS Lstop R) := by
  intro cl hcl
  simp only [baseS, List.mem_append] at hcl
  rcases hcl with (((((((((((h | h) | h) | h) | h) | h) | h) | h) | h) | h) | h) | h)
  · exact holds_fixedClauses M hn cl h
  · exact holds_pairClauses M cl h
  · exact holds_monoClauses M cl h
  · exact holds_cornerClauses M cl h
  · exact holds_ttClauses M cl h
  · exact holds_tripleClauses M cl h
  · exact holds_endpointClauses M cl h
  · exact holds_rowClauses M R hR_nodup hrows cl h
  · exact holds_sinzClauses M Lstop cl h
  · exact holds_allSigClauses M cl h
  · exact holds_allChStepClauses M cl h
  · exact holds_cardLimitClauses M Lstop hn hbig cl h

/-- **Parametric `N(8, 5, 7) ≤ 55 - Lstop` theorem:** for ANY hole budget `Lstop ≤ 53`,
any duplicate-free list `R` of `sub_diag`-refuted coupled rows, and any selector-covering list `leaves`
of `lazymono_diag`-refuted cubes, every 5-cap-free, 7-cup-free, 8-gon-free planar configuration has
at most `55 - Lstop` points. -/
theorem n857_bound_of_verdicts (Lstop : ℕ) (hL : Lstop ≤ 53)
    (R : List (List (Fin 56))) (leaves : List Cube)
    (hR_nodup : ∀ T ∈ R, T.Nodup)
    (hcov : ∀ σ : Fin 56 → Bool, ∃ c ∈ leaves, CubeSat σ c)
    (hcubes : CubesUnsat Lstop R leaves)
    (hrows : RowsUnsat R) :
    ES301Rows.N857Bound (55 - Lstop) := by
  intro n c noCap5 noCup7 noOct
  by_contra hgt
  have hbig : 56 - Lstop ≤ n := by omega
  have hn2 : 2 ≤ n := by omega
  let M := modelOf c noCap5 noCup7 noOct
  exact no_model_of_cubes hcov hcubes M (holds_baseS M Lstop R hn2 hbig hR_nodup hrows)

/-- **`N(8, 5, 7) ≤ 43`**, Lean-checked modulo the 96 cube verdicts (`CubesUnsat96`)
and 2,364 coupled-row verdicts (`RowsUnsat2364`) of `ES301N20261216`. -/
theorem n857_bound_43 (hcubes : CubesUnsat96) (hrows : RowsUnsat2364) :
    ES301Rows.N857Bound 43 :=
  n857_bound_of_verdicts 12 (by decide) rows2364 leaves96 rows2364_nodup covers_leaves96 hcubes hrows

/-- **`ES(8) ≤ 301`**, closing the SAT-encoder formalization gap for `N(8, 5, 7) ≤ 43`:
Lean-checked modulo `BalancedBound 182`, `Base2650Valid` (discharged by `OmissionResidual32Bridge2650.all_rows_2650`),
`N66Bound 54`, and the 96 + 2,364 `N(8, 5, 7)` SAT verdicts (zero residual coupled-row verdicts, zero `ETV5N`). -/
theorem forces_301_of_verdicts
    (hB : Partition.BalancedBound 182)
    (h2650 : Res117.Base2650Valid)
    (n66 : ES301Rows.N66Bound 54)
    (hcubes : CubesUnsat96)
    (hrows : RowsUnsat2364) :
    ForcesConvexNGon 301 8 :=
  Res117.forces_301 hB h2650 n66 (n857_bound_43 hcubes hrows)

/-- Every octagon-free general-position point set has at most 300 points, under the same hypotheses. -/
theorem avoiding_300_of_verdicts
    (hB : Partition.BalancedBound 182)
    (h2650 : Res117.Base2650Valid)
    (n66 : ES301Rows.N66Bound 54)
    (hcubes : CubesUnsat96)
    (hrows : RowsUnsat2364)
    (S : Finset Point) (gp : GeneralPosition S) (avoid : ¬ HasConvexNGon 8 S) :
    S.card ≤ 300 :=
  Res117.avoiding_300 hB h2650 n66 (n857_bound_43 hcubes hrows) S gp avoid

end N857Geo
