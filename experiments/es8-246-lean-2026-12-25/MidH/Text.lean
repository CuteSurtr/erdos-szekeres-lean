import Mid.Formula

/-!
# The middle windows with the mirror form of rule H5

An extension of `Mid.Formula`: the text of `Mid.cube` with one more block of clauses in front of the four-point clauses.
The mirror form of rule H5: for names `a, b, c` in this order, `s` the label type of `a c`, `t` that of `a b`: if `a b c` is a cup, the column of `t` is not
smaller and its row not larger than those of `s`; for a cap the other way round. Two labels Σ0 or two labels Σ1 are not compared.
-/

namespace Mid

open B5Text (Nm Rows Var Lit Block oLit)
open B5Text.Lit

/-- may `t` be the type of `a b` if `s` is the type of `a c` and `a b c` is a cap (`q = true`) or cup? -/
def okH (q : Bool) (s t : Nat) : Bool :=
  (s == t && (s == 0 || s == 10)) || if q then Nat.ble (al t) (al s) && Nat.ble (be s) (be t) else Nat.ble (al s) (al t) && Nat.ble (be t) (be s)

structure InstH where
  q : Bool
  a : Nat
  b : Nat
  c : Nat
  s : Nat

def rawH (C : Ctx) : InstH → List Lit
  | ⟨q, a, b, c, s⟩ => [n (.e a b), n (.e b c), (C.litZ a c s).neg, (C.litC q a b c).neg] ++ ((C.L a b).filter fun t => okH q s t).map fun t => C.litZ a b t

/-- the list of the instances (not trusted; no new variables) -/
def genH (C : Ctx) : Array InstH := Id.run do
  let N := C.V.size
  let PP a c := !(C.L a c).isEmpty
  let mut o := #[]
  for a in [0:N] do for b in [0:N] do if a != b && PP a b then for c in [0:N] do if c != a && c != b && PP b c && PP a c then
    for s in C.L a c do for q in [false, true] do
      if (C.L a b).any fun t => !okH q s t then o := o.push ⟨q, a, b, c, s⟩
  return o

/-- in front of the four-point clauses -/
def early : Inst → Bool
  | .four .. => false
  | _ => true

/-- `Mid.body` with the clauses of the instances `H` in front of the four-point clauses -/
def bodyH (κ : Cls) (R : Rows) (K : List (Rows × Nat)) (m : Nat) (G : GenOut) (H : Array InstH) : Std.Sat.CNF Nat :=
  let C := mkCtx κ R
  let Bs := blocks κ R K m
  let cl := closed C G.reach
  let f := fun i => (raw κ C Bs G.reach cl i).bind G.clause
  (G.insts.toList.takeWhile early).filterMap f ++ (H.toList.filterMap (fun i => G.clause (rawH C i)) ++ (G.insts.toList.dropWhile early).filterMap f)

/-- **The formula of a cube with the mirror form of rule H5.** -/
def cubeH (κ : Cls) (R : Rows) (K : List (Rows × Nat)) (m : Nat) (P : List (Nat × Bool)) : Std.Sat.CNF Nat :=
  let G := gen κ R K m
  bodyH κ R K m G (genH (mkCtx κ R)) ++ units G P

end Mid
