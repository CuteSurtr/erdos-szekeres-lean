import Lean
/-! `Export MODULE ROOT OUT` (Lean v4.24.0): write every constant on which ROOT depends (types, values, constructors, recursors) in dependency order to a plain text file.
One line per object, numbered from 0 within its kind; names and strings in hexadecimal UTF-8, numbers in hexadecimal. `mdata` is dropped: the kernel ignores it.
N p s | N p #n (name), U.. (level), E.. (expression), D.. (declaration). Name 0 = anonymous, level 0 = zero. -/
open Lean
structure St where
  h : IO.FS.Handle
  buf : String := ""
  names : Std.HashMap Name Nat := ({} : Std.HashMap Name Nat).insert .anonymous 0
  levels : Std.HashMap Level Nat := ({} : Std.HashMap Level Nat).insert .zero 0
  exprs : Std.HashMap Expr Nat := {}
  done : NameSet := {}
  decls : Nat := 0
abbrev M := StateRefT St IO
def put (s : String) : M Unit := do
  modify fun st => { st with buf := st.buf ++ s ++ "\n" }
  if (← get).buf.utf8ByteSize > 1000000 then
    let st ← get; st.h.putStr st.buf; modify fun st => { st with buf := "" }
def dig (n : Nat) : Char := Nat.digitChar n
def hexS (s : String) : String := s.toUTF8.foldl (fun a b => (a.push (dig (b.toNat / 16))).push (dig (b.toNat % 16))) "x"
def hexN (n : Nat) : String := String.mk (Nat.toDigits 16 n)
partial def nm (n : Name) : M Nat := do
  if let some i := (← get).names[n]? then return i
  let l ← match n with
    | .anonymous => pure ""
    | .str p s => do pure s!"N {← nm p} {hexS s}"
    | .num p k => do pure s!"N {← nm p} #{hexN k}"
  let i := (← get).names.size
  put l; modify fun st => { st with names := st.names.insert n i }; return i
partial def lv (u : Level) : M Nat := do
  if let some i := (← get).levels[u]? then return i
  let l ← match u with
    | .zero => pure ""
    | .succ a => do pure s!"US {← lv a}"
    | .max a b => do let a ← lv a; pure s!"UM {a} {← lv b}"
    | .imax a b => do let a ← lv a; pure s!"UI {a} {← lv b}"
    | .param n => do pure s!"UP {← nm n}"
    | .mvar _ => throw (.userError "level mvar")
  let i := (← get).levels.size
  put l; modify fun st => { st with levels := st.levels.insert u i }; return i
def bi : BinderInfo → Nat | .default => 0 | .implicit => 1 | .strictImplicit => 2 | .instImplicit => 3
def ls (f : α → M Nat) (l : List α) : M String := return " ".intercalate (toString l.length :: (← l.mapM fun a => return toString (← f a)))
partial def ex (e : Expr) : M Nat := do
  if let .mdata _ b := e then return ← ex b
  if let some i := (← get).exprs[e]? then return i
  let l ← match e with
    | .bvar k => pure s!"EV {k}"
    | .sort u => do pure s!"ES {← lv u}"
    | .const n us => do let n ← nm n; pure s!"EC {n} {← ls lv us}"
    | .app f a => do let f ← ex f; pure s!"EA {f} {← ex a}"
    | .lam n t b i => do let n ← nm n; let t ← ex t; pure s!"EL {bi i} {n} {t} {← ex b}"
    | .forallE n t b i => do let n ← nm n; let t ← ex t; pure s!"EP {bi i} {n} {t} {← ex b}"
    | .letE n t v b nd => do let n ← nm n; let t ← ex t; let v ← ex v; pure s!"EZ {if nd then 1 else 0} {n} {t} {v} {← ex b}"
    | .proj n i b => do let n ← nm n; pure s!"EJ {n} {i} {← ex b}"
    | .lit (.natVal k) => pure s!"EN {hexN k}"
    | .lit (.strVal s) => pure s!"ET {hexS s}"
    | .fvar _ => throw (.userError "fvar")
    | .mvar _ => throw (.userError "mvar")
    | .mdata _ _ => pure ""
  let i := (← get).exprs.size
  -- two different objects may only become equal through dropped mdata; numbering stays by position
  put l; modify fun st => { st with exprs := st.exprs.insert e i }; return i
def cst (c : ConstantVal) : M String := do let n ← nm c.name; let us ← ls nm c.levelParams; pure s!"{n} {us} {← ex c.type}"
def hint : ReducibilityHints → String | .opaque => "o" | .abbrev => "a" | .regular h => s!"r{h}"
partial def decl (env : Environment) (n : Name) : M Unit := do
  if (← get).done.contains n then return
  modify fun st => { st with done := st.done.insert n }
  let some ci := env.find? n | throw (.userError s!"unknown {n}")
  if ci.isUnsafe || ci.isPartial then throw (.userError s!"unsafe or partial {n}")
  for d in ci.getUsedConstantsAsSet do unless d == n do decl env d
  match ci with
  | .axiomInfo i => put s!"DA {← cst i.toConstantVal}"
  | .defnInfo i => do let c ← cst i.toConstantVal; put s!"DD {c} {← ex i.value} {hint i.hints}"
  | .thmInfo i => do let c ← cst i.toConstantVal; put s!"DT {c} {← ex i.value}"
  | .opaqueInfo i => do let c ← cst i.toConstantVal; put s!"DO {c} {← ex i.value}"
  | .quotInfo i => do decl env ``Eq; put s!"DQ {← cst i.toConstantVal}"
  | .ctorInfo i => decl env i.induct
  | .recInfo i =>
    for a in i.all do decl env a
    let c ← cst i.toConstantVal
    let rs ← i.rules.mapM fun r => do let k ← nm r.ctor; pure s!"{k} {r.nfields} {← ex r.rhs}"
    put s!"DR {c} {i.numParams} {i.numIndices} {i.numMotives} {i.numMinors} {if i.k then 1 else 0} {rs.length} {" ".intercalate rs}"
  | .inductInfo i => do
    -- the whole mutual block is written by the member that comes first
    if i.all.head? == some n then
      for a in i.all do modify fun st => { st with done := st.done.insert a }
      let mut ts := #[]
      for a in i.all do
        let some (.inductInfo ai) := env.find? a | throw (.userError s!"no inductive {a}")
        for d in ai.type.getUsedConstantsAsSet do unless i.all.contains d do decl env d
        for k in ai.ctors do
          let some (.ctorInfo ki) := env.find? k | throw (.userError s!"no constructor {k}")
          modify fun st => { st with done := st.done.insert k }
          for d in ki.type.getUsedConstantsAsSet do unless i.all.contains d do decl env d
      for a in i.all do
        let some (.inductInfo ai) := env.find? a | throw (.userError s!"no inductive {a}")
        let c ← cst ai.toConstantVal
        let mut ks := #[]
        for k in ai.ctors do
          let some (.ctorInfo ki) := env.find? k | throw (.userError s!"no constructor {k}")
          ks := ks.push s!"{← cst ki.toConstantVal}"
        ts := ts.push s!"{c} {ai.numParams} {ks.size} {" ".intercalate ks.toList}"
      put s!"DI {ts.size} {" ".intercalate ts.toList}"
    else decl env i.all.head!
  modify fun st => { st with decls := st.decls + 1 }
/-- constants the kernel uses without a mention in a term: literals and the built-in number functions -/
def builtin : List Name := [``Nat, ``Nat.zero, ``Nat.succ, ``Nat.add, ``Nat.sub, ``Nat.mul, ``Nat.div, ``Nat.mod, ``Nat.gcd, ``Nat.beq, ``Nat.ble, ``Nat.land, ``Nat.lor, ``Nat.xor,
  ``Nat.shiftLeft, ``Nat.shiftRight, ``Nat.pow, ``Nat.log2, ``Bool, ``String, ``String.mk, ``List, ``Char, ``Char.ofNat, ``Eq, ``Quot, ``Quot.mk, ``Quot.lift, ``Quot.ind]
def main (args : List String) : IO UInt32 := do
  let [m, r, out] := args | return 2
  initSearchPath (← findSysroot)
  let env ← importModules #[{ module := m.toName, importAll := true }] {} (trustLevel := 0) (loadExts := false) (level := .private)
  let h ← IO.FS.Handle.mk out .write
  let (_, st) ← (do for b in builtin do decl env b
                    decl env r.toName
                    let st ← get; st.h.putStr st.buf : M Unit).run { h }
  h.flush
  IO.println s!"EXPORTED root {r} constants {st.done.size} names {st.names.size} levels {st.levels.size} expressions {st.exprs.size}"
  return 0
