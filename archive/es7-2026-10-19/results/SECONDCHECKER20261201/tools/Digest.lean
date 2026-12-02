import Lean
/-! `lean --run Digest.lean OUT Module...`: for every constant of the given modules, read from the compiled objects (the
exporter is not used), one line `name kind universe-parameters type-digest value-digest`. The digest of a term ignores
binder names, binder kinds and metadata. `digest.py` computes the same lines from an export file. -/
open Lean

def mixIn (h x : UInt64) : UInt64 :=
  let y := (h ^^^ x) * 0x9E3779B97F4A7C15
  y ^^^ (y >>> 29)

def textHash (s : String) : UInt64 :=
  s.toUTF8.foldl (fun h b => mixIn h b.toUInt64) 0xCBF29CE484222325

def nameText (n : Name) : String := n.toString (escape := false)

def levelHash : Level → UInt64
  | .zero => 1
  | .succ l => mixIn 2 (levelHash l)
  | .max a b => mixIn (mixIn 3 (levelHash a)) (levelHash b)
  | .imax a b => mixIn (mixIn 4 (levelHash a)) (levelHash b)
  | .param n => mixIn 5 (textHash (nameText n))
  | .mvar _ => 6

abbrev H := StateM (Std.HashMap ExprStructEq UInt64)

partial def termHash (e : Expr) : H UInt64 := do
  match e with
  | .mdata _ b => termHash b
  | .bvar i => return mixIn 11 i.toUInt64
  | .sort l => return mixIn 12 (levelHash l)
  | .const n us => return us.foldl (fun h l => mixIn h (levelHash l)) (mixIn 13 (textHash (nameText n)))
  | .lit (.natVal k) => return mixIn (mixIn 14 (k % 18446744073709551557).toUInt64) (k % 2305843009213693951).toUInt64
  | .lit (.strVal s) => return mixIn 15 (textHash s)
  | .fvar _ | .mvar _ => return 16
  | _ =>
    if let some h := (← get)[ExprStructEq.mk e]? then return h
    let h ← match e with
      | .app f a => do let x ← termHash f; let y ← termHash a; pure (mixIn (mixIn 17 x) y)
      | .lam _ d b _ => do let x ← termHash d; let y ← termHash b; pure (mixIn (mixIn 18 x) y)
      | .forallE _ d b _ => do let x ← termHash d; let y ← termHash b; pure (mixIn (mixIn 19 x) y)
      | .letE _ d v b _ => do let x ← termHash d; let y ← termHash v; let z ← termHash b; pure (mixIn (mixIn (mixIn 20 x) y) z)
      | .proj s i b => do let x ← termHash b; pure (mixIn (mixIn (mixIn 21 (textHash (nameText s))) i.toUInt64) x)
      | _ => pure 0
    modify (·.insert (ExprStructEq.mk e) h)
    return h

def kindOf : ConstantInfo → String
  | .axiomInfo _ => "axiom" | .defnInfo _ => "def" | .thmInfo _ => "thm" | .opaqueInfo _ => "opaque" | .quotInfo _ => "quot"
  | .inductInfo _ => "inductive" | .ctorInfo _ => "constructor" | .recInfo _ => "recursor"

def line (c : ConstantInfo) : String :=
  let act : H (UInt64 × UInt64) := do
    let t ← termHash c.type
    let v ← match c with
      | .defnInfo v => termHash v.value
      | .thmInfo v => termHash v.value
      | .opaqueInfo v => termHash v.value
      | .recInfo v => v.rules.foldlM (fun h r => do let x ← termHash r.rhs; pure (mixIn (mixIn h (textHash (nameText r.ctor))) x)) 7
      | _ => pure 0
    return (t, v)
  let (t, v) := (act.run {}).1
  let ps := String.intercalate "," (c.levelParams.map nameText)
  s!"{nameText c.name}\t{kindOf c}\t{ps}\t{t}\t{v}"

def main (args : List String) : IO Unit := do
  initSearchPath (← findSysroot)
  let mods := args.tail!.map String.toName
  let env ← importModules (mods.toArray.map ({ module := · })) {}
  let h ← IO.FS.Handle.mk args.head! .write
  for m in mods do
    let some i := env.header.moduleNames.findIdx? (· == m) | throw (IO.userError s!"no module {m}")
    for n in env.header.moduleData[i]!.constNames do
      let some c := env.find? n | continue
      if c.isUnsafe then continue
      h.putStrLn (line c)
