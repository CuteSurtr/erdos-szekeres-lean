# N66PARTIAL20261201: N66 <= 64 without SAT input (1 December 2026)

**Result (Lean-checked, standard axioms only, no hypotheses).** `OmissionN66Partial.n66_bound_64 :
OmissionZRow.N66Bound 64`: every x-ordered real configuration in general position with no 6-cap, no 6-cup and no convex
octagon has at most 64 points. Also `OmissionN66Partial.six_z_holes`: a configuration with no 7-cap, no 7-cup and no convex
octagon leaves at least six of the seventy Z states unoccupied. `N66Bound` is the definition of `LemmaZ.lean`
(ES305N20261119, copied unchanged).

**Not claimed.** This is numerically weaker than N66 <= 54 (N66N20261113, FORMAL20261122), which is Lean-checked modulo cake_lpr
verdicts, and it changes no ES bound: the ES(8) <= 302 composition needs 54. The point is that 64 needs no SAT verdict; before,
N66 <= 64 was only a computation (FLAYER20261113). No person has reviewed this.

## How it works

Eighteen of the geometric octagon cycles lie inside the seventy Z states. The kernel checks that each is a valid cycle
(`CycleValid`, `decide +kernel`) and that no five states meet all of them (`hitsWithin 5 cycles = false`, `decide +kernel`),
so at least six Z states are missing; with no 6-cap and no 6-cup every occupied state is a Z state, hence n <= 70 - 6 = 64.

## Check (1 December 2026, Lean 4.24.0)

- `LemmaZ.lean` (8 s) and `N66Partial.lean` (28 s) were compiled against a fresh build of the library modules they import
  (`ErdosSzekeres.Omission.CycleGeometry`, `.Subsets`, `.SlopePartition`); axioms in `logs/`. A separate import
  (`lean/Audit.lean`) typechecks the statement and fails, as it should, when 63 is asked for.
- `lean/N66Patterns.lean` classifies the missing sets at 64 points (22 patterns, `classified`, `extremal_64`,
  `pattern_count`). It was compiled again on 1 December (85 s, 21 GB of memory in one kernel computation); all three theorems show
  standard axioms only (`logs/N66Patterns.txt`). Realizability of the 22 patterns is open.

Rebuild from a checkout: build the three library modules, then compile `LemmaZ`, `N66Partial`, `Audit` with
`lean --root=lean -j1 -s 65536`, in this order, with the compiled folder on `LEAN_PATH`.
