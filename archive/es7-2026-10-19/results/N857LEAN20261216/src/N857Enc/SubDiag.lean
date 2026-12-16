import N857Enc.Clauses

/-!
# N857Enc.SubDiag: exact formalization of `sub_diag.cpp` for coupled-row certificates (Std-only)

Given any support `S : List (Fin 56)` (with `n := min S.length 56`, so `S.Nodup` implies `n = S.length`),
this module defines the exact deterministic variable numbering and all 7 clause families of `sub_diag.cpp`,
reusing `Atom` (indexed by local vertex indices `0..n-1` embedded into `Fin 56`) and `ofCode_code`.
-/

namespace N857Enc

/-- Local vertex index `0..min S.length 56 - 1` embedded in `Fin 56`. -/
def subIdxList (S : List (Fin 56)) : List (Fin 56) :=
  (List.finRange (min S.length 56)).map fun i => ⟨i.val, by omega⟩

/-- State assigned to local vertex `i` in `S`. -/
def subState (S : List (Fin 56)) (i : Fin 56) : Fin 56 :=
  S.getD i.val ⟨0, by decide⟩

def subArr (S : List (Fin 56)) : Array (Fin 56) :=
  (S.take 56).toArray

def subReach (S : List (Fin 56)) : ReachTables (subArr S).size :=
  computeReach (subArr S)

def subHasCvar (S : List (Fin 56)) (R : ReachTables (subArr S).size) (a b c : Fin 56) (k : Nat) : Bool :=
  let sa := subState S a; let sb := subState S b; let sc := subState S c
  isStart (prof sa) && can sa sb && can sb sc && can sa sc && decide (c ≠ a) &&
  decide (3 ≤ k ∧ k ≤ 4) &&
  R.getCap a.val (k - 1) b.val && R.getCap a.val k c.val && hasCapF sb sc (k - 1)

def subHasUvar (S : List (Fin 56)) (R : ReachTables (subArr S).size) (a b c : Fin 56) (k : Nat) : Bool :=
  let sa := subState S a; let sb := subState S b; let sc := subState S c
  isStart (prof sa) && can sa sb && can sb sc && can sa sc && decide (c ≠ a) &&
  decide (3 ≤ k ∧ k ≤ 6) &&
  R.getCup a.val (k - 1) b.val && R.getCup a.val k c.val && hasCupF sb sc (k - 1)

/-- Exact variable allocation order of `sub_diag.cpp` lines 155-321. -/
def subAllocAtoms (S : List (Fin 56)) : List Atom := Id.run do
  let idxs := subIdxList S
  let R := subReach S
  let mut out : Array Atom := #[]
  -- 1. bef[i][j] for i < j
  for i in idxs do
    for j in idxs do
      if i.val < j.val then out := out.push (.bef i j)
  -- 2. capge[i][j][2..3], cupge[i][j][2..5]
  for i in idxs do
    for j in idxs do
      if i.val < j.val then
        out := out.push (.capGe i j ⟨2, by decide⟩)
        out := out.push (.capGe i j ⟨3, by decide⟩)
        out := out.push (.cupGe i j ⟨2, by decide⟩)
        out := out.push (.cupGe i j ⟨3, by decide⟩)
        out := out.push (.cupGe i j ⟨4, by decide⟩)
        out := out.push (.cupGe i j ⟨5, by decide⟩)
  -- 3. oriVar[a,b,c] for a < b < c
  for a in idxs do
    for b in idxs do
      if a.val < b.val then
        for c in idxs do
          if b.val < c.val then out := out.push (.ori a b c)
  -- 4. Cvar[3..4] and Uvar[3..6] per triple (sub_diag.cpp lines 224-261)
  for a in idxs do
    let sa := subState S a
    for b in idxs do
      let sb := subState S b
      if can sa sb then
        for c in idxs do
          let sc := subState S c
          if c ≠ a && can sb sc && can sa sc && isStart (prof sa) then
            for k in [3:5] do
              if R.getCap a.val (k - 1) b.val && R.getCap a.val k c.val && hasCapF sb sc (k - 1) then
                out := out.push (.chC ⟨k % 5, Nat.mod_lt _ (by decide)⟩ a b c)
            for k in [3:7] do
              if R.getCup a.val (k - 1) b.val && R.getCup a.val k c.val && hasCupF sb sc (k - 1) then
                out := out.push (.chU ⟨k % 7, Nat.mod_lt _ (by decide)⟩ a b c)
  -- 5. CE[p][q] and UE[p][q] on first occurrence (sub_diag.cpp lines 314-321)
  let mut ceSeen := Array.replicate (56 * 56) false
  let mut ueSeen := Array.replicate (56 * 56) false
  for p in idxs do
    let sp := subState S p
    for u in idxs do
      let su := subState S u
      if can sp su then
        for q in idxs do
          let sq := subState S q
          if q ≠ p && can su sq && can sp sq && R.getJoint p.val q.val then
            if subHasCvar S R p u q 4 && !ceSeen.getD (p.val * 56 + q.val) false then
              ceSeen := ceSeen.setIfInBounds (p.val * 56 + q.val) true
              out := out.push (.ce p q)
            if subHasUvar S R p u q 6 && !ueSeen.getD (p.val * 56 + q.val) false then
              ueSeen := ueSeen.setIfInBounds (p.val * 56 + q.val) true
              out := out.push (.ue p q)
  out.toList

def subNumList (S : List (Fin 56)) : List Nat :=
  dedupCodes ((subAllocAtoms S).map Atom.code)

def subVarMap (S : List (Fin 56)) : Array Nat :=
  EncB.numberMap (subNumList S)

def subNumVars (S : List (Fin 56)) : Nat := (subNumList S).length

def subNum (S : List (Fin 56)) (a : Atom) : Nat :=
  let v := (subVarMap S).getD a.code 0
  if v == 0 then subNumVars S + 1 + a.code else v

def subToDimacsLit (S : List (Fin 56)) (l : SLit) : Int :=
  let n : Int := (subNum S l.2 : Int)
  if l.1 then n else -n

def subToDimacs (S : List (Fin 56)) (cl : List SLit) : List Int :=
  cl.map (subToDimacsLit S)

/-! ### Exact 7 clause families of `sub_diag.cpp` (lines 180-325) -/

def subPairClausesAt (S : List (Fin 56)) (u v : Fin 56) : List (List SLit) :=
  let su := subState S u; let sv := subState S v
  if u == v then []
  else if !can su sv then
    [[(befLit u v).neg]]
  else
    let pre := [(befLit u v).neg]
    let capBds := ([⟨2, by decide⟩, ⟨3, by decide⟩] : List (Fin 4)).flatMap fun k =>
      (if mx0 su sv < k.val then [pre ++ [capGeLit u v k false]] else []) ++
      (if mn0 su sv ≥ k.val then [pre ++ [capGeLit u v k true]] else [])
    let cupBds := ([⟨2, by decide⟩, ⟨3, by decide⟩, ⟨4, by decide⟩, ⟨5, by decide⟩] : List (Fin 6)).flatMap fun k =>
      (if mx1 su sv < k.val then [pre ++ [cupGeLit u v k false]] else []) ++
      (if mn1 su sv ≥ k.val then [pre ++ [cupGeLit u v k true]] else [])
    let aLo := mn0 su sv; let aHi := mx0 su sv
    let bLo := mn1 su sv; let bHi := mx1 su sv
    let holes := (List.range (aHi + 1 - aLo)).flatMap fun da =>
      let a := aLo + da
      (List.range (bHi + 1 - bLo)).flatMap fun db =>
        let b := bLo + db
        if a ≤ 3 ∧ b ≤ 5 ∧ !domRef (prof su) (prof sv) a b then
          let l1 := if a ≥ 2 then [capGeLit u v (d4 a) false] else []
          let l2 := if a < 3 then [capGeLit u v (d4 (a + 1)) true] else []
          let l3 := if b ≥ 2 then [cupGeLit u v (d6 b) false] else []
          let l4 := if b < 5 then [cupGeLit u v (d6 (b + 1)) true] else []
          [pre ++ l1 ++ l2 ++ l3 ++ l4]
        else []
    capBds ++ cupBds ++ holes

def subMonoClausesAt (i j : Fin 56) : List (List SLit) :=
  if i.val < j.val then
    [[capGeLit i j ⟨3, by decide⟩ false, capGeLit i j ⟨2, by decide⟩ true]] ++
    ([⟨2, by decide⟩, ⟨3, by decide⟩, ⟨4, by decide⟩] : List (Fin 6)).map fun k =>
      [cupGeLit i j (d6 (k.val + 1)) false, cupGeLit i j k true]
  else []

def subTtClausesAt (S : List (Fin 56)) (a b c : Fin 56) : List (List SLit) :=
  if a.val < b.val ∧ b.val < c.val then
    let sa := subState S a; let sb := subState S b; let sc := subState S c
    (if tt sa sb sc then [[oriLit a b c]] else []) ++
    (if tt sa sc sb then [[(oriLit a b c).neg]] else [])
  else []

def subTripleClausesAt (S : List (Fin 56)) (R : ReachTables (subArr S).size) (a b c : Fin 56) : List (List SLit) :=
  let sa := subState S a; let sb := subState S b; let sc := subState S c
  if can sa sb && c ≠ a && can sb sc then
    let preB := [(befLit a b).neg, (befLit b c).neg]
    let trans := [preB ++ [befLit a c]]
    if !can sa sc then trans
    else
      let o := oriLit a b c
      let capG := ([1, 2, 3] : List Nat).flatMap fun k =>
        if mx0 sa sb < k || (k < 3 && mn0 sb sc ≥ k + 1) then []
        else
          let l1 := if k ≥ 2 && mn0 sa sb < k then [capGeLit a b (d4 k) false] else []
          let l2 := if k < 3 then [capGeLit b c (d4 (k + 1)) true] else []
          [preB ++ [o] ++ l1 ++ l2]
      let cupG := ([1, 2, 3, 4, 5] : List Nat).flatMap fun k =>
        if mx1 sa sb < k || (k < 5 && mn1 sb sc ≥ k + 1) then []
        else
          let l1 := if k ≥ 2 && mn1 sa sb < k then [cupGeLit a b (d6 k) false] else []
          let l2 := if k < 5 then [cupGeLit b c (d6 (k + 1)) true] else []
          [preB ++ [o.neg] ++ l1 ++ l2]
      let chainCls :=
        if !isStart (prof sa) then []
        else
          let cBds := ([3, 4] : List Nat).flatMap fun k =>
            if subHasCvar S R a b c k then
              let nv : SLit := (false, .chC (d5 k) a b c)
              (if mn0 sb sc < k - 1 then [[nv, capGeLit b c (d4 (k - 1)) true]] else []) ++
              (if k ≤ 3 && mx0 sb sc ≥ k then [[nv, capGeLit b c (d4 k) false]] else [])
            else []
          let uBds := ([3, 4, 5, 6] : List Nat).flatMap fun k =>
            if subHasUvar S R a b c k then
              let nv : SLit := (false, .chU (d7 k) a b c)
              (if mn1 sb sc < k - 1 then [[nv, cupGeLit b c (d6 (k - 1)) true]] else []) ++
              (if k ≤ 5 && mx1 sb sc ≥ k then [[nv, cupGeLit b c (d6 k) false]] else [])
            else []
          let c3 :=
            if subHasCvar S R a b c 3 then
              let l1 := if mx0 sa sb ≥ 2 then [capGeLit a b ⟨2, by decide⟩ true] else []
              let l2 := if mx0 sb sc ≥ 3 then [capGeLit b c ⟨3, by decide⟩ true] else []
              [preB ++ [o, (true, .chC ⟨3, by decide⟩ a b c)] ++ l1 ++ l2]
            else []
          let u3 :=
            if subHasUvar S R a b c 3 then
              let l1 := if mx1 sa sb ≥ 2 then [cupGeLit a b ⟨2, by decide⟩ true] else []
              let l2 := if mx1 sb sc ≥ 3 then [cupGeLit b c ⟨3, by decide⟩ true] else []
              [preB ++ [o.neg, (true, .chU ⟨3, by decide⟩ a b c)] ++ l1 ++ l2]
            else []
          cBds ++ uBds ++ c3 ++ u3
      trans ++ capG ++ cupG ++ chainCls
  else []

def subQuadClausesAt (S : List (Fin 56)) (R : ReachTables (subArr S).size) (a b c d : Fin 56) : List (List SLit) :=
  let sa := subState S a; let sb := subState S b; let sc := subState S c; let sd := subState S d
  if can sa sb && c ≠ a && can sb sc && can sa sc && can sc sd &&
     d ≠ a && d ≠ b && can sa sd && can sb sd then
    let preS := [(befLit a b).neg, (befLit b c).neg, (befLit c d).neg]
    let t0 := oriLit a b c; let t1 := oriLit a b d; let t2 := oriLit a c d; let t3 := oriLit b c d
    let sigCls := bad4.map fun pat =>
      preS ++ [flipIf pat.1 t0, flipIf pat.2.1 t1, flipIf pat.2.2.1 t2, flipIf pat.2.2.2 t3]
    let chCls :=
      if !isStart (prof sa) then []
      else
        let o := oriLit b c d
        let cStep :=
          if subHasCvar S R a b c 3 && subHasCvar S R a c d 4 then
            [[(false, .chC ⟨3, by decide⟩ a b c), (befLit c d).neg, o, (true, .chC ⟨4, by decide⟩ a c d)]]
          else []
        let uSteps := ([3, 4, 5] : List Nat).flatMap fun k =>
          if hk : 3 ≤ k ∧ k ≤ 5 then
            if subHasUvar S R a b c k && subHasUvar S R a c d (k + 1) then
              let extra := if k + 1 ≤ 5 && mx1 sc sd ≥ k + 1 then [cupGeLit c d (d6 (k + 1)) true] else []
              [[(false, .chU ⟨k, by omega⟩ a b c), (befLit c d).neg, o.neg,
                (true, .chU ⟨k + 1, by omega⟩ a c d)] ++ extra]
            else []
          else []
        cStep ++ uSteps
    sigCls ++ chCls
  else []

def subHasCE (S : List (Fin 56)) (R : ReachTables (subArr S).size) (p q : Fin 56) : Bool :=
  let idxs := subIdxList S
  let sp := subState S p; let sq := subState S q
  R.getJoint p.val q.val && can sp sq &&
    idxs.any fun u =>
      let su := subState S u
      can sp su && q ≠ p && can su sq && subHasCvar S R p u q 4

def subHasUE (S : List (Fin 56)) (R : ReachTables (subArr S).size) (p q : Fin 56) : Bool :=
  let idxs := subIdxList S
  let sp := subState S p; let sq := subState S q
  R.getJoint p.val q.val && can sp sq &&
    idxs.any fun u =>
      let su := subState S u
      can sp su && q ≠ p && can su sq && subHasUvar S R p u q 6

def subEndpointClauses (S : List (Fin 56)) (R : ReachTables (subArr S).size) : List (List SLit) :=
  let idxs := subIdxList S
  let links := idxs.flatMap fun p => idxs.flatMap fun u => idxs.flatMap fun q =>
    let sp := subState S p; let su := subState S u; let sq := subState S q
    if can sp su && q ≠ p && can su sq && can sp sq && R.getJoint p.val q.val then
      (if subHasCvar S R p u q 4 then [[(false, .chC ⟨4, by decide⟩ p u q), (true, .ce p q)]] else []) ++
      (if subHasUvar S R p u q 6 then [[(false, .chU ⟨6, by decide⟩ p u q), (true, .ue p q)]] else [])
    else []
  let excl := idxs.flatMap fun p => idxs.flatMap fun q =>
    if subHasCE S R p q && subHasUE S R p q then
      [[(false, .ce p q), (false, .ue p q)]]
    else []
  links ++ excl

/-- Complete structured clause list matching `sub_diag.cpp` lines 180-325. -/
def subClauses (S : List (Fin 56)) : List (List SLit) :=
  let idxs := subIdxList S
  let R := subReach S
  (idxs.flatMap fun u => idxs.flatMap fun v => subPairClausesAt S u v) ++
  (idxs.flatMap fun i => idxs.flatMap fun j => subMonoClausesAt i j) ++
  (idxs.flatMap fun a => idxs.flatMap fun b => idxs.flatMap fun c => subTtClausesAt S a b c) ++
  (idxs.flatMap fun a => idxs.flatMap fun b => idxs.flatMap fun c => subTripleClausesAt S R a b c) ++
  (idxs.flatMap fun a => idxs.flatMap fun b => idxs.flatMap fun c => idxs.flatMap fun d =>
    subQuadClausesAt S R a b c d) ++
  subEndpointClauses S R

def subCnf (S : List (Fin 56)) : List (List Int) :=
  (subClauses S).map (subToDimacs S)

def subCnfFast (S : List (Fin 56)) : List (List Int) :=
  let vm := subVarMap S
  let nv := subNumVars S
  (subClauses S).map fun cl => cl.map fun l =>
    let n : Int := (numWith vm nv l.2 : Int)
    if l.1 then n else -n

theorem subCnfFast_eq (S : List (Fin 56)) : subCnfFast S = subCnf S := rfl

/-! ### Symbolic model transfer for `subCnf S` -/

theorem subNum_pos (S : List (Fin 56)) (a : Atom) : 0 < subNum S a := by
  unfold subNum
  dsimp only
  split
  · omega
  · rename_i h
    have hne : (subVarMap S).getD a.code 0 ≠ 0 := fun h0 => h (by simp [h0])
    omega

def subDecodeNum (S : List (Fin 56)) (m : Atom → Bool) (k : Nat) : Bool :=
  if k ≤ subNumVars S then
    m (Atom.ofCode (EncB.decode (subNumList S) k))
  else
    m (Atom.ofCode (k - (subNumVars S + 1)))

theorem subDecodeNum_num (S : List (Fin 56)) (m : Atom → Bool) (a : Atom) :
    subDecodeNum S m (subNum S a) = m a := by
  have hvm : (subVarMap S).getD a.code 0 = (EncB.numberMap (subNumList S)).getD a.code 0 := rfl
  unfold subNum
  dsimp only
  rw [hvm]
  by_cases hmem : a.code ∈ subNumList S
  · have hle := EncB.numberMap_getD_le hmem
    have hnz : ((EncB.numberMap (subNumList S)).getD a.code 0 == 0) = false := by
      simp only [beq_eq_false_iff_ne]; omega
    rw [hnz, if_neg (by decide)]
    unfold subDecodeNum subNumVars
    rw [if_pos hle.2, EncB.decode_numberMap hmem, ofCode_code]
  · have hz := numberMap_getD_not_mem hmem
    rw [hz, if_pos (by decide)]
    unfold subDecodeNum
    rw [if_neg (by omega)]
    have hsub : subNumVars S + 1 + a.code - (subNumVars S + 1) = a.code := by omega
    rw [hsub, ofCode_code]

theorem sub_litSat_toDimacsLit (S : List (Fin 56)) (m : Atom → Bool) (l : SLit) (h : m l.2 = l.1) :
    EncB.LitSat (subDecodeNum S m) (subToDimacsLit S l) := by
  have hp := subNum_pos S l.2
  have hd := subDecodeNum_num S m l.2
  unfold subToDimacsLit EncB.LitSat
  cases hb : l.1
  · simp only [Bool.false_eq_true, if_false]
    right
    refine ⟨?_, ?_⟩
    · have : (0 : Int) < (subNum S l.2 : Int) := Int.natCast_pos.2 hp
      omega
    · have hna : (-(subNum S l.2 : Int)).natAbs = subNum S l.2 := by
        rw [Int.natAbs_neg]; exact Int.natAbs_natCast _
      rw [hna, hd, h, hb]
  · simp only [if_true]
    left
    refine ⟨Int.natCast_pos.2 hp, ?_⟩
    have hna : ((subNum S l.2 : Int)).natAbs = subNum S l.2 := Int.natAbs_natCast _
    rw [hna, hd, h, hb]

theorem sub_dimacsSat_of_holds (S : List (Fin 56)) (m : Atom → Bool)
    (hF : ∀ cl ∈ subClauses S, ∃ l ∈ cl, m l.2 = l.1) :
    EncB.DimacsSat (subCnf S) (subDecodeNum S m) := by
  intro cl hcl
  obtain ⟨s, hs, rfl⟩ := List.mem_map.1 hcl
  obtain ⟨l, hl, hml⟩ := hF s hs
  exact ⟨subToDimacsLit S l, List.mem_map_of_mem hl, sub_litSat_toDimacsLit S m l hml⟩

end N857Enc
