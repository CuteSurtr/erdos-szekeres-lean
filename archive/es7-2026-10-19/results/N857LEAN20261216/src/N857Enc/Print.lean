import N857Enc.Bridge

/-!
# N857Enc.Print: compiled DIMACS printer for byte-exact hash binding (trust item E1)

Prints exact `EncB.render` outputs for:
- `n857print stats`
- `n857print row <idx>` (single coupled row `rows2364[idx]` via `subCnfFast`, identical to `subCnf`)
- `n857print rows-stream` (streams all 2,364 coupled rows framed by `ROW <idx> <byteLen>\n` + exact `EncB.render` bytes)
- `n857print cube <idx> <lazy_file>` (single cube `leaves96[idx]` with lazy descriptors from `<lazy_file>`,
  asserting `cnfWf` before printing `EncB.render`)
-/

open N857Enc

def parseFin56 (s : String) : Option (Fin 56) :=
  match s.toNat? with
  | some n => if h : n < 56 then some ⟨n, h⟩ else none
  | none => none

def parseLazyLine (line : String) : Except String (Option LazyDesc) := do
  let toks := (line.trim.splitOn " ").filter (· ≠ "")
  if toks.isEmpty then return none
  match toks with
  | ["S", sa, sb, sc, sd] =>
    match parseFin56 sa, parseFin56 sb, parseFin56 sc, parseFin56 sd with
    | some a, some b, some c, some d => return some (.sig a b c d)
    | _, _, _, _ => throw s!"invalid S descriptor: {line}"
  | ["C", skind, sk, sa, sb, sc, sd] =>
    match skind.toNat?, sk.toNat?, parseFin56 sa, parseFin56 sb, parseFin56 sc, parseFin56 sd with
    | some ki, some k, some a, some b, some c, some d =>
      if ki == 0 then return some (.ch false k a b c d)
      else if ki == 1 then return some (.ch true k a b c d)
      else throw s!"invalid C kind: {line}"
    | _, _, _, _, _, _ => throw s!"invalid C descriptor: {line}"
  | _ => throw s!"unrecognized descriptor line: {line}"

def parseLazyFile (path : String) : IO (Nat × List LazyDesc) := do
  let txt ← IO.FS.readFile path
  let mut k : Nat := rows2364.length
  let mut acc : Array LazyDesc := #[]
  for line in txt.splitOn "\n" do
    let toks := (line.trim.splitOn " ").filter (· ≠ "")
    if toks.isEmpty then continue
    match toks with
    | ["ROWS", sk] =>
      match sk.toNat? with
      | some n => k := n
      | none => throw (IO.userError s!"invalid ROWS count: {line}")
    | _ =>
      match parseLazyLine line with
      | .error e => throw (IO.userError e)
      | .ok none => pure ()
      | .ok (some d) => acc := acc.push d
  return (k, acc.toList)

def main (args : List String) : IO UInt32 := do
  let stdout ← IO.getStdout
  match args with
  | ["stats"] =>
    IO.println s!"numVars12={numVars 12} rows={rows2364.length} leaves={leaves96.length}"
    return 0
  | ["row", idxS] =>
    match idxS.toNat? with
    | some idx =>
      if h : idx < rows2364.length then
        let S := rows2364[idx]
        let nv := subNumVars S
        let F := subCnfFast S
        if !cnfWf nv F then
          IO.eprintln s!"row {idx} failed cnfWf"
          return 1
        stdout.putStr (EncB.render nv F)
        return 0
      else
        IO.eprintln s!"row index out of range: {idx}"
        return 1
    | none => IO.eprintln "bad row index"; return 1
  | ["rows-stream"] =>
    let mut idx := 0
    for S in rows2364 do
      let nv := subNumVars S
      let F := subCnfFast S
      if !cnfWf nv F then
        IO.eprintln s!"row {idx} failed cnfWf"
        return 1
      let txt := EncB.render nv F
      stdout.putStr s!"ROW {idx} {txt.utf8ByteSize}\n"
      stdout.putStr txt
      idx := idx + 1
    return 0
  | ["cube", idxS, lazyPath] =>
    match idxS.toNat? with
    | some idx =>
      if h : idx < leaves96.length then
        let c := leaves96[idx]
        let (k, lazy) ← parseLazyFile lazyPath
        let nv := numVars 12
        let F := toDimacsFast 12 (renderCubeS 12 (rows2364.take k) c lazy)
        if !cnfWf nv F then
          IO.eprintln s!"cube {idx} failed cnfWf"
          return 1
        stdout.putStr (EncB.render nv F)
        return 0
      else
        IO.eprintln s!"cube index out of range: {idx}"
        return 1
    | none => IO.eprintln "bad cube index"; return 1
  | ["cubes-stream", lazyDir] =>
    let vm := varMap 12
    let nv := numVars 12
    let mut idx := 0
    for (cid, c) in leafIds96.zip leaves96 do
      let (k, lazy) ← parseLazyFile s!"{lazyDir}/{cid}.lazy"
      let cls := renderCubeS 12 (rows2364.take k) c lazy
      let F := cls.map fun cl => cl.map fun l =>
        let n : Int := (numWith vm nv l.2 : Int)
        if l.1 then n else -n
      if !cnfWf nv F then
        IO.eprintln s!"cube {idx} ({cid}) failed cnfWf"
        return 1
      let txt := EncB.render nv F
      stdout.putStr s!"CUBE {idx} {cid} {txt.utf8ByteSize}\n"
      stdout.putStr txt
      stdout.flush
      idx := idx + 1
    return 0
  | _ =>
    IO.eprintln "usage: n857print [stats | row IDX | rows-stream | cube IDX LAZY | cubes-stream LAZY_DIR]"
    return 2
