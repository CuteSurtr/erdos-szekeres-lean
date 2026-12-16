import ErdosSzekeres.Omission.BalancedStates
import ErdosSzekeres.OrientationPackets
import N857Enc.Bridge

/-!
# N857Geo.Model: combinatorial interface, exact-level paths, and intended SAT assignment

Defines `N857Geo.Model` (no 5-cap, no 7-cup, signotope packets, no 4-cap + 6-cup sharing endpoints),
`ExactSEPath` (exact-level `k`-cap / `k`-cup paths), `Model.meaning` for `lazymono_diag.cpp`, and
`Model.subMeaning` for `sub_diag.cpp`.
-/

namespace N857Geo
open ErdosSzekeres ErdosSzekeres.Omission.ActualRanks N857Enc

/-- A strictly increasing `k`-path (`k ≥ 2`) of color `color` (`true` = cup, `false` = cap)
from `p` ending with `(u, v)`. -/
inductive SEPath (cup : ℕ → ℕ → ℕ → Bool) (color : Bool) (p : ℕ) : ℕ → ℕ → ℕ → Prop
  | two {v : ℕ} : p < v → SEPath cup color p p v 2
  | step {t u v k : ℕ} : SEPath cup color p t u k → u < v → cup t u v = color → SEPath cup color p u v (k + 1)

/-- The cap (`color = false`) or cup (`color = true`) coordinate of `labels cup u v`. -/
noncomputable def labelCoord (cup : ℕ → ℕ → ℕ → Bool) (color : Bool) (u v : ℕ) : ℕ :=
  if color then (labels cup u v).2 else (labels cup u v).1

/-- An exact-level `k`-path (`k ≥ 3`) from `p` ending with `(u, v)` whose edges have
exact label coordinates `1, 2, ..., k - 1`. -/
inductive ExactSEPath (cup : ℕ → ℕ → ℕ → Bool) (color : Bool) (p : ℕ) : ℕ → ℕ → ℕ → Prop
  | base {u v : ℕ} :
      p < u → u < v → cup p u v = color →
      labelCoord cup color p u = 1 → labelCoord cup color u v = 2 →
      ExactSEPath cup color p u v 3
  | step {t u v k : ℕ} :
      ExactSEPath cup color p t u k → u < v → cup t u v = color →
      labelCoord cup color u v = k →
      ExactSEPath cup color p u v (k + 1)

theorem ExactSEPath.toSEPath {cup : ℕ → ℕ → ℕ → Bool} {color : Bool} {p u v k : ℕ}
    (h : ExactSEPath cup color p u v k) : SEPath cup color p u v k := by
  induction h with
  | base hpu huv hcol _ _ => exact SEPath.step (SEPath.two hpu) huv hcol
  | step _ huv hcol _ ih => exact SEPath.step ih huv hcol

theorem ExactSEPath.last_lt {cup : ℕ → ℕ → ℕ → Bool} {color : Bool} {p u v k : ℕ}
    (h : ExactSEPath cup color p u v k) : u < v := by
  cases h with
  | base _ huv _ _ _ => exact huv
  | step _ huv _ _ => exact huv

theorem ExactSEPath.last_label {cup : ℕ → ℕ → ℕ → Bool} {color : Bool} {p u v k : ℕ}
    (h : ExactSEPath cup color p u v k) : labelCoord cup color u v = k - 1 := by
  cases h with
  | base _ _ _ _ h2 => exact h2
  | step _ _ _ hk => simpa using hk

/-- Combinatorial interface for a 5-cap-free, 7-cup-free, 8-gon-free x-ordered point set. -/
structure Model where
  n : ℕ
  cup : ℕ → ℕ → ℕ → Bool
  noCap5 : Avoids n cup false 5
  noCup7 : Avoids n cup true 7
  signotope : ∀ a b c d, a < b → b < c → c < d → d < n →
    PacketValid (cup a b c) (cup a b d) (cup a c d) (cup b c d)
  noCapCup46 : ∀ p u u' q, q < n → SEPath cup false p u q 4 → SEPath cup true p u' q 6 → False

/-- Incoming state profile of point `v` in `[1..3] × [1..5]`. -/
noncomputable def profOf (cup : ℕ → ℕ → ℕ → Bool) (v : ℕ) : Prof :=
  (column cup v 0, column cup v 1, column cup v 2)

/-- State index (`0..55`) of point `v` in `N857Enc.stateList`. -/
noncomputable def idxOf (cup : ℕ → ℕ → ℕ → Bool) (v : ℕ) : ℕ :=
  stateList.idxOf (profOf cup v)

/-- Orientation of three x-indices `(u, v, w)` via sorted triple color and permutation parity. -/
def ori3 (cup : ℕ → ℕ → ℕ → Bool) (u v w : ℕ) : Bool :=
  if u < v then
    if v < w then cup u v w
    else if u < w then !cup u w v
    else cup w u v
  else
    if u < w then !cup v u w
    else if v < w then cup v w u
    else !cup w v u

theorem ori3_lt (cup : ℕ → ℕ → ℕ → Bool) {u v w : ℕ} (huv : u < v) (hvw : v < w) :
    ori3 cup u v w = cup u v w := by
  unfold ori3
  rw [if_pos huv, if_pos hvw]

namespace Model
variable (M : Model)

def occ (s : Fin 56) : Prop := ∃ v < M.n, idxOf M.cup v = s.val

def Bef (i j : Fin 56) : Prop :=
  ∃ u v, u < v ∧ v < M.n ∧ idxOf M.cup u = i.val ∧ idxOf M.cup v = j.val

def LabGe (isCup : Bool) (i j : Fin 56) (k : ℕ) : Prop :=
  ∃ u v, u < v ∧ v < M.n ∧
    ((idxOf M.cup u = i.val ∧ idxOf M.cup v = j.val) ∨
     (idxOf M.cup u = j.val ∧ idxOf M.cup v = i.val)) ∧
    k ≤ labelCoord M.cup isCup u v

def Ori (i j k : Fin 56) : Prop :=
  ∃ u v w, u < M.n ∧ v < M.n ∧ w < M.n ∧
    idxOf M.cup u = i.val ∧ idxOf M.cup v = j.val ∧ idxOf M.cup w = k.val ∧
    ori3 M.cup u v w = true

def CornerWit (t : Fin 56) (ca : Fin 4) (cb : Fin 6) (s : Fin 56) : Prop :=
  ∃ u v, u < v ∧ v < M.n ∧ idxOf M.cup u = s.val ∧ idxOf M.cup v = t.val ∧
    labels M.cup u v = (ca.val, cb.val)

def ExactChain (color : Bool) (k : ℕ) (a b c : Fin 56) : Prop :=
  ∃ p u v, v < M.n ∧ idxOf M.cup p = a.val ∧ idxOf M.cup u = b.val ∧ idxOf M.cup v = c.val ∧
    ExactSEPath M.cup color p u v k

def ExactEnd (color : Bool) (k : ℕ) (p q : Fin 56) : Prop :=
  ∃ x u y, y < M.n ∧ idxOf M.cup x = p.val ∧ idxOf M.cup y = q.val ∧
    ExactSEPath M.cup color x u y k

/-- Number of holes among states `2 .. m + 1`. -/
noncomputable def holesUpTo (m : ℕ) : ℕ := by
  classical
  exact ((List.range m).filter fun i => ¬ M.occ ⟨(i + 2) % 56, Nat.mod_lt _ (by decide)⟩).length

open Classical in
/-- Intended Boolean assignment for `lazymono_diag.cpp`. -/
noncomputable def meaning : Atom → Bool
  | .sel s => decide (M.occ s)
  | .bef i j => decide (M.Bef i j)
  | .capGe i j k => decide (M.LabGe false i j k.val)
  | .cupGe i j k => decide (M.LabGe true i j k.val)
  | .ori a b c => decide (M.Ori a b c)
  | .cw t ca cb s => decide (M.CornerWit t ca cb s)
  | .chC k a b c => decide (M.ExactChain false k.val a b c)
  | .chU k a b c => decide (M.ExactChain true k.val a b c)
  | .ce p q => decide (M.ExactEnd false 4 p q)
  | .ue p q => decide (M.ExactEnd true 6 p q)
  | .sc i j => decide (j.val ≤ M.holesUpTo (i.val + 1))

open Classical in
/-- Intended Boolean assignment for `sub_diag.cpp` on support `S` (pullback of `meaning` along `subState S`). -/
noncomputable def subMeaning (S : List (Fin 56)) : Atom → Bool
  | .sel s => decide (M.occ (subState S s))
  | .bef i j => decide (M.Bef (subState S i) (subState S j))
  | .capGe i j k => decide (M.LabGe false (subState S i) (subState S j) k.val)
  | .cupGe i j k => decide (M.LabGe true (subState S i) (subState S j) k.val)
  | .ori a b c => decide (M.Ori (subState S a) (subState S b) (subState S c))
  | .cw t ca cb s => decide (M.CornerWit (subState S t) ca cb (subState S s))
  | .chC k a b c => decide (M.ExactChain false k.val (subState S a) (subState S b) (subState S c))
  | .chU k a b c => decide (M.ExactChain true k.val (subState S a) (subState S b) (subState S c))
  | .ce p q => decide (M.ExactEnd false 4 (subState S p) (subState S q))
  | .ue p q => decide (M.ExactEnd true 6 (subState S p) (subState S q))
  | .sc _ _ => false

def Agree (l : SLit) : Prop := M.meaning l.2 = l.1

def Holds (F : List (List SLit)) : Prop := ∀ cl ∈ F, ∃ l ∈ cl, M.Agree l

def SubAgree (S : List (Fin 56)) (l : SLit) : Prop := M.subMeaning S l.2 = l.1

def SubHolds (S : List (Fin 56)) (F : List (List SLit)) : Prop := ∀ cl ∈ F, ∃ l ∈ cl, M.SubAgree S l

end Model

theorem no_model_of_cubes {Lstop : ℕ} {R : List (List (Fin 56))} {leaves : List Cube}
    (hcov : ∀ σ : Fin 56 → Bool, ∃ c ∈ leaves, CubeSat σ c)
    (hcubes : CubesUnsat Lstop R leaves)
    (M : Model) (hM : M.Holds (baseS Lstop R)) : False :=
  base_unsat_of_cubes Lstop R leaves hcov hcubes ⟨_, dimacsSat_of_holds Lstop M.meaning (baseS Lstop R) hM⟩

end N857Geo
