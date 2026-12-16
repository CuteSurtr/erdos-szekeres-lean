import EncB.Render
import Std.Tactic.BVDecide.LRAT.Checker
import Std.Sat.CNF.Dimacs

/-!
# E3.Bridge: Closing Trust Item E3 between `EncB` and Lean Core's Verified LRAT Checker (Std-only)

Proves in Lean 4 (standard axioms only, Std-only) that Lean core's DIMACS printer
`Std.Sat.CNF.dimacs` and semantics `Std.Sat.CNF.Unsat` (proved sound by
`Std.Tactic.BVDecide.LRAT.check_sound`) agree exactly with `EncB.parseDimacs`, `EncB.render`, and
`EncB.DimacsSatisfiable`:

- `E3.dimacs_eq_headerR_append_body`:
  `Std.Sat.CNF.dimacs cnf = EncB.headerR (maxLit 0 cnf + 1) cnf.length ++ dimacsBody cnf`.
- `E3.not_dimacsSatisfiable_cnfToEncB_of_unsat`:
  `cnf.Unsat → ¬ EncB.DimacsSatisfiable (cnfToEncB cnf)`.
- `E3.parseDimacs_headerR_dimacsBody_some`:
  `EncB.parseDimacs (EncB.headerR nv nc ++ dimacsBody cnf) = some (nv', F) → nv' = nv ∧ nc = cnf.length ∧ F = cnfToEncB cnf`.
- `E3.parseDimacs_dimacs_eq`:
  `EncB.parseDimacs (Std.Sat.CNF.dimacs cnf) = some (nv, F) → F = cnfToEncB cnf`.
- `E3.textUnsat_of_lrat_strict` (exact runtime check of `LEANLRAT20261125/tools/LeanLrat.lean`):
  `Std.Sat.CNF.dimacs cnf = text → Std.Tactic.BVDecide.LRAT.check proof cnf = true → TextUnsat text`.
- `E3.textUnsat_of_lrat_tolerant` & `E3.textUnsat_of_lrat_split` (header-tolerant `LeanLrat2.lean`,
  covering T208 and any header declaring unused variables):
  `text = EncB.headerR nv nc ++ dimacsBody cnf → Std.Tactic.BVDecide.LRAT.check proof cnf = true → TextUnsat text`.
- `E3.unsat_of_lrat_strict_render` & `E3.unsat_of_lrat_tolerant_render`:
  direct composition with `EncB.render nv F` for well-formed formulas `F`.
-/

namespace E3

open EncB Std.Sat Std.Tactic.BVDecide

/-! ## 1. TextUnsat (identical to `HT.TextUnsat` in `LEANLRAT20261125/stream`) -/

/-- A DIMACS text denotes an unsatisfiable formula under `EncB.parseDimacs` and `EncB.DimacsSatisfiable`. -/
def TextUnsat (s : String) : Prop :=
  ∀ (nv : Nat) (F : List (List Int)), parseDimacs s = some (nv, F) → ¬ DimacsSatisfiable F

/-! ## 2. Exact translation between `Std.Sat.CNF Nat` and `EncB` DIMACS clauses -/

/-- Translate a 0-based `Std.Sat.Literal Nat` to a 1-based nonzero DIMACS `Int` literal. -/
def litToInt (l : Literal Nat) : Int :=
  if l.2 then ((l.1 + 1 : Nat) : Int) else -((l.1 + 1 : Nat) : Int)

/-- Translate a `Std.Sat.CNF.Clause Nat` to an `EncB` clause. -/
def clauseToEncB (cl : CNF.Clause Nat) : List Int :=
  cl.map litToInt

/-- Translate a `Std.Sat.CNF Nat` to an `EncB` clause list. -/
def cnfToEncB (cnf : CNF Nat) : List (List Int) :=
  cnf.map clauseToEncB

theorem litToInt_ne_zero (l : Literal Nat) : litToInt l ≠ 0 := by
  unfold litToInt
  cases l.2 <;> simp <;> omega

theorem litToInt_natAbs (l : Literal Nat) : (litToInt l).natAbs = l.1 + 1 := by
  unfold litToInt
  cases l.2
  · simp only [Bool.false_eq_true, ↓reduceIte, Int.natAbs_neg, Int.natAbs_natCast]
  · simp only [↓reduceIte, Int.natAbs_natCast]

theorem litSat_litToInt (ν : Nat → Bool) (l : Literal Nat) :
    LitSat ν (litToInt l) ↔ (ν (l.1 + 1) == l.2) = true := by
  unfold LitSat litToInt
  cases hb : l.2 with
  | false =>
    simp only [Bool.false_eq_true, ↓reduceIte, beq_false, Bool.not_eq_true']
    have hneg : -((l.1 + 1 : Nat) : Int) < 0 := by omega
    have hnotpos : ¬ (0 < -((l.1 + 1 : Nat) : Int)) := by omega
    simp only [hnotpos, false_and, hneg, true_and, false_or, Int.natAbs_neg, Int.natAbs_natCast]
  | true =>
    simp only [↓reduceIte, beq_true]
    have hpos : (0 : Int) < ((l.1 + 1 : Nat) : Int) := by omega
    have hnotneg : ¬ (((l.1 + 1 : Nat) : Int) < 0) := by omega
    simp only [hpos, true_and, hnotneg, false_and, or_false, Int.natAbs_natCast]

theorem clause_eval_iff_exists_litSat (ν : Nat → Bool) (cl : CNF.Clause Nat) :
    cl.eval (fun i => ν (i + 1)) = true ↔ ∃ l ∈ clauseToEncB cl, LitSat ν l := by
  unfold CNF.Clause.eval clauseToEncB
  rw [List.any_eq_true]
  constructor
  · rintro ⟨x, hx, hsat⟩
    exact ⟨litToInt x, List.mem_map_of_mem hx, (litSat_litToInt ν x).2 hsat⟩
  · rintro ⟨z, hz, hsat⟩
    obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hz
    exact ⟨x, hx, (litSat_litToInt ν x).1 hsat⟩

theorem dimacsSat_cnfToEncB_iff (cnf : CNF Nat) (ν : Nat → Bool) :
    DimacsSat (cnfToEncB cnf) ν ↔ CNF.Sat (fun i => ν (i + 1)) cnf := by
  unfold DimacsSat CNF.Sat CNF.eval cnfToEncB
  rw [List.all_eq_true]
  constructor
  · intro h cl hcl
    have hcl' := h (clauseToEncB cl) (List.mem_map_of_mem hcl)
    exact (clause_eval_iff_exists_litSat ν cl).2 hcl'
  · intro h c hc
    obtain ⟨cl, hcl, rfl⟩ := List.mem_map.1 hc
    exact (clause_eval_iff_exists_litSat ν cl).1 (h cl hcl)

/-- Semantic bridge: `Std.Sat.CNF.Unsat` implies `¬ EncB.DimacsSatisfiable` on `cnfToEncB`. -/
theorem not_dimacsSatisfiable_cnfToEncB_of_unsat {cnf : CNF Nat} (hu : cnf.Unsat) :
    ¬ DimacsSatisfiable (cnfToEncB cnf) := by
  rintro ⟨ν, hsat⟩
  have h1 : CNF.eval (fun i => ν (i + 1)) cnf = true := (dimacsSat_cnfToEncB_iff cnf ν).1 hsat
  have h2 : CNF.eval (fun i => ν (i + 1)) cnf = false := hu (fun i => ν (i + 1))
  rw [h1] at h2
  exact Bool.noConfusion h2

/-! ## 3. Exact pure specification of `Std.Sat.CNF.dimacs` -/

/-- Pure literal formatter matching `Std.Sat.CNF.dimacs.go`. -/
def foldLitStr (acc : String) (lit : Literal Nat) : String :=
  (acc ++ (if lit.2 then s!"{lit.1 + 1}" else s!"-{lit.1 + 1}")).push ' '

/-- Pure clause formatter matching `Std.Sat.CNF.dimacs.go`. -/
def foldClauseStr (acc : String) (cl : CNF.Clause Nat) : String :=
  ((cl.foldl foldLitStr acc).push '0').push '\n'

/-- Maximum 0-based literal index in a clause. -/
def maxLitCl (m : Nat) (cl : CNF.Clause Nat) : Nat :=
  cl.foldl (fun a l => Nat.max a l.1) m

/-- Maximum 0-based literal index in a CNF. -/
def maxLit (m : Nat) (cnf : CNF Nat) : Nat :=
  cnf.foldl maxLitCl m

/-- Pure body string produced by `Std.Sat.CNF.dimacs`. -/
def dimacsBody (cnf : CNF Nat) : String :=
  cnf.foldl foldClauseStr ""

/-- Pure transparent specification of `Std.Sat.CNF.dimacs`. -/
def dimacsSpec (cnf : CNF Nat) : String :=
  s!"p cnf {maxLit 0 cnf + 1} {0 + cnf.length}\n" ++ dimacsBody cnf

/-- `Std.Sat.CNF.dimacs` equals its pure transparent fold specification `dimacsSpec`. -/
theorem dimacs_eq_spec (cnf : CNF Nat) : CNF.dimacs cnf = dimacsSpec cnf := by
  unfold CNF.dimacs dimacsSpec dimacsBody
  conv =>
    lhs
    pattern StateT.run _ _
    whnf
  have hz : (0 : Nat) = 0 + 0 := rfl
  conv =>
    lhs
    pattern (occs := 1) (0 : Nat)
    rw [hz]
  conv =>
    rhs
    pattern (occs := 2) (0 : Nat)
    rw [hz]
  generalize (0 + 0 : Nat) = nc
  generalize (0 : Nat) = ml
  generalize ("" : String) = acc
  induction cnf generalizing acc nc ml with
  | nil =>
    simp [List.foldlM, List.foldl, maxLit, pure, StateT.pure]
  | cons cl rest ih =>
    simp only [List.foldlM_cons, List.foldl_cons, List.length_cons, maxLit, Bind.bind]
    conv =>
      lhs
      pattern (occs := 1) (StateT.bind _ _ _)
      whnf
    induction cl generalizing acc ml with
    | nil =>
      simp only [List.foldlM_nil, foldClauseStr, maxLitCl, List.foldl_nil, pure, StateT.pure]
      have h := ih (nc + 1) ml ((acc.push '0').push '\n')
      simpa [maxLit, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using h
    | cons lit lits ihcl =>
      simp only [List.foldlM_cons, foldClauseStr, maxLitCl, List.foldl_cons, Bind.bind] at ihcl ⊢
      conv =>
        lhs
        pattern (occs := 1) (StateT.bind _ _ _)
        whnf
      exact ihcl (Nat.max ml lit.1) (foldLitStr acc lit)

/-! ## 4. Exact character-level specification of `dimacsBody` and `CNF.dimacs` -/

/-- Exact character list emitted by `Std.Sat.CNF.dimacs` for a single clause. -/
def stdClauseChars (cl : CNF.Clause Nat) : List Char :=
  cl.flatMap (fun l => intChars (litToInt l) ++ [' ']) ++ ['0', '\n']

theorem stdClauseChars_cons (l : Literal Nat) (ls : CNF.Clause Nat) :
    stdClauseChars (l :: ls) = clauseChars (clauseToEncB (l :: ls)) := by
  simp only [stdClauseChars, clauseToEncB, List.map_cons, clauseChars]
  have h : (l :: ls).flatMap (fun l => intChars (litToInt l) ++ [' ']) =
      (litToInt l :: ls.map litToInt).flatMap (fun x => intChars x ++ [' ']) := by
    rw [← List.map_cons, List.flatMap_map]
  rw [h]

theorem stdClauseChars_nil : stdClauseChars [] = ['0', '\n'] := rfl

theorem toString_nat_data (n : Nat) : (toString n).data = natDigits n := by
  have h : (toString n) = String.mk (Nat.toDigits 10 n) := rfl
  rw [h, ← natDigits_eq_toDigits]

theorem litStr_data (l : Literal Nat) :
    (if l.2 then s!"{l.1 + 1}" else s!"-{l.1 + 1}").data = intChars (litToInt l) := by
  cases hb : l.2 with
  | true =>
    simp only [litToInt, hb, ↓reduceIte, intChars, toString_nat_data]
  | false =>
    have hneg : -((l.1 + 1 : Nat) : Int) = Int.negSucc l.1 := by omega
    simp only [litToInt, hb, Bool.false_eq_true, ↓reduceIte, hneg, intChars, String.data_append,
      toString_nat_data]
    rfl

theorem foldLitStr_data (cl : CNF.Clause Nat) (acc : String) :
    (cl.foldl foldLitStr acc).data =
      acc.data ++ cl.flatMap (fun l => intChars (litToInt l) ++ [' ']) := by
  induction cl generalizing acc with
  | nil => simp
  | cons l ls ih =>
    simp only [List.foldl_cons, ih, foldLitStr, String.data_push, String.data_append,
      litStr_data, List.flatMap_cons, List.append_assoc]

theorem foldClauseStr_data (cnf : CNF Nat) (acc : String) :
    (cnf.foldl foldClauseStr acc).data =
      acc.data ++ cnf.flatMap stdClauseChars := by
  induction cnf generalizing acc with
  | nil => simp
  | cons cl rest ih =>
    simp only [List.foldl_cons, ih, foldClauseStr, String.data_push, foldLitStr_data,
      stdClauseChars, List.flatMap_cons, List.append_assoc, List.cons_append, List.nil_append]

theorem dimacsBody_data (cnf : CNF Nat) :
    (dimacsBody cnf).data = cnf.flatMap stdClauseChars := by
  simpa [dimacsBody] using foldClauseStr_data cnf ""

theorem header_str_eq (nv nc : Nat) :
    s!"p cnf {nv} {nc}\n" = headerR nv nc := by
  apply String.ext
  rw [headerR_data]
  simp only [headerChars, String.data_append, toString_nat_data, List.append_assoc,
    List.cons_append, List.nil_append]
  rfl

/-- Exact decomposition of `Std.Sat.CNF.dimacs cnf` into `EncB.headerR` ++ `dimacsBody`. -/
theorem dimacs_eq_headerR_append_body (cnf : CNF Nat) :
    CNF.dimacs cnf = headerR (maxLit 0 cnf + 1) cnf.length ++ dimacsBody cnf := by
  rw [dimacs_eq_spec]
  unfold dimacsSpec
  rw [Nat.zero_add, header_str_eq]

/-- When `cnf` has no empty clause, `dimacsBody cnf` equals `EncB.bodyR (cnfToEncB cnf)` byte-for-byte. -/
theorem dimacsBody_eq_bodyR (cnf : CNF Nat) (hne : ∀ cl ∈ cnf, cl ≠ []) :
    dimacsBody cnf = bodyR (cnfToEncB cnf) := by
  apply String.ext
  rw [dimacsBody_data, bodyR, foldl_pushClauseR_data]
  simp only [List.nil_append, cnfToEncB, List.flatMap_map]
  induction cnf with
  | nil => rfl
  | cons cl rest ih =>
    cases cl with
    | nil => exact absurd rfl (hne [] List.mem_cons_self)
    | cons l ls =>
      simp only [List.flatMap_cons, stdClauseChars_cons]
      rw [ih (fun c hc => hne c (List.mem_cons_of_mem _ hc))]

/-- When `cnf` has no empty clause, `Std.Sat.CNF.dimacs cnf` equals `EncB.render (maxLit 0 cnf + 1) (cnfToEncB cnf)`. -/
theorem dimacs_eq_render (cnf : CNF Nat) (hne : ∀ cl ∈ cnf, cl ≠ []) :
    CNF.dimacs cnf = render (maxLit 0 cnf + 1) (cnfToEncB cnf) := by
  rw [dimacs_eq_headerR_append_body, dimacsBody_eq_bodyR cnf hne, render]
  simp [cnfToEncB]

/-! ## 5. Parsing `dimacsBody cnf` with `EncB.runBody` and `EncB.parseDimacs` -/

theorem runBody_lit_exact {nv : Nat} {m : LineMode} (hm : LitReady m) (cur : List Int)
    (done : List (List Int)) (l : Literal Nat) :
    runBody nv ⟨m, cur, done⟩ (intChars (litToInt l) ++ [' ']) =
      if l.1 + 1 ≤ nv then some ⟨.sep, litToInt l :: cur, done⟩ else none := by
  by_cases hle : l.1 + 1 ≤ nv
  · rw [if_pos hle]
    exact runBody_lit hm cur done (litToInt l) (litToInt_ne_zero l) (by rw [litToInt_natAbs]; exact hle)
  · rw [if_neg hle]
    have digitsFail : ∀ (b : Bool) (n : Nat) (d : Char) (ds : List Char), natDigits n = d :: ds →
        ¬ (n ≤ nv) → runBody nv ⟨.num b (digitVal d), cur, done⟩ (ds ++ [' ']) = none := by
      intro b n d ds he hn
      have hall := natDigits_isDigit n
      rw [he] at hall
      have hval := natDigits_val n
      rw [he, List.foldl_cons] at hval
      have h0 : dstep 0 d = digitVal d := by simp [dstep]
      rw [h0] at hval
      rw [runBody_append, runBody_digits nv b cur done ds _ (fun c hc => hall c (List.mem_cons_of_mem d hc)),
        Option.bind_some, hval]
      have hs : bodyStep nv ⟨.num b n, cur, done⟩ ' ' = none := by
        simp only [bodyStep, space_not_digit, Bool.false_eq_true, if_false, true_and, hn, if_false]
      simp [runBody, hs]
    cases hb : l.2 with
    | true =>
      have hl : litToInt l = ((l.1 + 1 : Nat) : Int) := by simp [litToInt, hb]
      rw [hl]
      obtain ⟨d, ds, he, hd⟩ := natDigits_pos (l.1 + 1) (Nat.succ_pos l.1)
      have hd1 : d ≠ ' ' := ne_of_isDigit (isPosDigit_isDigit hd) space_not_digit
      have hd2 : d ≠ '-' := ne_of_isDigit (isPosDigit_isDigit hd) minus_not_digit
      have hs : bodyStep nv ⟨m, cur, done⟩ d = some ⟨.num false (digitVal d), cur, done⟩ := by
        rw [bodyStep_ready hm hd1 (isPosDigit_ne_zero hd)]
        simp only [litStart, hd2, if_false, hd, if_true]
      simp only [intChars]
      rw [he, List.cons_append, runBody_cons_of hs]
      exact digitsFail false (l.1 + 1) d ds he hle
    | false =>
      have hl : litToInt l = Int.negSucc l.1 := by
        simp only [litToInt, hb, Bool.false_eq_true, ↓reduceIte]
        omega
      rw [hl]
      obtain ⟨d, ds, he, hd⟩ := natDigits_pos (l.1 + 1) (Nat.succ_pos l.1)
      have hs1 : bodyStep nv ⟨m, cur, done⟩ '-' = some ⟨.neg, cur, done⟩ := by
        rw [bodyStep_ready hm (by decide) (by decide)]
        simp only [litStart, if_true]
      have hs2 : bodyStep nv ⟨.neg, cur, done⟩ d = some ⟨.num true (digitVal d), cur, done⟩ := by
        simp only [bodyStep, hd, if_true]
      simp only [intChars]
      rw [List.cons_append, runBody_cons_of hs1, he, List.cons_append, runBody_cons_of hs2]
      exact digitsFail true (l.1 + 1) d ds he hle

theorem bodyStep_start_zero (nv : Nat) (done : List (List Int)) :
    bodyStep nv ⟨.start, [], done⟩ '0' = none := by
  simp only [bodyStep, litStart]
  have h1 : ('0' = ' ') = false := by decide
  have h2 : ('0' = '-') = false := by decide
  have h3 : isPosDigit '0' = false := by decide
  simp [h1, h2, h3]

theorem runBody_stdClause_some {nv : Nat} {done : List (List Int)} {cl : CNF.Clause Nat} {st : PState}
    (h : runBody nv ⟨.start, [], done⟩ (stdClauseChars cl) = some st) :
    st = ⟨.start, [], clauseToEncB cl :: done⟩ := by
  cases cl with
  | nil =>
    rw [stdClauseChars_nil, runBody, bodyStep_start_zero] at h
    simp at h
  | cons l ls =>
    have hsep : ∀ (xs : List (Literal Nat)) (cur : List Int) (st' : PState),
        runBody nv ⟨.sep, cur, done⟩ (xs.flatMap (fun x => intChars (litToInt x) ++ [' ']) ++ ['0', '\n']) = some st' →
        st' = ⟨.start, [], (xs.reverse.map litToInt ++ cur).reverse :: done⟩ := by
      intro xs
      induction xs with
      | nil =>
        intro cur st' hs
        simp only [List.flatMap_nil, List.nil_append] at hs
        have hz : bodyStep nv ⟨.sep, cur, done⟩ '0' = some ⟨.zero, cur, done⟩ := rfl
        have hn : bodyStep nv ⟨.zero, cur, done⟩ '\n' = some ⟨.start, [], cur.reverse :: done⟩ := rfl
        rw [runBody_cons_of hz, runBody_cons_of hn] at hs
        simp only [runBody, Option.some.injEq] at hs
        simpa using hs.symm
      | cons x xs ih =>
        intro cur st' hs
        rw [List.flatMap_cons, List.append_assoc, runBody_append, runBody_lit_exact (m := .sep) trivial cur done x] at hs
        split at hs
        · simp only [Option.bind_some] at hs
          have := ih (litToInt x :: cur) st' hs
          simpa [List.reverse_cons, List.map_append, List.append_assoc] using this
        · simp at hs
    rw [stdClauseChars, List.flatMap_cons, List.append_assoc, runBody_append,
      runBody_lit_exact (m := .start) trivial [] done l] at h
    split at h
    · simp only [Option.bind_some] at h
      have := hsep ls [litToInt l] st h
      simpa [clauseToEncB, List.map_reverse, List.reverse_append, List.reverse_reverse] using this
    · simp at h

theorem runBody_stdClauses_some {nv : Nat} : ∀ (cnf : CNF Nat) (done : List (List Int)) (st : PState),
    runBody nv ⟨.start, [], done⟩ (cnf.flatMap stdClauseChars) = some st →
    st = ⟨.start, [], (cnfToEncB cnf).reverse ++ done⟩
  | [], done, st, h => by
    simp only [List.flatMap_nil, runBody, Option.some.injEq] at h
    simpa [cnfToEncB] using h.symm
  | cl :: rest, done, st, h => by
    rw [List.flatMap_cons, runBody_append] at h
    cases h1 : runBody nv ⟨.start, [], done⟩ (stdClauseChars cl) with
    | none => rw [h1] at h; simp at h
    | some st1 =>
      rw [h1, Option.bind_some] at h
      have hst1 := runBody_stdClause_some h1
      subst hst1
      have hrest := runBody_stdClauses_some rest (clauseToEncB cl :: done) st h
      simpa [cnfToEncB, List.reverse_cons, List.append_assoc] using hrest

/-- **Master parser equivalence theorem (zero side conditions on `cnf`, `nv`, `nc`):**
Whenever `EncB.parseDimacs` parses `headerR nv nc ++ dimacsBody cnf` into `some (nv', F)`,
we MUST have `nv' = nv`, `nc = cnf.length`, and `F = cnfToEncB cnf`. -/
theorem parseDimacs_headerR_dimacsBody_some {nv nc nv' : Nat} {cnf : CNF Nat} {F : List (List Int)}
    (h : parseDimacs (headerR nv nc ++ dimacsBody cnf) = some (nv', F)) :
    nv' = nv ∧ nc = cnf.length ∧ F = cnfToEncB cnf := by
  have hdata : (headerR nv nc ++ dimacsBody cnf).data =
      headerChars nv nc ++ cnf.flatMap stdClauseChars := by
    rw [String.data_append, headerR_data, dimacsBody_data]
  unfold parseDimacs parseDimacsChars at h
  rw [hdata, headerChars_append, stripPrefix_append] at h
  simp only [parseNatTerm_natDigits ' ' space_not_digit nv,
    parseNatTerm_natDigits '\n' newline_not_digit nc] at h
  cases hrun : runBody nv ⟨.start, [], []⟩ (cnf.flatMap stdClauseChars) with
  | none => rw [hrun] at h; simp at h
  | some st =>
    rw [hrun] at h
    have hst := runBody_stdClauses_some cnf [] st hrun
    subst hst
    simp only [List.append_nil, List.length_reverse, List.reverse_reverse, true_and] at h
    split at h
    · rename_i hlen
      simp only [Option.some.injEq, Prod.mk.injEq] at h
      have hclen : (cnfToEncB cnf).length = cnf.length := by simp [cnfToEncB]
      exact ⟨h.1.symm, by omega, h.2.symm⟩
    · simp at h

/-- Strict specialization: whenever `EncB.parseDimacs (Std.Sat.CNF.dimacs cnf) = some (nv, F)`,
we MUST have `F = cnfToEncB cnf`. -/
theorem parseDimacs_dimacs_eq {cnf : CNF Nat} {nv : Nat} {F : List (List Int)}
    (h : parseDimacs (CNF.dimacs cnf) = some (nv, F)) :
    F = cnfToEncB cnf := by
  rw [dimacs_eq_headerR_append_body] at h
  exact (parseDimacs_headerR_dimacsBody_some h).2.2

/-! ## 6. First-newline split (header-tolerant `LeanLrat2.lean` check) -/

/-- Character-level split at the first `'\n'`. -/
def splitFirstNl : List Char → Option (List Char × List Char)
  | [] => none
  | c :: cs =>
    if c = '\n' then some ([], cs)
    else (splitFirstNl cs).map fun (h, t) => (c :: h, t)

theorem splitFirstNl_append {h t : List Char} (hn : '\n' ∉ h) :
    splitFirstNl (h ++ '\n' :: t) = some (h, t) := by
  induction h with
  | nil => simp [splitFirstNl]
  | cons c cs ih =>
    have hc : c ≠ '\n' := fun e => hn (e ▸ List.mem_cons_self)
    have hcs : '\n' ∉ cs := fun hm => hn (List.mem_cons_of_mem c hm)
    simp only [List.cons_append, splitFirstNl, hc, ↓reduceIte, ih hcs, Option.map_some]

theorem splitFirstNl_rejoin {cs h t : List Char} (hs : splitFirstNl cs = some (h, t)) :
    cs = h ++ '\n' :: t := by
  induction cs generalizing h t with
  | nil => simp [splitFirstNl] at hs
  | cons c rest ih =>
    unfold splitFirstNl at hs
    split at hs
    · rename_i hc
      subst hc
      simp only [Option.some.injEq, Prod.mk.injEq] at hs
      rcases hs with ⟨rfl, rfl⟩
      rfl
    · cases hrec : splitFirstNl rest with
      | none => rw [hrec] at hs; simp at hs
      | some p =>
        rw [hrec] at hs
        simp only [Option.map_some, Option.some.injEq, Prod.mk.injEq] at hs
        rcases hs with ⟨rfl, rfl⟩
        rw [ih hrec, List.cons_append]

theorem headerLine_no_nl (nv nc : Nat) :
    '\n' ∉ (['p', ' ', 'c', 'n', 'f', ' '] ++ natDigits nv ++ ' ' :: natDigits nc) := by
  intro hm
  rcases List.mem_append.1 hm with hm | hm
  · rcases List.mem_append.1 hm with hm | hm
    · simp at hm
    · exact ne_of_isDigit (natDigits_isDigit nv '\n' hm) newline_not_digit rfl
  · rcases List.mem_cons.1 hm with hm | hm
    · exact absurd hm (by decide)
    · exact ne_of_isDigit (natDigits_isDigit nc '\n' hm) newline_not_digit rfl

theorem headerLine_str_data (nv nc : Nat) :
    (s!"p cnf {nv} {nc}").data =
      ['p', ' ', 'c', 'n', 'f', ' '] ++ natDigits nv ++ ' ' :: natDigits nc := by
  simp only [String.data_append, toString_nat_data, List.append_assoc, List.cons_append,
    List.nil_append]
  rfl

theorem header_body_split_eq {s : String} {nv nc : Nat} {cnf : CNF Nat}
    (hs : splitFirstNl s.data = some ((s!"p cnf {nv} {nc}").data, (dimacsBody cnf).data)) :
    s = headerR nv nc ++ dimacsBody cnf := by
  apply String.ext
  rw [splitFirstNl_rejoin hs, headerLine_str_data, String.data_append, headerR_data, headerChars]
  simp only [List.append_assoc, List.cons_append, List.nil_append]

/-- First newline of `Std.Sat.CNF.dimacs cnf` separates its header line and `dimacsBody cnf`. -/
theorem splitFirstNl_dimacs (cnf : CNF Nat) :
    splitFirstNl (CNF.dimacs cnf).data =
      some ((s!"p cnf {maxLit 0 cnf + 1} {cnf.length}").data, (dimacsBody cnf).data) := by
  rw [dimacs_eq_headerR_append_body, String.data_append, headerR_data]
  have h1 : headerChars (maxLit 0 cnf + 1) cnf.length ++ (dimacsBody cnf).data =
      (['p', ' ', 'c', 'n', 'f', ' '] ++ natDigits (maxLit 0 cnf + 1) ++
        ' ' :: natDigits cnf.length) ++ '\n' :: (dimacsBody cnf).data := by
    simp only [headerChars, List.append_assoc, List.cons_append, List.nil_append]
  rw [h1, splitFirstNl_append (headerLine_no_nl _ _), headerLine_str_data]

/-! ## 7. Headline E3 Theorems: Closing the parser & semantics gap for `Std.Tactic.BVDecide.LRAT.check` -/

/-- **E3 (strict `LeanLrat.lean`):** If `Std.Sat.CNF.dimacs cnf = text` and Lean core's verified
LRAT checker accepts `proof` for `cnf`, then `TextUnsat text` (`EncB.parseDimacs text = some (nv, F) →
¬ EncB.DimacsSatisfiable F`). -/
theorem textUnsat_of_lrat_strict (cnf : CNF Nat) (proof : Array LRAT.IntAction) (text : String)
    (hrt : CNF.dimacs cnf = text) (hchk : LRAT.check proof cnf = true) :
    TextUnsat text := by
  intro nv F hp
  rw [← hrt] at hp
  have hF := parseDimacs_dimacs_eq hp
  rw [hF]
  exact not_dimacsSatisfiable_cnfToEncB_of_unsat (LRAT.check_sound proof cnf hchk)

/-- **E3 (header-tolerant `LeanLrat2.lean`, e.g. T208):** If `text = EncB.headerR nv nc ++ dimacsBody cnf`
and Lean core's verified LRAT checker accepts `proof` for `cnf`, then `TextUnsat text`. -/
theorem textUnsat_of_lrat_tolerant (cnf : CNF Nat) (proof : Array LRAT.IntAction)
    (nv nc : Nat) (text : String)
    (htext : text = headerR nv nc ++ dimacsBody cnf)
    (hchk : LRAT.check proof cnf = true) :
    TextUnsat text := by
  intro nv' F hp
  rw [htext] at hp
  have hF := (parseDimacs_headerR_dimacsBody_some hp).2.2
  rw [hF]
  exact not_dimacsSatisfiable_cnfToEncB_of_unsat (LRAT.check_sound proof cnf hchk)

/-- **E3 (split-at-first-newline form, matching `LeanLrat2.lean`):** If `text` splits at its first
`'\n'` into `"p cnf nv nc"` and `dimacsBody cnf`, and `LRAT.check proof cnf = true`, then
`TextUnsat text`. -/
theorem textUnsat_of_lrat_split (cnf : CNF Nat) (proof : Array LRAT.IntAction)
    (nv nc : Nat) (text : String)
    (hsplit : splitFirstNl text.data = some ((s!"p cnf {nv} {nc}").data, (dimacsBody cnf).data))
    (hchk : LRAT.check proof cnf = true) :
    TextUnsat text :=
  textUnsat_of_lrat_tolerant cnf proof nv nc text (header_body_split_eq hsplit) hchk

/-- **End-to-end E3 composition with `EncB.render` (strict):**
If a well-formed DIMACS formula `F` rendered by `EncB.render nv F` matches `Std.Sat.CNF.dimacs cnf`
byte-for-byte and `LRAT.check proof cnf = true`, then `¬ EncB.DimacsSatisfiable F`. -/
theorem unsat_of_lrat_strict_render {nv : Nat} {F : List (List Int)}
    (hwf : ∀ cl ∈ F, ∀ l ∈ cl, l ≠ 0 ∧ l.natAbs ≤ nv)
    (cnf : CNF Nat) (proof : Array LRAT.IntAction)
    (hrt : CNF.dimacs cnf = render nv F)
    (hchk : LRAT.check proof cnf = true) :
    ¬ DimacsSatisfiable F :=
  textUnsat_of_lrat_strict cnf proof (render nv F) hrt hchk nv F (parseDimacs_render nv F hwf)

/-- **End-to-end E3 composition with `EncB.render` (header-tolerant, e.g. T208):**
If a well-formed DIMACS formula `F` rendered by `EncB.render nv F` has header `p cnf nv nc` and
body `dimacsBody cnf` and `LRAT.check proof cnf = true`, then `¬ EncB.DimacsSatisfiable F`. -/
theorem unsat_of_lrat_tolerant_render {nv nc : Nat} {F : List (List Int)}
    (hwf : ∀ cl ∈ F, ∀ l ∈ cl, l ≠ 0 ∧ l.natAbs ≤ nv)
    (cnf : CNF Nat) (proof : Array LRAT.IntAction)
    (htext : render nv F = headerR nv nc ++ dimacsBody cnf)
    (hchk : LRAT.check proof cnf = true) :
    ¬ DimacsSatisfiable F :=
  textUnsat_of_lrat_tolerant cnf proof nv nc (render nv F) htext hchk nv F (parseDimacs_render nv F hwf)

end E3
