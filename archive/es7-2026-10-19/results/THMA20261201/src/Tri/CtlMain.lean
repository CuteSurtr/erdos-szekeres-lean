import Tri.Enc
import Ang.Enc

/-!
Controls: the encoders at 27 points (threefold, 9 orbits) and 32 points (half-turn, 16 pairs), printed with the DIMACS numbers of
the triple and bracket literals, so that the true signs of a real set can be added as units (must be satisfiable).
-/

open Tri HT EncB

def tri27 : Tri.Par where
  n := 27
  t := 9
  m := 3
  K := 7
  kn := fun a b =>
    let d := (b + 27 - a) % 27
    if d = 0 then some false else if d ≤ 9 then some true else if 18 ≤ d then some false else none

def half32 : Ang.Par where
  n := 32
  t := 16
  m := 2
  K := 7
  pos := fun p q => let d := (q + 32 - p) % 32; decide (0 < d) && decide (d < 16)

/-- `T`/`F` for the constant, otherwise the DIMACS literal (`0`: the variable does not occur). -/
def show1 (nm : Array Nat) (x : Int) : String :=
  if x = 1 then "T" else if x = -1 then "F" else toString (renumberLit nm x)

def main (args : List String) : IO UInt32 := do
  match args with
  | ["tri27", path, mpath] =>
    let cls := simpC (tri27.baseCl 3 ++ tri27.edgeCl [] ++ tri27.startCl)
    let bound := (5 * 7 + 2) * 27 * 27 * 27 * 27 + 2
    let e := encodeL bound cls
    IO.FS.writeFile path (cnfText e [])
    let mut out := ""
    for x in List.range 27 do
      for y in List.range 27 do
        if x ≠ y then out := out ++ s!"o {x} {y} {show1 e.nmap (tri27.oLit x y)}\n"
        for z in List.range 27 do
          if x < y ∧ y < z then out := out ++ s!"t {x} {y} {z} {show1 e.nmap (tri27.triLit x y z)}\n"
    IO.FS.writeFile mpath out
    return 0
  | ["half32", path, mpath] =>
    let cls := half32.baseCl 4 ++ half32.edgeCl [] ++ half32.startCl
    let bound := (5 * 7 + 1) * 32 * 32 * 32 * 32 + 2
    let e := encodeL bound cls
    IO.FS.writeFile path (cnfText e [])
    let mut out := ""
    for x in List.range 32 do
      for y in List.range 32 do
        for z in List.range 32 do
          if x < y ∧ y < z then out := out ++ s!"t {x} {y} {z} {show1 e.nmap (half32.triLit x y z)}\n"
    IO.FS.writeFile mpath out
    return 0
  | _ => IO.eprintln "usage: trictl tri27|half32 CNF MAP"; return 1
