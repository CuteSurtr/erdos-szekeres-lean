import Mathlib.Data.Nat.Bitwise
import Mathlib.Util.AssertNoSorry
import Std.Sat.CNF.Basic
import Lean.Elab.Command
import Lean.ToExpr

/-! Replay of an LRAT refutation in the Lean kernel: one theorem for every derived clause.
The reader below only builds proof terms. The kernel checks all of them, and nothing is evaluated natively. -/

namespace KernelReplay

open Std.Sat

/-- Literal number `2v` is the variable `v`, literal number `2v+1` is its negation. -/
def Holds (a : ℕ → Bool) (i : ℕ) : Prop := a (i/2) = decide (i%2 = 0)

/-- A clause is the bit mask of its literal numbers. -/
def Sat (a : ℕ → Bool) (c : ℕ) : Prop := ∃ i, c.testBit i = true ∧ Holds a i

/-- All masks of a list hold. The second entries are not used here. -/
inductive All (a : ℕ → Bool) : List (ℕ × ℕ) → Prop
  | nil : All a []
  | cons {m u : ℕ} {l : List (ℕ × ℕ)} (head : Sat a m) (tail : All a l) : All a ((m,u) :: l)

theorem All.first {a : ℕ → Bool} {m u : ℕ} {l : List (ℕ × ℕ)} : All a ((m,u) :: l) → Sat a m
  | .cons h _ => h

theorem All.rest {a : ℕ → Bool} {m u : ℕ} {l : List (ℕ × ℕ)} : All a ((m,u) :: l) → All a l
  | .cons _ t => t

theorem All.left {a : ℕ → Bool} {x y : List (ℕ × ℕ)} (h : All a (x ++ y)) : All a x := by
  induction x with
  | nil => exact .nil
  | cons p x ih => obtain ⟨m,u⟩ := p; exact .cons (All.first h) (ih (All.rest h))

theorem All.right {a : ℕ → Bool} {x y : List (ℕ × ℕ)} (h : All a (x ++ y)) : All a y := by
  induction x with
  | nil => exact h
  | cons p x ih => obtain ⟨m,u⟩ := p; exact ih (All.rest h)

/-- Unit propagation along the hints. `F` is a mask of false literals, and the second entry of
a hint names the literal which is left in its clause. -/
def rup : ℕ → List (ℕ × ℕ) → Bool
  | _, [] => false
  | F, h :: t => cond (Nat.beq (Nat.xor h.1 (Nat.land h.1 F)) 0) true
      (cond (Nat.beq (Nat.xor h.1 (Nat.land h.1 F)) (Nat.pow 2 h.2)) (rup (Nat.lor F (Nat.pow 2 (Nat.xor h.2 1))) t) false)

theorem coherent {a : ℕ → Bool} {i : ℕ} (h : Holds a i) : ¬ Holds a (Nat.xor i 1) := by
  have e : Nat.xor i 1 = i ^^^ 1 := rfl
  rw [e]
  unfold Holds at h ⊢
  have half : (i ^^^ 1)/2 = i/2 := by
    apply Nat.eq_of_testBit_eq
    intro j
    have z : Nat.testBit 1 (j+1) = false := Nat.testBit_lt_two_pow (by
      rw [Nat.pow_succ]; have := Nat.one_le_two_pow (n := j); omega)
    rw [Nat.testBit_div_two,Nat.testBit_div_two,Nat.testBit_xor,z,Bool.xor_false]
  have flip : decide ((i ^^^ 1)%2 = 0) = !decide (i%2 = 0) := by
    have h0 : (i ^^^ 1)%2 = if i%2 = 0 then 1 else 0 := by
      have b := Nat.testBit_xor i 1 0
      rw [Nat.testBit_zero,Nat.testBit_zero,Nat.testBit_one_zero] at b
      rcases Nat.mod_two_eq_zero_or_one i with p | p <;> rcases Nat.mod_two_eq_zero_or_one (i ^^^ 1) with q | q <;>
        simp [p,q] at b ⊢
    rw [h0]
    rcases Nat.mod_two_eq_zero_or_one i with p | p <;> simp [p]
  rw [half,flip,h]
  simp

theorem rup_sound {a : ℕ → Bool} {F : ℕ} {l : List (ℕ × ℕ)} (hold : All a l) (ok : rup F l = true) : Sat a F := by
  by_contra none
  have start : ∀ i, F.testBit i = true → ¬ Holds a i := fun i hi h => none ⟨i,hi,h⟩
  clear none
  induction hold generalizing F with
  | nil => exact Bool.noConfusion ok
  | @cons m u l head _ ih =>
    obtain ⟨i,mi,hi⟩ := head
    have out : F.testBit i ≠ true := fun h => start i h hi
    have left : (Nat.xor m (Nat.land m F)).testBit i = true := by
      rw [show Nat.xor m (Nat.land m F) = m ^^^ (m &&& F) from rfl,Nat.testBit_xor,Nat.testBit_and,mi]
      simp only [ne_eq,Bool.not_eq_true] at out
      rw [out]; rfl
    simp only [rup] at ok
    cases zero : Nat.beq (Nat.xor m (Nat.land m F)) 0 with
    | true =>
      rw [Nat.eq_of_beq_eq_true zero] at left
      simp at left
    | false =>
      rw [zero,cond_false] at ok
      cases unit : Nat.beq (Nat.xor m (Nat.land m F)) (Nat.pow 2 u) with
      | false => rw [unit] at ok; exact Bool.noConfusion ok
      | true =>
        rw [unit,cond_true] at ok
        rw [Nat.eq_of_beq_eq_true unit,show Nat.pow 2 u = 2^u from rfl,Nat.testBit_two_pow,decide_eq_true_eq] at left
        subst left
        apply ih ok
        intro j hj
        rw [show Nat.lor F (Nat.pow 2 (Nat.xor u 1)) = F ||| 2^(Nat.xor u 1) from rfl,Nat.testBit_or,
          Nat.testBit_two_pow,Bool.or_eq_true,decide_eq_true_eq] at hj
        rcases hj with hj | rfl
        · exact start j hj
        · exact coherent hi

theorem not_sat_zero {a : ℕ → Bool} : ¬ Sat a 0 := by
  rintro ⟨i,hi,_⟩
  simp at hi

/-! ### Clauses of a formula -/

def mask : CNF.Clause ℕ → ℕ
  | [] => 0
  | l :: c => Nat.lor (Nat.pow 2 (cond l.2 (2*l.1) (2*l.1+1))) (mask c)

theorem sat_mask {a : ℕ → Bool} {c : CNF.Clause ℕ} (yes : c.eval a = true) : Sat a (mask c) := by
  induction c with
  | nil => simp at yes
  | cons l c ih =>
    rw [CNF.Clause.eval_cons,Bool.or_eq_true] at yes
    have bits (j : ℕ) : (mask (l :: c)).testBit j = (decide (cond l.2 (2*l.1) (2*l.1+1) = j) || (mask c).testBit j) := by
      rw [show mask (l :: c) = 2^(cond l.2 (2*l.1) (2*l.1+1)) ||| mask c from rfl,Nat.testBit_or,Nat.testBit_two_pow]
    rcases yes with h | h
    · refine ⟨cond l.2 (2*l.1) (2*l.1+1),by rw [bits]; simp,?_⟩
      obtain ⟨v,b⟩ := l
      cases b
      · have half : (2*v+1)/2 = v := by omega
        have odd : (2*v+1)%2 = 1 := by omega
        simpa [Holds,half,odd] using h
      · simpa [Holds] using h
    · obtain ⟨i,hi,hold⟩ := ih h
      exact ⟨i,by rw [bits,hi]; simp,hold⟩

theorem all_of_eval {a : ℕ → Bool} {F : CNF ℕ} (yes : F.eval a = true) : All a (F.map fun c => (mask c,0)) := by
  induction F with
  | nil => exact All.nil
  | cons c F ih =>
    rw [CNF.eval_cons,Bool.and_eq_true] at yes
    exact All.cons (sat_mask yes.1) (ih yes.2)

/-! ### Reader -/

open Lean Elab Command Meta

/-- Simulates the propagation and adds the remaining literal to each hint. -/
def annotate (c : Nat) (hints : List Nat) : Except String (List (Nat × Nat)) := Id.run do
  let mut F := c
  let mut out := #[]
  let mut closed := false
  for m in hints do
    if closed then break
    let r := m ^^^ (m &&& F)
    if r == 0 then
      out := out.push (m,0)
      closed := true
    else
      let u := r.log2
      if r != 2^u then return .error "hint is not a unit"
      out := out.push (m,u)
      F := F ||| 2^(u ^^^ 1)
  if closed then return .ok out.toList else return .error "no conflict"

def literal (l : Int) : Nat := if l > 0 then 2*(l.natAbs-1) else 2*(l.natAbs-1)+1

/-- `replay_lrat T from F using "text"` proves `T : CNF.Unsat F`. -/
def replay (root : Name) (formula : Expr) (clauses : List Nat) (text : String) : CommandElabM Unit := liftTermElabM do
  let nat := mkConst ``Nat
  let pairT := mkApp2 (mkConst ``Prod [.zero,.zero]) nat nat
  let nilE := mkApp (mkConst ``List.nil [.zero]) pairT
  let pairE (m u : Nat) : Expr := mkApp4 (mkConst ``Prod.mk [.zero,.zero]) nat nat (mkRawNatLit m) (mkRawNatLit u)
  let consE (h t : Expr) : Expr := mkApp3 (mkConst ``List.cons [.zero]) pairT h t
  let aT ← mkArrow nat (mkConst ``Bool)
  -- wrap a statement about an assignment that satisfies the formula
  let wrap (mk : Expr → Expr → MetaM (Expr × Expr)) : MetaM (Expr × Expr) :=
    withLocalDeclD `a aT fun a => do
      let h ← mkEq (← mkAppM ``CNF.eval #[a,formula]) (mkConst ``Bool.true)
      withLocalDeclD `h h fun hv => do
        let (ty,val) ← mk a hv
        return (← mkForallFVars #[a,hv] ty,← mkLambdaFVars #[a,hv] val)
  let add (n : Name) (ty val : Expr) : MetaM Unit :=
    addDecl (.thmDecl { name := n, levelParams := [], type := ty, value := val })
  -- the masks of all clauses, in blocks, compared by the kernel
  let listT := mkApp (mkConst ``List [.zero]) pairT
  let block := 32
  let blocks := (List.range ((clauses.length + block - 1) / block)).map fun k => (clauses.drop (block*k)).take block
  let define (n : Name) (value : Expr) : MetaM Unit := addDecl (.defnDecl
    { name := n, levelParams := [], type := listT, value, hints := .abbrev, safety := .safe })
  let blockName (k : Nat) := root ++ .mkSimple s!"block{k}"
  let restName (k : Nat) := root ++ .mkSimple s!"rest{k}"
  let tailName (k : Nat) := root ++ .mkSimple s!"tail{k}"
  for (b,k) in blocks.zipIdx do
    define (blockName k) (b.foldr (fun m l => consE (pairE m 0) l) nilE)
  define (restName blocks.length) nilE
  for k in (List.range blocks.length).reverse do
    define (restName k) (← mkAppM ``HAppend.hAppend #[mkConst (blockName k),mkConst (restName (k+1))])
  let clauseT ← mkAppM ``CNF.Clause #[nat]
  let fn ← withLocalDeclD `c clauseT fun c => do
    mkLambdaFVars #[c] (mkApp4 (mkConst ``Prod.mk [.zero,.zero]) nat nat (mkApp (mkConst ``mask) c) (mkRawNatLit 0))
  let eqT ← mkEq (← mkAppM ``List.map #[fn,formula]) (mkConst (restName 0))
  let inst ← synthInstance (mkApp (mkConst ``Decidable) eqT)
  add (root ++ `masks) eqT (mkApp3 (mkConst ``of_decide_eq_true) eqT inst
    (mkApp2 (mkConst ``Eq.refl [.succ .zero]) (mkConst ``Bool) (mkConst ``Bool.true)))
  let allT (a l : Expr) : Expr := mkApp2 (mkConst ``All) a l
  let satT (a : Expr) (m : Nat) : Expr := mkApp2 (mkConst ``Sat) a (mkRawNatLit m)
  let (ty,val) ← wrap fun a hv => do
    let base ← mkAppM ``all_of_eval #[hv]
    let motive ← withLocalDeclD `l listT fun l => mkLambdaFVars #[l] (allT a l)
    let v ← mkAppM ``Eq.mp #[← mkCongrArg motive (mkConst (root ++ `masks)),base]
    return (allT a (mkConst (restName 0)),v)
  add (tailName 0) ty val
  -- clause by clause
  let mut names : Std.HashMap Nat (Name × Nat) := {}
  let mut number := 0
  for (b,k) in blocks.zipIdx do
    let x := mkConst (blockName k)
    let y := mkConst (restName (k+1))
    let (ty,val) ← wrap fun a hv => do
      return (allT a x,mkApp4 (mkConst ``All.left) a x y (mkApp2 (mkConst (tailName k)) a hv))
    add (blockName k ++ `all) ty val
    let (ty,val) ← wrap fun a hv => do
      return (allT a y,mkApp4 (mkConst ``All.right) a x y (mkApp2 (mkConst (tailName k)) a hv))
    add (tailName (k+1)) ty val
    let mut l := b
    let mut prior := blockName k ++ `all
    for m in b do
      number := number+1
      let next := (l.drop 1).foldr (fun m l => consE (pairE m 0) l) nilE
      let here := prior
      let (ty,val) ← wrap fun a hv => do
        return (satT a m,mkApp5 (mkConst ``All.first) a (mkRawNatLit m) (mkRawNatLit 0) next (mkApp2 (mkConst here) a hv))
      let n := root ++ .mkSimple s!"clause{number}"
      add n ty val
      names := names.insert number (n,m)
      let (ty,val) ← wrap fun a hv => do
        return (allT a next,mkApp5 (mkConst ``All.rest) a (mkRawNatLit m) (mkRawNatLit 0) next (mkApp2 (mkConst here) a hv))
      prior := n ++ `rest
      add prior ty val
      l := l.drop 1
  let mut last : Option Name := none
  for line in text.splitOn "\n" do
    let fields := (line.splitOn " ").filter (· != "")
    match fields with
    | [] => continue
    | _ :: "d" :: _ => continue
    | idText :: others =>
      let some id := idText.toNat? | throwError "bad line {line}"
      let ints := others.filterMap String.toInt?
      let lits := ints.takeWhile (· != 0)
      let hints := ((ints.dropWhile (· != 0)).drop 1).takeWhile (· != 0)
      let c := lits.foldl (fun m l => m ||| 2^(literal l)) 0
      let hs ← hints.mapM fun h => do
        let some x := names[h.toNat]? | throwError "unknown hint {h} in {line}"
        return x
      let pairs ← match annotate c (hs.map Prod.snd) with
        | .ok p => pure p
        | .error e => throwError "{e}: {line}"
      let hs := hs.take pairs.length
      let (ty,val) ← wrap fun a hv => do
        let mut l := nilE
        let mut p := mkApp (mkConst ``All.nil) a
        for ((m,u),(n,_)) in (pairs.zip hs).reverse do
          p := mkAppN (mkConst ``All.cons) #[a,mkRawNatLit m,mkRawNatLit u,l,mkApp2 (mkConst n) a hv,p]
          l := consE (pairE m u) l
        let ok := mkApp2 (mkConst ``Eq.refl [.succ .zero]) (mkConst ``Bool) (mkConst ``Bool.true)
        return (satT a c,mkApp5 (mkConst ``rup_sound) a (mkRawNatLit c) l p ok)
      let n := root ++ .mkSimple s!"step{id}"
      add n ty val
      names := names.insert id (n,c)
      if c == 0 then last := some n
  let some n := last | throwError "the empty clause was not derived"
  let (ty,val) ← wrap fun a hv => do
    return (mkConst ``False,mkApp2 (mkConst ``not_sat_zero) a (mkApp2 (mkConst n) a hv))
  add (root ++ `contradiction) ty val

end KernelReplay

assert_no_sorry KernelReplay.rup_sound
assert_no_sorry KernelReplay.all_of_eval
#print axioms KernelReplay.rup_sound
#print axioms KernelReplay.all_of_eval
