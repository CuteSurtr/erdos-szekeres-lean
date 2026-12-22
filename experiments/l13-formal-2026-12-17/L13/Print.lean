import L13.Rows
import L13.Tree
import L13.Render

/-! Native printer for either campaign. The binary descriptor format is documented in README.md. -/

open N857Enc L13

private structure Dataset where
  budget : Nat
  rows : List (List (Fin 56))
  cubes : List Cube

private def dataset : String → Option Dataset
  | "13" => some ⟨13, L13.rows, L13.leaves⟩
  | "12" => some ⟨12, rows2364, leaves96⟩
  | _ => none

private def field (b : UInt8) : IO (Fin 56) :=
  if h : b.toNat < 56 then pure ⟨b.toNat, h⟩ else throw (IO.userError "selector out of range")

private def word (bytes : ByteArray) (i : Nat) : Nat :=
  bytes[i]!.toNat + 256 * (bytes[i+1]!.toNat + 256 *
    (bytes[i+2]!.toNat + 256 * bytes[i+3]!.toNat))

private def descriptors (file : System.FilePath) (rowCount : Nat) : IO (Nat × List LazyDesc) := do
  let b ← IO.FS.readBinFile file
  unless b.size ≥ 12 && b.extract 0 4 == "N857".toUTF8 do throw (IO.userError "descriptor header")
  let k := word b 4
  let n := word b 8
  unless k ≤ rowCount do throw (IO.userError "row prefix out of range")
  unless b.size == 12 + n * 6 do throw (IO.userError "descriptor count or EOF")
  let mut ds := #[]
  for j in [:n] do
    let i := 12 + j * 6
    let tag := b[i]!.toNat
    let level := b[i+1]!.toNat
    let a ← field b[i+2]!
    let v ← field b[i+3]!
    let c ← field b[i+4]!
    let d ← field b[i+5]!
    let desc ← match tag, level with
      | 0, 0 => pure (LazyDesc.sig a v c d)
      | 1, 3 => pure (LazyDesc.ch false 3 a v c d)
      | 2, k => if 3 ≤ k && k ≤ 5 then pure (LazyDesc.ch true k a v c d)
                else throw (IO.userError "invalid chain level")
      | _, _ => throw (IO.userError "invalid descriptor tag or level")
    if (lazyDescClauses desc).isEmpty then throw (IO.userError "empty descriptor expansion")
    ds := ds.push desc
  return (k, ds.toList)

private def indexOf (s : String) : IO Nat :=
  match s.toNat? with
  | some i => pure i
  | none => throw (IO.userError "invalid index")

private def writeText (text : Option String) (frame : Option String := none) : IO Unit := do
  let some t := text | throw (IO.userError "failed cnfWf")
  let out ← IO.getStdout
  if let some name := frame then out.putStrLn s!"{name} {t.utf8ByteSize}"
  out.putStr t

private def run (d : Dataset) (args : List String) : IO Unit := do
  match args with
  | ["row", n] =>
    let some s := d.rows[← indexOf n]? | throw (IO.userError "row index out of range")
    writeText (rowText s)
  | ["rows", lo, hi] =>
    let first ← indexOf lo
    let last ← indexOf hi
    unless first < last && last ≤ d.rows.length do throw (IO.userError "row interval out of range")
    let mut i := first
    for s in (d.rows.drop first).take (last - first) do
      writeText (rowText s) (some s!"ROW {i}")
      i := i+1
  | ["cube", n, file] =>
    let some c := d.cubes[← indexOf n]? | throw (IO.userError "cube index out of range")
    let (k, ds) ← descriptors file d.rows.length
    writeText (cubeText d.budget d.rows c k ds)
  | ["leaves"] =>
    for c in d.cubes do
      let lits := c.map fun (v, p) ↦ (if p then "" else "-") ++ toString (v.val+1)
      IO.println (String.intercalate " " lits)
  | ["supports"] =>
    for s in d.rows do IO.println (String.intercalate " " (s.map fun i ↦ toString i.val))
  | ["layout"] =>
    let eager := fixedClauses.length + pairClauses.length + monoClauses.length + cornerClauses.length +
      ttClauses.length + tripleClauses.length + endpointClauses.length
    let counter := toDimacsFast d.budget (sinzClauses d.budget)
    IO.println s!"{numVars d.budget} {eager} {counter.length} {d.rows.length}"
    (← IO.getStdout).putStr (EncB.bodyR (counter.take 1 ++ toDimacsFast d.budget (cardLimitClauses d.budget)))
  | ["chain-map"] =>
    let vm := varMap d.budget
    let nv := numVars d.budget
    for atom in allocAtoms d.budget do
      match atom with
      | .chC k a b c => IO.println s!"{numWith vm nv atom} 1 {k.val} {a.val} {b.val} {c.val}"
      | .chU k a b c => IO.println s!"{numWith vm nv atom} 2 {k.val} {a.val} {b.val} {c.val}"
      | _ => pure ()
  | _ => throw (IO.userError "expected row, rows, cube, leaves, supports, layout or chain-map")

def main (args : List String) : IO UInt32 := do
  let budget :: rest := args | throw (IO.userError "missing campaign")
  let some d := dataset budget | throw (IO.userError "unknown campaign")
  run d rest
  return 0
