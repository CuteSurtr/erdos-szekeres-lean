import Mid.Core

/-!
# The generator of the formulas, clause by clause

Nothing in this file is trusted by the proofs.
-/

namespace Mid

open B5Text (Nm Rows Var Lit Block oLit)

structure GS where
  insts : Array Inst := #[]
  order : Array Var := #[]
  num : Std.HashMap Var Nat := {}

abbrev GM := StateM GS

@[inline] def touch (v : Var) : GM Unit := modify fun ⟨i, o, n⟩ => if n.contains v then ⟨i, o, n⟩ else ⟨i, o.push v, n.insert v o.size⟩
@[inline] def emit (x : Inst) : GM Unit := modify fun ⟨i, o, n⟩ => ⟨i.push x, o, n⟩
def touchLit : Lit → GM Unit
  | .p v | .n v => touch v
  | _ => pure ()

/-- states `(p, y, t)`, their numbers (from 1; 0 = none), and the successors for cups and caps -/
structure Auto where
  st : Array (Nat × Nat × Nat)
  id : Array Nat
  tr : Array (Array (Array Nat))

def auto (C : Ctx) : Auto := Id.run do
  let N := C.V.size
  let mut st := #[]
  let mut id := Array.replicate (N * N * 11) 0
  for p in [0:N] do for y in [0:N] do for t in C.L p y do
    st := st.push (p, y, t); id := id.set! ((p * N + y) * 11 + t) st.size
  let mut tr := #[]
  for q in [false, true] do
    let mut a := #[]
    for (p, y, t) in st do
      let mut l := #[]
      for w in [0:N] do if !(C.L y w).isEmpty && !(C.L p w).isEmpty then
        for t' in C.L y w do if ok q t C.V[y]! t' then l := l.push (id[(y * N + w) * 11 + t']! - 1)
      a := a.push l
    tr := tr.push a
  return ⟨st, id, tr⟩

/-- the table of the reachable states for all `x`: byte `(((q*N + x)*8 + j)*M + state)` -/
def reachTable (C : Ctx) (A : Auto) : ByteArray := Id.run do
  let N := C.V.size
  let M := A.st.size
  let mut b := ByteArray.mk (Array.replicate (2 * N * 8 * M) 0)
  for q in [0:2] do for x in [0:N] do
    let at_ (j i : Nat) := ((q * N + x) * 8 + j) * M + i
    for i in [0:M] do if A.st[i]!.1 == x then b := b.set! (at_ 1 i) 1
    for j in [1:mx (q == 1) + 1] do for i in [0:M] do if b.get! (at_ j i) == 1 then
      for k in A.tr[q]![i]! do
        let y := A.st[k]!.2.1
        if y != x && !(C.L x y).isEmpty then b := b.set! (at_ (j + 1) k) 1
  return b

def readReach (N M : Nat) (id : Array Nat) (b : ByteArray) : Reach := fun q x j p y t =>
  match id[(p * N + y) * 11 + t]?.getD 0 with
  | 0 => false
  | s + 1 => b.get! ((((if q then N else 0) + x) * 8 + j) * M + s) == 1

/-- the clauses about chains -/
def chains (κ : Cls) (C : Ctx) (A : Auto) (b : ByteArray) : GM Unit := do
  let N := C.V.size
  let M := A.st.size
  let PP a c := !(C.L a c).isEmpty
  for x in [0:N] do
    let rc (q : Bool) (j i : Nat) : Bool := b.get! ((((if q then N else 0) + x) * 8 + j) * M + i) == 1
    let mut ln := #[Array.replicate N 0, Array.replicate N 0]
    for q in [false, true] do for j in [1:mx q + 1] do for i in [0:M] do if rc q j i then
      ln := ln.modify q.toNat fun a => a.modify A.st[i]!.2.1 fun v => v ||| (1 <<< j)
    for q in [false, true] do
      let mut nd := Array.replicate (mx q + 2) (Array.replicate M false)
      for j' in [0:mx q - 1] do
        let j := mx q - j'
        for i in [0:M] do if rc q j i then
          let y := A.st[i]!.2.1
          let mut u := false
          for k in [2:mx (!q) + 1] do if j + k ≥ 8 && (ln[(!q).toNat]![y]! >>> k) % 2 == 1 then u := true
          if !u then for k in A.tr[q.toNat]![i]! do
            if (j == mx q || nd[j + 1]![k]!) && PP x A.st[k]!.2.1 && A.st[k]!.2.1 != x then u := true
          if u then nd := nd.modify j fun a => a.set! i true
      let ex (j p y : Nat) : Bool := (C.L p y).any fun t => nd[j]![A.id[(p * N + y) * 11 + t]! - 1]!
      for p in [0:N] do if p != x && PP x p then for y in [0:N] do if y != x && y != p && PP p y && PP x y then
        for j in [2:mx q + 1] do if ex j p y then
          touch (.g q x p y j)
          if (C.L p y).length > 1 then for t in C.L p y do
            if !rc q j (A.id[(p * N + y) * 11 + t]! - 1) then emit (.typ q x p y j t)
          if j == 2 then
            touchLit (C.litK x p y)
            if C.litC q x p y != .F then emit (.gon2 q x p y)
          if j == mx q && κ.a != 0 then for w in [0:N] do if w != x && w != p && w != y && PP y w && PP p w && PP x w then
            touchLit (C.litK p y w)
            if C.litC q p y w != .F then emit (.extEnd q x p y w j)
          if j < mx q then for w in [0:N] do if w != x && w != p && w != y && PP y w && PP p w && PP x w && ex (j + 1) y w then
            touchLit (C.litK p y w)
            if C.litC q p y w != .F then
              touch (.g q x y w (j + 1))
              emit (.ext q x p y w j)

def gKey (N : Nat) : Var → Nat
  | .g q x p y j => ((((if q then N else 0) + x) * N + p) * N + y) * 8 + j
  | _ => 0

def program (κ : Cls) (C : Ctx) (Bs : Array Block) (A : Auto) (b : ByteArray) : GM Unit := do
  let N := C.V.size
  let PP a c := !(C.L a c).isEmpty
  let OK a b c := PP a b && PP b c && PP a c
  for a in [0:N] do touch (.o a)
  for a in [0:N] do for b in [0:N] do touch (.e a b)
  for a in [0:N] do for b in [0:N] do if (C.L a b).length != 1 then for t in C.L a b do touch (.z a b t)
  for a in [0:N] do for b in [0:N] do if a != b then
    if !PP a b then emit (.noEdge a b)
    if a < b then
      emit (.total a b)
      if PP a b && PP b a then emit (.asym a b)
    if PP a b then
      emit (.occL a b); emit (.occR a b)
      let l := (C.L a b).toArray
      if l.size > 1 then
        emit (.lab a b)
        for i in [0:l.size] do for j in [0:i] do emit (.labX a b l[i]! l[j]!)
  for a in [0:N] do for b in [0:N] do if a != b && PP a b then for c in [0:N] do if c != a && c != b && PP b c then
    emit (.trans a b c)
    if PP a c then
      touchLit (C.litK a b c)
      for s in C.L a b do for q in [false, true] do
        if (C.L b c).any fun t => !ok q s C.V[b]! t then emit (.rule q a b c s)
  for a in [0:N] do for b in [0:N] do if a != b && PP a b then for c in [0:N] do if c != a && c != b && OK a b c then
    for d in [0:N] do if d != a && d != b && d != c && PP c d && PP b d && PP a d then
      for i in [3, 2, 1, 0] do emit (.four a b c d i true); emit (.four a b c d i false)
  chains κ C A b
  let gs := ((← get).order.filter fun v => v matches .g ..).qsort fun u v => gKey N u < gKey N v
  for v in gs do if let .g q x p y j := v then touch (.h q x y j); emit (.gh q x p y j)
  let num := (← get).num
  for x in [0:N] do for y in [0:N] do for i in [2:6] do for j in [2:7] do
    if i + j ≥ 8 && num.contains (.h true x y i) && num.contains (.h false x y j) then emit (.oct x y i j)
  for y in [0:N] do
    let v := C.V[y]!
    if hasPrev v then
      for x in [0:N] do if x != y && prev κ C.V[x]! v then touch (.w false x y); emit (.arrE false x y); emit (.arrZ false x y)
      emit (.pred y)
    if v.kind == 2 then
      for x in [0:N] do if x != y && next κ v C.V[x]! then touch (.w true y x); emit (.arrE true y x); emit (.arrZ true y x)
      emit (.succ y)
  for b in [0:Bs.size] do
    let B := Bs[b]!
    let s := B.lits.length
    if B.bound < s then
      for i in [0:s] do for j in [0:B.bound + 1] do touch (.c b i j)
      for i in [0:s] do
        emit (.cnt0 b i)
        for j in [0:B.bound + 1] do
          if i > 0 then emit (.cntM b (i - 1) j)
          if i > 0 && j > 0 then emit (.cntS b (i - 1) (j - 1))
        emit (.cntE b i)

def gen (κ : Cls) (R : Rows) (K : List (Rows × Nat)) (m : Nat) : GenOut :=
  let C := mkCtx κ R
  let A := auto C
  let b := reachTable C A
  let s := ((program κ C (blocks κ R K m) A b).run {}).2
  ⟨s.insts, s.order, s.num, readReach C.V.size A.st.size A.id b⟩

end Mid
