import EncB.Satisfiable
import EncB4.CutData
import EncB4.CutOk

/-!
# Fast descriptors of the clauses of `EncB 4 7 8 + cuts` (Std-only)

Each formula clause used in the refutation is identified by a 7-tuple `(f, p0, p1, p2, p3, p4, p5)` with every
entry `< 64`:
- `f = 0`: ψ-order transitivity (`p0 ∈ {0, 1}`, `1 ≤ p1 < p2 < p3 < 8`).
- `f = 1`: angular unit clause for triple `(p0, p1, p2)` (`p0, p1, p2 < 32`, distinct).
- `f = 2`: angular conditional clause for triple `(p0, p1, p2)` and rank permutation index `p3`.
- `f = 3`: nesting unit clause `(p0, 0), (p0, 1), (p1, p2)` (`p0 < p1 < 8`, `p2 < 4`).
- `f = 4`: chain base clause for pivot `p0 < 8` and labels `p1, p2 ∈ Q_{p0}`.
- `f = 5`: chain extension (`p1 < 5`) or closing (`p1 = 5`) clause for pivot `p0 < 8`, level `2 ≤ p1 ≤ 5`,
  and labels `p2, p3, p4 ∈ Q_{p0}`.
- `f = 6`: Grassmann–Plücker cut `Cut.gp p0 p1 p2 p3 p4 p5` checked directly via `gpOk` and `olit4`.
- `f = 7`: biquadratic final polynomial cut `Cut.bq (bqData.getD p0 [])` (`p0 < 6`), checked via `EncB4.CutOk.cuts_ok`
  and `olit4` (avoiding `EncB.olit` and `dedupI` in the kernel).

`olit4` computes the canonical orbit code and parity directly on `Nat < 32` without lists or `insSort`, making
kernel evaluation of `formOk` orders of magnitude faster while proving direct semantic soundness (`olit4_sound`)
from `EncB.chi_rotBy` and `EncB.chi_perm3`.
-/

namespace Four
open EncB EncB.Cut4

/-- Rotate a label code `x < 32` by `s` sectors (mod 4). -/
@[reducible] def rot4 (s x : Nat) : Nat := (x / 4) * 4 + (x % 4 + s) % 4

theorem rot4_lt32 {s x : Nat} (hx : x < 32) : rot4 s x < 32 := by
  unfold rot4
  have h1 : (x % 4 + s) % 4 < 4 := Nat.mod_lt _ (by decide)
  omega

theorem ptOfCode_rot4 (s x : Nat) : ptOfCode 4 (rot4 s x) = rotBy 4 s (ptOfCode 4 x) := by
  unfold ptOfCode rot4 rotBy
  have h1 : (x % 4 + s) % 4 < 4 := Nat.mod_lt _ (by decide)
  apply Prod.ext <;> omega

theorem rot4_ne {s x y : Nat} (h : x ≠ y) : rot4 s x ≠ rot4 s y := by
  intro he
  have hpt : rotBy 4 s (ptOfCode 4 x) = rotBy 4 s (ptOfCode 4 y) := by
    rw [← ptOfCode_rot4, ← ptOfCode_rot4, he]
  have hxy := Orbit.rotBy_inj (m := 4) (s := s) (Nat.mod_lt x (by decide)) (Nat.mod_lt y (by decide)) hpt
  simp only [ptOfCode, Prod.mk.injEq] at hxy
  omega

/-- Sort three `Nat`s into `(packed_triCode, isEvenPerm)`. -/
@[reducible] def sort3 (x y z : Nat) : Nat × Bool :=
  bif Nat.ble x y then
    bif Nat.ble y z then (((x * 32 + y) * 32 + z), true)
    else bif Nat.ble x z then (((x * 32 + z) * 32 + y), false)
    else (((z * 32 + x) * 32 + y), true)
  else
    bif Nat.ble x z then (((y * 32 + x) * 32 + z), false)
    else bif Nat.ble y z then (((y * 32 + z) * 32 + x), true)
    else (((z * 32 + y) * 32 + x), false)

/-- Pick the smaller `triCode` among two `(triCode, isEven)` pairs. -/
@[reducible] def pickMin (p q : Nat × Bool) : Nat × Bool :=
  bif Nat.ble p.1 q.1 then p else q

/-- Signed code literal from `(triCode, isEven)`. -/
@[reducible] def litOfPair (p : Nat × Bool) : Int :=
  bif p.2 then ((73 + p.1 : Nat) : Int) else -((73 + p.1 : Nat) : Int)

/-- Fast orientation literal for three distinct label codes `a b c < 32` (exact match to `EncB.olit 4 (orbVarC 4 8)`). -/
@[reducible] def olit4 (a b c : Nat) : Int :=
  let s0 := (4 - a % 4) % 4
  let s1 := (4 - b % 4) % 4
  let s2 := (4 - c % 4) % 4
  let r0 := sort3 (rot4 s0 a) (rot4 s0 b) (rot4 s0 c)
  let r1 := sort3 (rot4 s1 a) (rot4 s1 b) (rot4 s1 c)
  let r2 := sort3 (rot4 s2 a) (rot4 s2 b) (rot4 s2 c)
  litOfPair (pickMin (pickMin r0 r1) r2)

theorem ptOk_of_lt32 {x : Nat} (h : x < 32) : PtOk 4 8 (ptOfCode 4 x) := by
  simp only [PtOk, ptOfCode]
  omega

theorem ptOfCode_ne {x y : Nat} (h : x ≠ y) : ptOfCode 4 x ≠ ptOfCode 4 y := by
  intro he
  simp only [ptOfCode, Prod.mk.injEq] at he
  omega

theorem ptCode_ptOfCode (x : Nat) : ptCode 4 (ptOfCode 4 x) = x := by
  unfold ptCode ptOfCode
  omega

theorem orbCode_ptOfCode (u v w : Nat) :
    orbCode 4 8 [ptOfCode 4 u, ptOfCode 4 v, ptOfCode 4 w] = 73 + ((u * 32 + v) * 32 + w) := by
  simp only [orbCode, oBase, triCode, ptCode_ptOfCode]

theorem litOfPair_ne_zero (p : Nat × Bool) : litOfPair p ≠ 0 := by
  unfold litOfPair
  cases p.2 <;> simp <;> omega

theorem litOfPerm_sound (M : Model 4 7 8) {x y z u v w : Nat} {sg : Bool}
    (hx : x < 32) (hy : y < 32) (hz : z < 32) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (s : List Nat) (hs : s.Perm [0, 1, 2])
    (hu : [x, y, z].getD (s.getD 0 0) 0 = u)
    (hv : [x, y, z].getD (s.getD 1 0) 0 = v)
    (hw : [x, y, z].getD (s.getD 2 0) 0 = w)
    (hsg : sg = decide (permSign s > 0)) :
    CodeLitHolds M.τc (litOfPair ((u * 32 + v) * 32 + w, sg)) ↔
      M.chi (ptOfCode 4 x) (ptOfCode 4 y) (ptOfCode 4 z) = true := by
  have hPx := ptOk_of_lt32 hx
  have hPy := ptOk_of_lt32 hy
  have hPz := ptOk_of_lt32 hz
  have hdist : Distinct3 (ptOfCode 4 x) (ptOfCode 4 y) (ptOfCode 4 z) :=
    ⟨ptOfCode_ne hxy, ptOfCode_ne hxz, ptOfCode_ne hyz⟩
  have hp := chi_perm3 M hPx hPy hPz hdist hs
  have hpt : ∀ k, [ptOfCode 4 x, ptOfCode 4 y, ptOfCode 4 z].getD k (0, 0) = ptOfCode 4 ([x, y, z].getD k 0) := by
    intro k; cases k with
    | zero => rfl
    | succ k => cases k with
      | zero => rfl
      | succ k => cases k with
        | zero => rfl
        | succ _ => simp [List.getD, ptOfCode]
  rw [hpt, hpt, hpt, hu, hv, hw] at hp
  have hu32 : u < 32 := by rcases perm012_cases hs with rfl | rfl | rfl | rfl | rfl | rfl <;> simp at hu <;> omega
  have hv32 : v < 32 := by rcases perm012_cases hs with rfl | rfl | rfl | rfl | rfl | rfl <;> simp at hv <;> omega
  have hw32 : w < 32 := by rcases perm012_cases hs with rfl | rfl | rfl | rfl | rfl | rfl <;> simp at hw <;> omega
  have ho := holds_orb M (ptOk_of_lt32 hu32) (ptOk_of_lt32 hv32) (ptOk_of_lt32 hw32)
  rw [orbCode_ptOfCode] at ho
  rw [hsg]
  unfold litOfPair
  by_cases hpos : permSign s > 0
  · simp only [hpos, decide_true, cond_true]
    rw [ho, hp, if_pos hpos]
  · simp only [hpos, decide_false, cond_false]
    rw [codeLitHolds_neg (by omega), ho, hp, if_neg hpos]
    cases M.chi (ptOfCode 4 x) (ptOfCode 4 y) (ptOfCode 4 z) <;> simp

theorem sort3_sound (M : Model 4 7 8) {x y z : Nat}
    (hx : x < 32) (hy : y < 32) (hz : z < 32) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) :
    CodeLitHolds M.τc (litOfPair (sort3 x y z)) ↔
      M.chi (ptOfCode 4 x) (ptOfCode 4 y) (ptOfCode 4 z) = true := by
  unfold sort3
  cases h1 : Nat.ble x y <;> cases h2 : Nat.ble y z <;> cases h3 : Nat.ble x z <;>
    simp only [cond_true, cond_false]
  · exact litOfPerm_sound M hx hy hz hxy hxz hyz [2, 1, 0] (by decide) rfl rfl rfl (by decide)
  · exact litOfPerm_sound M hx hy hz hxy hxz hyz [1, 0, 2] (by decide) rfl rfl rfl (by decide)
  · exact litOfPerm_sound M hx hy hz hxy hxz hyz [1, 2, 0] (by decide) rfl rfl rfl (by decide)
  · exact litOfPerm_sound M hx hy hz hxy hxz hyz [1, 0, 2] (by decide) rfl rfl rfl (by decide)
  · exact litOfPerm_sound M hx hy hz hxy hxz hyz [2, 0, 1] (by decide) rfl rfl rfl (by decide)
  · exact litOfPerm_sound M hx hy hz hxy hxz hyz [0, 2, 1] (by decide) rfl rfl rfl (by decide)
  · exact litOfPerm_sound M hx hy hz hxy hxz hyz [0, 1, 2] (by decide) rfl rfl rfl (by decide)
  · exact litOfPerm_sound M hx hy hz hxy hxz hyz [0, 1, 2] (by decide) rfl rfl rfl (by decide)

theorem rot_sort3_sound (M : Model 4 7 8) (s : Nat) {a b c : Nat}
    (ha : a < 32) (hb : b < 32) (hc : c < 32) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    CodeLitHolds M.τc (litOfPair (sort3 (rot4 s a) (rot4 s b) (rot4 s c))) ↔
      M.chi (ptOfCode 4 a) (ptOfCode 4 b) (ptOfCode 4 c) = true := by
  rw [sort3_sound M (rot4_lt32 ha) (rot4_lt32 hb) (rot4_lt32 hc) (rot4_ne hab) (rot4_ne hac) (rot4_ne hbc)]
  rw [ptOfCode_rot4, ptOfCode_rot4, ptOfCode_rot4]
  rw [chi_rotBy M (ptOk_of_lt32 ha) (ptOk_of_lt32 hb) (ptOk_of_lt32 hc) s]

theorem olit4_ne_zero (a b c : Nat) : olit4 a b c ≠ 0 := litOfPair_ne_zero _

theorem pickMin_sound {P : Nat × Bool → Prop} {p q : Nat × Bool} (hp : P p) (hq : P q) : P (pickMin p q) := by
  unfold pickMin
  cases Nat.ble p.1 q.1
  · exact hq
  · exact hp

/-- **Semantic soundness of `olit4`:** for any three distinct valid label codes `a b c < 32`,
`olit4 a b c` holds under `M.τc` iff `M.chi (ptOfCode 4 a) (ptOfCode 4 b) (ptOfCode 4 c) = true`. -/
theorem olit4_sound (M : Model 4 7 8) {a b c : Nat}
    (ha : a < 32) (hb : b < 32) (hc : c < 32) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    CodeLitHolds M.τc (olit4 a b c) ↔ M.chi (ptOfCode 4 a) (ptOfCode 4 b) (ptOfCode 4 c) = true :=
  pickMin_sound (P := fun p => CodeLitHolds M.τc (litOfPair p) ↔ M.chi (ptOfCode 4 a) (ptOfCode 4 b) (ptOfCode 4 c) = true)
    (pickMin_sound (P := fun p => CodeLitHolds M.τc (litOfPair p) ↔ M.chi (ptOfCode 4 a) (ptOfCode 4 b) (ptOfCode 4 c) = true)
      (rot_sort3_sound M _ ha hb hc hab hac hbc) (rot_sort3_sound M _ ha hb hc hab hac hbc))
    (rot_sort3_sound M _ ha hb hc hab hac hbc)

/-- `x` is a valid label code in `chainQ 4 8 i`: `x < 32`, layer `x / 4 ≥ i`, and `x ≠ i * 4`. -/
@[reducible] def inQB (i x : Nat) : Bool :=
  Nat.ble (Nat.succ x) 32 && Nat.ble i (x / 4) && !(Nat.beq x (i * 4))

theorem inQ_of_inQB {i x : Nat} (h : inQB i x = true) : InQ 4 8 i (ptOfCode 4 x) := by
  unfold inQB at h
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at h
  have hx : x < 32 := Nat.le_of_ble_eq_true h.1.1
  have hi : i ≤ x / 4 := Nat.le_of_ble_eq_true h.1.2
  have hne : x ≠ i * 4 := fun e => by rw [e] at h; simp at h
  refine ⟨hi, by simp [ptOfCode]; omega, by simp [ptOfCode]; omega, ?_⟩
  intro he
  simp only [ptOfCode, Prod.mk.injEq] at he
  omega

theorem lt32_of_inQB {i x : Nat} (h : inQB i x = true) : x < 32 := by
  unfold inQB at h
  simp only [Bool.and_eq_true] at h
  exact Nat.le_of_ble_eq_true h.1.1

theorem ne_piv_of_inQB {i x : Nat} (h : inQB i x = true) : x ≠ i * 4 := by
  unfold inQB at h
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at h
  intro e
  rw [e] at h
  simp at h

/-- Fast literal list for a 6-triple GP cut `(a, b, c, d, e, s)` using `olit4`. -/
@[reducible] def gpLitsFast (a b c d e s : Nat) : List Int :=
  let lit (x y z : Nat) (q : Bool) : Int :=
    let l := olit4 x y z
    bif q then -l else l
  [lit a b c (bit s 0), lit a d e (bit s 1), lit a b d (bit s 2),
   lit a c e (bit s 3), lit a b e (bit s 4), lit a c d (bit s 5)]

/-- Fast literal list for a biquadratic row list using `olit4` (no `dedupI`). -/
def bqLitsFast (rows : List Row) : List Int :=
  rows.flatMap fun r => gpLitsFast r.a r.b r.c r.d r.e r.s

/-- Check `a, b, c < 32` pairwise distinct with `Nat.ble`/`Nat.beq`. -/
@[reducible] def dist3B (a b c : Nat) : Bool :=
  Nat.ble (Nat.succ a) 32 && Nat.ble (Nat.succ b) 32 && Nat.ble (Nat.succ c) 32 &&
    !(Nat.beq a b) && !(Nat.beq a c) && !(Nat.beq b c)

theorem dist3B_spec {a b c : Nat} (h : dist3B a b c = true) :
    a < 32 ∧ b < 32 ∧ c < 32 ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c := by
  unfold dist3B at h
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at h
  refine ⟨Nat.le_of_ble_eq_true h.1.1.1.1.1, Nat.le_of_ble_eq_true h.1.1.1.1.2, Nat.le_of_ble_eq_true h.1.1.1.2, ?_, ?_, ?_⟩
  · intro e; rw [e] at h; simp at h
  · intro e; rw [e] at h; simp at h
  · intro e; rw [e] at h; simp at h

/-- Fast `fCode` for `(m, K, t) = (4, 7, 8)` directly on label codes `pa, pb < 32`. -/
@[reducible] def fCode4 (i lev pa pb : Nat) : Nat :=
  32841 + ((i * 6 + lev) * 32 + pa) * 32 + pb

theorem fCode4_eq (i lev pa pb : Nat) : fCode4 i lev pa pb = fCode 4 7 8 i lev (ptOfCode 4 pa) (ptOfCode 4 pb) := by
  simp only [fCode4, fCode, fBase, oBase, chainFL, ptCode_ptOfCode]
  rfl

/-- The clause of a descriptor `(f, p0, p1, p2, p3, p4, p5)`, or `none` when invalid. -/
def descCl (f p0 p1 p2 p3 p4 p5 : Nat) : Option (List Int) :=
  match f with
  | 0 =>
    bif Nat.ble (Nat.succ p0) 2 && Nat.ble 1 p1 && Nat.ble (Nat.succ p1) p2 &&
        Nat.ble (Nat.succ p2) p3 && Nat.ble (Nat.succ p3) 8 then
      bif Nat.beq p0 0 then some [-(yLit 8 p1 p2), -(yLit 8 p2 p3), yLit 8 p1 p3]
      else some [yLit 8 p1 p2, yLit 8 p2 p3, -(yLit 8 p1 p3)]
    else none
  | 1 =>
    bif dist3B p0 p1 p2 then
      let c := [ptOfCode 4 p0, ptOfCode 4 p1, ptOfCode 4 p2]
      match unitOf (angOuts 4 false (yLit 8) (hLit 8) (orbVarC 4 8) c (orbCode 4 8 c)).1 with
      | some l => some [l]
      | none => none
    else none
  | 2 =>
    bif dist3B p0 p1 p2 then
      let c := [ptOfCode 4 p0, ptOfCode 4 p1, ptOfCode 4 p2]
      let free := Ang.freeOf c
      let ranks := (perms (List.range free.length)).getD p3 []
      let rk := Ang.rkOf free ranks
      match (patternLit 4 false (orbVarC 4 8) c (orbCode 4 8 c) rk (fun _ => 0)).1 with
      | some l => some ((Ang.premOf (yLit 8) free rk).map (fun x => -x) ++ [l])
      | none => none
    else none
  | 3 =>
    bif Nat.ble (Nat.succ p0) p1 && Nat.ble (Nat.succ p1) 8 && Nat.ble (Nat.succ p2) 4 then
      some [olit4 (p0 * 4) (p0 * 4 + 1) (p1 * 4 + p2)]
    else none
  | 4 =>
    bif Nat.ble (Nat.succ p0) 8 && inQB p0 p1 && inQB p0 p2 && !(Nat.beq p1 p2) then
      some [(fCode4 p0 2 p1 p2 : Int), -(olit4 (p0 * 4) p1 p2)]
    else none
  | 5 =>
    bif Nat.ble (Nat.succ p0) 8 && Nat.ble 2 p1 && Nat.ble p1 5 &&
        inQB p0 p2 && inQB p0 p3 && inQB p0 p4 &&
        !(Nat.beq p2 p3) && !(Nat.beq p2 p4) && !(Nat.beq p3 p4) then
      let lab := olit4 (p0 * 4) p2 p3
      let lt := olit4 p2 p3 p4
      bif Nat.ble (Nat.succ p1) 5 then
        some [-(fCode4 p0 p1 p3 p4 : Int), -lab, -lt, (fCode4 p0 (p1 + 1) p2 p3 : Int)]
      else
        some [-(fCode4 p0 p1 p3 p4 : Int), -lab, -lt]
    else none
  | 6 =>
    bif gpOk p0 p1 p2 p3 p4 p5 then some (gpLitsFast p0 p1 p2 p3 p4 p5) else none
  | 7 =>
    bif Nat.ble (Nat.succ p0) 6 then
      some (bqLitsFast (bqData.getD p0 []))
    else none
  | _ => none

theorem bqData_length : bqData.length = 6 := rfl

theorem bq_ok_of_lt {p0 : Nat} (h : p0 < 6) : (Cut.bq (bqData.getD p0 [])).ok = true := by
  have hlt : p0 < bqData.length := by rw [bqData_length]; exact h
  have hmem : bqData.getD p0 [] ∈ bqData := by
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hlt, Option.getD_some]
    exact List.getElem_mem hlt
  have hcuts : Cut.bq (bqData.getD p0 []) ∈ cuts := by
    simp only [cuts, List.mem_append, List.mem_map]
    exact Or.inr ⟨_, hmem, rfl⟩
  exact List.all_eq_true.1 cuts_ok _ hcuts

/-- Bridge: if a valid cut holds under `M.chi` (i.e. some triple of `C.trips` disagrees with its required sign),
then the fast literal list has a true literal under `M.τc`. -/
theorem gpLitsFast_of_false_sign (M : Model 4 7 8) {a b c d e s : Nat}
    (hcodes : codesOk a b c d e = true)
    (h : ∃ t ∈ trips a b c d e s, M.chi (ptOfCode 4 t.1) (ptOfCode 4 t.2.1) (ptOfCode 4 t.2.2.1) ≠ t.2.2.2) :
    ∃ x ∈ gpLitsFast a b c d e s, CodeLitHolds M.τc x := by
  simp only [codesOk, Bool.and_eq_true, decide_eq_true_eq, bne_iff_ne, ne_eq] at hcodes
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨ha, hb⟩, hc⟩, hd⟩, he⟩, hab⟩, hac⟩, had⟩, hae⟩, hbc⟩, hbd⟩, hbe⟩, hcd⟩, hce⟩, hde⟩ := hcodes
  have step : ∀ {x y z : Nat} {q : Bool}, x < 32 → y < 32 → z < 32 → x ≠ y → x ≠ z → y ≠ z →
      M.chi (ptOfCode 4 x) (ptOfCode 4 y) (ptOfCode 4 z) ≠ q →
      CodeLitHolds M.τc (bif q then -(olit4 x y z) else olit4 x y z) := by
    intro x y z q hx hy hz hxy hxz hyz hne
    have hso := olit4_sound M hx hy hz hxy hxz hyz
    cases q with
    | true =>
      simp only [cond_true]
      rw [codeLitHolds_neg (olit4_ne_zero x y z), hso]
      exact hne
    | false =>
      simp only [cond_false]
      rw [hso]
      cases hval : M.chi (ptOfCode 4 x) (ptOfCode 4 y) (ptOfCode 4 z)
      · exact absurd hval hne
      · rfl
  obtain ⟨t, ht, hne⟩ := h
  simp only [trips, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨_, by simp [gpLitsFast], step ha hb hc hab hac hbc hne⟩
  · exact ⟨_, by simp [gpLitsFast], step ha hd he had hae hde hne⟩
  · exact ⟨_, by simp [gpLitsFast], step ha hb hd hab had hbd hne⟩
  · exact ⟨_, by simp [gpLitsFast], step ha hc he hac hae hce hne⟩
  · exact ⟨_, by simp [gpLitsFast], step ha hb he hab hae hbe hne⟩
  · exact ⟨_, by simp [gpLitsFast], step ha hc hd hac had hcd hne⟩

/-- Bridge from `C.clause` holding to `gpLitsFast` / `bqLitsFast` holding:
if `Cut.clause` has a true literal in `M`, then some triple in `C.trips` disagrees with its sign in `M.chi`. -/
theorem exists_trip_ne_of_clause (M : Model 4 7 8) {C : Cut} (hC : C.ok = true)
    (hcl : ∃ x ∈ C.clause, CodeLitHolds M.τc x) :
    ∃ t ∈ C.trips, M.chi (ptOfCode 4 t.1) (ptOfCode 4 t.2.1) (ptOfCode 4 t.2.2.1) ≠ t.2.2.2 := by
  refine Classical.byContradiction fun hall => ?_
  have hsign : ∀ t ∈ C.trips, M.chi (ptOfCode 4 t.1) (ptOfCode 4 t.2.1) (ptOfCode 4 t.2.2.1) = t.2.2.2 := by
    intro t ht
    exact Classical.byContradiction fun hne => hall ⟨t, ht, hne⟩
  obtain ⟨x, hx, hhold⟩ := hcl
  simp only [Cut.clause, mem_dedupI, List.mem_filterMap] at hx
  obtain ⟨⟨a, b, c, q⟩, hmem, hlit⟩ := hx
  have htrip_lt : a < 32 ∧ b < 32 ∧ c < 32 := by
    cases C with
    | gp a' b' c' d' e' s' =>
      simp only [Cut.ok, gpOk, codesOk, Bool.and_eq_true, decide_eq_true_eq, bne_iff_ne, ne_eq] at hC
      obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨ha', hb'⟩, hc'⟩, hd'⟩, he'⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩ := hC
      simp only [Cut.trips, trips, List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at hmem
      rcases hmem with ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ |
        ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ <;> exact ⟨‹_›, ‹_›, ‹_›⟩
    | bq rows =>
      simp only [Cut.ok, bqOk, Bool.and_eq_true, List.all_eq_true] at hC
      simp only [Cut.trips, List.mem_flatMap] at hmem
      obtain ⟨r, hr, hrt⟩ := hmem
      have hro := hC.1.2 r hr
      simp only [Row.ok, codesOk, Bool.and_eq_true, decide_eq_true_eq, bne_iff_ne, ne_eq] at hro
      obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨ha', hb'⟩, hc'⟩, hd'⟩, he'⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩ := hro
      simp only [trips, List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at hrt
      rcases hrt with ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ |
        ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ <;> exact ⟨‹_›, ‹_›, ‹_›⟩
  simp only [litOf] at hlit
  have hlab : ∀ u, lab u = ptOfCode 4 u := fun _ => rfl
  rw [hlab, hlab, hlab] at hlit
  cases hol : olit 4 (orbVarC 4 8) (ptOfCode 4 a) (ptOfCode 4 b) (ptOfCode 4 c) with
  | none => rw [hol] at hlit; simp at hlit
  | some l =>
    rw [hol] at hlit
    have hx' : x = (if q then -l else l) := (Option.some.inj hlit).symm
    obtain ⟨hl0, hls⟩ := olitSpec M _ _ _ l (ptOk_of_lt32 htrip_lt.1) (ptOk_of_lt32 htrip_lt.2.1) (ptOk_of_lt32 htrip_lt.2.2) hol
    have hchi := hsign (a, b, c, q) hmem
    rw [hx'] at hhold
    cases q with
    | true =>
      simp only [if_true] at hhold
      rw [codeLitHolds_neg hl0, hls] at hhold
      exact hhold hchi
    | false =>
      simp only [Bool.false_eq_true, if_false] at hhold
      rw [hls] at hhold
      rw [hchi] at hhold
      exact Bool.false_ne_true hhold

/-- Every valid descriptor produces a clause that has a literal holding under `M.τc`. -/
theorem descCl_sound (M : Model 4 7 8)
    (hcut : ∀ C : Cut, C.ok = true → ∃ x ∈ C.clause, CodeLitHolds M.τc x)
    {f p0 p1 p2 p3 p4 p5 : Nat} {cl : List Int}
    (hcl : descCl f p0 p1 p2 p3 p4 p5 = some cl) :
    ∃ x ∈ cl, CodeLitHolds M.τc x := by
  match f with
  | 0 =>
    simp only [descCl] at hcl
    cases hcond : (Nat.ble (Nat.succ p0) 2 && Nat.ble 1 p1 && Nat.ble (Nat.succ p1) p2 &&
        Nat.ble (Nat.succ p2) p3 && Nat.ble (Nat.succ p3) 8) with
    | false => rw [hcond] at hcl; simp at hcl
    | true =>
      rw [hcond] at hcl; simp only [cond_true] at hcl
      simp only [Bool.and_eq_true] at hcond
      have h1 : 1 ≤ p1 := Nat.le_of_ble_eq_true hcond.1.1.1.2
      have h12 : p1 < p2 := Nat.le_of_ble_eq_true hcond.1.1.2
      have h23 : p2 < p3 := Nat.le_of_ble_eq_true hcond.1.2
      have h38 : p3 < 8 := Nat.le_of_ble_eq_true hcond.2
      have hi : p1 < 8 := by omega
      have hj : p2 < 8 := by omega
      have hk : p3 < 8 := h38
      cases h0 : Nat.beq p0 0 with
      | true =>
        rw [h0] at hcl; simp only [cond_true, Option.some.injEq] at hcl; subst hcl
        cases hij : M.psiLt p1 p2
        · exact ⟨_, List.mem_cons_self, (Orbit.holds_ny M hi hj).2 hij⟩
        cases hjk : M.psiLt p2 p3
        · exact ⟨_, List.mem_cons_of_mem _ List.mem_cons_self, (Orbit.holds_ny M hj hk).2 hjk⟩
        exact ⟨_, by simp, (holds_y M hi hk).2 (M.psiLt_trans p1 p2 p3 hij hjk)⟩
      | false =>
        rw [h0] at hcl; simp only [cond_false, Option.some.injEq] at hcl; subst hcl
        cases hij : M.psiLt p1 p2
        · cases hjk : M.psiLt p2 p3
          · refine ⟨_, by simp, (Orbit.holds_ny M hi hk).2 ?_⟩
            cases hik : M.psiLt p1 p3
            · rfl
            · exfalso
              have hji : M.psiLt p2 p1 = true :=
                (M.psiLt_total p1 p2 hi hj (by omega)).resolve_left (Bool.eq_false_iff.1 hij)
              have hkj : M.psiLt p3 p2 = true :=
                (M.psiLt_total p2 p3 hj hk (by omega)).resolve_left (Bool.eq_false_iff.1 hjk)
              have hii := M.psiLt_trans p1 p3 p1 hik (M.psiLt_trans p3 p2 p1 hkj hji)
              rw [M.psiLt_irrefl] at hii
              exact Bool.false_ne_true hii
          · exact ⟨_, List.mem_cons_of_mem _ List.mem_cons_self, (holds_y M hj hk).2 hjk⟩
        · exact ⟨_, List.mem_cons_self, (holds_y M hi hj).2 hij⟩
  | 1 =>
    simp only [descCl] at hcl
    cases hcond : dist3B p0 p1 p2 with
    | false => rw [hcond] at hcl; simp at hcl
    | true =>
      rw [hcond] at hcl; simp only [cond_true] at hcl
      obtain ⟨hp0, hp1, hp2, h01, h02, h12⟩ := dist3B_spec hcond
      have ha : PtOk 4 8 (ptOfCode 4 p0) := ptOk_of_lt32 hp0
      have hb : PtOk 4 8 (ptOfCode 4 p1) := ptOk_of_lt32 hp1
      have hd : PtOk 4 8 (ptOfCode 4 p2) := ptOk_of_lt32 hp2
      have hdist : Distinct3 (ptOfCode 4 p0) (ptOfCode 4 p1) (ptOfCode 4 p2) :=
        ⟨ptOfCode_ne h01, ptOfCode_ne h02, ptOfCode_ne h12⟩
      have hcOk : ∀ x ∈ [ptOfCode 4 p0, ptOfCode 4 p1, ptOfCode 4 p2], PtOk 4 8 x := by
        intro x hx; simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl <;> assumption
      split at hcl
      · rename_i l hl
        cases hcl
        obtain ⟨ranks, hr, hmono⟩ := Ang.exists_rkMono M hcOk
        obtain ⟨h, hmem⟩ := Ang.mem_angOuts_even' (m := 4) (yv := yLit 8) (hv := hLit 8) (orbVar := orbVarC 4 8)
          (v := orbCode 4 8 [ptOfCode 4 p0, ptOfCode 4 p1, ptOfCode 4 p2]) hr
        have hlit := Ang.unitOf_some hl _ hmem
        exact ⟨l, List.mem_singleton_self _, patternSpec_of wordSpec M _ _ _ _ h l ha hb hd hdist hmono hlit⟩
      · cases hcl
  | 2 =>
    simp only [descCl] at hcl
    cases hcond : dist3B p0 p1 p2 with
    | false => rw [hcond] at hcl; simp at hcl
    | true =>
      rw [hcond] at hcl; simp only [cond_true] at hcl
      obtain ⟨hp0, hp1, hp2, h01, h02, h12⟩ := dist3B_spec hcond
      have ha : PtOk 4 8 (ptOfCode 4 p0) := ptOk_of_lt32 hp0
      have hb : PtOk 4 8 (ptOfCode 4 p1) := ptOk_of_lt32 hp1
      have hd : PtOk 4 8 (ptOfCode 4 p2) := ptOk_of_lt32 hp2
      have hdist : Distinct3 (ptOfCode 4 p0) (ptOfCode 4 p1) (ptOfCode 4 p2) :=
        ⟨ptOfCode_ne h01, ptOfCode_ne h02, ptOfCode_ne h12⟩
      have hcOk : ∀ x ∈ [ptOfCode 4 p0, ptOfCode 4 p1, ptOfCode 4 p2], PtOk 4 8 x := by
        intro x hx; simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl <;> assumption
      split at hcl
      · rename_i l hpl
        cases hcl
        let c := [ptOfCode 4 p0, ptOfCode 4 p1, ptOfCode 4 p2]
        let free := Ang.freeOf c
        let ranks := (perms (List.range free.length)).getD p3 []
        let rk := Ang.rkOf free ranks
        by_cases hall : ∀ p ∈ Ang.premOf (yLit 8) free rk, CodeLitHolds M.τc p
        · exact ⟨l, List.mem_append_right _ (List.mem_singleton_self _),
            patternSpec_of wordSpec M _ _ _ _ (fun _ => 0) l ha hb hd hdist (Ang.rkMono_of_prem M hcOk hall) hpl⟩
        · obtain ⟨p, hp, hnp⟩ : ∃ p ∈ Ang.premOf (yLit 8) free rk, ¬ CodeLitHolds M.τc p :=
            Classical.byContradiction fun hn => hall fun p hp => Classical.byContradiction fun hnp => hn ⟨p, hp, hnp⟩
          exact ⟨-p, List.mem_append_left _ (List.mem_map_of_mem hp),
            (codeLitHolds_neg (Ang.mem_premOf_ne_zero hp)).2 hnp⟩
      · cases hcl
  | 3 =>
    simp only [descCl] at hcl
    cases hcond : (Nat.ble (Nat.succ p0) p1 && Nat.ble (Nat.succ p1) 8 && Nat.ble (Nat.succ p2) 4) with
    | false => rw [hcond] at hcl; simp at hcl
    | true =>
      rw [hcond] at hcl; simp only [cond_true, Option.some.injEq] at hcl; subst hcl
      simp only [Bool.and_eq_true] at hcond
      have h01 : p0 < p1 := Nat.le_of_ble_eq_true hcond.1.1
      have h18 : p1 < 8 := Nat.le_of_ble_eq_true hcond.1.2
      have h24 : p2 < 4 := Nat.le_of_ble_eq_true hcond.2
      have hso := olit4_sound M (a := p0 * 4) (b := p0 * 4 + 1) (c := p1 * 4 + p2)
        (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
      have e0 : ptOfCode 4 (p0 * 4) = (p0, 0) := by unfold ptOfCode; apply Prod.ext <;> omega
      have e1 : ptOfCode 4 (p0 * 4 + 1) = (p0, 1) := by unfold ptOfCode; apply Prod.ext <;> omega
      have e2 : ptOfCode 4 (p1 * 4 + p2) = (p1, p2) := by unfold ptOfCode; apply Prod.ext <;> omega
      rw [e0, e1, e2] at hso
      exact ⟨_, List.mem_singleton_self _, hso.2 (M.nest p0 p1 p2 h01 h18 h24)⟩
  | 4 =>
    simp only [descCl] at hcl
    cases hcond : (Nat.ble (Nat.succ p0) 8 && inQB p0 p1 && inQB p0 p2 && !(Nat.beq p1 p2)) with
    | false => rw [hcond] at hcl; simp at hcl
    | true =>
      rw [hcond] at hcl; simp only [cond_true, Option.some.injEq] at hcl; subst hcl
      have ⟨hcond1, hneq⟩ := (Bool.and_eq_true _ _).mp hcond
      have ⟨hcond2, hq2⟩ := (Bool.and_eq_true _ _).mp hcond1
      have ⟨hhi, hq1⟩ := (Bool.and_eq_true _ _).mp hcond2
      have hi : p0 < 8 := Nat.le_of_ble_eq_true hhi
      have haQ := inQ_of_inQB hq1
      have hbQ := inQ_of_inQB hq2
      have hp1 : p1 < 32 := lt32_of_inQB hq1
      have hp2 : p2 < 32 := lt32_of_inQB hq2
      have h01 : p0 * 4 ≠ p1 := (ne_piv_of_inQB hq1).symm
      have h02 : p0 * 4 ≠ p2 := (ne_piv_of_inQB hq2).symm
      have h12 : p1 ≠ p2 := fun e => by rw [e] at hneq; simp at hneq
      have hso := olit4_sound M (a := p0 * 4) (b := p1) (c := p2) (by omega) hp1 hp2 h01 h02 h12
      have e0 : ptOfCode 4 (p0 * 4) = (p0, 0) := by unfold ptOfCode; apply Prod.ext <;> omega
      rw [e0] at hso
      rw [fCode4_eq]
      by_cases hc : M.chi (p0, 0) (ptOfCode 4 p1) (ptOfCode 4 p2) = true
      · refine ⟨_, List.mem_cons_self, ?_⟩
        rw [holds_f M hi (Chain.lt_chainFL (Or.inr (by omega))) (Chain.ptOk_of_inQ haQ) (Chain.ptOk_of_inQ hbQ)]
        exact Chain.chainFrom_two haQ hbQ hc
      · refine ⟨_, List.mem_cons_of_mem _ List.mem_cons_self, ?_⟩
        rw [codeLitHolds_neg (olit4_ne_zero _ _ _), hso]
        exact hc
  | 5 =>
    simp only [descCl] at hcl
    cases hcond : (Nat.ble (Nat.succ p0) 8 && Nat.ble 2 p1 && Nat.ble p1 5 &&
        inQB p0 p2 && inQB p0 p3 && inQB p0 p4 &&
        !(Nat.beq p2 p3) && !(Nat.beq p2 p4) && !(Nat.beq p3 p4)) with
    | false => rw [hcond] at hcl; simp at hcl
    | true =>
      rw [hcond] at hcl; simp only [cond_true] at hcl
      have ⟨hcond1, h34b⟩ := (Bool.and_eq_true _ _).mp hcond
      have ⟨hcond2, h24b⟩ := (Bool.and_eq_true _ _).mp hcond1
      have ⟨hcond3, h23b⟩ := (Bool.and_eq_true _ _).mp hcond2
      have ⟨hcond4, hq4⟩ := (Bool.and_eq_true _ _).mp hcond3
      have ⟨hcond5, hq3⟩ := (Bool.and_eq_true _ _).mp hcond4
      have ⟨hcond6, hq2⟩ := (Bool.and_eq_true _ _).mp hcond5
      have ⟨hcond7, hlev5b⟩ := (Bool.and_eq_true _ _).mp hcond6
      have ⟨hhib, hlev2b⟩ := (Bool.and_eq_true _ _).mp hcond7
      have hi : p0 < 8 := Nat.le_of_ble_eq_true hhib
      have hlev2 : 2 ≤ p1 := Nat.le_of_ble_eq_true hlev2b
      have hlev5 : p1 ≤ 5 := Nat.le_of_ble_eq_true hlev5b
      have ha' := inQ_of_inQB hq2
      have hb' := inQ_of_inQB hq3
      have hc' := inQ_of_inQB hq4
      have hp2 : p2 < 32 := lt32_of_inQB hq2
      have hp3 : p3 < 32 := lt32_of_inQB hq3
      have hp4 : p4 < 32 := lt32_of_inQB hq4
      have h02 : p0 * 4 ≠ p2 := (ne_piv_of_inQB hq2).symm
      have h03 : p0 * 4 ≠ p3 := (ne_piv_of_inQB hq3).symm
      have h23 : p2 ≠ p3 := fun e => by rw [e] at h23b; simp at h23b
      have h24 : p2 ≠ p4 := fun e => by rw [e] at h24b; simp at h24b
      have h34 : p3 ≠ p4 := fun e => by rw [e] at h34b; simp at h34b
      have hpa := Chain.ptOk_of_inQ ha'
      have hpb := Chain.ptOk_of_inQ hb'
      have hpc := Chain.ptOk_of_inQ hc'
      have hso1 := olit4_sound M (a := p0 * 4) (b := p2) (c := p3) (by omega) hp2 hp3 h02 h03 h23
      have e0 : ptOfCode 4 (p0 * 4) = (p0, 0) := by unfold ptOfCode; apply Prod.ext <;> omega
      rw [e0] at hso1
      have hso2 := olit4_sound M hp2 hp3 hp4 h23 h24 h34
      cases hlt5 : Nat.ble (Nat.succ p1) 5 with
      | true =>
        rw [hlt5] at hcl; simp only [cond_true, Option.some.injEq] at hcl; subst hcl
        have hlt5' : p1 < 5 := Nat.le_of_ble_eq_true hlt5
        rw [fCode4_eq, fCode4_eq]
        by_cases h1 : ChainFrom 4 8 M.chi p0 p1 (ptOfCode 4 p3) (ptOfCode 4 p4)
        · by_cases h2 : M.chi (p0, 0) (ptOfCode 4 p2) (ptOfCode 4 p3) = true
          · by_cases h3 : M.chi (ptOfCode 4 p2) (ptOfCode 4 p3) (ptOfCode 4 p4) = true
            · refine ⟨_, List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_of_mem _
                List.mem_cons_self)), ?_⟩
              rw [holds_f M hi (Chain.lt_chainFL (Or.inl (by omega))) hpa hpb]
              exact Chain.chainFrom_cons h1 ha' h2 h3
            · refine ⟨_, List.mem_cons_of_mem _ (List.mem_cons_of_mem _ List.mem_cons_self), ?_⟩
              rw [codeLitHolds_neg (olit4_ne_zero _ _ _), hso2]; exact h3
          · refine ⟨_, List.mem_cons_of_mem _ List.mem_cons_self, ?_⟩
            rw [codeLitHolds_neg (olit4_ne_zero _ _ _), hso1]; exact h2
        · refine ⟨_, List.mem_cons_self, ?_⟩
          rw [codeLitHolds_neg Chain.fCode_ne_zero, holds_f M hi (Chain.lt_chainFL (Or.inl (by omega))) hpb hpc]
          exact h1
      | false =>
        rw [hlt5] at hcl; simp only [cond_false, Option.some.injEq] at hcl; subst hcl
        have hge5 : 5 ≤ p1 := Classical.byContradiction fun hlt => by
          have : Nat.ble (Nat.succ p1) 5 = true := Nat.ble_eq_true_of_le (by omega)
          rw [this] at hlt5; exact Bool.false_ne_true hlt5.symm
        rw [fCode4_eq]
        by_cases h1 : ChainFrom 4 8 M.chi p0 p1 (ptOfCode 4 p3) (ptOfCode 4 p4)
        · by_cases h2 : M.chi (p0, 0) (ptOfCode 4 p2) (ptOfCode 4 p3) = true
          · by_cases h3 : M.chi (ptOfCode 4 p2) (ptOfCode 4 p3) (ptOfCode 4 p4) = true
            · exfalso
              obtain ⟨q, -, -, hQ, hP, hT⟩ := Chain.chainFrom_cons h1 ha' h2 h3
              exact M.noChain p0 hi q (fun s hs => hQ s (by omega)) (fun s hs => hP s (by omega))
                (fun s hs => hT s (by omega))
            · refine ⟨_, List.mem_cons_of_mem _ (List.mem_cons_of_mem _ List.mem_cons_self), ?_⟩
              rw [codeLitHolds_neg (olit4_ne_zero _ _ _), hso2]; exact h3
          · refine ⟨_, List.mem_cons_of_mem _ List.mem_cons_self, ?_⟩
            rw [codeLitHolds_neg (olit4_ne_zero _ _ _), hso1]; exact h2
        · refine ⟨_, List.mem_cons_self, ?_⟩
          rw [codeLitHolds_neg Chain.fCode_ne_zero, holds_f M hi (Chain.lt_chainFL (Or.inl (by omega))) hpb hpc]
          exact h1
  | 6 =>
    simp only [descCl] at hcl
    cases hok : gpOk p0 p1 p2 p3 p4 p5 with
    | false => rw [hok] at hcl; simp at hcl
    | true =>
      rw [hok] at hcl; simp only [cond_true, Option.some.injEq] at hcl; subst hcl
      have hCok : (Cut.gp p0 p1 p2 p3 p4 p5).ok = true := hok
      have htrip := exists_trip_ne_of_clause M hCok (hcut _ hCok)
      have hcodes : codesOk p0 p1 p2 p3 p4 = true := by
        simp only [gpOk, Bool.and_eq_true] at hok; exact hok.1.1
      exact gpLitsFast_of_false_sign M hcodes htrip
  | 7 =>
    simp only [descCl] at hcl
    cases hlt : Nat.ble (Nat.succ p0) 6 with
    | false => rw [hlt] at hcl; simp at hcl
    | true =>
      rw [hlt] at hcl; simp only [cond_true, Option.some.injEq] at hcl; subst hcl
      have hCok := bq_ok_of_lt (Nat.le_of_ble_eq_true hlt)
      obtain ⟨t, ht, hne⟩ := exists_trip_ne_of_clause M hCok (hcut _ hCok)
      simp only [Cut.trips, List.mem_flatMap] at ht
      obtain ⟨r, hr, hrt⟩ := ht
      have hcodes : codesOk r.a r.b r.c r.d r.e = true := by
        simp only [Cut.ok, bqOk, Bool.and_eq_true, List.all_eq_true] at hCok
        have hro := hCok.1.2 r hr
        simp only [Row.ok, Bool.and_eq_true] at hro
        exact hro.1.1.1.1.1.1
      obtain ⟨x, hx, hh⟩ := gpLitsFast_of_false_sign M hcodes ⟨t, hrt, hne⟩
      exact ⟨x, List.mem_flatMap.2 ⟨r, hr, hx⟩, hh⟩
  | f + 8 => simp [descCl] at hcl

end Four
