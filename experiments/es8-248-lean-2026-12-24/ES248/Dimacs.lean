import Five.Frame
import B5Text.Five
import OneLetter.Final

/-!
# What `CNF.dimacs` of the core library prints

The 272 texts of B5 and the four label formulas are printed by `Std.Sat.CNF.dimacs`, while the hypotheses `B5Verdicts` and `LabelVerdicts`
speak about the formulas and not about the texts. Here: the parser reads the printed text back as the formula with every number raised by one, so a verdict on the text is a verdict
on the formula.
-/

open Std.Sat EncB N857Enc

namespace ES248

/-- the printed literal: variable `v` has number `v + 1` -/
def toI (l : ℕ × Bool) : ℤ := if l.2 then Int.ofNat (l.1 + 1) else Int.negSucc l.1

theorem toI_ne (l : ℕ × Bool) : toI l ≠ 0 := by
  unfold toI; split
  · simp only [Int.ofNat_eq_coe]; omega
  · exact Int.negSucc_ne_zero _

theorem toI_abs (l : ℕ × Bool) : (toI l).natAbs = l.1 + 1 := by unfold toI; split <;> rfl

/-- the step for one literal, on texts -/
def litS (s : String) (l : ℕ × Bool) : String := (pushInt s (toI l)).push ' '
/-- the step for one clause, on texts -/
def clS (s : String) (c : List (ℕ × Bool)) : String := ((c.foldl litS s).push '0').push '\n'

theorem push_eq (s : String) (x : Char) : s.push x = s ++ x.toString := by
  apply String.ext; simp [String.data_push, String.data_append, Char.toString]

theorem lit_text (s : String) (l : ℕ × Bool) :
    (s ++ (if l.2 = true then toString (l.1 + 1) else toString "-" ++ toString (l.1 + 1))).push ' ' = litS s l := by
  unfold litS toI
  split
  · rw [pushInt, pushNat_eq_append_toString]
  · rw [pushInt, pushNat_eq_append_toString, push_eq s '-', String.append_assoc]; rfl

/-- a clause that is not empty: the two printers agree -/
theorem cl_text (s : String) {c : List (ℕ × Bool)} (h : c ≠ []) : clS s c = pushClauseR s (c.map toI) := by
  obtain ⟨a, l, rfl⟩ := List.exists_cons_of_ne_nil h
  unfold clS pushClauseR
  simp only [List.foldl_cons, List.map_cons]
  congr 2
  unfold litS
  generalize pushInt s (toI a) = u
  clear h
  induction l generalizing u with
  | nil => rfl
  | cons b l ih => simp only [List.foldl_cons, List.map_cons]; exact ih _

theorem body_text (F : List (List (ℕ × Bool))) (h : ∀ c ∈ F, c ≠ []) (s : String) :
    F.foldl clS s = (F.map (·.map toI)).foldl pushClauseR s := by
  induction F generalizing s with
  | nil => rfl
  | cons c F ih =>
    simp only [List.foldl_cons, List.map_cons]
    rw [cl_text s (h c (by simp)), ih fun d hd => h d (by simp [hd])]

/-- the loop over the literals of a clause, for any state with a counter `n` and a maximum `m` -/
theorem lit_loop {σ : Type} (mk : ℕ → ℕ → σ) (f : String → ℕ × Bool → StateM σ String)
    (hf : ∀ s l n m, (f s l).run (mk n m) = (litS s l, mk n (Nat.max m l.1))) (c : List (ℕ × Bool)) (s : String) (n m : ℕ) :
    ∃ m', m ≤ m' ∧ (∀ l ∈ c, l.1 ≤ m') ∧ (c.foldlM f s).run (mk n m) = (c.foldl litS s, mk n m') := by
  induction c generalizing s m with
  | nil => exact ⟨m, le_rfl, by simp, rfl⟩
  | cons l c ih =>
    obtain ⟨m', h1, h2, h3⟩ := ih (litS s l) (Nat.max m l.1)
    refine ⟨m', (Nat.le_max_left _ _).trans h1, List.forall_mem_cons.mpr ⟨(Nat.le_max_right _ _).trans h1, h2⟩, ?_⟩
    rw [List.foldlM_cons, StateT.run_bind, hf]
    exact h3

theorem cl_loop {σ : Type} (mk : ℕ → ℕ → σ) (g : String → List (ℕ × Bool) → StateM σ String)
    (hg : ∀ s c n m, ∃ m', m ≤ m' ∧ (∀ l ∈ c, l.1 ≤ m') ∧ (g s c).run (mk n m) = (clS s c, mk (n + 1) m')) (F : List (List (ℕ × Bool)))
    (s : String) (n m : ℕ) :
    ∃ m', m ≤ m' ∧ (∀ c ∈ F, ∀ l ∈ c, l.1 ≤ m') ∧ (F.foldlM g s).run (mk n m) = (F.foldl clS s, mk (n + F.length) m') := by
  induction F generalizing s n m with
  | nil => exact ⟨m, le_rfl, by simp, rfl⟩
  | cons c F ih =>
    obtain ⟨m1, a1, a2, a3⟩ := hg s c n m
    obtain ⟨m', h1, h2, h3⟩ := ih (clS s c) (n + 1) m1
    refine ⟨m', a1.trans h1, List.forall_mem_cons.mpr ⟨fun l hl => (a2 l hl).trans h1, h2⟩, ?_⟩
    rw [List.foldlM_cons, StateT.run_bind, a3, List.length_cons, Nat.add_comm F.length 1, ← Nat.add_assoc]
    exact h3

open private Std.Sat.CNF.DimacsState.mk Std.Sat.CNF.dimacs.go Std.Sat.CNF.DimacsM.handleLit Std.Sat.CNF.DimacsM.incrementClauses from Std.Sat.CNF.Dimacs

/-- **The text that the core library prints.** -/
theorem dimacs_text (F : CNF ℕ) : ∃ m, (∀ c ∈ F, ∀ l ∈ c, l.1 ≤ m) ∧ F.dimacs = headerR (m + 1) F.length ++ F.foldl clS "" := by
  have key : ∃ m, 0 ≤ m ∧ (∀ c ∈ F, ∀ l ∈ c, l.1 ≤ m) ∧
      (Std.Sat.CNF.dimacs.go F).run (Std.Sat.CNF.DimacsState.mk 0 0) = (F.foldl clS "", Std.Sat.CNF.DimacsState.mk (0 + F.length) m) := by
    unfold Std.Sat.CNF.dimacs.go
    refine cl_loop Std.Sat.CNF.DimacsState.mk _ (fun s c n m => ?_) F "" 0 0
    have step (s : String) (l : ℕ × Bool) (n m : ℕ) : StateT.run (m := Id) (do
        Std.Sat.CNF.DimacsM.handleLit l
        let litStr := if l.2 then s!"{l.1 + 1}" else s!"-{l.1 + 1}"
        pure ((s ++ litStr).push ' ')) (Std.Sat.CNF.DimacsState.mk n m) = (litS s l, Std.Sat.CNF.DimacsState.mk n (Nat.max m l.1)) := by
      rw [← lit_text]; rfl
    obtain ⟨m', h1, h2, h3⟩ := lit_loop Std.Sat.CNF.DimacsState.mk _ step c s (n + 1) m
    refine ⟨m', h1, h2, ?_⟩
    have e : StateT.run (m := Id) (Std.Sat.CNF.DimacsM.incrementClauses) (Std.Sat.CNF.DimacsState.mk n m) = ((), Std.Sat.CNF.DimacsState.mk (n + 1) m) := rfl
    rw [StateT.run_bind, e]
    change StateT.run (m := Id) (_ >>= _) _ = _
    rw [StateT.run_bind]
    exact congrArg (fun x : String × _ => (((x.1.push '0').push '\n'), x.2)) h3
  obtain ⟨m, -, h, e⟩ := key
  refine ⟨m, h, ?_⟩
  unfold CNF.dimacs
  rw [e, Nat.zero_add]
  change ((((toString "p cnf " ++ toString (m + 1)) ++ toString " ") ++ toString F.length) ++ toString "\n") ++ F.foldl clS "" = _
  rw [headerR, pushNat_eq_append_toString, pushNat_eq_append_toString, push_eq, push_eq]
  rfl

/-- A formula without the empty clause: core's printer and the project's printer give the same text. -/
theorem dimacs_eq_render (F : CNF ℕ) (h : ∀ c ∈ F, c ≠ []) :
    ∃ nv, (∀ cl ∈ F.map (·.map toI), ∀ l ∈ cl, l ≠ 0 ∧ l.natAbs ≤ nv) ∧ F.dimacs = render nv (F.map (·.map toI)) := by
  obtain ⟨m, hm, e⟩ := dimacs_text F
  refine ⟨m + 1, fun cl hcl l hl => ?_, by rw [e, render, bodyR, List.length_map]; exact congrArg _ (body_text F h "")⟩
  obtain ⟨c, hc, rfl⟩ := List.mem_map.mp hcl
  obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hl
  exact ⟨toI_ne x, by rw [toI_abs]; exact Nat.succ_le_succ (hm c hc x hx)⟩

/-- The parser reads the text of `CNF.dimacs` back. -/
theorem parse_dimacs (F : CNF ℕ) (h : ∀ c ∈ F, c ≠ []) : ∃ nv, parseDimacs F.dimacs = some (nv, F.map (·.map toI)) := by
  obtain ⟨nv, h1, h2⟩ := dimacs_eq_render F h
  exact ⟨nv, h2 ▸ parseDimacs_render nv _ h1⟩

theorem sat_iff (F : CNF ℕ) : DimacsSatisfiable (F.map (·.map toI)) ↔ ¬ F.Unsat := by
  have lit (ν : ℕ → Bool) (l : ℕ × Bool) : LitSat ν (toI l) ↔ (ν (l.1 + 1) == l.2) = true := by
    have h0 := toI_abs l
    unfold LitSat
    rw [h0, beq_iff_eq]
    rcases l with ⟨v, _ | _⟩
    · have : toI (v, false) < 0 := Int.negSucc_lt_zero v
      simp [this, not_lt.mpr this.le]
    · have : 0 < toI (v, true) := by change (0 : ℤ) < Int.ofNat (v + 1); simp only [Int.ofNat_eq_coe]; omega
      simp [this, not_lt.mpr this.le]
  have cls (ν : ℕ → Bool) : DimacsSat (F.map (·.map toI)) ν ↔ F.eval (fun v => ν (v + 1)) = true := by
    rw [dimacsSat_iff, List.forall_mem_map]
    simp only [List.mem_map, exists_exists_and_eq_and, lit, CNF.eval, CNF.Clause.eval, List.all_eq_true, List.any_eq_true]
  constructor
  · rintro ⟨ν, h⟩ u
    have := (cls ν).mp h
    rw [u] at this; simp at this
  · intro u
    simp only [CNF.Unsat, not_forall, Bool.not_eq_false] at u
    obtain ⟨a, ha⟩ := u
    exact ⟨fun k => a (k - 1), (cls _).mpr (by simpa using ha)⟩

/-- **A verdict on the printed text is a verdict on the formula**, no more and no less. -/
theorem textUnsat_dimacs_iff (F : CNF ℕ) (h : ∀ c ∈ F, c ≠ []) : TextUnsat F.dimacs ↔ F.Unsat := by
  obtain ⟨nv, e⟩ := parse_dimacs F h
  constructor
  · intro u
    by_contra hs
    exact u _ _ e ((sat_iff F).mpr hs)
  · intro u nv' F' e'
    rw [e] at e'
    obtain ⟨-, rfl⟩ := Prod.mk.inj (Option.some.inj e')
    exact fun hs => (sat_iff F).mp hs u

/-- The direction that is needed, for every formula: with an empty clause the formula is false anyway. -/
theorem unsat_of_text (F : CNF ℕ) (u : TextUnsat F.dimacs) : F.Unsat := by
  by_cases h : ∀ c ∈ F, c ≠ []
  · exact (textUnsat_dimacs_iff F h).mp u
  · intro a
    rw [← Bool.not_eq_true]
    intro ha
    simp only [not_forall, not_not] at h
    obtain ⟨c, hc, rfl⟩ := h
    have := List.all_eq_true.mp ha _ hc
    simp [CNF.Clause.eval] at this

/-- **B5 from verdicts on the 272 printed texts.** -/
theorem b5Verdicts_of_texts (h4 : ∀ P ∈ B5Text.patterns B5Text.cores4, TextUnsat (B5Text.cube4 P).dimacs)
    (h5 : ∀ P ∈ B5Text.patterns B5Text.cores5, TextUnsat (B5Text.cube5 P).dimacs) : B5Text.B5Verdicts :=
  ⟨fun P hP => unsat_of_text _ (h4 P hP), fun P hP => unsat_of_text _ (h5 P hP)⟩

/-- **The four label formulas from verdicts on their printed texts** (`Print248.lean` prints `(Enc.cnf k m).dimacs`). -/
theorem labelVerdicts_of_texts (h2 : TextUnsat (OneLetter.Enc.cnf 2 13).dimacs) (h3 : TextUnsat (OneLetter.Enc.cnf 3 17).dimacs)
    (h4 : TextUnsat (OneLetter.Enc.cnf 4 20).dimacs) (h5 : TextUnsat (OneLetter.Enc.cnf 5 22).dimacs) : OneLetter.LabelVerdicts :=
  ⟨unsat_of_text _ h2, unsat_of_text _ h3, unsat_of_text _ h4, unsat_of_text _ h5⟩

end ES248

#print axioms ES248.dimacs_text
#print axioms ES248.textUnsat_dimacs_iff
#print axioms ES248.b5Verdicts_of_texts
#print axioms ES248.labelVerdicts_of_texts
