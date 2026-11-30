import ArchivedBackwardRows
import BackwardFan

namespace HistoricalSixfoldBackward

open Std.Sat ErdosSzekeres ErdosSzekeres.SixfoldEncoding HistoricalSixfoldOrbits

/-- Labels are grouped by decreasing radius. All 66 points belong to the same set in general position. -/
structure Rings where
  points : Finset Point
  centre : Point
  radius : Nat → ℝ
  phase : Nat → ℝ
  general : GeneralPosition points
  belongs : ∀ a : Vertex, point centre radius phase a.val ∈ points
  injective : Function.Injective (fun a : Vertex => point centre radius phase a.val)
  positive : ∀ a : Vertex, 0 < radius (a.val / 6)
  nested : ∀ a b : Vertex, a ≤ b → radius (b.val / 6) ≤ radius (a.val / 6)

structure Configuration extends Rings where
  avoids : ¬ HasConvexNGon 8 points

noncomputable def Configuration.vertex (c : Configuration) (a : Vertex) :=
  point c.centre c.radius c.phase a.val

def Configuration.pool (c : Configuration) (p : Vertex) : Set Point :=
  {u | ∃ a : Vertex, p < a ∧ c.vertex a = u}

def Configuration.left (c : Configuration) (a b d : Vertex) : Prop :=
  0 < orient (c.vertex a) (c.vertex b) (c.vertex d)

def Configuration.reached (c : Configuration) (v : Nat) : Prop :=
  let d := endpoints v
  BackReach (c.vertex d.pivot) (c.pool d.pivot) d.depth (c.vertex d.first) (c.vertex d.second)

open scoped Classical in
noncomputable def Configuration.assignment (c : Configuration) (rest : Nat → Bool) (v : Nat) : Bool :=
  if auxiliary v then decide (c.reached v) else orbitAssignment c.centre c.radius c.phase rest (v + 1)

theorem auxiliary_true (c : Configuration) (rest : Nat → Bool) {v : Nat} (aux : auxiliary v) :
    c.assignment rest v = true ↔ c.reached v := by
  classical
  simp [Configuration.assignment, aux]

private theorem auxiliary_false (c : Configuration) (rest : Nat → Bool) {v : Nat} (aux : auxiliary v) :
    c.assignment rest v = false ↔ ¬ c.reached v := by
  classical
  simp [Configuration.assignment, aux]

theorem negative_turn_true (c : Configuration) (rest : Nat → Bool) (a b d : Vertex)
    (ab : a ≠ b) (ad : a ≠ d) (bd : b ≠ d) :
    c.assignment rest (negativeTurn a b d).1 = (negativeTurn a b d).2 ↔ ¬ c.left a b d := by
  have range := dimacs_range a b d ab ad bd
  have outside : ¬ auxiliary (dimacsVariable a b d - 1) := by unfold auxiliary; omega
  have adjust : dimacsVariable a b d - 1 + 1 = dimacsVariable a b d := by omega
  have flip (x y : Bool) : x = !y ↔ ¬ x = y := by cases x <;> cases y <;> decide
  simp only [negativeTurn, Configuration.assignment, if_neg outside, adjust, flip]
  exact not_congr (all_literals_in_general_position _ _ _ rest c.general c.belongs c.injective a b d ab ad bd)

private theorem in_pool (c : Configuration) {p a : Vertex} (h : p < a) : c.vertex a ∈ c.pool p :=
  ⟨a, h, rfl⟩

private theorem terminal_impossible (c : Configuration) (p a b d : Vertex) (pa : p < a) :
    ¬ (BackReach (c.vertex p) (c.pool p) 6 (c.vertex b) (c.vertex d) ∧ c.left p a b ∧ c.left a b d) := by
  apply backward_terminal_for_rings (S := c.points) (ha := c.belongs p) (hr := c.positive p)
    (avoids := c.avoids) (hx := in_pool c pa)
  · rintro u ⟨v, _, rfl⟩
    exact c.belongs v
  · rintro u ⟨v, hv, rfl⟩ eq
    exact (ne_of_gt hv) (c.injective eq)
  · rintro u ⟨v, hv, rfl⟩
    exact ⟨c.radius (v.val / 6), _, (c.positive v).le, c.nested p v hv.le, rfl⟩

private theorem seed_eval (f : Nat → Bool) (v : Nat) (r : Literal) :
    CNF.Clause.eval f [(v,true),r] = true ↔ f v = true ∨ f r.1 = r.2 := by simp

private theorem extend_eval (f : Nat → Bool) (t v : Nat) (r s : Literal) :
    CNF.Clause.eval f [(t,false),r,s,(v,true)] = true ↔
      f t = false ∨ f r.1 = r.2 ∨ f s.1 = s.2 ∨ f v = true := by simp

private theorem terminal_eval (f : Nat → Bool) (t : Nat) (r s : Literal) :
    CNF.Clause.eval f [(t,false),r,s] = true ↔ f t = false ∨ f r.1 = r.2 ∨ f s.1 = s.2 := by
  simp

/-- A valid seed, extension, or terminal clause holds under one assignment of all archived variables. -/
theorem rule_true (c : Configuration) (rest : Nat → Bool) (rule : Rule) (ok : rule.valid = true) :
    rule.clause.eval (c.assignment rest) = true := by
  cases rule with
  | seed v =>
    let d := endpoints v
    have data : auxiliary v ∧ d.depth = 2 ∧ d.pivot < d.first ∧ d.pivot < d.second ∧ d.first ≠ d.second :=
      of_decide_eq_true ok
    obtain ⟨aux, depth, px, py, xy⟩ := data
    rw [Rule.clause, seed_eval, auxiliary_true c rest aux, negative_turn_true c rest _ _ _ px.ne py.ne xy]
    by_cases turn : c.left d.pivot d.first d.second
    · left
      change BackReach _ _ d.depth _ _
      rw [depth]
      exact backward_start (in_pool c px) (in_pool c py) turn
    · exact Or.inr turn
  | extend t v =>
    let tail := endpoints t
    let head := endpoints v
    have data : auxiliary t ∧ auxiliary v ∧ 2 ≤ tail.depth ∧ tail.depth < 6 ∧ head.depth = tail.depth + 1 ∧
        head.pivot = tail.pivot ∧ head.second = tail.first ∧ joins tail head.first := of_decide_eq_true ok
    obtain ⟨at₀, av, low, _, depth, pivot, second, pa, pb, ab, ad, bd⟩ := data
    rw [Rule.clause, extend_eval, auxiliary_false c rest at₀, negative_turn_true c rest _ _ _ pa.ne pb.ne ab,
      negative_turn_true c rest _ _ _ ab ad bd, auxiliary_true c rest av]
    by_cases earlier : c.reached t
    · by_cases radial : c.left tail.pivot head.first tail.first
      · by_cases turn : c.left head.first tail.first tail.second
        · right; right; right
          change BackReach _ _ tail.depth _ _ at earlier
          change BackReach (c.vertex head.pivot) (c.pool head.pivot) head.depth _ (c.vertex head.second)
          obtain ⟨n, level⟩ : ∃ n, tail.depth = n + 2 := ⟨tail.depth - 2, by omega⟩
          rw [depth, pivot, second, level]
          rw [level] at earlier
          exact backward_extend (n := n) earlier (in_pool c pa) radial turn
        · exact Or.inr (Or.inr (Or.inl turn))
      · exact Or.inr (Or.inl radial)
    · exact Or.inl earlier
  | terminal t a =>
    let tail := endpoints t
    have data : auxiliary t ∧ tail.depth = 6 ∧ joins tail a := of_decide_eq_true ok
    obtain ⟨aux, depth, pa, pb, ab, ad, bd⟩ := data
    rw [Rule.clause, terminal_eval, auxiliary_false c rest aux, negative_turn_true c rest _ _ _ pa.ne pb.ne ab,
      negative_turn_true c rest _ _ _ ab ad bd]
    by_cases earlier : c.reached t
    · by_cases radial : c.left tail.pivot a tail.first
      · right; right
        intro turn
        change BackReach _ _ tail.depth _ _ at earlier
        rw [depth] at earlier
        exact terminal_impossible c _ _ _ _ pa ⟨earlier, radial, turn⟩
      · exact Or.inr (Or.inl radial)
    · exact Or.inl earlier

/-- Every original backward-chain clause in encoder B holds for nested regular hexagons
in general position whenever their containing point set avoids a convex octagon. -/
theorem historical_backward_clauses (c : Configuration) (rest : Nat → Bool) :
    CNF.eval (c.assignment rest) ((ArchivedResearchCNF.formula ArchivedBase479e31a9e8d58d752c86.pages).drop 10657) = true := by
  apply List.all_eq_true.mpr
  intro row member
  obtain ⟨rule, rfl, ok⟩ := archived_rules member
  exact rule_true c rest rule ok

end HistoricalSixfoldBackward
