import OneLetter.Label
import OneLetter.TableU
import OneLetter.TableL

/-! # The window system, and Theorem K6 for admissible words -/

open L13.WordDeletion

namespace OneLetter

variable {n A B k a N : ℕ} {cc : Fin n → Fin n → Fin n → Bool} {w : Fin n → List Bool}
  {f : Fin n → Fin n → ℕ × ℕ} {D : Finset ℕ}

/-- The window system of the points `e 0 > e 1 > ...`, all of whose words belong to the window. -/
def sys (hc : Orientation cc) (hw : IsWindow (A + B) D a k)
    (adm : Admissible (· < ·) (fun u v z => cc u v z = false) (fun u v z => cc u v z = true) w A B f)
    (e : Fin N → Fin n) (he : StrictAnti e) (q : Fin N → Shape (A + B) a k)
    (hq : ∀ i m, 1 ≤ m → m < A + B → cnt (letters (w (e i))) m + (if (q i).zl ≤ m ∧ m < (q i).zh then 1 else 0) =
      cnt D m + 1 + (if (q i).tl ≤ m ∧ m < (q i).th then 1 else 0)) : Sys (Fin N) where
  e i := decide ((q i).zh ≤ (q i).zl)
  g i := decide ((q i).th ≤ (q i).tl)
  r x y :=
    let L := f (e y) (e x)
    let m := L.1 + B - L.2
    if L.1 = cnt D m + 1 then decide (m < (q x).zl) else decide ((q y).th ≤ m)
  t x y :=
    let L := f (e y) (e x)
    let m := L.1 + B - L.2
    if L.1 = cnt D m + 1 then decide (m < (q x).zl) else !decide ((q y).th ≤ m)
  chi x y z := cc (e z) (e y) (e x)
  swap12 := fun h1 h2 h3 => hc.swap23 (he.injective.ne h2.symm) (he.injective.ne h1.symm) (he.injective.ne h3.symm)
  swap23 := fun h1 h2 h3 => hc.swap12 (he.injective.ne h2.symm) (he.injective.ne h1.symm) (he.injective.ne h3.symm)
  sig := fun h1 h2 h3 => by rw [sigOk_rev]; exact hc.sig (he h3) (he h2) (he h1)
  pair := by
    intro x y xy
    obtain ⟨m, m1, mS, hm, h⟩ := label_cases adm (he xy) (q y) (q x) (hq y) (hq x)
    have hm' : (f (e y) (e x)).1 + B - (f (e y) (e x)).2 = m := by omega
    simp only [hm']
    have x2 := (q x).h2; have x3 := (q x).h3; have x4 := (q x).h4; have x5 := (q x).h5
    have x7 := (q x).h7; have y2 := (q y).h2; have y5 := (q y).h5; have y8 := (q y).h8
    have x1 := (q x).h1; have x6 := (q x).h6
    rcases h with ⟨ha, hz, hnz⟩ | ⟨ha, ht, hnt⟩
    · rw [if_pos ha, if_pos ha]
      have ey : decide ((q y).zh ≤ (q y).zl) = false := decide_eq_false (by omega)
      by_cases hr : m < (q x).zl
      · have gx : decide ((q x).th ≤ (q x).tl) = true := decide_eq_true (by omega)
        have ex : decide ((q x).zh ≤ (q x).zl) = false := decide_eq_false (by omega)
        rw [ey, gx, ex, decide_eq_true hr]; rfl
      · rw [ey, decide_eq_false hr]; simp [pairOk]
    · rw [if_neg (by omega), if_neg (by omega)]
      have gx : decide ((q x).th ≤ (q x).tl) = false := decide_eq_false (by omega)
      by_cases hr : (q y).th ≤ m
      · have ey : decide ((q y).zh ≤ (q y).zl) = true := decide_eq_true (by omega)
        have gy : decide ((q y).th ≤ (q y).tl) = false := decide_eq_false (by omega)
        rw [ey, gx, gy, decide_eq_true hr]; rfl
      · rw [gx, decide_eq_false hr]; simp [pairOk]
  col := by
    intro x y z xy yz
    obtain ⟨m, m1, mS, hm, h⟩ := label_cases adm (he xy) (q y) (q x) (hq y) (hq x)
    obtain ⟨m', m1', mS', hm', h'⟩ := label_cases adm (he yz) (q z) (q y) (hq z) (hq y)
    have gcap := adm.cap_growth (he yz) (he xy)
    have gcup := adm.cup_growth (he yz) (he xy)
    have em : (f (e y) (e x)).1 + B - (f (e y) (e x)).2 = m := by omega
    have em' : (f (e z) (e y)).1 + B - (f (e z) (e y)).2 = m' := by omega
    simp only [em, em']
    obtain ⟨s1, s2, s3⟩ := slopes hw m m'
    obtain ⟨r1, r2, r3⟩ := slopes hw m' m
    rcases h with ⟨ha, hz, hn⟩ | ⟨ha, hz, hn⟩ <;> rcases h' with ⟨hb, hy, hk⟩ | ⟨hb, hy, hk⟩
    · rw [if_pos ha, if_pos ha, if_pos hb, if_pos hb]
      exact col_uu _ _ _ m1 mS m1' mS' s1 s2 s3 r1 r2 r3 hw.low hm hm' gcap gcup ha hz hn hb hy hk
    · rw [if_pos ha, if_pos ha, if_neg (by omega), if_neg (by omega)]
      exact col_ul _ _ _ m1 mS m1' mS' s1 s2 s3 r1 r2 r3 hw.low hm hm' gcap gcup ha hz hn hb hy hk
    · rw [if_neg (by omega), if_neg (by omega), if_pos hb, if_pos hb]
      exact col_lu _ _ _ m1 mS m1' mS' s1 s2 s3 r1 r2 r3 hw.low hm hm' gcap gcup ha hz hn hb hy hk
    · rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]
      exact col_ll _ _ _ m1 mS m1' mS' s1 s2 s3 r1 r2 r3 hw.low hm hm' gcap gcup ha hz hn hb hy hk

/-- **Theorem K6 for admissible words.**  If the orientation has no eight points in convex position, at most 22 points
have their word in a given one-letter window.  There is no restriction on the number `k` of rows. -/
theorem window_card_le (hc : Orientation cc) (hw : IsWindow (A + B) D a k)
    (adm : Admissible (· < ·) (fun u v z => cc u v z = false) (fun u v z => cc u v z = true) w A B f)
    (noOct : ¬ Sys.HasOct cc) (Y : Finset (Fin n)) (hY : ∀ v ∈ Y, InWindow (A + B) D a k (letters (w v))) :
    Y.card ≤ 22 := by
  classical
  let e : Fin Y.card → Fin n := fun i => Y.orderEmbOfFin rfl i.rev
  have he : StrictAnti e := fun i j h => (Y.orderEmbOfFin rfl).strictMono (Fin.rev_lt_rev.mpr h)
  have hs (i : Fin Y.card) := exists_shape hw (hY (e i) (Y.orderEmbOfFin_mem rfl i.rev))
  choose q hq using hs
  have := (sys hc hw adm e he q hq).card_le (by
    rintro ⟨g, inj, pos⟩
    refine noOct ⟨fun i => e (g i.rev), fun i j h => ?_, fun i j l ij jl => ?_⟩
    · exact Fin.rev_injective (inj (he.injective h))
    · exact pos l.rev j.rev i.rev (Fin.rev_lt_rev.mpr jl) (Fin.rev_lt_rev.mpr ij))
  simpa using this

end OneLetter
