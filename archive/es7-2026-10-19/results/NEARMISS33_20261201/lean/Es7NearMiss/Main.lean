import Es7NearMiss.Geometry
import Es7NearMiss.Data.Best001

/-!
# The 33 points of `best_001.txt`

33 points of the plane in general position with exactly one seven-point subset in convex position.
This is a near miss: no statement about ES(7) follows.
-/

namespace NearMiss

open ErdosSzekeres

/-- The 33 points of `best_001.txt`, in file order. -/
noncomputable def best001 : Finset Point := by
  classical exact {
    ![-925, 760], ![-828, 767], ![-1065, 933], ![-2613, -1780], ![-923, 756], ![-109, -1488],
    ![-1991, -1631], ![-2756, -2090], ![-2616, -1822], ![-2613, -1788], ![-133, -1487], ![-2914, -1823],
    ![-3541, -2597], ![-832, 775], ![437, 1187], ![-251, -1487], ![-1987, -1635], ![-2025, -1632],
    ![2044, 2307], ![-933, -1445], ![479, 1325], ![3541, -1131], ![-990, -1445], ![-832, 778],
    ![-1912, 2597], ![402, 65], ![-2767, -1795], ![-1032, -1443], ![-1996, -1631], ![-1081, 981],
    ![-933, 788], ![1476, -316], ![443, 1252]}

/-- The seven points in rows 12, 7, 8, 9, 3, 26, 11 (counted from zero). -/
noncomputable def best001Heptagon : Finset Point := by
  classical exact {
    ![-3541, -2597], ![-2756, -2090], ![-2616, -1822], ![-2613, -1788], ![-2613, -1780],
    ![-2767, -1795], ![-2914, -1823]}

theorem best001_exact : Exact Best001.r1 := exact_of_check Best001.ok1

theorem pointSet_best001 : pointSet Best001.r1 = best001 := by
  classical
  unfold pointSet best001 Best001.r1
  simp [toPoint]

theorem polySet_best001 : polySet Best001.r1 [12, 7, 8, 9, 3, 26, 11] = best001Heptagon := by
  classical
  unfold polySet best001Heptagon Best001.r1
  simp [toPoint]

/-- **The 33 points of `best_001.txt`** are 33 different points in general position, and exactly one
of their seven-point subsets is in convex position: the seven points of `best001Heptagon`. -/
theorem best001_unique_heptagon :
    best001.card = 33 ∧ GeneralPosition best001 ∧
      ∀ T : Finset Point,
        (T ⊆ best001 ∧ T.card = 7 ∧ ConvexPosition T) ↔ T = best001Heptagon := by
  have E := best001_exact
  have hp : Best001.r1.polys = [[12, 7, 8, 9, 3, 26, 11]] := rfl
  rw [← pointSet_best001, ← polySet_best001]
  refine ⟨E.card, E.general, fun T => ?_⟩
  rw [E.heptagons T, hp]
  simp

/-- The same with the unique existence quantifier. -/
theorem best001_existsUnique :
    ∃! T : Finset Point, T ⊆ best001 ∧ T.card = 7 ∧ ConvexPosition T := by
  rw [← pointSet_best001]
  exact best001_exact.existsUnique rfl

/-- The number of seven-point subsets in convex position is one. -/
theorem best001_ncard :
    Set.ncard {T : Finset Point | T ⊆ best001 ∧ T.card = 7 ∧ ConvexPosition T} = 1 := by
  rw [← pointSet_best001]
  exact best001_exact.number

/-- There are no eight points in convex position. -/
theorem best001_no_octagon : ¬ HasConvexNGon 8 best001 := by
  rw [← pointSet_best001]
  exact best001_exact.no_octagon rfl

/-- Without one vertex of the heptagon the other 32 points contain no convex heptagon. -/
theorem best001_erase [DecidableEq Point] {v : Point} (hv : v ∈ best001Heptagon) :
    ¬ HasConvexNGon 7 (best001.erase v) := by
  rw [← polySet_best001] at hv
  rw [← pointSet_best001]
  exact best001_exact.erase_vertex rfl hv

end NearMiss
