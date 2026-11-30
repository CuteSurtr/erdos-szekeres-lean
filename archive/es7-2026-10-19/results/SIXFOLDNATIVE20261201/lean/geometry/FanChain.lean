import ErdosSzekeres.Omission.ProjectiveTransfer
import ErdosSzekeres.Suk.TransitiveColoring

namespace ErdosSzekeres.SixfoldEncoding

open HMPT Suk

/-- A fan with positive consecutive radial and boundary turns forms a convex polygon
when its rays lie in one open half-plane. Here the supporting line is vertical. -/
theorem polygon_of_fan {n : ℕ} (hn : 3 ≤ n + 1) (a : Point) (q : Fin (n + 1) → Point)
    {S : Finset Point} (ha : a ∈ S) (hq : ∀ i, q i ∈ S)
    (right : ∀ i, a 0 < q i 0)
    (radial : ∀ i : Fin n, 0 < orient a (q i.castSucc) (q i.succ))
    (turn : ∀ i (hi : i + 2 < n + 1),
      0 < orient (q ⟨i, by omega⟩) (q ⟨i + 1, by omega⟩) (q ⟨i + 2, hi⟩)) :
    HasConvexNGon (n + 2) S := by
  let f := fun i => projectFrom a (q i)
  have ordered : StrictMono (fun i => f i 0) :=
    Fin.strictMono_iff_lt_succ.mpr fun i =>
      (projectFrom_x_lt_iff _ _ _ (right _) (right _)).mpr (radial i)
  have trans : TripleTransitive (fun i j k => orient (f i) (f j) (f k) < 0) := by
    intro i j k l hij hjk hkl hijk hjkl
    exact ⟨orientationDet_neg_pqs_of_pqr_qrs (pointEquiv (f i)) (pointEquiv (f j))
        (pointEquiv (f k)) (pointEquiv (f l)) (ordered hij) (ordered hjk) (ordered hkl) hijk hjkl,
      orientationDet_neg_prs_of_pqr_qrs (pointEquiv (f i)) (pointEquiv (f j))
        (pointEquiv (f k)) (pointEquiv (f l)) (ordered hij) (ordered hjk) (ordered hkl) hijk hjkl⟩
  apply Omission.root_cap_polygon hn a q right ordered _ ha hq
  exact transitive_path_clique _ trans fun i hi =>
    (orient_projectFrom_neg_iff a _ _ _ (right _) (right _) (right _)).mpr (turn i hi)

/-- Rotating a supporting line to the vertical allows the same fan test at any pivot. -/
theorem polygon_of_rotated_fan {n : ℕ} (hn : 3 ≤ n + 1) (a : Point)
    (q : Fin (n + 1) → Point) {S : Finset Point} (ha : a ∈ S) (hq : ∀ i, q i ∈ S)
    (c s : ℝ) (unit : c ^ 2 + s ^ 2 = 1)
    (support : ∀ i, rotation c s unit a 0 < rotation c s unit (q i) 0)
    (radial : ∀ i : Fin n, 0 < orient a (q i.castSucc) (q i.succ))
    (turn : ∀ i (hi : i + 2 < n + 1),
      0 < orient (q ⟨i, by omega⟩) (q ⟨i + 1, by omega⟩) (q ⟨i + 2, hi⟩)) :
    HasConvexNGon (n + 2) S := by
  classical
  let e := rotation c s unit
  have h : HasConvexNGon (n + 2) (S.image e) :=
    polygon_of_fan hn (e a) (fun i => e (q i)) (Finset.mem_image_of_mem e ha)
      (fun i => Finset.mem_image_of_mem e (hq i)) support
      (fun i => by simpa only [e, orient_rotation] using radial i)
      (fun i hi => by simpa only [e, orient_rotation] using turn i hi)
  simpa [Finset.image_image, Function.comp_def] using h.linearEquiv e.symm

/-- Geometric interpretation of R(level, x, y) from the historical chain encoder.
The index counts the vertices other than the pivot. -/
def Reach (a : Point) (Q : Set Point) : ℕ → Point → Point → Prop
  | 0, _, _ => False
  | 1, _, _ => False
  | 2, x, y => x ∈ Q ∧ y ∈ Q ∧ 0 < orient a x y
  | n + 3, y, z => ∃ x, Reach a Q (n + 2) x y ∧ z ∈ Q ∧
      0 < orient a y z ∧ 0 < orient x y z

theorem reach_start {a x y : Point} {Q : Set Point}
    (hx : x ∈ Q) (hy : y ∈ Q) (h : 0 < orient a x y) : Reach a Q 2 x y :=
  ⟨hx, hy, h⟩

theorem reach_extend {n : ℕ} {a x y z : Point} {Q : Set Point} (h : Reach a Q (n + 2) x y)
    (hz : z ∈ Q) (radial : 0 < orient a y z) (turn : 0 < orient x y z) :
    Reach a Q (n + 3) y z :=
  ⟨x, h, hz, radial, turn⟩

/-- The terminal transition in the seven-vertex fan search produces an actual
convex octagon, including its pivot, in the original real point set. -/
theorem octagon_of_reach_seven {a p₅ p₆ : Point} {Q : Set Point} {S : Finset Point}
    (ha : a ∈ S) (inside : Q ⊆ (S : Set Point)) (c s : ℝ) (unit : c ^ 2 + s ^ 2 = 1)
    (support : ∀ x ∈ Q, rotation c s unit a 0 < rotation c s unit x 0)
    (h : Reach a Q 7 p₅ p₆) : HasConvexNGon 8 S := by
  obtain ⟨p₄, h₆, m₆, r₅₆, t₄₅₆⟩ := h
  obtain ⟨p₃, h₅, m₅, r₄₅, t₃₄₅⟩ := h₆
  obtain ⟨p₂, h₄, m₄, r₃₄, t₂₃₄⟩ := h₅
  obtain ⟨p₁, h₃, m₃, r₂₃, t₁₂₃⟩ := h₄
  obtain ⟨p₀, h₂, m₂, r₁₂, t₀₁₂⟩ := h₃
  obtain ⟨m₀, m₁, r₀₁⟩ := h₂
  let q : Fin 7 → Point := ![p₀, p₁, p₂, p₃, p₄, p₅, p₆]
  have mem (i : Fin 7) : q i ∈ Q := by fin_cases i <;> assumption
  apply polygon_of_rotated_fan (n := 6) (by decide) a q ha (fun i => inside (mem i))
    c s unit (fun i => support _ (mem i))
  · intro i
    fin_cases i <;> assumption
  · intro i hi
    have bound : i ≤ 4 := by omega
    interval_cases i <;> assumption

/-- In an octagon-free set, the final clause forbids extending a reachable
six-vertex fan by another positive radial and boundary turn. -/
theorem terminal_clause {a x y z : Point} {Q : Set Point} {S : Finset Point}
    (ha : a ∈ S) (inside : Q ⊆ (S : Set Point)) (c s : ℝ) (unit : c ^ 2 + s ^ 2 = 1)
    (support : ∀ u ∈ Q, rotation c s unit a 0 < rotation c s unit u 0)
    (avoids : ¬ HasConvexNGon 8 S) (hz : z ∈ Q) :
    ¬ (Reach a Q 6 x y ∧ 0 < orient a y z ∧ 0 < orient x y z) := by
  rintro ⟨h, radial, turn⟩
  exact avoids (octagon_of_reach_seven ha inside c s unit support (reach_extend h hz radial turn))

/-- The tangent at a boundary point strictly separates it from every other point
of the closed disk, including points on the same circle. -/
theorem tangent_support (o a x : Point) (ne : x ≠ a)
    (bound : (x 0 - o 0)^2 + (x 1 - o 1)^2 ≤ (a 0 - o 0)^2 + (a 1 - o 1)^2) :
    (a 0 - o 0) * (x 0 - a 0) + (a 1 - o 1) * (x 1 - a 1) < 0 := by
  have dist : 0 < (x 0 - a 0)^2 + (x 1 - a 1)^2 := by
    by_contra! h
    have h₀ : (x 0 - a 0)^2 = 0 := by nlinarith only [h, sq_nonneg (x 0 - a 0), sq_nonneg (x 1 - a 1)]
    have h₁ : (x 1 - a 1)^2 = 0 := by nlinarith only [h, sq_nonneg (x 0 - a 0), sq_nonneg (x 1 - a 1)]
    have x₀ : x 0 = a 0 := sub_eq_zero.mp (pow_eq_zero h₀)
    have x₁ : x 1 = a 1 := sub_eq_zero.mp (pow_eq_zero h₁)
    exact ne (funext fun i => by fin_cases i <;> assumption)
  nlinarith only [bound, dist]

/-- Disk containment at a positive-radius pivot supplies the supporting line
needed by the terminal clause. This includes all other vertices on the pivot's ring. -/
theorem terminal_clause_in_disk {o a x y z : Point} {Q : Set Point} {S : Finset Point}
    (ha : a ∈ S) (inside : Q ⊆ (S : Set Point)) (apart : ∀ u ∈ Q, u ≠ a)
    (r : ℝ) (hr : 0 < r) (radius : (a 0 - o 0)^2 + (a 1 - o 1)^2 = r^2)
    (bounds : ∀ u ∈ Q, (u 0 - o 0)^2 + (u 1 - o 1)^2 ≤ r^2)
    (avoids : ¬ HasConvexNGon 8 S) (hz : z ∈ Q) :
    ¬ (Reach a Q 6 x y ∧ 0 < orient a y z ∧ 0 < orient x y z) := by
  let c := -(a 0 - o 0) / r
  let s := (a 1 - o 1) / r
  have unit : c^2 + s^2 = 1 := by
    dsimp [c, s]
    field_simp
    nlinarith only [radius]
  apply terminal_clause ha inside c s unit _ avoids hz
  intro u hu
  have dot := tangent_support o a u (apart u hu) ((bounds u hu).trans_eq radius.symm)
  change a 0 * c - a 1 * s < u 0 * c - u 1 * s
  dsimp [c, s]
  field_simp [hr]
  nlinarith only [dot]


end ErdosSzekeres.SixfoldEncoding
