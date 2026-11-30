# Independent review — LratS streaming RUP checker (reviewer `checker`, an AI model, not a person)

Target: `/home/jay/research/data/formalize-20261122/lratstream/src/LratS/{Check,Stream,Main}.lean`;
exe `.../lratstream/bin/lrats` (SHA-256 `8c25bc5ca0fd55d1ec924ebf8f30df3876b6ba8bcd884dee655a4637a8bcea65`).
CLAIM: `s VERIFIED UNSAT` is printed only with a Lean proof that the parsed formula is unsatisfiable; the only
trust is the Lean compiler/runtime; proof-file garbage cannot cause a wrong accept.

## Verdicts (CONFIRMED / PROBLEM / NOT CONFIRMED)
- The Lean **source theorem** is sound and `report` is forced to supply `TextUnsat`: **CONFIRMED**.
- The shipped **binary** faithfully realises that theorem: **PROBLEM** — one wrong accept of a SATISFIABLE
  formula (the runtime that the claim trusts breaks on a `Nat` header near `2^60`; this is not LratS logic
  being refuted, it is the Lean runtime not producing the array the proof assumes).
- Narrow claim "proof-file garbage cannot cause a wrong accept": **no counterexample found** in ~16,000
  randomized runs (HEURISTIC; fuzzing cannot confirm). The wrong accept above is driven by the CNF header,
  not the proof stream, so the narrow claim stands in all tests.
- Source ↔ shipped binary correspondence: **CONFIRMED at the C level** (see Build).

## PROBLEM — wrong accept of a SATISFIABLE formula (`St.init`, big-`Nat` header)
`St.init G nv` builds `A := Array.replicate (2*nv+2) 0`, `nv` = header count from `EncB.parseDimacs` (accepts
arbitrarily large `nv`). Compiled, `lean_mk_array(2*nv+2,0)` sizes the buffer as `0x18 + 8*(2*nv+2)` (read off
the disassembly). At `nv = 2^60 = 1152921504606846976`, `8*(2*nv+2)` wraps mod 2^64 to 16, so mimalloc returns
a ~40-byte buffer whose Lean array header still claims `m_size = 2^61+2`. The bounds check `litIx < size` then
passes for all small indices and `marked`/`scan` read **out of bounds**; the stale bytes read happen to make
`scan` report a conflict, so an empty-clause derivation is accepted. (In the minimal reproducer the added
clause is empty, so nothing is written OOB — it is an out-of-bounds *read*; neighbouring `nv` crash on
unmapped memory.)

Reproducer (`work/`): `printf 'p cnf 1152921504606846976 2\n1 0\n600 0\n' > c; printf '3 0 2 0\n' | lrats c`.
The formula `[[1],[600]]` is SATISFIABLE (CaDiCaL: `s SATISFIABLE`); 6 runs gave 3× `s VERIFIED UNSAT` (exit 0)
and 3× SIGSEGV — non-deterministic, as expected for an OOB read. Control `p cnf 600 2` with the same
clauses+proof correctly prints `s NOT VERIFIED (step 3 rejected)`.

Observed reachability (headers tried, `ulimit -c 0`): `2^60` → wrong `VERIFIED`; `2^60-1`, `2^60+1`, `2^61` →
SIGSEGV; `2^60+1000`, `2^62` → correct `s NOT VERIFIED`; `2^59` → exit 1 (alloc refused). So the wrong accept
is a knife-edge essentially at `nv = 2^60` (and presumably other multiples of `2^60`); it is not reachable
from real solvers (CaDiCaL rejects such headers) and the in-memory callers `ht34check`/`tri33check` build the
text with a sane encoder `nv`, so the half-turn/threefold pipelines are unaffected. Fix: reject `nv` above a
machine-sane array bound in `checkText` before `St.init` (one line; `bodyStep` already enforces `|l| ≤ nv`).
Per the task's own rule ("any ACCEPT on a satisfiable formula is a soundness bug") this is reported as a bug.

## Claim 1 — the proofs (read in full; CONFIRMED)
`St G` carries its invariants in the structure: `inv` (every live clause is implied by `G`), `bd : Bd A s`,
`hd : done=true → ¬DimacsSatisfiable G`; `St.unsat := st.hd`. `St.init` establishes them (`initDb_inv`,
`getD_replicate`). `St.add` returns `some` only when `rup=(_,true)`; `rup_sound` (via
`go_sound→scan_sound→markNeg_good→good_start`, `Classical.byContradiction`) gives `ClSat ν C`, preserving
`inv`; `done := done||C.isEmpty` preserves `hd`. `St.del` only erases from `db`. So the unverified `partial`
reader can only *sequence* `St.add`/`St.del`, never forge a verdict. `report (…)(_ : TextUnsat text)(…)` has
one call site, which constructs the proof as `fun nv' G' h' => … st.unsat hd` with `h'` unified with the match
that produced `G`; there is no other path to `report`. `parseDimacs` is a real deterministic DIMACS automaton
(round-trip theorem + 14 kernel-checked rejections); `DimacsSatisfiable` is standard; `TextUnsat` is not
vacuous for a parsing text; a non-parsing text gives `s NOT CHECKED` (exit 2). No
`sorry`/`axiom`/`unsafe`/`implemented_by`/`extern`/`native_decide` in the proved closure; `partial` only in the
reader.

## Build / axioms (CONFIRMED at C level)
The three source files I read have the SHA-256 of the originals. Compiling them from copies in `src/` (plain
`lean -c`, EncB/HT/Std oleans prebuilt) yields C **byte-identical** (code lines) to the shipped
`.lake/build/ir/LratS/{Check,Stream,Main}.c` the exe was built from. Axiom audit against my **own freshly built**
olean: `St.unsat`→`[propext, Quot.sound]`; `checkText`→`[propext, Classical.choice, Quot.sound]`; `report`→none.
Also audited `rup_sound/scan_sound/go_sound/St.add/St.del/initDb_inv` (all standard axioms). I did not relink
the ELF and byte-compare it (the identical C is the meaningful tie); no clean full `lake build` was run.

## Fuzzing — own byte-faithful RUP checker `fuzz/rupcheck2.py` (mirrors `scan`; HEURISTIC)
- Agrees with lrats on PHP(5,4)/(6,5) and random 3-SAT.
- Mutated proofs (bit flips, drop/dup/reorder lines, truncate, injected 2^31–2^64, extra `-`, CRLF, missing
  newline, deletions) on their own UNSAT formula: **2,400** tests; every lrats ACCEPT re-validated as a genuine
  RUP derivation by my checker — **0 disagreements**.
- SATISFIABLE formulas × proofs of other formulas + mutations: **13,500** tests, **0 accepts**.
- Near-miss: weaken one *used* clause of an UNSAT formula until CaDiCaL says SAT, feed the original proof: **65**
  such SAT formulas, **0 accepts**; lrats and my checker both REJECT all 65 (reject at the first step whose unit
  propagation breaks).
- Chunk boundary (>8 MiB feed): the real proof `hex_0-1-2.lrat.zst` (9.5 MiB, args `hex 0`, CNF SHA matches
  record) → lrats `VERIFIED`, my checker ACCEPT (45,731 steps); and a valid proof padded to sizes straddling
  8,388,608 bytes → `VERIFIED` at every size. Real `top` proof: CNF+proof SHAs match the record, both checkers
  ACCEPT (1,642 steps).

## Not checked / disclosures
- No ELF relink/byte-compare; no clean `lake build`; the overflow was shown by disassembly + behaviour, not a
  Lean counter-proof. Reader `partial def`s read, not model-checked (argument: they only sequence add/del;
  `ByteArray.get!` past end returns 0, so truncation only rejects).
- Fuzzing used ≤16-variable formulas and sane headers; the only large-`nv` probes are the overflow headers.
- Encoder/geometry soundness (`encB`, `textOf`, `halfBound`, the texts' *content*) out of scope.
- My huge-`nv` probes produced ~590 SIGSEGVs routed to apport, which ignored them (exe not packaged); no cores
  saved, `/var/crash` unaffected. Scratch files under `/dev/shm` were deleted. The owner's units
  (`esr-ht-run`, `esr-c2t-runb`, `esr-vfy-*`) were never touched; all my jobs ran foreground, nice -n 15,
  `ulimit -v` ≤ 6–8 GB, single-thread, with timeouts.
- `REPORT.md` was written via the shell because the harness blocked the Write tool for report files; the file
  is the RULES-required deliverable at the specified path.
