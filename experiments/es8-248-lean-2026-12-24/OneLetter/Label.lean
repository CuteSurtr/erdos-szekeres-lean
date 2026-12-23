import OneLetter.Window

/-!
# The window system of a set of admissible words

`cc` is the orientation of the points (`true`: counterclockwise, for an increasing triple: a cup).  The order of the
window system is the reversed order of the points; then the window system applies with letter `l` = list entry `l - 1`.
-/

open L13.WordDeletion

namespace OneLetter

/-- An alternating orientation that obeys the four-point rule on increasing 4-sets. -/
structure Orientation {n : ℕ} (cc : Fin n → Fin n → Fin n → Bool) : Prop where
  swap12 : ∀ {x y z : Fin n}, x ≠ y → y ≠ z → x ≠ z → cc y x z = !cc x y z
  swap23 : ∀ {x y z : Fin n}, x ≠ y → y ≠ z → x ≠ z → cc x z y = !cc x y z
  sig : ∀ {w x y z : Fin n}, w < x → x < y → y < z → sigOk (cc w x y) (cc w x z) (cc w y z) (cc x y z) = true

theorem count_bits (l : List Bool) : l.count true + l.count false = l.length := by
  induction l with
  | nil => rfl
  | cons b l ih => cases b <;> simp <;> omega

theorem sigOk_rev (a b c d : Bool) : sigOk d c b a = sigOk a b c d := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem sigOk_not (a b c d : Bool) : sigOk (!a) (!b) (!c) (!d) = sigOk a b c d := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

section

variable {n A B k a : ℕ} {cc : Fin n → Fin n → Fin n → Bool} {w : Fin n → List Bool} {f : Fin n → Fin n → ℕ × ℕ}
  {D : Finset ℕ}

/-- The label of a pair of window points: its diagonal `m`, and which of the two possible cells it is. -/
theorem label_cases (adm : Admissible (· < ·) (fun u v z => cc u v z = false) (fun u v z => cc u v z = true) w A B f)
    {u v : Fin n} (uv : u < v) (qu qv : Shape (A + B) a k)
    (hu : ∀ m, 1 ≤ m → m < A + B → cnt (letters (w u)) m + (if qu.zl ≤ m ∧ m < qu.zh then 1 else 0) =
      cnt D m + 1 + (if qu.tl ≤ m ∧ m < qu.th then 1 else 0))
    (hv : ∀ m, 1 ≤ m → m < A + B → cnt (letters (w v)) m + (if qv.zl ≤ m ∧ m < qv.zh then 1 else 0) =
      cnt D m + 1 + (if qv.tl ≤ m ∧ m < qv.th then 1 else 0)) :
    ∃ m, 1 ≤ m ∧ m < A + B ∧ (f u v).1 + B = m + (f u v).2 ∧
      (((f u v).1 = cnt D m + 1 ∧ (qu.zl ≤ m ∧ m < qu.zh) ∧ ¬ (qv.zl ≤ m ∧ m < qv.zh)) ∨
       ((f u v).1 = cnt D m + 2 ∧ (qv.tl ≤ m ∧ m < qv.th) ∧ ¬ (qu.tl ≤ m ∧ m < qu.th))) := by
  have e := adm.edge uv
  have h1 := e.xpos; have h2 := e.xbound; have h3 := e.ypos; have h4 := e.ybound
  have h5 := e.source; have h6 := e.target
  have len (z : Fin n) : (w z).length = A + B := by
    have c := adm.counts z
    have := count_bits (w z); omega
  generalize hm : (f u v).1 + B - (f u v).2 = m at h5 h6
  rw [x_eq_cnt _ _ (by rw [len]; omega)] at h5 h6
  have hu := hu m (by omega) (by omega)
  have hv := hv m (by omega) (by omega)
  refine ⟨m, by omega, by omega, by omega, ?_⟩
  have du := qu.h9; have dv := qv.h9; have du' := qu.h4; have dv' := qv.h4
  have two : (f u v).1 = cnt D m + 1 ∨ (f u v).1 = cnt D m + 2 := by split_ifs at hu hv <;> omega
  rcases two with h | h
  · refine Or.inl ⟨h, ?_, fun hc => ?_⟩
    · by_contra hc; rw [if_neg hc] at hu; split_ifs at hu <;> omega
    · rw [if_pos hc] at hv; split_ifs at hv <;> omega
  · refine Or.inr ⟨h, ?_, fun hc => ?_⟩
    · by_contra hc; rw [if_neg hc] at hv; split_ifs at hv <;> omega
    · rw [if_pos hc] at hu; split_ifs at hu <;> omega

/-- Numerical facts about the count of `D` that are used for the coordinates. -/
theorem slopes (hw : IsWindow (A + B) D a k) (m m' : ℕ) :
    (m ≤ m' → cnt D m ≤ cnt D m' ∧ m + cnt D m' ≤ m' + cnt D m) ∧
    (m < m' → m + 1 < a + k → a ≤ m' → m + 1 + cnt D m' ≤ m' + cnt D m) ∧
    (m ≤ m' → a ≤ m + 1 → m' < a + k → cnt D m' = cnt D m) := by
  have pos := hw.pos
  refine ⟨fun h => ⟨cnt_mono D h, cnt_slope D h⟩, fun h h1 h2 => ?_, fun h h1 h2 => ?_⟩
  · rcases Nat.lt_or_ge m a with h3 | h3
    · exact cnt_strict D h3 h2 fun hd => hw.disj a hd ⟨le_rfl, by omega⟩
    · exact cnt_strict D (Nat.lt_succ_self m) h fun hd => hw.disj _ hd ⟨by omega, h1⟩
  · exact cnt_const D h fun l h3 h4 hd => hw.disj l hd ⟨by omega, by omega⟩

end

end OneLetter
