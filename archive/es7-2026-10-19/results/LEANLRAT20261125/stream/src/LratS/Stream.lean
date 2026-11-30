import LratS.Check

/-!
# Reading an LRAT proof as a stream (Std-only)

The reader is not verified and need not be: whatever steps it finds, `St.add`/`St.del` keep the proof fields of the state,
and `report` can only be called with a proof of `TextUnsat text` for the text at hand.
-/

namespace LratS
open EncB HT

/-- The number at `i`: the index after it and its value. -/
partial def num (b : ByteArray) (i v : Nat) : Nat × Nat :=
  let c := b.get! i
  if 48 ≤ c && c ≤ 57 then num b (i + 1) (10 * v + (c.toNat - 48)) else (i, v)

/-- Literals up to `0`. -/
partial def lits (b : ByteArray) (i : Nat) (acc : Array Int) : Nat × Array Int :=
  if b.get! i == 45 then
    let (j, v) := num b (i + 1) 0
    if v == 0 then (j + 1, acc) else lits b (j + 1) (acc.push (-(v : Int)))
  else
    let (j, v) := num b i 0
    if v == 0 then (j + 1, acc) else lits b (j + 1) (acc.push (v : Int))

/-- Hints up to `0` (a negative hint ends the list: the step is then rejected or the next line is garbage). -/
partial def hints (b : ByteArray) (i : Nat) (acc : List Nat) : Nat × List Nat :=
  let (j, v) := num b i 0
  if v == 0 then (j + 1, acc.reverse) else hints b (j + 1) (v :: acc)

/-- Deletions up to `0`. -/
partial def dels {G : List (List Int)} (b : ByteArray) (i : Nat) (st : St G) : Nat × St G :=
  let (j, v) := num b i 0
  if v == 0 then (j + 1, st) else dels b (j + 1) (st.del v)

/-- The complete lines of `b` before `e`. -/
partial def lines {G : List (List Int)} (b : ByteArray) (e i : Nat) (st : St G) (n : Nat) : Except String (St G × Nat) :=
  if i ≥ e then .ok (st, n)
  else
    let (j, id) := num b i 0
    if b.get! (j + 1) == 100 then
      let (k, st) := dels b (j + 3) st
      lines b e k st n
    else
      let (k, C) := lits b (j + 1) #[]
      let (k, hs) := hints b k []
      match st.add id C hs with
      | none => .error s!"step {id} rejected"
      | some st => if st.done then .ok (st, n + 1) else lines b e k st (n + 1)

/-- The index after the last newline. -/
partial def lastNl (b : ByteArray) (i : Nat) : Nat := if i == 0 then 0 else if b.get! (i - 1) == 10 then i else lastNl b (i - 1)

/-- Read the proof in chunks. -/
partial def feed {G : List (List Int)} (h : IO.FS.Stream) (rest : ByteArray) (st : St G) (n : Nat) :
    IO (Except String (St G × Nat)) := do
  let chunk ← h.read (8 * 1024 * 1024)
  let b := rest ++ chunk
  let e := if chunk.isEmpty then b.size else lastNl b b.size
  match lines b e 0 st n with
  | .error m => return .error m
  | .ok (st, n) =>
    if st.done then return .ok (st, n)
    else if chunk.isEmpty then return .error s!"end of proof after {n} steps, no empty clause"
    else feed h (b.extract e b.size) st n

/-- The verdict line can only be printed with a proof that the text denotes an unsatisfiable formula. -/
def report (tag text : String) (_ : TextUnsat text) (n : Nat) : IO Unit :=
  IO.println s!"s VERIFIED UNSAT (LratS, streaming RUP checker proved sound in Lean: TextUnsat) {tag} bytes {text.utf8ByteSize} steps {n}"

/-- Check a proof of a text. -/
def checkText (tag text : String) (h : IO.FS.Stream) : IO UInt32 := do
  match ht : parseDimacs text with
  | none => IO.println "s NOT CHECKED (text does not parse)"; return 2
  | some (nv, G) =>
    -- the array of marks has 2 nv + 2 entries: absurd headers would overflow the runtime's allocation (review of 30 Nov 2026)
    if 100000000 < nv then
      IO.println s!"s NOT CHECKED ({nv} variables declared, more than 10^8)"; return 2
    let r ← feed h ByteArray.empty (St.init G nv) 0
    match r with
    | .error m => IO.println s!"s NOT VERIFIED ({m})"; return 1
    | .ok (st, n) =>
      if hd : st.done = true then
        report tag text (fun nv' G' h' => by
          rw [ht, Option.some.injEq, Prod.mk.injEq] at h'
          rw [← h'.2]
          exact st.unsat hd) n
        return 0
      else
        IO.println "s NOT VERIFIED"; return 1

end LratS
