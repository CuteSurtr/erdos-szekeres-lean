import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic
import Oct9.Defs

/-!
# Linear forms on a cell and signs of sines
-/

namespace Oct9
open EncB

/-! ## Chains -/

/-- A linear form on `0 ≤ X₁ ≤ … ≤ Xₙ ≤ h` is at most `h` times `chainMax`. -/
theorem chain_le (f : ℕ → ℤ) : ∀ (B : List ℕ) (X : ℕ → ℝ) (h : ℝ), 0 ≤ h → (∀ l ∈ B, 0 ≤ X l ∧ X l ≤ h) → B.Pairwise (fun l l' => X l ≤ X l') →
    (B.map fun l => (f l : ℝ) * X l).sum ≤ h * (chainMax (B.map f) : ℤ)
  | [], X, h, hh, _, _ => by simp [chainMax]
  | l :: B, X, h, hh, hb, hp => by
    obtain ⟨hx0, hxh⟩ := hb l List.mem_cons_self
    have hp' := List.pairwise_cons.1 hp
    have ih := chain_le f B (fun l' => X l' - X l) (h - X l) (by linarith)
      (fun l' hl' => ⟨by have := hp'.1 l' hl'; linarith, by have := (hb l' (List.mem_cons_of_mem _ hl')).2; linarith⟩)
      (hp'.2.imp fun {u v} huv => by linarith)
    have e1 : (B.map fun l' => (f l' : ℝ) * X l').sum = (B.map fun l' => (f l' : ℝ) * (X l' - X l)).sum + X l * ((B.map f).sum : ℤ) := by
      clear ih hp hp' hb
      induction B with
      | nil => simp
      | cons b B ihB =>
        simp only [List.map_cons, List.sum_cons, Int.cast_add]
        rw [ihB]
        ring
    have hN1 : ((f l : ℝ) + ((B.map f).sum : ℤ)) ≤ (chainMax ((l :: B).map f) : ℤ) := by
      have : f l + (B.map f).sum ≤ chainMax ((l :: B).map f) := by simp only [List.map_cons, chainMax]; exact le_max_left _ _
      exact_mod_cast this
    have hN2 : ((chainMax (B.map f) : ℤ) : ℝ) ≤ (chainMax ((l :: B).map f) : ℤ) := by
      have : chainMax (B.map f) ≤ chainMax ((l :: B).map f) := by simp only [List.map_cons, chainMax]; exact le_max_right _ _
      exact_mod_cast this
    rw [List.map_cons, List.sum_cons, e1]
    have h1 := mul_le_mul_of_nonneg_left hN1 hx0
    have h2 := mul_le_mul_of_nonneg_left hN2 (show (0 : ℝ) ≤ h - X l by linarith)
    nlinarith

theorem chain_ge (f : ℕ → ℤ) (B : List ℕ) (X : ℕ → ℝ) (hb : ∀ l ∈ B, 0 ≤ X l ∧ X l ≤ 1) (hp : B.Pairwise (fun l l' => X l ≤ X l')) :
    ((chainMin (B.map f) : ℤ) : ℝ) ≤ (B.map fun l => (f l : ℝ) * X l).sum := by
  have h := chain_le (fun l => -f l) B X 1 zero_le_one hb hp
  have e : (B.map fun l => (((-f l : ℤ)) : ℝ) * X l).sum = -(B.map fun l => (f l : ℝ) * X l).sum := by
    clear h hb hp
    induction B with
    | nil => simp
    | cons b B ih => simp only [List.map_cons, List.sum_cons]; rw [ih]; push_cast; ring
  rw [e, one_mul] at h
  have e2 : chainMin (B.map f) = -chainMax (B.map fun l => -f l) := by rw [chainMin, List.map_map]; rfl
  rw [e2]
  push_cast
  linarith

/-! ## Cells -/

/-- `X` lies in the cell `B0`, `B1`. -/
structure CellOk (B0 B1 : List ℕ) (X : ℕ → ℝ) : Prop where
  nodup : (B0 ++ B1).Nodup
  b0 : ∀ l ∈ B0, 0 ≤ X l ∧ X l ≤ 1
  b1 : ∀ l ∈ B1, 1 ≤ X l ∧ X l ≤ 2
  m0 : B0.Pairwise fun l l' => X l ≤ X l'
  m1 : B1.Pairwise fun l l' => X l ≤ X l'

/-- A single layer in a sum over the layers of the cell. -/
theorem sum_single (l0 : ℕ) (e : ℤ) (X : ℕ → ℝ) : ∀ (B : List ℕ), B.Nodup → (l0 ∈ B ∨ X l0 = 0) →
    (B.map fun l => ((if l0 = l then e else 0 : ℤ) : ℝ) * X l).sum = (e : ℝ) * X l0
  | [], _, h => by
    rcases h with h | h
    · exact absurd h List.not_mem_nil
    · simp [h]
  | b :: B, hB, h => by
    rw [List.map_cons, List.sum_cons]
    obtain ⟨hb, hB'⟩ := List.nodup_cons.1 hB
    by_cases hl : l0 = b
    · subst hl
      have h0 : (B.map fun l => ((if l0 = l then e else 0 : ℤ) : ℝ) * X l).sum = 0 := by
        apply List.sum_eq_zero
        intro x hx
        obtain ⟨l, hl, rfl⟩ := List.mem_map.1 hx
        rw [if_neg (fun e : l0 = l => hb (e ▸ hl))]
        simp
      rw [h0, if_pos rfl, add_zero]
    · rw [if_neg hl, Int.cast_zero, zero_mul, zero_add]
      refine sum_single l0 e X B hB' ?_
      rcases h with h | h
      · exact Or.inl ((List.mem_cons.1 h).resolve_left hl)
      · exact Or.inr h

theorem sum_add (g h : ℕ → ℝ) (B : List ℕ) : (B.map fun l => g l + h l).sum = (B.map g).sum + (B.map h).sum := by
  induction B with
  | nil => simp
  | cons b B ih => simp only [List.map_cons, List.sum_cons, ih]; ring

/-- The linear form of three labels. -/
def form (X : ℕ → ℝ) (a b d : Pt) (e : ℤ × ℤ × ℤ) : ℝ := e.1 * X a.1 + (e.2.1 * X b.1 + e.2.2 * X d.1)

theorem sum_coefAt {B0 B1 : List ℕ} {X : ℕ → ℝ} (hc : CellOk B0 B1 X) {a b d : Pt} (ha : a.1 ∈ B0 ++ B1 ∨ X a.1 = 0) (hb : b.1 ∈ B0 ++ B1 ∨ X b.1 = 0)
    (hd : d.1 ∈ B0 ++ B1 ∨ X d.1 = 0) (e : ℤ × ℤ × ℤ) :
    (B0.map fun l => (coefAt a b d e l : ℝ) * X l).sum + (B1.map fun l => (coefAt a b d e l : ℝ) * X l).sum = form X a b d e := by
  rw [← List.sum_append, ← List.map_append]
  have h : ((B0 ++ B1).map fun l => (coefAt a b d e l : ℝ) * X l) =
      (B0 ++ B1).map fun l => ((if a.1 = l then e.1 else 0 : ℤ) : ℝ) * X l + (((if b.1 = l then e.2.1 else 0 : ℤ) : ℝ) * X l + ((if d.1 = l then e.2.2 else 0 : ℤ) : ℝ) * X l) := by
    apply List.map_congr_left
    intro l _
    simp only [coefAt, Int.cast_add]
    ring
  rw [h, sum_add, sum_add, sum_single _ _ _ _ hc.nodup ha, sum_single _ _ _ _ hc.nodup hb, sum_single _ _ _ _ hc.nodup hd]
  rfl

/-- The range of a form on the cell. -/
theorem rangeOf_sound {B0 B1 : List ℕ} {X : ℕ → ℝ} (hc : CellOk B0 B1 X) {a b d : Pt} (ha : a.1 ∈ B0 ++ B1 ∨ X a.1 = 0) (hb : b.1 ∈ B0 ++ B1 ∨ X b.1 = 0)
    (hd : d.1 ∈ B0 ++ B1 ∨ X d.1 = 0) (e : ℤ × ℤ × ℤ) (C : ℤ) :
    (((rangeOf B0 B1 a b d e C).1 : ℤ) : ℝ) ≤ form X a b d e + C ∧ form X a b d e + C ≤ ((rangeOf B0 B1 a b d e C).2 : ℤ) := by
  have hs := sum_coefAt hc ha hb hd e
  set f := coefAt a b d e with hf
  -- shift the upper half by one
  have e1 : (B1.map fun l => (f l : ℝ) * X l).sum = (B1.map fun l => (f l : ℝ) * (X l - 1)).sum + ((B1.map f).sum : ℤ) := by
    clear hs hc ha hb hd
    induction B1 with
    | nil => simp
    | cons b B ih => simp only [List.map_cons, List.sum_cons, Int.cast_add]; rw [ih]; ring
  have u0 := chain_le f B0 X 1 zero_le_one hc.b0 hc.m0
  have l0 := chain_ge f B0 X hc.b0 hc.m0
  have hb1 : ∀ l ∈ B1, 0 ≤ X l - 1 ∧ X l - 1 ≤ 1 := fun l hl => ⟨by have := (hc.b1 l hl).1; linarith, by have := (hc.b1 l hl).2; linarith⟩
  have hm1 : B1.Pairwise fun l l' => X l - 1 ≤ X l' - 1 := hc.m1.imp fun {u v} h => by linarith
  have u1 := chain_le f B1 (fun l => X l - 1) 1 zero_le_one hb1 hm1
  have l1 := chain_ge f B1 (fun l => X l - 1) hb1 hm1
  simp only [rangeOf, Int.cast_add, ← hf]
  simp only [one_mul] at u0 u1
  constructor <;> linarith

/-! ## Signs -/

/-- The sign information is correct. -/
def SgOk (s : Sg) (x : ℝ) : Prop := (s.1 = true → 0 ≤ x) ∧ (s.2 = true → x ≤ 0)

theorem sgOk_neg {s : Sg} {x : ℝ} (h : SgOk s x) : SgOk (negSg s) (-x) := ⟨fun h1 => by have := h.2 h1; linarith, fun h1 => by have := h.1 h1; linarith⟩

theorem sgOk_mul {s t : Sg} {x y : ℝ} (hs : SgOk s x) (ht : SgOk t y) : SgOk (mulSg s t) (x * y) := by
  constructor
  · intro h
    simp only [mulSg, Bool.or_eq_true, Bool.and_eq_true] at h
    rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact mul_nonneg (hs.1 h1) (ht.1 h2)
    · exact mul_nonneg_of_nonpos_of_nonpos (hs.2 h1) (ht.2 h2)
  · intro h
    simp only [mulSg, Bool.or_eq_true, Bool.and_eq_true] at h
    rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact mul_nonpos_of_nonneg_of_nonpos (hs.1 h1) (ht.2 h2)
    · exact mul_nonpos_of_nonpos_of_nonneg (hs.2 h1) (ht.1 h2)

theorem sgOk_smul {s : Sg} {x k : ℝ} (hk : 0 ≤ k) (h : SgOk s x) : SgOk s (k * x) := ⟨fun h1 => mul_nonneg hk (h.1 h1), fun h1 => mul_nonpos_of_nonneg_of_nonpos hk (h.2 h1)⟩

/-- The sign of `sin (π V / 16)` on a range. -/
theorem sinSg_sound {r : ℤ × ℤ} {V : ℝ} (h1 : ((r.1 : ℤ) : ℝ) ≤ V) (h2 : V ≤ (r.2 : ℤ)) : SgOk (sinSg r) (Real.sin (Real.pi / 16 * V)) := by
  have hpi := Real.pi_pos
  -- the constant case
  have hz : r.2 ≤ r.1 → r.1 % 16 = 0 → Real.sin (Real.pi / 16 * V) = 0 := by
    intro h3 h4
    have h5 : ((r.2 : ℤ) : ℝ) ≤ (r.1 : ℤ) := by exact_mod_cast h3
    have hV : V = (r.1 : ℤ) := le_antisymm (h2.trans h5) h1
    obtain ⟨k, hk⟩ := Int.dvd_of_emod_eq_zero h4
    rw [hV, hk]
    push_cast
    rw [show Real.pi / 16 * (16 * (k : ℝ)) = k * Real.pi by ring]
    exact Real.sin_int_mul_pi k
  set n := r.1 / 16 with hn
  have hlo : 16 * n ≤ r.1 := by omega
  -- the main case
  have hmain : r.2 ≤ 16 * (n + 1) → 0 ≤ Real.sin (Real.pi / 16 * V - n * Real.pi) := by
    intro h3
    have h4 : (16 * (n : ℝ)) ≤ V := le_trans (by exact_mod_cast hlo) h1
    have h5 : V ≤ 16 * ((n : ℝ) + 1) := h2.trans (by exact_mod_cast h3)
    apply Real.sin_nonneg_of_nonneg_of_le_pi
    · nlinarith
    · nlinarith
  constructor
  · intro h
    simp only [sinSg, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
    rcases h with ⟨h3, h4⟩ | ⟨h3, h4⟩
    · have h5 := hmain h3
      rw [Real.sin_sub_int_mul_pi, Even.neg_one_zpow (Int.even_iff.2 h4), one_mul] at h5
      exact h5
    · exact (hz h3 h4).ge
  · intro h
    simp only [sinSg, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
    rcases h with ⟨h3, h4⟩ | ⟨h3, h4⟩
    · have h5 := hmain h3
      rw [Real.sin_sub_int_mul_pi, Odd.neg_one_zpow (Int.odd_iff.2 h4)] at h5
      linarith
    · exact (hz h3 h4).le

end Oct9
