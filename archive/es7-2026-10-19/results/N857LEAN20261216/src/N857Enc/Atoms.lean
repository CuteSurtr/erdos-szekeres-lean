import EncB.Dimacs
import N857Enc.States

/-!
# N857Enc.Atoms: atoms, injective codes, exact `lazymono_diag.cpp` numbering, and model transfer (Std-only)
-/

namespace N857Enc

/-- Structured Boolean atoms of `lazymono_diag.cpp` (for `CA = 3, CB = 5, N = 56`). -/
inductive Atom where
  | sel (s : Fin 56)
  | bef (i j : Fin 56)
  | capGe (i j : Fin 56) (k : Fin 4)
  | cupGe (i j : Fin 56) (k : Fin 6)
  | ori (a b c : Fin 56)
  | cw (t : Fin 56) (ca : Fin 4) (cb : Fin 6) (s : Fin 56)
  | chC (k : Fin 5) (a b c : Fin 56)
  | chU (k : Fin 7) (a b c : Fin 56)
  | ce (p q : Fin 56)
  | ue (p q : Fin 56)
  | sc (i : Fin 54) (j : Fin 55)
  deriving DecidableEq, Repr

/-- Signed literal `(polarity, atom)`. -/
abbrev SLit := Bool × Atom

def SLit.neg (l : SLit) : SLit := (!l.1, l.2)

def selLit (s : Fin 56) (pol : Bool := true) : SLit := (pol, .sel s)

def befLit (u v : Fin 56) : SLit :=
  if u.val < v.val then (true, .bef u v) else (false, .bef v u)

def capGeLit (u v : Fin 56) (k : Fin 4) (pol : Bool := true) : SLit :=
  if u.val < v.val then (pol, .capGe u v k) else (pol, .capGe v u k)

def cupGeLit (u v : Fin 56) (k : Fin 6) (pol : Bool := true) : SLit :=
  if u.val < v.val then (pol, .cupGe u v k) else (pol, .cupGe v u k)

def oriLit (a b c : Fin 56) : SLit :=
  if a.val < b.val then
    if b.val < c.val then (true, .ori a b c)
    else if a.val < c.val then (false, .ori a c b)
    else (true, .ori c a b)
  else
    if a.val < c.val then (false, .ori b a c)
    else if b.val < c.val then (true, .ori b c a)
    else (false, .ori c b a)

/-! ### Injective natural codes (< 2,402,066) -/

def d56 (x : Nat) : Fin 56 := ⟨x % 56, Nat.mod_lt _ (by decide)⟩
def d54 (x : Nat) : Fin 54 := ⟨x % 54, Nat.mod_lt _ (by decide)⟩
def d55 (x : Nat) : Fin 55 := ⟨x % 55, Nat.mod_lt _ (by decide)⟩
def d4 (x : Nat) : Fin 4 := ⟨x % 4, Nat.mod_lt _ (by decide)⟩
def d5 (x : Nat) : Fin 5 := ⟨x % 5, Nat.mod_lt _ (by decide)⟩
def d6 (x : Nat) : Fin 6 := ⟨x % 6, Nat.mod_lt _ (by decide)⟩
def d7 (x : Nat) : Fin 7 := ⟨x % 7, Nat.mod_lt _ (by decide)⟩

def Atom.code : Atom → Nat
  | .sel s => s.val
  | .bef i j => 56 + i.val * 56 + j.val
  | .capGe i j k => 3192 + (i.val * 56 + j.val) * 4 + k.val
  | .cupGe i j k => 15736 + (i.val * 56 + j.val) * 6 + k.val
  | .ori a b c => 34552 + (a.val * 56 + b.val) * 56 + c.val
  | .cw t ca cb s => 210168 + ((t.val * 4 + ca.val) * 6 + cb.val) * 56 + s.val
  | .chC k a b c => 285432 + ((k.val * 56 + a.val) * 56 + b.val) * 56 + c.val
  | .chU k a b c => 1163512 + ((k.val * 56 + a.val) * 56 + b.val) * 56 + c.val
  | .ce p q => 2392824 + p.val * 56 + q.val
  | .ue p q => 2395960 + p.val * 56 + q.val
  | .sc i j => 2399096 + i.val * 55 + j.val

def Atom.ofCode (x : Nat) : Atom :=
  if x < 56 then .sel (d56 x)
  else if x < 3192 then
    let r := x - 56; .bef (d56 (r / 56)) (d56 r)
  else if x < 15736 then
    let r := x - 3192; let p := r / 4; .capGe (d56 (p / 56)) (d56 p) (d4 r)
  else if x < 34552 then
    let r := x - 15736; let p := r / 6; .cupGe (d56 (p / 56)) (d56 p) (d6 r)
  else if x < 210168 then
    let r := x - 34552; let p := r / 56; .ori (d56 (p / 56)) (d56 p) (d56 r)
  else if x < 285432 then
    let r := x - 210168; let p := r / 56; let q := p / 6; .cw (d56 (q / 4)) (d4 q) (d6 p) (d56 r)
  else if x < 1163512 then
    let r := x - 285432; let p := r / 56; let q := p / 56; .chC (d5 (q / 56)) (d56 q) (d56 p) (d56 r)
  else if x < 2392824 then
    let r := x - 1163512; let p := r / 56; let q := p / 56; .chU (d7 (q / 56)) (d56 q) (d56 p) (d56 r)
  else if x < 2395960 then
    let r := x - 2392824; .ce (d56 (r / 56)) (d56 r)
  else if x < 2399096 then
    let r := x - 2395960; .ue (d56 (r / 56)) (d56 r)
  else
    let r := x - 2399096; .sc (d54 (r / 55)) (d55 r)

set_option maxRecDepth 8000 in
theorem ofCode_code (a : Atom) : Atom.ofCode a.code = a := by
  cases a with
  | sel s =>
    have hs := s.isLt
    have hc : (Atom.sel s).code = s.val := rfl
    unfold Atom.ofCode d56
    rw [hc, if_pos (by omega)]
    simp only [Atom.sel.injEq, Fin.ext_iff]
    omega
  | bef i j =>
    have hi := i.isLt; have hj := j.isLt
    have hc : (Atom.bef i j).code = 56 + i.val * 56 + j.val := rfl
    unfold Atom.ofCode d56
    rw [hc, if_neg (by omega), if_pos (by omega)]
    simp only [Atom.bef.injEq, Fin.ext_iff]
    refine ⟨?_, ?_⟩ <;> omega
  | capGe i j k =>
    have hi := i.isLt; have hj := j.isLt; have hk := k.isLt
    have hc : (Atom.capGe i j k).code = 3192 + (i.val * 56 + j.val) * 4 + k.val := rfl
    unfold Atom.ofCode d56 d4
    rw [hc, if_neg (by omega), if_neg (by omega), if_pos (by omega)]
    simp only [Atom.capGe.injEq, Fin.ext_iff]
    refine ⟨?_, ?_, ?_⟩ <;> omega
  | cupGe i j k =>
    have hi := i.isLt; have hj := j.isLt; have hk := k.isLt
    have hc : (Atom.cupGe i j k).code = 15736 + (i.val * 56 + j.val) * 6 + k.val := rfl
    unfold Atom.ofCode d56 d6
    rw [hc, if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega)]
    simp only [Atom.cupGe.injEq, Fin.ext_iff]
    refine ⟨?_, ?_, ?_⟩ <;> omega
  | ori a b c =>
    have ha := a.isLt; have hb := b.isLt; have hc' := c.isLt
    have hc : (Atom.ori a b c).code = 34552 + (a.val * 56 + b.val) * 56 + c.val := rfl
    unfold Atom.ofCode d56
    rw [hc, if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega)]
    simp only [Atom.ori.injEq, Fin.ext_iff]
    refine ⟨?_, ?_, ?_⟩ <;> omega
  | cw t ca cb s =>
    have ht := t.isLt; have hca := ca.isLt; have hcb := cb.isLt; have hs := s.isLt
    have hc : (Atom.cw t ca cb s).code = 210168 + ((t.val * 4 + ca.val) * 6 + cb.val) * 56 + s.val := rfl
    unfold Atom.ofCode d56 d4 d6
    rw [hc, if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega)]
    simp only [Atom.cw.injEq, Fin.ext_iff]
    refine ⟨?_, ?_, ?_, ?_⟩ <;> omega
  | chC k a b c =>
    have hk := k.isLt; have ha := a.isLt; have hb := b.isLt; have hc' := c.isLt
    have hc : (Atom.chC k a b c).code = 285432 + ((k.val * 56 + a.val) * 56 + b.val) * 56 + c.val := rfl
    unfold Atom.ofCode d56 d5
    rw [hc, if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega)]
    simp only [Atom.chC.injEq, Fin.ext_iff]
    refine ⟨?_, ?_, ?_, ?_⟩ <;> omega
  | chU k a b c =>
    have hk := k.isLt; have ha := a.isLt; have hb := b.isLt; have hc' := c.isLt
    have hc : (Atom.chU k a b c).code = 1163512 + ((k.val * 56 + a.val) * 56 + b.val) * 56 + c.val := rfl
    unfold Atom.ofCode d56 d7
    rw [hc, if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega)]
    simp only [Atom.chU.injEq, Fin.ext_iff]
    refine ⟨?_, ?_, ?_, ?_⟩ <;> omega
  | ce p q =>
    have hp := p.isLt; have hq := q.isLt
    have hc : (Atom.ce p q).code = 2392824 + p.val * 56 + q.val := rfl
    unfold Atom.ofCode d56
    rw [hc, if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega)]
    simp only [Atom.ce.injEq, Fin.ext_iff]
    refine ⟨?_, ?_⟩ <;> omega
  | ue p q =>
    have hp := p.isLt; have hq := q.isLt
    have hc : (Atom.ue p q).code = 2395960 + p.val * 56 + q.val := rfl
    unfold Atom.ofCode d56
    rw [hc, if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega)]
    simp only [Atom.ue.injEq, Fin.ext_iff]
    refine ⟨?_, ?_⟩ <;> omega
  | sc i j =>
    have hi := i.isLt; have hj := j.isLt
    have hc : (Atom.sc i j).code = 2399096 + i.val * 55 + j.val := rfl
    unfold Atom.ofCode d54 d55
    rw [hc, if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]
    simp only [Atom.sc.injEq, Fin.ext_iff]
    refine ⟨?_, ?_⟩ <;> omega

/-! ### Exact `lazymono_diag.cpp` variable allocation order -/

def hasCvar (a b c : Fin 56) (k : Nat) : Bool :=
  isStart (prof a) && can a b && can b c && can a c && decide (c ≠ a) &&
  decide (3 ≤ k ∧ k ≤ 4) &&
  reach56.getCap a.val (k - 1) b.val && reach56.getCap a.val k c.val && hasCapF b c (k - 1)

def hasUvar (a b c : Fin 56) (k : Nat) : Bool :=
  isStart (prof a) && can a b && can b c && can a c && decide (c ≠ a) &&
  decide (3 ≤ k ∧ k ≤ 6) &&
  reach56.getCup a.val (k - 1) b.val && reach56.getCup a.val k c.val && hasCupF b c (k - 1)

def isOuterCorner (t : Fin 56) (a : Nat) : Bool :=
  let p := prof t
  let b := p.col a
  decide (a < 3 ∧ b > 0 ∧ !(a + 1 < 3 ∧ p.col (a + 1) == b))

def allocAtoms (Lstop : Nat) : List Atom := Id.run do
  let mut out : Array Atom := #[]
  -- 1. sel[0..55]
  for s in fr56 do out := out.push (.sel s)
  -- 2. bef[i][j] for i < j
  for i in fr56 do
    for j in fr56 do
      if i.val < j.val then out := out.push (.bef i j)
  -- 3. capge[i][j][2..3], cupge[i][j][2..5] per i < j
  for i in fr56 do
    for j in fr56 do
      if i.val < j.val then
        out := out.push (.capGe i j ⟨2, by decide⟩)
        out := out.push (.capGe i j ⟨3, by decide⟩)
        out := out.push (.cupGe i j ⟨2, by decide⟩)
        out := out.push (.cupGe i j ⟨3, by decide⟩)
        out := out.push (.cupGe i j ⟨4, by decide⟩)
        out := out.push (.cupGe i j ⟨5, by decide⟩)
  -- 4. oriVar[a,b,c] for a < b < c
  for a in fr56 do
    for b in fr56 do
      if a.val < b.val then
        for c in fr56 do
          if b.val < c.val then out := out.push (.ori a b c)
  -- 5. Corner attainment witnesses w (lazymono_diag.cpp lines 245-267)
  for t in fr56 do
    if t.val ≥ 1 then
      let pt := prof t
      for a in [:3] do
        let b := pt.col a
        if b > 0 && !(a + 1 < 3 && pt.col (a + 1) == b) then
          let ca : Fin 4 := ⟨(a + 1) % 4, Nat.mod_lt _ (by decide)⟩
          let cb : Fin 6 := ⟨b % 6, Nat.mod_lt _ (by decide)⟩
          for s in fr56 do
            if s ≠ t && can s t && domRef (prof s) pt (a + 1) b then
              out := out.push (.cw t ca cb s)
  -- 6. Cvar[3..4] and Uvar[3..6] per triple (lazymono_diag.cpp lines 279-316)
  for a in fr56 do
    for b in fr56 do
      if can a b then
        for c in fr56 do
          if c ≠ a && can b c && can a c && isStart (prof a) then
            for k in [3:5] do
              if reach56.getCap a.val (k - 1) b.val && reach56.getCap a.val k c.val && hasCapF b c (k - 1) then
                out := out.push (.chC ⟨k % 5, Nat.mod_lt _ (by decide)⟩ a b c)
            for k in [3:7] do
              if reach56.getCup a.val (k - 1) b.val && reach56.getCup a.val k c.val && hasCupF b c (k - 1) then
                out := out.push (.chU ⟨k % 7, Nat.mod_lt _ (by decide)⟩ a b c)
  -- 7. CE[p][q] and UE[p][q] on first occurrence (lazymono_diag.cpp lines 332-339)
  let mut ceSeen := Array.replicate (56 * 56) false
  let mut ueSeen := Array.replicate (56 * 56) false
  for a in fr56 do
    for b in fr56 do
      if can a b then
        for c in fr56 do
          if c ≠ a && can b c && can a c && reach56.getJoint a.val c.val then
            if hasCvar a b c 4 && !ceSeen.getD (a.val * 56 + c.val) false then
              ceSeen := ceSeen.setIfInBounds (a.val * 56 + c.val) true
              out := out.push (.ce a c)
            if hasUvar a b c 6 && !ueSeen.getD (a.val * 56 + c.val) false then
              ueSeen := ueSeen.setIfInBounds (a.val * 56 + c.val) true
              out := out.push (.ue a c)
  -- 8. Sinz sequential counter sc[i][j] (lazymono_diag.cpp lines 366-369)
  let kmax := min 54 (Lstop + 1)
  for i in [:54] do
    let lim := min (i + 1) kmax
    for j in [1:lim + 1] do
      out := out.push (.sc ⟨i % 54, Nat.mod_lt _ (by decide)⟩ ⟨j % 55, Nat.mod_lt _ (by decide)⟩)
  out.toList

def dedupCodes (codes : List Nat) : List Nat := Id.run do
  let maxC := codes.foldl max 0
  let mut seen := Array.replicate (maxC + 1) false
  let mut out : Array Nat := #[]
  for x in codes do
    if !seen.getD x false then
      seen := seen.setIfInBounds x true
      out := out.push x
  out.toList

@[irreducible] def numList (Lstop : Nat) : List Nat :=
  dedupCodes ((allocAtoms Lstop).map Atom.code)

@[irreducible] def varMap (Lstop : Nat) : Array Nat :=
  EncB.numberMap (numList Lstop)

def numVars (Lstop : Nat) : Nat := (numList Lstop).length

/-- Variable number of `a`: `1..numVars Lstop` for allocated atoms, shifted by `numVars + 1` otherwise. -/
def numWith (vm : Array Nat) (nv : Nat) (a : Atom) : Nat :=
  let v := vm.getD a.code 0
  if v == 0 then nv + 1 + a.code else v

def num (Lstop : Nat) (a : Atom) : Nat :=
  numWith (varMap Lstop) (numVars Lstop) a

def toDimacsLit (Lstop : Nat) (l : SLit) : Int :=
  let n : Int := (num Lstop l.2 : Int)
  if l.1 then n else -n

def toDimacs (Lstop : Nat) (cl : List SLit) : List Int :=
  cl.map (toDimacsLit Lstop)

def toDimacsFast (Lstop : Nat) (cls : List (List SLit)) : List (List Int) :=
  let vm := varMap Lstop
  let nv := numVars Lstop
  cls.map fun cl => cl.map fun l =>
    let n : Int := (numWith vm nv l.2 : Int)
    if l.1 then n else -n

theorem toDimacsFast_eq (Lstop : Nat) (cls : List (List SLit)) :
    toDimacsFast Lstop cls = cls.map (toDimacs Lstop) := rfl

/-! ### Symbolic model transfer (never evaluates `varMap` in the kernel!) -/

theorem num_pos (Lstop : Nat) (a : Atom) : 0 < num Lstop a := by
  unfold num numWith
  dsimp only
  split
  · omega
  · rename_i h
    have hne : (varMap Lstop).getD a.code 0 ≠ 0 := by
      intro h0; exact h (by simp [h0])
    omega

/-- Given any meaning `m : Atom → Bool`, build a DIMACS assignment `Nat → Bool` matching `m` on every atom. -/
def decodeNum (Lstop : Nat) (m : Atom → Bool) (k : Nat) : Bool :=
  if k ≤ numVars Lstop then
    m (Atom.ofCode (EncB.decode (numList Lstop) k))
  else
    m (Atom.ofCode (k - (numVars Lstop + 1)))

theorem numberMap_getD_not_mem {l : List Nat} {v : Nat} (h : v ∉ l) :
    (EncB.numberMap l).getD v 0 = 0 := by
  have hb : ∀ x ∈ l, x < (Array.replicate (l.foldl max 0 + 1) 0).size := by
    intro x hx
    simp only [Array.size_replicate]
    exact Nat.lt_succ_of_le ((EncB.le_foldl_max l 0).2 x hx)
  have := EncB.numberStep_foldl v l _ 1 Nat.one_pos hb
  rw [EncB.getD_replicate] at this
  simp only [EncB.numberMap, this, ne_eq, not_true_eq_false, if_false, if_neg h]

theorem decodeNum_num (Lstop : Nat) (m : Atom → Bool) (a : Atom) :
    decodeNum Lstop m (num Lstop a) = m a := by
  have hvm : (varMap Lstop).getD a.code 0 = (EncB.numberMap (numList Lstop)).getD a.code 0 := by
    unfold varMap; rfl
  unfold num numWith
  dsimp only
  rw [hvm]
  by_cases hmem : a.code ∈ numList Lstop
  · have hle := EncB.numberMap_getD_le hmem
    have hnz : ((EncB.numberMap (numList Lstop)).getD a.code 0 == 0) = false := by
      simp only [beq_eq_false_iff_ne]; omega
    rw [hnz, if_neg (by decide)]
    unfold decodeNum numVars
    rw [if_pos hle.2, EncB.decode_numberMap hmem, ofCode_code]
  · have hz := numberMap_getD_not_mem hmem
    rw [hz, if_pos (by decide)]
    unfold decodeNum
    rw [if_neg (by omega)]
    have hsub : numVars Lstop + 1 + a.code - (numVars Lstop + 1) = a.code := by omega
    rw [hsub, ofCode_code]

theorem litSat_toDimacsLit (Lstop : Nat) (m : Atom → Bool) (l : SLit) (h : m l.2 = l.1) :
    EncB.LitSat (decodeNum Lstop m) (toDimacsLit Lstop l) := by
  have hp := num_pos Lstop l.2
  have hd := decodeNum_num Lstop m l.2
  unfold toDimacsLit EncB.LitSat
  cases hb : l.1
  · simp only [Bool.false_eq_true, if_false]
    right
    refine ⟨?_, ?_⟩
    · have : (0 : Int) < (num Lstop l.2 : Int) := Int.natCast_pos.2 hp
      omega
    · have hna : (-(num Lstop l.2 : Int)).natAbs = num Lstop l.2 := by
        rw [Int.natAbs_neg]; exact Int.natAbs_natCast _
      rw [hna, hd, h, hb]
  · simp only [if_true]
    left
    refine ⟨Int.natCast_pos.2 hp, ?_⟩
    have hna : ((num Lstop l.2 : Int)).natAbs = num Lstop l.2 := Int.natAbs_natCast _
    rw [hna, hd, h, hb]

theorem dimacsSat_of_holds (Lstop : Nat) (m : Atom → Bool) (F : List (List SLit))
    (hF : ∀ cl ∈ F, ∃ l ∈ cl, m l.2 = l.1) :
    EncB.DimacsSat (F.map (toDimacs Lstop)) (decodeNum Lstop m) := by
  intro cl hcl
  obtain ⟨s, hs, rfl⟩ := List.mem_map.1 hcl
  obtain ⟨l, hl, hml⟩ := hF s hs
  exact ⟨toDimacsLit Lstop l, List.mem_map_of_mem hl, litSat_toDimacsLit Lstop m l hml⟩

end N857Enc
