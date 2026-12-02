import Five.Desc

/-!
Prints, for every clause of `fiveAll` in order, its descriptor and, after removing the constant, duplicate literals and tautologies (as the text of the verdict does), its literals as codes.
Stops if a descriptor is not in range or its clause differs from the clause of `fiveAll`. Not trusted: it only prepares the data that the kernel checks.
-/

open EncB HT Tri Five

def bl (b : Bool) (k : Nat) : Nat := if b then k else 0

/-- The descriptors in the order of `fiveAll` (without the constant clause). -/
def descs : List (Nat × Nat × Nat × Nat × Nat × Nat × Nat) :=
  let n := 35
  let Q := P.free []
  ((rng 0 7).flatMap fun a => (rng 2 n).flatMap fun d => [(2, a, d, 0, 0, 0, 0), (2, a, d, 0, 0, 0, 1)]) ++
  ((rng 0 7).flatMap fun x => (rng (x + 1) n).flatMap fun y => (rng (y + 1) n).map fun z => (3, x, y, z, 0, 0, 0)) ++
  ((rng 0 7).flatMap fun a => let l := (rng 0 n).filter (· != a)
    l.flatMap fun b => (l.filter (b < ·)).flatMap fun d => (l.filter (d < ·)).flatMap fun e =>
      [true, false].flatMap fun g => [true, false].flatMap fun b1 => [true, false].flatMap fun b2 => [true, false].map fun b3 =>
        (4, a, b, d, e, 0, bl g 8 + bl b1 4 + bl b2 2 + bl b3 1)) ++
  ((rng 0 7).flatMap fun a => (rng (a + 1) n).flatMap fun b => (rng (b + 1) n).flatMap fun d => (rng (d + 1) n).flatMap fun e => [(5, a, b, d, e, 0, 0), (5, a, b, d, e, 0, 1)]) ++
  ([true, false].flatMap fun f => (rng 0 7).flatMap fun a => let l := P.win a
    (rng 3 7).flatMap fun k => l.flatMap fun y => (l.filter (y < ·)).flatMap fun z => (l.filter (z < ·)).map fun w => (6, a, y, z, w, k, bl f 1)) ++
  ([true, false].flatMap fun f => (rng 0 7).flatMap fun a => let l := P.win a
    (rng 3 7).flatMap fun k => l.flatMap fun y => (l.filter (y < ·)).map fun z => (7, a, y, z, 0, k, bl f 1)) ++
  ((rng 3 7).flatMap fun k => (rng 0 7).flatMap fun a => (P.win a).map fun z => (8, a, z, 0, 0, k, 0)) ++
  ((Ang.combos 2 0 7).map fun L => (9, L.getD 0 0, L.getD 1 0, 0, 0, 0, 0)) ++
  ((rng 0 7).flatMap fun a => (P.next a).flatMap fun b =>
    ((P.next b).flatMap fun y => (P.next y).map fun z => (10, a, b, y, z, 0, 0)) ++
    ((rng 4 6).flatMap fun k => (rng (b + k - 3) n).flatMap fun x => (P.next x).flatMap fun y => (P.next y).map fun z => (11, a, b, x, y, k, z)) ++
    ((rng (b + 3) n).flatMap fun x => (P.next x).flatMap fun y => ((P.next y).filter fun z => P.kn z a != some false).map fun z => (12, a, b, x, y, z, 0))) ++
  ((Q.filter (· < 7)).flatMap fun x => (P.succ Q x).flatMap fun y => (13, x, y, 0, 0, 0, 0) :: (Q.filter fun z => z != x && z != y).map fun z => (14, x, y, z, 0, 0, 0)) ++
  [(15, 0, 0, 0, 0, 0, 0)] ++
  ((Q.filter (· < 7)).flatMap fun x => (Q.filter fun w => w != x && P.kn w x != some false).map fun w => (16, x, w, 0, 0, 0, 0)) ++
  [(17, 0, 0, 0, 0, 0, 0)]

def main (args : List String) : IO UInt32 := do
  let h ← IO.FS.Handle.mk (args.headD "five.desc") .write
  let mut rest := fiveAll.drop 1
  let mut i := 0
  for (f, a, b, c, d, e, g) in descs do
    match rest with
    | [] => IO.eprintln s!"too many descriptors at {i}"; return 1
    | x :: r =>
      unless okD f a b c d e g do IO.eprintln s!"descriptor {i} not in range"; return 1
      unless cl f a b c d e g == x do IO.eprintln s!"descriptor {i} differs: {f} {a} {b} {c} {d} {e} {g}"; return 1
      rest := r
      let y := x.filter (· != -1)
      let z := dedupL y
      let kept := !(x.contains 1) && !(HT.isTaut z)
      if kept then h.putStrLn s!"{f} {a} {b} {c} {d} {e} {g} {String.intercalate " " (z.map toString)}"
      i := i + 1
  unless rest.isEmpty do IO.eprintln "too few descriptors"; return 1
  IO.println s!"{i} descriptors"
  return 0
