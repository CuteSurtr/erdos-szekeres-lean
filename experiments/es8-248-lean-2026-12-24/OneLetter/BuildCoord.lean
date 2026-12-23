import OneLetter.Build
import OneLetter.Coord

/-! The window system of admissible words, with coordinates. -/

open L13.WordDeletion

namespace OneLetter

section

variable {n N A B k a : ℕ} {cc : Fin n → Fin n → Fin n → Bool} {w : Fin n → List Bool} {f : Fin n → Fin n → ℕ × ℕ}
  {D : Finset ℕ}

/-- first coordinate: `0` for Low points, otherwise the number of the row end of `Z` in the block -/
def Shape.fst {S a k : ℕ} (q : Shape S a k) : ℕ := if q.zh < a then 0 else q.zh - a + 1

/-- second coordinate: `k` for High points, otherwise the number of the start of `T` in the block -/
def Shape.snd {S a k : ℕ} (q : Shape S a k) : ℕ := if a + k ≤ q.tl then k else q.tl - a

noncomputable def csys (hc : Orientation cc) (hw : IsWindow (A + B) D a k)
    (adm : Admissible (· < ·) (fun u v z => cc u v z = false) (fun u v z => cc u v z = true) w A B f)
    (e : Fin N → Fin n) (he : StrictAnti e) (q : Fin N → Shape (A + B) a k)
    (hq : ∀ x m, 1 ≤ m → m < A + B → cnt (letters (w (e x))) m + (if (q x).zl ≤ m ∧ m < (q x).zh then 1 else 0) =
      cnt D m + 1 + (if (q x).tl ≤ m ∧ m < (q x).th then 1 else 0)) : CSys (Fin N) k where
  toSys := sys hc hw adm e he q hq
  a x := (q x).fst
  b x := (q x).snd
  a_le x := by have := (q x).h3; unfold Shape.fst; split_ifs <;> omega
  b_le x := by unfold Shape.snd; split_ifs <;> omega
  ab x := by
    have := (q x).h3; have := (q x).h9
    unfold Shape.fst Shape.snd; split_ifs <;> omega
  rho x := by
    have h3 := (q x).h3; have h4 := (q x).h4; have h10 := (q x).h10
    unfold Shape.fst Shape.snd
    intro h1 h2
    have := h10 (by split_ifs at h1; omega) (by split_ifs at h2 <;> omega)
    simp only [sys]
    exact ⟨decide_eq_true (by omega), decide_eq_true (by omega)⟩
  inc := by
    intro x y xy
    obtain ⟨m, m1, mS, hm, h⟩ := label_cases adm (he xy) (q y) (q x) (hq y) (hq x)
    have hm' : (f (e y) (e x)).1 + B - (f (e y) (e x)).2 = m := by omega
    have low := hw.low; have high := hw.high
    have x1 := (q x).h1; have x2 := (q x).h2; have x3 := (q x).h3; have x4 := (q x).h4; have x5 := (q x).h5
    have x6 := (q x).h6; have x7 := (q x).h7; have x8 := (q x).h8; have x9 := (q x).h9
    have y1 := (q y).h1; have y2 := (q y).h2; have y3 := (q y).h3; have y4 := (q y).h4; have y5 := (q y).h5
    have y6 := (q y).h6; have y7 := (q y).h7; have y8 := (q y).h8; have y9 := (q y).h9
    simp only [sys, hm']
    unfold Shape.fst Shape.snd
    rcases h with ⟨ha, hz, hn⟩ | ⟨ha, hz, hn⟩
    · simp only [if_pos ha, decide_eq_true_eq, decide_eq_false_iff_not]
      refine ⟨fun _ _ => ?_, fun _ _ => ?_, fun _ _ => ?_, fun _ _ => ?_⟩ <;> split_ifs <;> omega
    · simp only [if_neg (show ¬ (f (e y) (e x)).1 = cnt D m + 1 by omega), decide_eq_true_eq, decide_eq_false_iff_not,
        Bool.not_eq_true', Bool.not_eq_false']
      refine ⟨fun _ _ => ?_, fun _ _ => ?_, fun _ _ => ?_, fun _ _ => ?_⟩ <;> split_ifs <;> omega
  up := by
    intro x y z xy yz
    obtain ⟨m, m1, mS, hm, h⟩ := label_cases adm (he xy) (q y) (q x) (hq y) (hq x)
    obtain ⟨m', m1', mS', hm', h'⟩ := label_cases adm (he yz) (q z) (q y) (hq z) (hq y)
    have gcup := adm.cup_growth (he yz) (he xy)
    have em : (f (e y) (e x)).1 + B - (f (e y) (e x)).2 = m := by omega
    have em' : (f (e z) (e y)).1 + B - (f (e z) (e y)).2 = m' := by omega
    obtain ⟨r1, r2, r3⟩ := slopes hw m' m
    simp only [sys, em, em']
    intro h1 h2 hc
    have hc := gcup hc
    have x3 := (q x).h3; have x4 := (q x).h4
    have z1 := (q z).h1; have z3 := (q z).h3
    rcases h with ⟨ha, hz, hn⟩ | ⟨ha, hz, hn⟩
    · simp [ha] at h1
    rcases h' with ⟨hb, hy, hk⟩ | ⟨hb, hy, hk⟩
    · unfold Shape.fst Shape.snd
      split_ifs <;> omega
    · simp [show ¬ (f (e z) (e y)).1 = cnt D m' + 1 by omega] at h2

/-- A bound for window systems with coordinates is a bound for the points of a window. -/
theorem window_card_lt_of_csys {m : ℕ} (bound : ∀ (N : ℕ) (s : CSys (Fin N) k), ¬ Sys.HasOct s.chi → N < m)
    (hc : Orientation cc) (hw : IsWindow (A + B) D a k)
    (adm : Admissible (· < ·) (fun u v z => cc u v z = false) (fun u v z => cc u v z = true) w A B f)
    (noOct : ¬ Sys.HasOct cc) (Y : Finset (Fin n)) (hY : ∀ v ∈ Y, InWindow (A + B) D a k (letters (w v))) :
    Y.card < m := by
  classical
  let e : Fin Y.card → Fin n := fun i => Y.orderEmbOfFin rfl i.rev
  have he : StrictAnti e := fun i j h => (Y.orderEmbOfFin rfl).strictMono (Fin.rev_lt_rev.mpr h)
  have hs (i : Fin Y.card) := exists_shape hw (hY (e i) (Y.orderEmbOfFin_mem rfl i.rev))
  choose q hq using hs
  refine bound _ (csys hc hw adm e he q hq) ?_
  rintro ⟨g, inj, pos⟩
  refine noOct ⟨fun i => e (g i.rev), fun i j h => ?_, fun i j l ij jl => ?_⟩
  · exact Fin.rev_injective (inj (he.injective h))
  · exact pos l.rev j.rev i.rev (Fin.rev_lt_rev.mpr jl) (Fin.rev_lt_rev.mpr ij)

end

end OneLetter
