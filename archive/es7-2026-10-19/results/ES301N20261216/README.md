# ES(8) ≤ 301 via N(8, 5, 7) ≤ 43 and Elementary Omission Cuts

**Status (16 December 2026): Computer-assisted and unrefereed.**
- **`N(8, 5, 7) ≤ 43`:** **CERTIFIED** — 96-leaf exact disjoint cube partition (`measure = 1`, pairwise disjoint) of the exact-level diagonal owner-model CNF (`lazymono_diag.cpp`, 85,708 variables), with **96/96** CaDiCaL 2.1.3 LRAT proofs (`50.98 GB` uncompressed, `14 GB` `.lrat.gz` retained on disk) accepted by `cake_lpr` (`s VERIFIED UNSAT`), **2,364/2,364** coupled-row hints independently accepted by `cake_lpr` via `sub_diag.cpp`, **100% of `105,529,682` CNF clauses** independently audited in pure Python (`verify_all.py`), and positive control passed on the exact 41-point Erdős–Tuza–Valtr set `etv857.json` (`0/2364` rows violated, `sub_diag` SAT).
- **New elementary omission rows (`Lo*`, `R5a`, `R5b`, `R5c` on residual; `W1`, `W2`, `F1..F4` on balanced):** **PROVED** (5-line pure down-set proofs below, checked on all state pairs by `verify_all.py`, and independently **Lean-checked** in `ES301ROWS20261216` with standard axioms `[propext, Classical.choice, Quot.sound]` only).
- **`ResidualBound 117` (budget-36 exclusion on 154 residual states):** **EXACT TREE** (`208,118` leaves, `416,108` nodes, `minimum_margin = 1`, zero residual coupled rows; replayed in exact unbounded integers via `scripts/omission_tree.check_tree` in `4.81s`, and independently **Lean-checked** across all 208,118 leaves in `RES117LEAN20261216` via `Res117.residual_bound_117`).
- **`ES(8) ≤ 301` (`ForcesConvexNGon 301 8`, superseding `ES302N20261124`):** follows by Lean-checked `Res117.forces_301 : BalancedBound 182 → Base2650Valid → N66Bound 54 → N857Bound 43 → ForcesConvexNGon 301 8` (note `RES117LEAN20261216` even derives `F(19)` directly from `N(8,5,7) ≤ 43` + Lean-checked Baek `N(8,4,8) ≤ 22`, eliminating both `ETV5N20261113` and all 2,025 `Res118` coupled-row verdicts!).

## 1. Main Theorem Chain and Explicit Trust Base

Every finite planar point set $S$ of size $301$ in general position contains $8$ points in convex position (`ES(8) ≤ 301`). The complete dependency chain is:

1. **`BalancedBound 182`** (`E302ZZ.Final.excludes_69` in `ES302N20261124`, Lean-checked modulo `N66Bound 54`): at most $182$ points in the balanced $[1..5]\times[1..5]$ branch.
2. **`Base2650Valid`** (`OmissionResidual32Bridge2650.all_rows_2650`, already Lean-checked in this repo): the 2,650 base omission inequalities of `source-2650.json.gz` (`sha256: 8c7fe9ef5264182524095d46ef50ed6bc691cab425efa965756d1870112241aa`).
3. **`N66Bound 54`** (`N66N20261113/cubes20261120` + `N66R15.n66_bound_54` in `FORMAL20261122`, CERTIFIED: 105 `cake_lpr` cubes + 629 row certificates).
4. **`N857Bound 43`** (**THIS RECORD**, CERTIFIED: 96 `cake_lpr` cubes + 2,364 `cake_lpr` coupled rows; written soundness of the exact-level diagonal owner-model CNF below, positive-controlled on `etv857.json`; not Lean-formalized at the SAT encoding layer).
5. **`ResidualBound 117`** (**THIS RECORD**, EXACT TREE of 208,118 leaves over `source-2650.json.gz` + `Lo(16), Lo*(16), F(19), R5a(13), R5b(13), R5c(13)`; independently Lean-checked in `RES117LEAN20261216`, with `F(19)` derived directly from `N857Bound 43` + Lean-checked `BaekGeometry.geometric_capacity22` so `N5 ≤ 65` is not even needed as an external SAT hypothesis!).
6. **Composition:** `BalancedBound 182` + `ResidualBound 117` $\implies$ `ForcesConvexNGon (182 + 117 + 2) 8 = ForcesConvexNGon 301 8` (`ES301Rows.composition_301` / `Res117.forces_301`, Lean-checked).

**Honest scope & novelty note:** Computer-assisted and unrefereed. Supersedes the project's prior record `ES(8) ≤ 302` (`ES302N20261124`) by 1 point while also eliminating all 2,025 `Res118` residual coupled-row verdicts, both budget-35 residual slice trees (`s35_19`, `s35_20`), and the `ETV5N` (`N5 ≤ 65`) SAT dependency. The exact Erdős–Tuza–Valtr value for $(8, 5, 7)$ is conjectured to be $P(8, 5, 7) = 41$ (witnessed by `etv857.json`); this record certifies $41 \le N(8, 5, 7) \le 43$.

---

## 2. New Elementary Omission Rows (Written Down-Set Proofs)

In the 154-state residual catalog (`[1..4] × [1..6]` Young diagrams encoded by column heights $6 \ge f_0 \ge f_1 \ge f_2 \ge f_3 \ge 0$ satisfying the residual invariant $f_0 = 6 \implies f_1 = 6$), if point $u < v$ have distinct incoming states $I(u), I(v)$, then $d(u, v) = (d_1(u,v), d_2(u,v)) \in I(v) \setminus I(u)$. Along any $m$-cap ($m$-cup) $p_1 < \dots < p_m$, the edge cap-coordinates $d_1(p_i, p_{i+1})$ (cup-coordinates $d_2(p_i, p_{i+1})$) are strictly increasing ($m-1$ distinct values).

- **`Lo = {f_0 ≤ 4}`** (70 states, existing): $I(v)\setminus I(u) \subseteq \{1,2,3,4\}\times\{1,2,3,4\} \implies$ no 6-cap, no 6-cup $\implies \le N_{66} \le 54$ occupied $\implies \ge 16$ holes.
- **`Lo* = {f_0 ≤ 5 ∧ f_3 ≥ 1}`** (70 states, **NEW**): every state contains the full bottom row $\{(a, 1) : 1 \le a \le 4\}$ and has height $\le 5$, so $I(v)\setminus I(u) \subseteq \{1,2,3,4\}\times\{2,3,4,5\}$ (4 cap values, 4 cup values) $\implies$ no 6-cap, no 6-cup $\implies \le N_{66} \le 54$ occupied $\implies \ge 16$ holes.
- **`R5a = {f_0 = 5}`** (56 states, **NEW**): every state has identical column 1 of height 5, so $I(v)\setminus I(u) \subseteq \{2,3,4\}\times\{1,2,3,4,5\}$ (3 cap values, 5 cup values) $\implies$ no 5-cap, no 7-cup $\implies \le N(8,5,7) \le 43$ occupied $\implies \ge 13$ holes.
- **`R5b = {f_0 ≤ 5 ∧ f_3 = 0}`** (56 states, **NEW**): column 4 is empty and height $\le 5$, so $I(v)\setminus I(u) \subseteq \{1,2,3\}\times\{1,2,3,4,5\} \implies$ no 5-cap, no 7-cup $\implies \le N(8,5,7) \le 43$ occupied $\implies \ge 13$ holes.
- **`R5c = {f_0 ≥ 5 ∧ f_3 ≥ 1}`** (56 states, **NEW**):
  - *No 7-cup:* $f_3 \ge 1$ fills row $b = 1$, so $d_2(u, v) \in \{2,3,4,5,6\}$ (5 values).
  - *No 5-cap:* any 5-cap $p_1 < \dots < p_5$ in $\{f_0 \ge 5\}$ has $1 \le d_1(p_1,p_2) < d_1(p_2,p_3) < d_1(p_3,p_4) < d_1(p_4,p_5) \le 4$, forcing $d_1(p_1,p_2) = 1$ and $d_1(p_2,p_3) = 2$. Since $(1, d_2(p_1,p_2)) \in I(p_2)\setminus I(p_1)$ and $f_0(p_1) \ge 5$, we must have $f_0(p_2) = 6$. By the residual invariant, $f_1(p_2) = 6$, filling column 2 completely and making $(2, d_2(p_2,p_3)) \in I(p_3)\setminus I(p_2)$ impossible.
  - Thus $\le N(8,5,7) \le 43$ occupied $\implies \ge 13$ holes.
- **`F = {f_0 ≥ 5}`** (84 states): same no-5-cap argument gives $\le N(8,5,8) \le 65 \implies \ge 19$ holes. Moreover, $F = R5a \sqcup \{f_0 = 6\}$, where $\{f_0 = 6\}$ has $f_0 = f_1 = 6$ (only 2 cap columns $\{3,4\}$, hence no 4-cap, bounded by Baek's $N(8,4,8) \le 22$), giving $N(8,5,8) \le N(8,5,7) + 22 \le 43 + 22 = 65$ without `ETV5N`!

*(We also discovered six analogous 56-state `N(8,5,7)` rows on the 252-state balanced catalog — `W1 = {f_0=5, f_4=0}`, `W2 = {f_0≤4, f_4≥1}`, `F1 = {f_1=5}`, `F2 = {f_3=0}`, `F3 = {f_4≥2}`, `F4 = {f_0≤3}` — forming an exact 4-way partition `Z ⊔ Z* ⊔ W1 ⊔ W2 = [252]`. If `N(8,5,7) ≤ 42` is certified in future work, these collapse balanced budget 70 by 300× to `6.3×10^7` nodes and yield `ES(8) ≤ 299`.)*

---

## 3. Model and Soundness for `N(8, 5, 7) ≤ 43` (Exact-Level Diagonal Encoding)

Let $S$ be a finite planar point set in general position with distinct $x$-coordinates, $|S| \ge 2$, containing no 5-cap, no 7-cup, and no convex octagon.
- **Labels & states ($CA = 3, CB = 5, N = 56$):** For $u < v$, $d(u, v) = (E_-(u,v)-1, E_+(u,v)-1) \in [1..3]\times[1..5]$. The down-set $I(v)$ generated by $\{d(u,v) : u < v\}$ is a Young diagram in the $3 \times 5$ box ($\binom{8}{3} = 56$ states, sorted by $(\sum f_i, f)$). State separation gives injectivity of $v \mapsto I(v)$; states $0 = (0,0,0)$ and $1 = (1,0,0)$ are always occupied.
- **Lemma R (rank attainment):** $d_1(u,v) \le \mathrm{capH}(u)+1$ and $d_2(u,v) \le \mathrm{cupH}(u)+1$, defining refined domain $D'(s \to t)$ and feasibility $\mathrm{can}(s, t) \iff D'(s \to t) \ne \emptyset$.
- **Exact-level diagonal octagon characterization:** Any convex 8-gon splits at its leftmost/rightmost vertices $(p, q)$ into an $a$-cap and a $b$-cup sharing $(p, q)$ with $a + b - 2 = 8$, i.e. $a + b = 10$. Since $a \le 4$ (no 5-cap) and $b \le 6$ (no 7-cup), **the unique decomposition is a 4-cap and a 6-cup sharing $(p, q)$**:
  - Along the 4-cap $p = x_1 < x_2 < x_3 < x_4 = q$, the 3 edges satisfy $1 \le d_1(x_1, x_2) < d_1(x_2, x_3) < d_1(x_3, x_4) \le 3$, forcing **exact levels** $d_1(x_k, x_{k+1}) = k$ for $k = 1, 2, 3$.
  - Along the 6-cup $p = y_1 < y_2 < \dots < y_6 = q$, the 5 edges satisfy $1 \le d_2(y_1, y_2) < \dots < d_2(y_5, y_6) \le 5$, forcing **exact levels** $d_2(y_k, y_{k+1}) = k$ for $k = 1, \dots, 5$.
  - In particular, $p$ must have $f_2(p) = 0$ and $f_0(p) < 5$ (`isStart`, 15 states), and $q$ must have $f_0(q) = 5$ and $f_2(q) \ge 1$ (`isEnd`, 15 states).
- **CNF families (`lazymono_diag.cpp`, 85,708 vars, verified clause-by-clause in `verify_all.py`):**
  1. Fixed states `sel[0]`, `sel[1]` + cube unit literals.
  2. Empty & domain exclusions from $D'(u \to v)$ + threshold monotonicity of `capge`, `cupge`.
  3. Corner attainment: every outer corner $(a, b)$ of $I(t)$ must be attained by some occupied $s < t$ with $d(s, t) = (a, b)$.
  4. Forced triples `TT` (six-permutation bounding-box test on $D'$).
  5. Order transitivity + cap/cup growth with ceilings $CA = 3, CB = 5$.
  6. Exact-level 4-cap chains (`Cvar[3..4]`) and 6-cup chains (`Uvar[3..6]`) from `isStart` to `isEnd`, forbidding simultaneous `CE[p][q] ∧ UE[p][q]`.
  7. Lazy signotope 4-tuple packets (`BAD4`, 8 forbidden 4-tuple orientation patterns on chronological 4-tuples) and lazy exact-level chain extension clauses.
  8. **2,364 coupled-row clauses** (`n857_L12/rows_857_final.rows`): each clause $\bigvee_{s \in T} \neg \mathrm{sel}[s]$ is individually certified UNSAT by `sub_diag.cpp` + CaDiCaL 2.1.3 `--lrat --no-binary` + `cake_lpr` (`row_receipts.json`, 2,364/2,364 `s VERIFIED UNSAT` in 196.9s).
  9. Sinz sequential counter on the 54 non-fixed holes `-sel[2..55]` with unit `-sc[53][13]` asserting at most $L = 12$ holes (i.e. $|S| \ge 44$).

---

## 4. Results and Verification Summary

- **Adaptive cube campaign (`n857_L12/`):**
  - Split order: `[38, 32, 42, 47, 43, 50, 55, 54, 53, 52, 51, 46, 37, 48, 26, ...]` (high-row `isEnd` states first).
  - **96 leaf cubes** (depths: `d=4: 1`, `d=5: 7`, `d=6: 35`, `d=7: 14`, `d=8: 7`, `d=9: 8`, `d=10: 18`, `d=11: 3`, `d=12: 1`, `d=13: 2`), verified exact disjoint partition (`measure = 1`, pairwise disjoint).
  - **Certification:** 96/96 `s VERIFIED UNSAT` by `cake_lpr` (`cube_receipts.json`); total CaDiCaL `--lrat` CPU = `7,505.2s` (`2.08 h`), total `cake_lpr` CPU = `1,203.2s` (`20.1 m`), total uncompressed LRAT = `50.98 GB` (`14 GB` `.lrat.gz` + `5.0 GB` `.cnf` retained on disk).
  - **Clause-membership audit (`verify_all.py`):** **100% of `105,529,682` clauses** across all 96 CNFs independently verified sound against the pure-Python exact-level diagonal oracle (0 unaccounted clauses).
- **Residual budget-36 tree (`residual_b36/`):**
  - 2,656 rows (`source-2650.json.gz` + `Lo(16), Lo*(16), F(19), R5a(13), R5b(13), R5c(13)`), zero residual coupled rows.
  - **208,118 leaves** (`416,108` nodes, 128 contexts, `minimum_margin = 1`, single pending path `0:1` discharged by Lean `zero_mem_residualOccupied`), replayed via `scripts/omission_tree.check_tree` in `4.81s` (`replay_summary.json`).

---

## 5. Reproduction & Independent Verification

*Archive note:* The 96 external `.cnf` (`5.0 GB`) and `.lrat.gz` (`14 GB`, `50.98 GB` uncompressed) proof archives of `n857_L12/{cnfs,lrats}/` and the raw JSON contexts of `residual_b36/raw/` (`70 MB`) are omitted from Git and hash-pinned in `n857_L12/cube_receipts.json`, `n857_L12/row_receipts.json`, and `residual_b36/replay_summary.json`. Every one of the 208,118 leaves of `residual_b36/` is kernel-checked directly in Lean in [RES117LEAN20261216](../RES117LEAN20261216/README.md), and all 10 new elementary omission rows are Lean-checked in [ES301ROWS20261216](../ES301ROWS20261216/README.md).

```bash
R=archive/es7-2026-10-19/results      # from the repository root

# Fast audit on the committed manifests (etv857 positive control, 10 elementary rows,
# 96-cube exact disjoint partition, 64-hex SHA-256 digests, ResidualBound 117 manifest):
python3 $R/ES301N20261216/verify_all.py --replay-rows 0

# Optional: compile sub_diag.cpp and replay coupled rows through CaDiCaL + cake_lpr
# (set --replay-rows -1 for all 2,364 rows; add --replay-cake when n857_L12/{cnfs,lrats}/ are present):
g++ -O3 $R/ES301N20261216/sub_diag.cpp -o /tmp/sub_diag
SUB_DIAG=/tmp/sub_diag python3 $R/ES301N20261216/verify_all.py --replay-rows 50
```

## 6. Key Files & SHA-256 Digests

| File | SHA-256 |
|---|---|
| `n857_L12/rows_857_final.rows` | `7a4fa4ff6f7b3eae10574c1f6adc26746cf3b33515f8c4962c45ae2a3bb236b3` |
| `n857_L12/row_receipts.json` | `b2e9e7733798e7c54633a17cf3f20a777895a0292c7f2d4cc63804e0896fd21b` |
| `n857_L12/cube_receipts.json` | `5c93e7e912ff3fa0c7a690236a84268f8d17aebcc546fa299b5a6ef6e6262266` |
| `n857_L12/campaign_state.json` | `f8d52ab33bf89f41a6bce68e02264b81abb550411ce4fd37eed760af4da7a407` |
| `residual_b36/res_b36_c43.rows` | `22bba5e4eeba243d342f4d0837690c6ea380346687e015514d4cb1673744d4a3` |
| `residual_b36/replay_summary.json` | `9b99bd2f5f0642e41438941da12ce6dd1a2a5d97407cbffccf106e529545647f` |
| `lazymono_diag.cpp` | `f9d223b02cf71bbc16c31bac46b2fbfe460ce33142d75e31f98f42b06984d5dd` |
| `sub_diag.cpp` | `dcb3eea2cae03cd713d25184c5fe019618820692e42039607411b0314ad9f7f1` |
| `c12_driver.py` | `7fffac8b9209adece206a698f9ca4ec6179b4c90882bfcdce55a38514f6cfc2d` |
| `build_residual_b36.py` | `41cf7aaa52fbfef36fb8cc7c29b0343e77abe52b7ccc26e8232e65355ad1e051` |
| `verify_all.py` | `c77b6ce28261cfb90947cfd99cb43aa17a58733c3e30adc2686d3de958a2fb98` |
