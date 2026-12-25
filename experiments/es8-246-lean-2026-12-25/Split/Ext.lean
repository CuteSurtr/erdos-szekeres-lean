import Split.EndsCount
import MidH.Run212

/-!
# Further families of words

`XL`: a list of families with their capacities; `HX`: they are valid in all labelled systems of the root box that obey rule H5 (every row
satisfies the rule, see `Split.Cover`). `chkX`: the words of the row lie in one of them. `High212`: the six windows of class (2,1,2) with `D`
above `F = {3,4,5,6}` hold at most 27 points under the rule; this follows from the 93 formulas
(`high212_of_run`), which `MidH/Split.lean` derives from the 408 verdicts.
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3 TwoCase.Typed

noncomputable section

namespace TwoCase.Wide

/-- A family given by its words has the capacity `m` if they lie in a family of capacity `m`. -/
theorem valid_within {f : List ℕ → Bool} {M m : ℕ} (hv : Valid 5 6 f m) (h : within f (words 5 6) M = true) :
    Valid 5 6 (fun w => M.testBit (idx w)) m :=
  fun n c w g oct S hw => hv n c w g oct S fun v => within_spec h (word_idx (S.word v)) (hw v)

theorem chkF_valid {cp : Tree.Fam → Option ℕ} (hv : ∀ r m, cp r = some m → Valid 5 6 (Tree.mem r) m) {e : FamD}
    (h : chkF cp e = true) : Valid 5 6 (fun w => e.F.testBit (idx w)) e.cap := by
  simp only [chkF, Bool.and_eq_true] at h
  obtain ⟨g1, g2⟩ := h
  cases hc : cp e.fam with
  | none => rw [hc] at g1; simp at g1
  | some c => rw [hc] at g1; rw [← Nat.eq_of_beq_eq_true g1]; exact valid_within (hv _ _ hc) g2

end TwoCase.Wide

namespace TwoCase.Split

abbrev XFam := (List ℕ → Bool) × ℕ

def chkX (XL : List XFam) (e : FamD) : Bool := XL.any fun x => Nat.beq e.cap x.2 && within x.1 (words 5 6) e.F

theorem validH_within {f : List ℕ → Bool} {M m h : ℕ} (hv : ValidH h 5 6 f m) (g : within f (words 5 6) M = true) :
    ValidH h 5 6 (fun w => M.testBit (idx w)) m :=
  fun n c w l oct S H hw => hv n c w l oct S H fun v => within_spec g (word_idx (S.word v)) (hw v)

theorem chkX_valid {XL : List XFam} (HX : ∀ x ∈ XL, ValidH 1 5 6 x.1 x.2) {e : FamD} (h : chkX XL e = true) :
    ValidH 1 5 6 (fun w => e.F.testBit (idx w)) e.cap := by
  simp only [chkX, List.any_eq_true, Bool.and_eq_true, Nat.beq_eq] at h
  obtain ⟨x, hx, hc, h⟩ := h
  rw [hc]; exact validH_within (HX x hx) h

variable {E : Stat}

theorem rows_ok_ext {RT : BT RowD} {FT : BT FamD} {R NF : ℕ} {cp : Tree.Fam → Option ℕ} {XL : List XFam}
    (hv : ∀ r m, cp r = some m → Valid 5 6 (Tree.mem r) m) (HX : ∀ x ∈ XL, ValidH 1 5 6 x.1 x.2)
    (hR : ∀ p < R, chkR E.N FT NF (RT.get p) = true) (hF : ∀ q < NF, (chkF cp (FT.get q) || chkX XL (FT.get q)) = true) :
    (mkRows E RT FT R).Ok := by
  intro p hp
  have h := hR p hp
  simp only [chkR, Bool.and_eq_true, Nat.beq_eq, Nat.blt_eq] at h
  obtain ⟨_, hf, e⟩ := h
  have V := (Bool.or_eq_true _ _ ▸ hF _ hf).elim (fun h => (Wide.chkF_valid hv h).validH 1) (chkX_valid HX)
  rw [e] at V
  exact V

/-- **The checker with further families and the last two points**: `bound_of_walk_ends` (`Split.EndsCount`) for these rows; the same proof. -/
theorem bound_of_walk_ends_ext (hE : E.Ok) (hG : ∀ F ∈ E.Fs, F.Holds) {A : Side} {z q : ℕ} (hL : z = 0 ∨ LockSum q) {RT : BT RowD} {FT : BT FamD}
    {ST : BT SideD} {R NF k C D2 S T N : ℕ} {cp : Tree.Fam → Option ℕ} (hv : ∀ r m, cp r = some m → Valid 5 6 (Tree.mem r) m)
    {XL : List XFam} (HX : ∀ x ∈ XL, ValidH 1 5 6 x.1 x.2)
    (hR : ∀ p < R, chkR E.N FT NF (RT.get p) = true) (hF : ∀ f < NF, (chkF cp (FT.get f) || chkX XL (FT.get f)) = true)
    (hk : R ≤ 2 ^ k) (hC : dsum (cost RT FT R) k 0 = C) (hT : ((words 5 6).map (dig T)).sum = S)
    (hw : ((List.range 714).map fun j => ((ST.get j).w, (ST.get j).k)) = SL) {b b₁ b₂ : ℕ} (hb₁ : b₁ ≤ b) (hb₂ : b₂ ≤ b)
    (hS : ∀ j < 714, chkS E (tyE A z b b₁ b₂) (dig T) (ST.get j) = true) (hD : ∀ r < 714, Done E RT ST R (D2 + 2 * A.M + 2 * b) r)
    (num : 2 * (C + 54 * A.yI + 94 * A.yY) + z * q + S < (N + 1) * D2 + 2 * (b₁ + b₂)) (hN : 1 ≤ N)
    (h66 : N66Bound 54) (h67 : N67Bound 94) : AsymmetricBound N := by
  have hdl (w : List ℕ) : dl b₁ b₂ w ≤ b := by
    unfold dl
    cases w == [6, 6, 6, 6, 6]
    · cases w == [6, 6, 6, 6, 5]
      · exact Nat.zero_le _
      · exact hb₂
    · exact hb₁
  have hR' (p) (hp : p < R) : chkL E.N (RT.get p) = true := by
    have := hR p hp; simp only [chkR, Bool.and_eq_true] at this; exact this.1
  have hget {j : ℕ} {x : List ℕ × Kind} (h : SL[j]? = some x) (hj : j < 714) : ((ST.get j).w, (ST.get j).k) = x := by
    rw [← hw, List.getElem?_map, List.getElem?_eq_getElem (by simpa using hj), List.getElem_range, Option.map_some,
      Option.some.injEq] at h
    exact h
  refine bound_of_cover_ends (hE.real hG) (X := mkRows E RT FT R) (rows_ok_ext hv HX hR hF) hL (cost_le hk hC) (sl := dig T) hT.le ?_ num hN h66 h67
  rintro ⟨i, o, kd, ks⟩ hi ho hc hk1 hk2
  dsimp only at hi ho hc hk1 hk2
  obtain ⟨r, hr, r1⟩ := mem_SL ho hk1
  obtain ⟨j, hj, j1⟩ := mem_SL hi hk2
  have a1 := allowed_spec SL_ok ho j1 hc hk1 hk2
  have a2 := allowed_spec SL_ok hi r1 (by rwa [compat_comm]) hk2 hk1
  have r2 := hget r1 hr
  have j2 := hget j1 hj
  simp only [Prod.mk.injEq] at r2 j2
  rw [← r2.1, ← r2.2] at a1
  rw [← j2.1, ← j2.2] at a2
  obtain ⟨g, c1, _, c3⟩ := (hD r hr).reach hE (FT := FT) hR' hS hr a1
  obtain ⟨g', d1, d2, _⟩ := (hD j hj).reach hE (FT := FT) hR' hS hj a2
  have e1 : tyOf ST r j = ⟨i, o, kd, ks⟩ := by simp only [tyOf, r2, j2]
  have e2 : tyOf ST j r = PType.mir ⟨i, o, kd, ks⟩ := by simp only [tyOf, PType.mir, r2, j2]
  rw [e1] at c1
  rw [e2] at d1
  have s1 := hS r hr
  have s2 := hS j hj
  simp only [chkS, Bool.and_eq_true, Nat.ble_eq, r2, j2, tyE, tyw] at s1 s2
  refine ⟨g, g', c1, d1, ?_⟩
  have x1 := s1.2.2.2.1
  have x2 := s1.2.2.2.2
  have x3 := s2.2.2.2.1
  have y1 := hdl o
  have y2 := hdl i
  dsimp only at x1 x2 x3 ⊢
  omega

/-! ### The six windows of class (2,1,2) with `D` above `F` -/

/-- `D ⊂ {7, 8, 9, 10}` with two letters, `F = {3, 4, 5, 6}`: at most 27 points in every labelled system of the root box
that obeys H5 (field `up` of `Mid.Caps212H 27`). -/
def High212 : Prop := ∀ D ∈ Mid.win212, ValidH 1 5 6 (Mid.inMid 11 (D.map (12 - ·)) 3) 27

def high212 : List XFam := Mid.win212.map fun D => (Mid.inMid 11 (D.map (12 - ·)) 3, 27)

theorem High212.valid (H : High212) : ∀ x ∈ high212, ValidH 1 5 6 x.1 x.2 := by
  intro x hx
  obtain ⟨D, hD, rfl⟩ := List.mem_map.mp hx
  exact H D hD

/-- **The six windows from the 93 formulas** -/
theorem high212_of_run (h2 : WindowCap 2 12) (h3 : WindowCap 3 16) (V : Mid.RunH ⟨2, 1, 2, 0⟩ B5Text.R6 B5Text.caps0 27 Mid.cubes212H) :
    High212 := (Mid.caps212H_of_run h2 h3 V).up

end TwoCase.Split

#print axioms TwoCase.Split.bound_of_walk_ends_ext
#print axioms TwoCase.Split.high212_of_run
