import EncB4.CutCompose

/-!
# Dump clause descriptors for `EncB.Cut4.encCut` (informational / generator input only; untrusted)

Prints one line per clause of `normC genCut` (in the exact order of `cut478.cnf`):
  `f p0 p1 p2 p3 p4 p5 <code_lits...>`
matching the 8 families of `Four.descCl`.
-/

open EncB EncB.Cut4

def ptIdx (p : Pt) : Nat := p.1 * 4 + p.2

def dumpAll : List (List Nat × List Int) :=
  let m := 4; let K := 7; let t := 8
  -- 0: transCl
  let c0 : List (List Nat × List Int) :=
    (triples (rng 1 t)).flatMap fun ijk =>
      [([0, 0, ijk.1, ijk.2.1, ijk.2.2, 0, 0], [-(yLit t ijk.1 ijk.2.1), -(yLit t ijk.2.1 ijk.2.2), yLit t ijk.1 ijk.2.2]),
       ([0, 1, ijk.1, ijk.2.1, ijk.2.2, 0, 0], [yLit t ijk.1 ijk.2.1, yLit t ijk.2.1 ijk.2.2, -(yLit t ijk.1 ijk.2.2)])]
  -- 1 & 2: angular clauses
  let ad := (orbList m t).map fun c => (c, (angOutsC m t c).1)
  let c12 : List (List Nat × List Int) :=
    ad.flatMap fun (c, outs) =>
      match c with
      | [a, b, d] =>
        let pa := ptIdx a; let pb := ptIdx b; let pd := ptIdx d
        match unitOf outs with
        | some l => [([1, pa, pb, pd, 0, 0, 0], [l])]
        | none =>
          (outs.zip (List.range outs.length)).filterMap fun (o, pidx) =>
            o.2.map fun l => ([2, pa, pb, pd, pidx, 0, 0], o.1.map (fun x => -x) ++ [l])
      | _ => []
  -- 3: nesting
  let nest := nestLits m t
  let c3 : List (List Nat × List Int) :=
    (rng 0 t).flatMap fun i => (rng (i + 1) t).flatMap fun j => (rng 0 m).filterMap fun k =>
      (olit m (orbVarC m t) (i, 0) (i, 1) (j, k)).map fun l => ([3, i, j, k, 0, 0, 0], [l])
  -- 4 & 5: chain
  let isF := isFalseIn (forcedOf (fBase m t) ((ad.map (·.2)).filterMap unitOf ++ nest))
  let c45 : List (List Nat × List Int) :=
    (rng 0 t).flatMap fun i =>
      let Q := chainQ m t i
      let okL := okList m t i Q isF
      let base := okL.map fun e => ([4, i, ptIdx e.1, ptIdx e.2.1, 0, 0, 0], [(fCode m K t i 2 e.1 e.2.1 : Int), -e.2.2])
      let stepFn (st : Array Bool × List (List Nat × List Int)) (lev : Nat) : Array Bool × List (List Nat × List Int) :=
        let items : List (Pt × Pt × (List Nat × List Int)) :=
          okL.flatMap fun e =>
            if st.1.getD (pairCode m (t * m) e.1 e.2.1) false then
              Q.filterMap fun a =>
                if a == e.1 || a == e.2.1 then none
                else match olit m (orbVarC m t) (i, 0) a e.1 with
                  | none => none
                  | some lab =>
                    if isF lab then none
                    else match olit m (orbVarC m t) a e.1 e.2.1 with
                      | none => none
                      | some lt =>
                        if isF lt then none
                        else
                          let cl := if lev + 1 < K - 1
                            then [-(fCode m K t i lev e.1 e.2.1 : Int), -lab, -lt, (fCode m K t i (lev + 1) a e.1 : Int)]
                            else [-(fCode m K t i lev e.1 e.2.1 : Int), -lab, -lt]
                          some (a, e.1, ([5, i, lev, ptIdx a, ptIdx e.1, ptIdx e.2.1, 0], cl))
            else []
        (keysOf m t (items.map fun it => (it.1, it.2.1)), st.2 ++ items.map (·.2.2))
      base ++ ((rng 2 (K - 1)).foldl stepFn (keysOf m t (okL.map fun e => (e.1, e.2.1)), [])).2
  -- 6: GP cuts, 7: BQ cuts
  let c6 : List (List Nat × List Int) :=
    gpData.map fun g =>
      let (a, b, c, d, e, s) := g
      ([6, a, b, c, d, e, s], (Cut.gp a b c d e s).clause)
  let c7 : List (List Nat × List Int) :=
    (bqData.zip (List.range bqData.length)).map fun (rs, idx) =>
      ([7, idx, 0, 0, 0, 0, 0], (Cut.bq rs).clause)
  let all := c0 ++ c12 ++ c3 ++ c45 ++ c6 ++ c7
  all.filterMap fun (desc, cl) =>
    let d := dedupI cl
    if isTaut d then none else some (desc, d)

def main (args : List String) : IO Unit := do
  let outPath := args.headD "cut478.desc"
  let h ← IO.FS.Handle.mk outPath .write
  for (desc, cl) in dumpAll do
    let dStr := String.intercalate " " (desc.map toString)
    let cStr := String.intercalate " " (cl.map toString)
    h.putStr s!"{dStr} {cStr}\n"
