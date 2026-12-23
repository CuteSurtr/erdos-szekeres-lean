import OneLetter.Window

namespace OneLetter

variable {S a k : ℕ}

theorem col_lu (x y z : Shape S a k) {m m' d d' u v u' v' B : ℕ} {c : Bool}
    (m1 : 1 ≤ m) (mS : m < S) (m1' : 1 ≤ m') (mS' : m' < S)
    (s1 : m ≤ m' → d ≤ d' ∧ m + d' ≤ m' + d) (s2 : m < m' → m + 1 < a + k → a ≤ m' → m + 1 + d' ≤ m' + d)
    (s3 : m ≤ m' → a ≤ m + 1 → m' < a + k → d' = d)
    (r1 : m' ≤ m → d' ≤ d ∧ m' + d ≤ m + d') (r2 : m' < m → m' + 1 < a + k → a ≤ m → m' + 1 + d ≤ m + d')
    (r3 : m' ≤ m → a ≤ m' + 1 → m < a + k → d = d')
    (low : 2 ≤ a) (hm : u + B = m + v) (hm' : u' + B = m' + v')
    (gcap : c = false → u' < u) (gcup : c = true → v' < v)
    (ha : u = d + 2) (hz : x.tl ≤ m ∧ m < x.th) (hn : ¬ (y.tl ≤ m ∧ m < y.th))
    (hb : u' = d' + 1) (hy : z.zl ≤ m' ∧ m' < z.zh) (hk : ¬ (y.zl ≤ m' ∧ m' < y.zh)) :
    colOk (decide (y.th ≤ m)) (!decide (y.th ≤ m)) (decide (m' < y.zl)) (decide (m' < y.zl)) c = true := by
  have x1 := x.h1; have x2 := x.h2; have x3 := x.h3; have x4 := x.h4; have x5 := x.h5
  have x6 := x.h6; have x7 := x.h7; have x8 := x.h8; have x9 := x.h9
  have y1 := y.h1; have y2 := y.h2; have y3 := y.h3; have y4 := y.h4; have y5 := y.h5
  have y6 := y.h6; have y7 := y.h7; have y8 := y.h8; have y9 := y.h9
  have z1 := z.h1; have z2 := z.h2; have z3 := z.h3; have z4 := z.h4; have z5 := z.h5
  have z6 := z.h6; have z7 := z.h7; have z8 := z.h8; have z9 := z.h9
  by_cases hr : (y.th ≤ m) <;> by_cases hr' : (m' < y.zl) <;> cases c <;>
    simp only [hr, hr', decide_true, decide_false, colOk, Bool.and_true, Bool.and_false, Bool.not_true, Bool.not_false,
      if_true, if_false, Bool.false_eq_true, true_implies, reduceCtorEq, false_implies] at gcap gcup ⊢ <;> omega

theorem col_ll (x y z : Shape S a k) {m m' d d' u v u' v' B : ℕ} {c : Bool}
    (m1 : 1 ≤ m) (mS : m < S) (m1' : 1 ≤ m') (mS' : m' < S)
    (s1 : m ≤ m' → d ≤ d' ∧ m + d' ≤ m' + d) (s2 : m < m' → m + 1 < a + k → a ≤ m' → m + 1 + d' ≤ m' + d)
    (s3 : m ≤ m' → a ≤ m + 1 → m' < a + k → d' = d)
    (r1 : m' ≤ m → d' ≤ d ∧ m' + d ≤ m + d') (r2 : m' < m → m' + 1 < a + k → a ≤ m → m' + 1 + d ≤ m + d')
    (r3 : m' ≤ m → a ≤ m' + 1 → m < a + k → d = d')
    (low : 2 ≤ a) (hm : u + B = m + v) (hm' : u' + B = m' + v')
    (gcap : c = false → u' < u) (gcup : c = true → v' < v)
    (ha : u = d + 2) (hz : x.tl ≤ m ∧ m < x.th) (hn : ¬ (y.tl ≤ m ∧ m < y.th))
    (hb : u' = d' + 2) (hy : y.tl ≤ m' ∧ m' < y.th) (hk : ¬ (z.tl ≤ m' ∧ m' < z.th)) :
    colOk (decide (y.th ≤ m)) (!decide (y.th ≤ m)) (decide (z.th ≤ m')) (!decide (z.th ≤ m')) c = true := by
  have x1 := x.h1; have x2 := x.h2; have x3 := x.h3; have x4 := x.h4; have x5 := x.h5
  have x6 := x.h6; have x7 := x.h7; have x8 := x.h8; have x9 := x.h9
  have y1 := y.h1; have y2 := y.h2; have y3 := y.h3; have y4 := y.h4; have y5 := y.h5
  have y6 := y.h6; have y7 := y.h7; have y8 := y.h8; have y9 := y.h9
  have z1 := z.h1; have z2 := z.h2; have z3 := z.h3; have z4 := z.h4; have z5 := z.h5
  have z6 := z.h6; have z7 := z.h7; have z8 := z.h8; have z9 := z.h9
  by_cases hr : (y.th ≤ m) <;> by_cases hr' : (z.th ≤ m') <;> cases c <;>
    simp only [hr, hr', decide_true, decide_false, colOk, Bool.and_true, Bool.and_false, Bool.not_true, Bool.not_false,
      if_true, if_false, Bool.false_eq_true, true_implies, reduceCtorEq, false_implies] at gcap gcup ⊢ <;> omega

end OneLetter
