import Std.Sat.CNF
import Mathlib.Data.Nat.Pairing

/-!
# The label formula

`formula k m` says: there are at least `m` labels, with arrows, walks and coordinates, that satisfy the conditions of
a window with `k` rows.  A label `(al, be)` with `al + be ≤ 6` is coded by the number `7 * al + be`.  Every clause is an
implication `clause pre post`: if all variables of `pre` hold, one of `post` holds.  The meaning of the variables is `Sem`
in `Model.lean`.
-/

namespace OneLetter

open Std.Sat

/-- kind, first index, second index -/
abbrev Var := Fin 12 × ℕ × ℕ

namespace Enc

/-- label `x` occurs -/
def P (x : ℕ) : Var := (0, x, 0)
/-- arrow `x => y` of type 1 -/
def X (x y : ℕ) : Var := (1, x, y)
/-- arrow `x => y` of type 2 -/
def Y (x y : ℕ) : Var := (2, x, y)
/-- the first coordinate of `x` is at least `v` -/
def GA (x v : ℕ) : Var := (3, x, v)
/-- the second coordinate of `x` is at least `v` -/
def GB (x v : ℕ) : Var := (4, x, v)
/-- some walk with `l` entries ends in `x` -/
def F (x l : ℕ) : Var := (5, x, l)
/-- some walk with `l` entries starts in `x` -/
def H (x l : ℕ) : Var := (6, x, l)
/-- a walk of type 1 with `al x + 1` entries leads from `q` to `x` -/
def A (q x : ℕ) : Var := (7, q, x)
/-- a walk of type 2 with `be x + 1` entries leads from `x` to `r` -/
def B (x r : ℕ) : Var := (8, x, r)
/-- a walk with 7 entries leads from `q` to `r` -/
def W (q r : ℕ) : Var := (9, q, r)
/-- the same, and some `g` has `q => g` of type 2 and `g => r` of type 1 -/
def G (q r : ℕ) : Var := (10, q, r)
/-- at least `j` labels with a code less than `c` do not occur -/
def C (c j : ℕ) : Var := (11, c, j)

/-- the 28 labels -/
def L : List ℕ := (List.range 49).filter fun c => c / 7 + c % 7 ≤ 6
def LL : List (ℕ × ℕ) := L.flatMap fun x => L.map fun y => (x, y)
/-- pairs that an arrow of type 1 can join -/
def XP : List (ℕ × ℕ) := LL.filter fun q => q.1 / 7 < q.2 / 7
/-- pairs that an arrow of type 2 can join -/
def YP : List (ℕ × ℕ) := LL.filter fun q => q.2 % 7 < q.1 % 7
/-- first label with `al = 0`, second label with `be = 0`, different -/
def QR : List (ℕ × ℕ) := LL.filter fun q => q.1 / 7 = 0 ∧ q.2 % 7 = 0 ∧ q.1 ≠ q.2

def clause (pre post : List Var) : CNF.Clause Var := pre.map (·, false) ++ post.map (·, true)

def arrows (x y : ℕ) : List Var :=
  (if x / 7 < y / 7 then [X x y] else []) ++ (if y % 7 < x % 7 then [Y x y] else [])

/-- points and arrows; Lemma L(i), (iv) -/
def arrowPart : CNF Var :=
  XP.flatMap (fun q => [clause [X q.1 q.2] [P q.1], clause [X q.1 q.2] [P q.2]]) ++
  YP.flatMap (fun q => [clause [Y q.1 q.2] [P q.1], clause [Y q.1 q.2] [P q.2]]) ++
  (LL.filter fun q => q.1 < q.2).map (fun q => clause [P q.1, P q.2] (arrows q.1 q.2 ++ arrows q.2 q.1)) ++
  (L.filter fun x => x / 7 ≠ 0).map (fun x => clause [P x] ((L.filter fun z => z / 7 + 1 = x / 7).map fun z => X z x)) ++
  (L.filter fun x => x % 7 ≠ 0).map (fun x => clause [P x] ((L.filter fun z => z % 7 + 1 = x % 7).map fun z => Y x z))

/-- walks, and the condition `i + j ≤ 6` -/
def walkPart : CNF Var :=
  L.flatMap (fun x => (List.range (x / 7 + 1)).map fun l => clause [P x] [F x (l + 1)]) ++
  L.flatMap (fun x => (List.range (x % 7 + 1)).map fun l => clause [P x] [H x (l + 1)]) ++
  YP.flatMap (fun q => (List.range 6).map fun l => clause [Y q.1 q.2, F q.1 (l + 1)] [F q.2 (l + 2)]) ++
  XP.flatMap (fun q => (List.range 6).map fun l => clause [X q.1 q.2, H q.2 (l + 1)] [H q.1 (l + 2)]) ++
  (L.filter fun q => q / 7 = 0).map (fun q => clause [P q] [A q q]) ++
  (L.filter fun r => r % 7 = 0).map (fun r => clause [P r] [B r r]) ++
  (L.filter fun q => q / 7 = 0).flatMap (fun q =>
    (XP.filter fun e => e.2 / 7 = e.1 / 7 + 1).map fun e => clause [A q e.1, X e.1 e.2] [A q e.2]) ++
  (L.filter fun r => r % 7 = 0).flatMap (fun r =>
    (YP.filter fun e => e.1 % 7 = e.2 % 7 + 1).map fun e => clause [B e.2 r, Y e.1 e.2] [B e.1 r]) ++
  QR.flatMap (fun q => (L.filter fun z => z / 7 + z % 7 = 6).map fun z => clause [A q.1 z, B z q.2] [W q.1 q.2]) ++
  QR.flatMap (fun q => (L.filter fun g => g % 7 < q.1 % 7 ∧ g / 7 < q.2 / 7).map fun g =>
    clause [W q.1 q.2, Y q.1 g, X g q.2] [G q.1 q.2]) ++
  QR.flatMap (fun q => (List.range 6).map fun i => clause [G q.1 q.2, F q.1 (i + 1), H q.2 (6 - i)] [])

/-- coordinates in `[0, k]`, and the condition `a r ≥ b p + 2` -/
def coordPart (k : ℕ) : CNF Var :=
  L.flatMap (fun x => (List.range (k + 2)).map fun v => clause [GA x (v + 1)] [GA x v]) ++
  L.flatMap (fun x => (List.range (k + 1)).map fun v => clause [GB x (v + 1)] [GB x v]) ++
  L.flatMap (fun x => (List.range (k + 1)).map fun v => clause [GA x (v + 1)] [GB x (v + 1)]) ++
  L.map (fun x => clause [GA x (k + 1)] []) ++
  L.map (fun x => clause [P x] [GB x 0]) ++
  (L.filter fun x => x ≠ 0).map (fun x => clause [GB x k] [GA x 1]) ++
  XP.flatMap (fun q => (List.range (k + 1)).map fun v => clause [X q.1 q.2, GA q.1 (v + 1)] [GA q.2 (v + 2)]) ++
  YP.flatMap (fun q => (List.range k).map fun v => clause [Y q.1 q.2, GB q.1 v] [GB q.2 (v + 1)]) ++
  QR.flatMap (fun q => (List.range (k + 1)).map fun v => clause [G q.1 q.2, GB q.1 v] [GA q.2 (v + 2)])

/-- at most `M` of the 28 labels do not occur -/
def countPart (M : ℕ) : CNF Var :=
  [clause [] [C 0 0], clause [C 49 (M + 1)] []] ++
  L.flatMap (fun c => (List.range (M + 1)).map fun j => clause [C c j] [P c, C (c + 1) (j + 1)]) ++
  (List.range 49).flatMap (fun c => (List.range (M + 2)).map fun j => clause [C c j] [C (c + 1) j])

def formula (k m : ℕ) : CNF Var := arrowPart ++ walkPart ++ coordPart k ++ countPart (28 - m)

def enc (v : Var) : ℕ := 12 * Nat.pair v.2.1 v.2.2 + v.1.val

def dec (n : ℕ) : Var := (⟨n % 12, Nat.mod_lt _ (by decide)⟩, Nat.unpair (n / 12))

theorem dec_enc (v : Var) : dec (enc v) = v := by
  obtain ⟨i, x, y⟩ := v
  have h1 : (12 * Nat.pair x y + i.val) % 12 = i.val := by omega
  have h2 : (12 * Nat.pair x y + i.val) / 12 = Nat.pair x y := by omega
  unfold dec enc
  simp only [h1, h2, Nat.unpair_pair]

/-- the same formula with numbers as variables, as it is given to a solver -/
def cnf (k m : ℕ) : CNF ℕ := (formula k m).relabel enc

end Enc

/-- The verdict of a solver: no set of `m` labels satisfies the conditions for `k` rows. -/
def Verdict (k m : ℕ) : Prop := (Enc.cnf k m).Unsat

theorem Verdict.not_sat {k m : ℕ} (h : Verdict k m) (τ : Var → Bool) : (Enc.formula k m).eval τ = false := by
  have := h (τ ∘ Enc.dec)
  unfold Enc.cnf at this
  rw [CNF.eval_relabel] at this
  rwa [show (τ ∘ Enc.dec) ∘ Enc.enc = τ from funext fun v => by simp [Enc.dec_enc]] at this

end OneLetter
