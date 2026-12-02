import Tri.Enc

/-!
# Soundness of the encoder with unknown centre orientations (Std-only)
-/

set_option linter.unusedSimpArgs false

namespace Tri
open EncB HT Ang

/-- Elementary facts about the parameters. -/
structure ParOk (p : Par) : Prop where
  tpos : 0 < p.t
  nt : p.n = p.m * p.t
  knShift : ∀ a b, a < p.n → b < p.n → p.kn ((a + p.t) % p.n) ((b + p.t) % p.n) = p.kn a b
  knSwap : ∀ a b, a < p.n → b < p.n → a ≠ b → p.kn b a = (p.kn a b).map (!·)
  knIrrefl : ∀ a, a < p.n → p.kn a a = some false
  odd : ∀ a b, a < p.n → b < p.n → 2 * ((b + p.n - a) % p.n) ≠ p.n

/-- What the clauses say about a labelled configuration (`s`: representatives of excluded symmetric polygons). -/
structure Sem (p : Par) (s : Nat) where
  T : Nat → Nat → Nat → Prop
  O : Nat → Nat → Prop
  cyc : ∀ {a b d}, T a b d → T b d a
  swap : ∀ {a b d}, a < p.n → b < p.n → d < p.n → a ≠ b → a ≠ d → b ≠ d → (T b a d ↔ ¬T a b d)
  shift : ∀ {a b d}, a < p.n → b < p.n → d < p.n →
    (T ((a + p.t) % p.n) ((b + p.t) % p.n) ((d + p.t) % p.n) ↔ T a b d)
  oShift : ∀ {a b}, a < p.n → b < p.n → (O ((a + p.t) % p.n) ((b + p.t) % p.n) ↔ O a b)
  oSwap : ∀ {a b}, a < p.n → b < p.n → a ≠ b → (O b a ↔ ¬O a b)
  oKn : ∀ {a b v}, a < p.n → b < p.n → p.kn a b = some v → (O a b ↔ v = true)
  mono1 : ∀ {a d}, a < p.n → 2 ≤ d → d < p.n → O a (p.at a d) → O a (p.at a (d - 1))
  mono2 : ∀ {a d}, a < p.n → 2 ≤ d → d < p.n → O a (p.at a d) → O (p.at a 1) (p.at a d)
  ins : ∀ {a b d}, a < p.n → b < p.n → d < p.n → a ≠ b → a ≠ d → b ≠ d → O a b → O b d → O d a → T a b d
  gp : ∀ {a b d e}, a < p.n → b < p.n → d < p.n → e < p.n → a ≠ b → a ≠ d → a ≠ e → b ≠ d → b ≠ e → d ≠ e →
    ((O a b ↔ T a d e) ∨ ¬(O a d ↔ T a b e) ∨ (O a e ↔ T a b d)) ∧
    (¬(O a b ↔ T a d e) ∨ (O a d ↔ T a b e) ∨ ¬(O a e ↔ T a b d))
  acyc : ∀ {a b d e}, a < p.n → b < p.n → d < p.n → e < p.n → a ≠ b → a ≠ d → a ≠ e → b ≠ d → b ≠ e → d ≠ e →
    (T a b d ∨ ¬T a b e ∨ T a d e ∨ ¬T b d e) ∧ (¬T a b d ∨ T a b e ∨ ¬T a d e ∨ T b d e)
  C : Bool → Nat → Nat → Nat → Nat → Prop
  c3 : ∀ f a y z, a < p.t → 1 ≤ y → y < z → z < p.n → (T a (p.at a y) (p.at a z) ↔ f = true) → C f 3 a y z
  cext : ∀ f k a y z w, a < p.t → 1 ≤ y → y < z → z < w → w < p.n → 3 ≤ k → k + 1 < p.K →
    C f k a y z → (T (p.at a y) (p.at a z) (p.at a w) ↔ f = true) → C f (k + 1) a z w
  clast : ∀ f k a y z w, a < p.t → 1 ≤ y → y < z → z < w → w < p.n → 3 ≤ k → k + 1 = p.K →
    C f k a y z → O a (p.at a w) → ¬(T (p.at a y) (p.at a z) (p.at a w) ↔ f = true)
  G : Bool → Nat → Nat → Nat → Prop
  cend : ∀ f k a y z, a < p.t → 1 ≤ y → y < z → z < p.n → C f k a y z → G f k a z
  comb : ∀ k l a z, 3 ≤ k → 3 ≤ l → k + l = p.K + 2 → a < p.t → 1 ≤ z → z < p.n → O a (p.at a z) →
    G true k a z → G false l a z → False
  W : Nat → Nat → Nat → Nat → Nat → Prop
  w4 : ∀ a b y z, a < p.t → a < b → b < y → y < z → z < p.n → O a b → O b y → O y z → T a b y → T b y z → W 4 a b y z
  wext : ∀ k a b x y z, a < p.t → 4 ≤ k → k + 1 < p.K → a < b → b < x → x < y → y < z → z < p.n →
    W k a b x y → O y z → T x y z → W (k + 1) a b y z
  wlast : ∀ k a b x y z, a < p.t → k + 1 = p.K → a < b → b < x → x < y → y < z → z < p.n →
    W k a b x y → O y z → O z a → T x y z → T y z a → T z a b → False
  sym : ∀ L ∈ combos s 0 p.t, (∀ u ∈ p.symTurns L, T u.1 u.2.1 u.2.2) → False

variable {p : Par} {s : Nat}

/-- The hull edges of the points outside the used orbits. -/
def Sem.Edge (S : Sem p s) (U : List Nat) (x y : Nat) : Prop :=
  x ∈ p.free U ∧ y ∈ p.free U ∧ x ≠ y ∧ S.O x y ∧ ∀ z ∈ p.free U, z ≠ x → z ≠ y → S.T x y z

/-- The truth value of the variable with a given code; `U`: the used orbits of the edge variables. -/
def Sem.tau (S : Sem p s) (U : List Nat) (c : Nat) : Prop :=
  if c = 1 then True
  else
    let v := c - 2
    let z := v % p.n
    let y := v / p.n % p.n
    let b := v / p.n / p.n % p.n
    let a := v / p.n / p.n / p.n % p.n
    let tag := v / p.n / p.n / p.n / p.n
    if tag = 0 then S.T b y z
    else if tag < p.K then S.C true tag a y z
    else if tag < 2 * p.K then S.C false (tag - p.K) a y z
    else if tag < 3 * p.K then S.G true (tag - 2 * p.K) a z
    else if tag < 4 * p.K then S.G false (tag - 3 * p.K) a z
    else if tag < 5 * p.K then S.W (tag - 4 * p.K) a b y z
    else if tag = 5 * p.K then S.Edge U y z
    else S.O y z

section Tau
variable (S : Sem p s) (U : List Nat)

theorem tau_one : S.tau U 1 := by rw [Sem.tau, if_pos rfl]; trivial

theorem tau_tri {x y z : Nat} (hx : x < p.n) (hy : y < p.n) (hz : z < p.n) :
    S.tau U (code p.n 0 0 x y z) ↔ S.T x y z := by
  obtain ⟨h1, -, h3, h4, h5⟩ := code_parts (tag := 0) (a := 0) (show 0 < p.n by omega) hx hy hz
  have := code_ge p.n 0 0 x y z
  simp only [Sem.tau]
  rw [if_neg (by omega), h1, h3, h4, h5, if_pos rfl]

theorem tau_c {f : Bool} {k a y z : Nat} (hk : 0 < k) (hkK : k < p.K) (ha : a < p.n) (hy : y < p.n) (hz : z < p.n) :
    S.tau U (code p.n (if f then k else p.K + k) a 0 y z) ↔ S.C f k a y z := by
  obtain ⟨h1, h2, -, h4, h5⟩ := code_parts (tag := if f then k else p.K + k) (b := 0) ha (show 0 < p.n by omega) hy hz
  have := code_ge p.n (if f then k else p.K + k) a 0 y z
  simp only [Sem.tau]
  rw [if_neg (by omega), h1, h2, h4, h5]
  cases f
  · simp only [Bool.false_eq_true, if_false]
    rw [if_neg (by omega), if_neg (by omega), if_pos (by omega), Nat.add_sub_cancel_left]
  · simp only [if_true]
    rw [if_neg (by omega), if_pos (by omega)]

theorem tau_g {f : Bool} {k a z : Nat} (hkK : k < p.K) (ha : a < p.n) (hz : z < p.n) :
    S.tau U (code p.n (if f then 2 * p.K + k else 3 * p.K + k) a 0 0 z) ↔ S.G f k a z := by
  obtain ⟨h1, h2, -, -, h5⟩ := code_parts (tag := if f then 2 * p.K + k else 3 * p.K + k) (b := 0) (y := 0) ha
    (show 0 < p.n by omega) (show 0 < p.n by omega) hz
  have := code_ge p.n (if f then 2 * p.K + k else 3 * p.K + k) a 0 0 z
  simp only [Sem.tau]
  rw [if_neg (by omega), h1, h2, h5]
  cases f
  · simp only [Bool.false_eq_true, if_false]
    rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega),
      Nat.add_sub_cancel_left]
  · simp only [if_true]
    rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega), Nat.add_sub_cancel_left]

theorem tau_w {k a b y z : Nat} (hkK : k < p.K) (ha : a < p.n) (hb : b < p.n) (hy : y < p.n) (hz : z < p.n) :
    S.tau U (code p.n (4 * p.K + k) a b y z) ↔ S.W k a b y z := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := code_parts (tag := 4 * p.K + k) ha hb hy hz
  have := code_ge p.n (4 * p.K + k) a b y z
  simp only [Sem.tau]
  rw [if_neg (by omega), h1, h2, h3, h4, h5, if_neg (by omega), if_neg (by omega), if_neg (by omega),
    if_neg (by omega), if_neg (by omega), if_pos (by omega), Nat.add_sub_cancel_left]

theorem tau_e {y z : Nat} (hK : 0 < p.K) (hy : y < p.n) (hz : z < p.n) :
    S.tau U (code p.n (5 * p.K) 0 0 y z) ↔ S.Edge U y z := by
  obtain ⟨h1, -, -, h4, h5⟩ := code_parts (tag := 5 * p.K) (a := 0) (b := 0) (show 0 < p.n by omega)
    (show 0 < p.n by omega) hy hz
  have := code_ge p.n (5 * p.K) 0 0 y z
  simp only [Sem.tau]
  rw [if_neg (by omega), h1, h4, h5, if_neg (by omega), if_neg (by omega), if_neg (by omega),
    if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos rfl]

theorem tau_o {y z : Nat} (hK : 0 < p.K) (hy : y < p.n) (hz : z < p.n) :
    S.tau U (code p.n (5 * p.K + 1) 0 0 y z) ↔ S.O y z := by
  obtain ⟨h1, -, -, h4, h5⟩ := code_parts (tag := 5 * p.K + 1) (a := 0) (b := 0) (show 0 < p.n by omega)
    (show 0 < p.n by omega) hy hz
  have := code_ge p.n (5 * p.K + 1) 0 0 y z
  simp only [Sem.tau]
  rw [if_neg (by omega), h1, h4, h5, if_neg (by omega), if_neg (by omega), if_neg (by omega),
    if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]

end Tau

/-! ## Triples -/

theorem Sem.cyc_iff (S : Sem p s) {a b d : Nat} : S.T a b d ↔ S.T b d a :=
  ⟨S.cyc, fun h => S.cyc (S.cyc h)⟩

/-- The specification of `sort3`. -/
theorem sort3_spec (S : Sem p s) {a b d : Nat} (h : Dist p.n a b d) :
    Dist p.n (sort3 a b d).1 (sort3 a b d).2.1 (sort3 a b d).2.2.1 ∧
      ((sort3 a b d).2.2.2 = true → (S.T (sort3 a b d).1 (sort3 a b d).2.1 (sort3 a b d).2.2.1 ↔ S.T a b d)) ∧
      ((sort3 a b d).2.2.2 = false → (S.T (sort3 a b d).1 (sort3 a b d).2.1 (sort3 a b d).2.2.1 ↔ ¬S.T a b d)) := by
  obtain ⟨ha, hb, hd, hab, had, hbd⟩ := h
  unfold sort3
  split
  · split
    · exact ⟨⟨ha, hb, hd, hab, had, hbd⟩, fun _ => Iff.rfl, fun h => absurd h (by simp)⟩
    · split
      · refine ⟨⟨ha, hd, hb, had, hab, Ne.symm hbd⟩, fun h => absurd h (by simp), fun _ => ?_⟩
        rw [S.cyc_iff (a := a) (b := d) (d := b), S.cyc_iff (a := d) (b := b) (d := a)]
        exact S.swap ha hb hd hab had hbd
      · exact ⟨⟨hd, ha, hb, Ne.symm had, Ne.symm hbd, hab⟩, fun _ => S.cyc_iff, fun h => absurd h (by simp)⟩
  · split
    · exact ⟨⟨hb, ha, hd, Ne.symm hab, hbd, had⟩, fun h => absurd h (by simp), fun _ => S.swap ha hb hd hab had hbd⟩
    · split
      · refine ⟨⟨hb, hd, ha, hbd, Ne.symm hab, Ne.symm had⟩, fun _ => S.cyc_iff.symm, fun h => absurd h (by simp)⟩
      · refine ⟨⟨hd, hb, ha, Ne.symm hbd, Ne.symm had, Ne.symm hab⟩, fun h => absurd h (by simp), fun _ => ?_⟩
        rw [S.cyc_iff (a := d) (b := b) (d := a)]
        exact S.swap ha hb hd hab had hbd

theorem shift_dist {a b d : Nat} (k : Nat) (h : Dist p.n a b d) :
    Dist p.n ((a + k * p.t) % p.n) ((b + k * p.t) % p.n) ((d + k * p.t) % p.n) := by
  obtain ⟨ha, hb, hd, hab, had, hbd⟩ := h
  have hn : 0 < p.n := by omega
  have key : ∀ {x y : Nat}, x < p.n → y < p.n → x ≠ y → (x + k * p.t) % p.n ≠ (y + k * p.t) % p.n := by
    intro x y hx hy hxy he
    apply hxy
    have h1 := Nat.mod_add_div (x + k * p.t) p.n
    have h2 := Nat.mod_add_div (y + k * p.t) p.n
    rw [he] at h1
    rcases Nat.lt_trichotomy ((x + k * p.t) / p.n) ((y + k * p.t) / p.n) with hlt | heq | hgt
    · have := Nat.mul_le_mul_left p.n (Nat.succ_le_of_lt hlt)
      rw [Nat.mul_succ] at this
      omega
    · rw [heq] at h1; omega
    · have := Nat.mul_le_mul_left p.n (Nat.succ_le_of_lt hgt)
      rw [Nat.mul_succ] at this
      omega
  exact ⟨Nat.mod_lt _ hn, Nat.mod_lt _ hn, Nat.mod_lt _ hn, key ha hb hab, key ha hd had, key hb hd hbd⟩

theorem shift_iff (S : Sem p s) {a b d : Nat} (h : Dist p.n a b d) : ∀ k : Nat,
    (S.T ((a + k * p.t) % p.n) ((b + k * p.t) % p.n) ((d + k * p.t) % p.n) ↔ S.T a b d)
  | 0 => by
    obtain ⟨ha, hb, hd, -⟩ := h
    simp only [Nat.zero_mul, Nat.add_zero, Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb, Nat.mod_eq_of_lt hd]
  | k + 1 => by
    have hk := shift_dist k h
    rw [← shift_iff S h k, ← S.shift hk.1 hk.2.1 hk.2.2.1]
    have e : ∀ x : Nat, (x + (k + 1) * p.t) % p.n = ((x + k * p.t) % p.n + p.t) % p.n := by
      intro x
      rw [Nat.mod_add_mod, Nat.add_mul, Nat.one_mul, Nat.add_assoc]
    rw [e, e, e]

theorem oShifts (S : Sem p s) {a b : Nat} (ha : a < p.n) (hb : b < p.n) : ∀ k : Nat,
    (S.O ((a + k * p.t) % p.n) ((b + k * p.t) % p.n) ↔ S.O a b)
  | 0 => by simp only [Nat.zero_mul, Nat.add_zero, Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb]
  | k + 1 => by
    have hn : 0 < p.n := by omega
    have e : ∀ x : Nat, (x + (k + 1) * p.t) % p.n = ((x + k * p.t) % p.n + p.t) % p.n := by
      intro x
      rw [Nat.mod_add_mod, Nat.add_mul, Nat.one_mul, Nat.add_assoc]
    rw [e a, e b, S.oShift (Nat.mod_lt _ hn) (Nat.mod_lt _ hn), oShifts S ha hb k]

/-- The value of a candidate of the orbit. -/
theorem cand_spec (S : Sem p s) (U : List Nat) {x y z : Nat} (h : Dist p.n x y z) (k : Nat) :
    ((p.cand x y z k).2 = true → (S.tau U (p.cand x y z k).1 ↔ S.T x y z)) ∧
      ((p.cand x y z k).2 = false → (S.tau U (p.cand x y z k).1 ↔ ¬S.T x y z)) ∧ 2 ≤ (p.cand x y z k).1 := by
  have hk := shift_dist k h
  obtain ⟨⟨h1, h2, h3, -⟩, h5, h6⟩ := sort3_spec S hk
  have hs := shift_iff S h k
  refine ⟨fun hf => ?_, fun hf => ?_, code_ge _ _ _ _ _ _⟩
  · simp only [Par.cand] at hf ⊢
    rw [tau_tri S U h1 h2 h3, h5 hf, hs]
  · simp only [Par.cand] at hf ⊢
    rw [tau_tri S U h1 h2 h3, h6 hf, hs]

theorem repr_mem (x y z : Nat) : ∃ k, p.repr x y z = p.cand x y z k := by
  unfold Par.repr
  have key : ∀ (l : List Nat) (u : Nat × Bool), (∃ k, u = p.cand x y z k) →
      ∃ k, l.foldl (fun u k => minC u (p.cand x y z k)) u = p.cand x y z k := by
    intro l
    induction l with
    | nil => intro u h; exact h
    | cons j l ih =>
      intro u h
      rw [List.foldl_cons]
      apply ih
      unfold minC
      split
      · exact ⟨j, rfl⟩
      · exact h
  exact key _ _ ⟨0, rfl⟩

theorem holds_one (S : Sem p s) (U : List Nat) : CodeLitHolds (S.tau U) 1 := Or.inl ⟨by decide, tau_one S U⟩

theorem not_holds_neg_one (S : Sem p s) (U : List Nat) : ¬CodeLitHolds (S.tau U) (-1) := by
  rw [holds_neg (by decide)]
  exact fun h => h (holds_one S U)

/-- **The literal of a triple.** -/
theorem holds_tri (S : Sem p s) (U : List Nat) {a b d : Nat} (h : Dist p.n a b d) :
    CodeLitHolds (S.tau U) (p.triLit a b d) ↔ S.T a b d := by
  obtain ⟨hs, h5, h6⟩ := sort3_spec S h
  unfold Par.triLit
  simp only
  split
  · rename_i hin
    simp only [Par.inside, Bool.and_eq_true, beq_iff_eq] at hin
    have hT := S.ins hs.1 hs.2.1 hs.2.2.1 hs.2.2.2.1 hs.2.2.2.2.1 hs.2.2.2.2.2
      ((S.oKn hs.1 hs.2.1 hin.1.1).2 rfl) ((S.oKn hs.2.1 hs.2.2.1 hin.1.2).2 rfl) ((S.oKn hs.2.2.1 hs.1 hin.2).2 rfl)
    split
    · rename_i hf
      exact ⟨fun _ => (h5 hf).1 hT, fun _ => holds_one S U⟩
    · rename_i hf
      have hf' : (sort3 a b d).2.2.2 = false := by simpa using hf
      exact ⟨fun h' => absurd h' (not_holds_neg_one S U), fun h' => absurd h' ((h6 hf').1 hT)⟩
  · obtain ⟨k, hk⟩ := repr_mem (p := p) (sort3 a b d).1 (sort3 a b d).2.1 (sort3 a b d).2.2.1
    rw [hk]
    obtain ⟨c1, c2, c3⟩ := cand_spec S U hs k
    split
    · rename_i he
      rw [holds_pos (by omega)]
      rw [beq_iff_eq] at he
      cases hf : (sort3 a b d).2.2.2 with
      | true => rw [c1 (by rw [he, hf]), h5 hf]
      | false =>
        rw [c2 (by rw [he, hf]), h6 hf]
        exact Classical.not_not
    · rename_i he
      rw [holds_neg (by omega), holds_pos (by omega)]
      rw [beq_iff_eq] at he
      cases hf : (sort3 a b d).2.2.2 with
      | true =>
        rw [c2 (by rw [hf] at he; simpa using he), h5 hf]
        exact Classical.not_not
      | false =>
        rw [c1 (by rw [hf] at he; simpa using he), h6 hf]
        exact Classical.not_not

theorem triLit_ne (a b d : Nat) : p.triLit a b d ≠ 0 := by
  unfold Par.triLit
  simp only
  split
  · split <;> decide
  · obtain ⟨k, hk⟩ := repr_mem (p := p) (sort3 a b d).1 (sort3 a b d).2.1 (sort3 a b d).2.2.1
    rw [hk]
    have : 2 ≤ (p.cand (sort3 a b d).1 (sort3 a b d).2.1 (sort3 a b d).2.2.1 k).1 := code_ge _ _ _ _ _ _
    split <;> omega

theorem holds_neg_tri (S : Sem p s) (U : List Nat) {a b d : Nat} (h : Dist p.n a b d) :
    CodeLitHolds (S.tau U) (-(p.triLit a b d)) ↔ ¬S.T a b d := by
  rw [holds_neg (triLit_ne a b d), holds_tri S U h]

/-! ## Brackets -/

theorem t_le_n (hp : ParOk p) (hn : 0 < p.n) : p.t ≤ p.n := by
  have hm : 0 < p.m := by
    rcases Nat.eq_zero_or_pos p.m with h | h
    · have := hp.nt; rw [h, Nat.zero_mul] at this; omega
    · exact h
  rw [hp.nt]
  exact Nat.le_mul_of_pos_left _ hm

/-- Reduce a pair of labels to a representative of its orbit. -/
theorem reduce_pair (hp : ParOk p) {x y : Nat} (hx : x < p.n) (hy : y < p.n) :
    x % p.t < p.n ∧ (y + p.n - (x - x % p.t)) % p.n < p.n ∧ (x % p.t + x / p.t * p.t) % p.n = x ∧
      ((y + p.n - (x - x % p.t)) % p.n + x / p.t * p.t) % p.n = y := by
  have hn : 0 < p.n := by omega
  have hxt : x % p.t < p.t := Nat.mod_lt _ hp.tpos
  have hxm : x % p.t ≤ x := Nat.mod_le _ _
  have hdiv : x - x % p.t = x / p.t * p.t := by
    have := Nat.div_add_mod x p.t
    rw [Nat.mul_comm] at this
    omega
  refine ⟨by omega, Nat.mod_lt _ hn, ?_, ?_⟩
  · rw [← hdiv, Nat.add_sub_cancel' hxm, Nat.mod_eq_of_lt hx]
  · rw [Nat.mod_add_mod, ← hdiv]
    have : y + p.n - (x - x % p.t) + (x - x % p.t) = y + p.n := by omega
    rw [this, Nat.add_mod_right, Nat.mod_eq_of_lt hy]

theorem oLit_ne (a b : Nat) : p.oLit a b ≠ 0 := by
  unfold Par.oLit
  split
  · decide
  · decide
  · split
    · have := code_ge p.n (5 * p.K + 1) 0 0 (a % p.t) ((b + p.n - (a - a % p.t)) % p.n); omega
    · have := code_ge p.n (5 * p.K + 1) 0 0 (b % p.t) ((a + p.n - (b - b % p.t)) % p.n); omega

theorem holds_oCode (hp : ParOk p) (hK : 0 < p.K) (S : Sem p s) (U : List Nat) {a b : Nat} (ha : a < p.n) (hb : b < p.n) :
    CodeLitHolds (S.tau U) (code p.n (5 * p.K + 1) 0 0 (a % p.t) ((b + p.n - (a - a % p.t)) % p.n) : Int) ↔ S.O a b := by
  obtain ⟨h1, h2, h3, h4⟩ := reduce_pair hp ha hb
  rw [holds_pos (by have := code_ge p.n (5 * p.K + 1) 0 0 (a % p.t) ((b + p.n - (a - a % p.t)) % p.n); omega),
    tau_o S U hK h1 h2, ← oShifts S h1 h2 (a / p.t), h3, h4]

/-- **The literal of a bracket.** -/
theorem holds_o (hp : ParOk p) (hK : 0 < p.K) (S : Sem p s) (U : List Nat) {a b : Nat} (ha : a < p.n) (hb : b < p.n)
    (hab : a ≠ b) : CodeLitHolds (S.tau U) (p.oLit a b) ↔ S.O a b := by
  unfold Par.oLit
  split
  · rename_i hk
    exact ⟨fun _ => (S.oKn ha hb hk).2 rfl, fun _ => holds_one S U⟩
  · rename_i hk
    refine ⟨fun h => absurd h (not_holds_neg_one S U), fun h => ?_⟩
    have := (S.oKn ha hb hk).1 h
    exact absurd this (by decide)
  · split
    · exact holds_oCode hp hK S U ha hb
    · rw [holds_neg (by have := code_ge p.n (5 * p.K + 1) 0 0 (b % p.t) ((a + p.n - (b - b % p.t)) % p.n); omega),
        holds_oCode hp hK S U hb ha, S.oSwap ha hb hab]
      exact Classical.not_not

theorem holds_neg_o (hp : ParOk p) (hK : 0 < p.K) (S : Sem p s) (U : List Nat) {a b : Nat} (ha : a < p.n) (hb : b < p.n)
    (hab : a ≠ b) : CodeLitHolds (S.tau U) (-(p.oLit a b)) ↔ ¬S.O a b := by
  rw [holds_neg (oLit_ne a b), holds_o hp hK S U ha hb hab]

/-! ## Windows -/

theorem mem_win {a d : Nat} : d ∈ p.win a ↔ 1 ≤ d ∧ d < p.n ∧ p.kn a (p.at a d) ≠ some false := by
  simp only [Par.win, List.mem_filter, mem_rng, and_assoc, bne_iff_ne, ne_eq]

theorem at_lt {a d : Nat} (hn : 0 < p.n) : p.at a d < p.n := Nat.mod_lt _ hn

theorem at_ne {a y z : Nat} (hy : y < p.n) (hz : z < p.n) (hyz : y ≠ z) : p.at a y ≠ p.at a z := by
  intro he
  unfold Par.at at he
  apply hyz
  have h1 := Nat.mod_add_div (a + y) p.n
  have h2 := Nat.mod_add_div (a + z) p.n
  rw [he] at h1
  rcases Nat.lt_trichotomy ((a + y) / p.n) ((a + z) / p.n) with hlt | heq | hgt
  · have := Nat.mul_le_mul_left p.n (Nat.succ_le_of_lt hlt)
    rw [Nat.mul_succ] at this
    omega
  · rw [heq] at h1; omega
  · have := Nat.mul_le_mul_left p.n (Nat.succ_le_of_lt hgt)
    rw [Nat.mul_succ] at this
    omega

theorem at_zero {a : Nat} (ha : a < p.n) : p.at a 0 = a := by
  unfold Par.at; rw [Nat.add_zero, Nat.mod_eq_of_lt ha]

theorem ne_at {a d : Nat} (ha : a < p.n) (h1 : 1 ≤ d) (hd : d < p.n) : a ≠ p.at a d := by
  have h := at_ne (p := p) (a := a) (y := 0) (z := d) (by omega) hd (by omega)
  rwa [at_zero ha] at h

theorem dist_at {a x y z : Nat} (hn : 0 < p.n) (hxy : x < y) (hyz : y < z) (hz : z < p.n) :
    Dist p.n (p.at a x) (p.at a y) (p.at a z) :=
  ⟨at_lt hn, at_lt hn, at_lt hn, at_ne (by omega) (by omega) (by omega), at_ne (by omega) (by omega) (by omega),
    at_ne (by omega) (by omega) (by omega)⟩

theorem dist_at0 {a y z : Nat} (ha : a < p.n) (hy : 1 ≤ y) (hyz : y < z) (hz : z < p.n) :
    Dist p.n a (p.at a y) (p.at a z) := by
  have h := dist_at (p := p) (a := a) (x := 0) (y := y) (z := z) (by omega) (by omega) hyz hz
  rwa [at_zero ha] at h

theorem holds_fam (S : Sem p s) (U : List Nat) {f : Bool} {a b d : Nat} (h : Dist p.n a b d) :
    CodeLitHolds (S.tau U) (if f then p.triLit a b d else -(p.triLit a b d)) ↔ (S.T a b d ↔ f = true) := by
  cases f
  · simp only [Bool.false_eq_true, if_false, iff_false]
    exact holds_neg_tri S U h
  · simp only [if_true, iff_true]
    exact holds_tri S U h

theorem fLit_ne (f : Bool) (k a y z : Nat) : p.fLit f k a y z ≠ 0 := by
  unfold Par.fLit
  split
  · have := triLit_ne (p := p) a (p.at a y) (p.at a z)
    split <;> omega
  · have := code_ge p.n (if f then k else p.K + k) a 0 y z
    omega

theorem wLit_ne (k a b y z : Nat) : p.wLit k a b y z ≠ 0 := by
  unfold Par.wLit
  have := code_ge p.n (4 * p.K + k) a b y z
  omega

theorem gLit_ne (f : Bool) (k a z : Nat) : p.gLit f k a z ≠ 0 := by
  unfold Par.gLit
  have := code_ge p.n (if f then 2 * p.K + k else 3 * p.K + k) a 0 0 z
  omega

theorem eLit_ne (x y : Nat) : p.eLit x y ≠ 0 := by
  unfold Par.eLit
  have := code_ge p.n (5 * p.K) 0 0 (x % p.t) ((y + p.n - (x - x % p.t)) % p.n)
  omega

section Families
set_option linter.unusedSectionVars false
variable (hp : ParOk p) (hK : 4 < p.K) (S : Sem p s) (U : List Nat)
include hp hK

theorem c_of_not {f : Bool} {k a y z : Nat} (h3 : 3 ≤ k) (hkK : k < p.K) (ha : a < p.t) (hy : 1 ≤ y) (hyz : y < z)
    (hz : z < p.n) (h : ¬CodeLitHolds (S.tau U) (-(p.fLit f k a y z))) : S.C f k a y z := by
  rw [holds_neg (fLit_ne f k a y z)] at h
  have h := Classical.not_not.1 h
  have hn := t_le_n hp (by omega)
  rcases Nat.lt_or_ge 3 k with h3' | h3'
  · unfold Par.fLit at h
    rw [if_neg (by omega), holds_pos (by have := code_ge p.n (if f then k else p.K + k) a 0 y z; omega),
      tau_c S U (by omega) hkK (by omega) (by omega) (by omega)] at h
    exact h
  · obtain rfl : k = 3 := by omega
    unfold Par.fLit at h
    rw [if_pos (by omega), holds_fam S U (dist_at0 (by omega) hy hyz hz)] at h
    exact S.c3 f a y z ha hy hyz hz h

theorem holds_c {f : Bool} {k a y z : Nat} (h3 : 3 < k) (hkK : k < p.K) (ha : a < p.t) (hy : y < p.n) (hz : z < p.n) :
    CodeLitHolds (S.tau U) (p.fLit f k a y z) ↔ S.C f k a y z := by
  have hn := t_le_n hp (by omega)
  unfold Par.fLit
  rw [if_neg (by omega), holds_pos (by have := code_ge p.n (if f then k else p.K + k) a 0 y z; omega),
    tau_c S U (by omega) hkK (by omega) hy hz]

theorem holds_g {f : Bool} {k a z : Nat} (hkK : k < p.K) (ha : a < p.t) (hz : z < p.n) :
    CodeLitHolds (S.tau U) (p.gLit f k a z) ↔ S.G f k a z := by
  have hn := t_le_n hp (by omega)
  unfold Par.gLit
  rw [holds_pos (by have := code_ge p.n (if f then 2 * p.K + k else 3 * p.K + k) a 0 0 z; omega),
    tau_g S U hkK (by omega) hz]

theorem holds_w {k a b y z : Nat} (hkK : k < p.K) (ha : a < p.t) (hb : b < p.n) (hy : y < p.n) (hz : z < p.n) :
    CodeLitHolds (S.tau U) (p.wLit k a b y z) ↔ S.W k a b y z := by
  have hn := t_le_n hp (by omega)
  unfold Par.wLit
  rw [holds_pos (by have := code_ge p.n (4 * p.K + k) a b y z; omega), tau_w S U hkK (by omega) hb hy hz]

theorem mono_holds : ∀ cl ∈ p.monoCl, ∃ x ∈ cl, CodeLitHolds (S.tau U) x := by
  intro cl hcl
  simp only [Par.monoCl, List.mem_flatMap, mem_rng, List.mem_cons, List.not_mem_nil, or_false] at hcl
  obtain ⟨a, ⟨-, ha⟩, d, ⟨hd2, hd⟩, hcl⟩ := hcl
  have hn := t_le_n hp (show 0 < p.n by omega)
  have ha' : a < p.n := by omega
  have hn0 : 0 < p.n := by omega
  have l0 := at_lt (p := p) (a := a) (d := d) hn0
  have l1 := at_lt (p := p) (a := a) (d := d - 1) hn0
  have l2 := at_lt (p := p) (a := a) (d := 1) hn0
  have n0 := ne_at (p := p) ha' (show 1 ≤ d by omega) hd
  have n1 := ne_at (p := p) ha' (show 1 ≤ d - 1 by omega) (show d - 1 < p.n by omega)
  have n2 : p.at a 1 ≠ p.at a d := at_ne (by omega) hd (by omega)
  by_cases hO : S.O a (p.at a d)
  · rcases hcl with rfl | rfl
    · exact ⟨_, by simp, (holds_o hp (by omega) S U ha' l1 n1).2 (S.mono1 ha' hd2 hd hO)⟩
    · exact ⟨_, by simp, (holds_o hp (by omega) S U l2 l0 n2).2 (S.mono2 ha' hd2 hd hO)⟩
  · have := (holds_neg_o hp (by omega) S U ha' l0 n0).2 hO
    rcases hcl with rfl | rfl
    · exact ⟨_, List.mem_cons_self, this⟩
    · exact ⟨_, List.mem_cons_self, this⟩

theorem ins_holds : ∀ cl ∈ p.insCl, ∃ x ∈ cl, CodeLitHolds (S.tau U) x := by
  intro cl hcl
  simp only [Par.insCl, List.mem_flatMap, List.mem_map, mem_rng] at hcl
  obtain ⟨x, ⟨-, hx⟩, y, ⟨hxy, hy⟩, z, ⟨hyz, hz⟩, rfl⟩ := hcl
  have hx' : x < p.n := by omega
  by_cases h1 : S.O x y
  · by_cases h2 : S.O y z
    · by_cases h3 : S.O z x
      · exact ⟨p.triLit x y z, by simp, (holds_tri S U ⟨hx', hy, hz, by omega, by omega, by omega⟩).2
          (S.ins hx' hy hz (by omega) (by omega) (by omega) h1 h2 h3)⟩
      · exact ⟨-(p.oLit z x), by simp, (holds_neg_o hp (by omega) S U hz hx' (by omega)).2 h3⟩
    · exact ⟨-(p.oLit y z), by simp, (holds_neg_o hp (by omega) S U hy hz (by omega)).2 h2⟩
  · exact ⟨-(p.oLit x y), by simp, (holds_neg_o hp (by omega) S U hx' hy (by omega)).2 h1⟩

/-- If no literal of `prodPart u v b g` holds, then `u` is `b` and `v` agrees with it iff `g`. -/
theorem prodPart_false {τ : Nat → Prop} {u v : Int} (hu : u ≠ 0) (hv : v ≠ 0) {b g : Bool}
    (h : ∀ x ∈ prodPart u v b g, ¬CodeLitHolds τ x) :
    (CodeLitHolds τ u ↔ b = true) ∧ ((CodeLitHolds τ u ↔ CodeLitHolds τ v) ↔ g = true) := by
  have h1 := h (if b then -u else u) (by simp [prodPart])
  have h2 := h (if b == g then -v else v) (by simp [prodPart])
  have e1 : CodeLitHolds τ u ↔ b = true := by
    cases b
    · rw [if_neg (by decide)] at h1
      simp [h1]
    · rw [if_pos rfl, holds_neg hu] at h1
      simp [Classical.not_not.1 h1]
  have e2 : CodeLitHolds τ v ↔ (b == g) = true := by
    cases hbg : (b == g)
    · rw [hbg, if_neg (by decide)] at h2
      simp [h2]
    · rw [hbg, if_pos rfl, holds_neg hv] at h2
      simp [Classical.not_not.1 h2]
  refine ⟨e1, ?_⟩
  rw [e1, e2]
  cases b <;> cases g <;> decide

theorem gp_holds : ∀ cl ∈ p.gpCl, ∃ x ∈ cl, CodeLitHolds (S.tau U) x := by
  intro cl hcl
  simp only [Par.gpCl, List.mem_flatMap, List.mem_map, List.mem_filter, mem_rng, decide_eq_true_eq, bne_iff_ne,
    ne_eq] at hcl
  obtain ⟨a, ⟨-, ha⟩, b, ⟨⟨-, hb⟩, hab⟩, d, ⟨⟨⟨-, hd⟩, had⟩, hbd⟩, e, ⟨⟨⟨-, he⟩, hae⟩, hde⟩, g, -, b₁, -, b₂, -, b₃, -,
    rfl⟩ := hcl
  have hn := t_le_n hp (show 0 < p.n by omega)
  have ha' : a < p.n := by omega
  have hab' : a ≠ b := fun h => hab h.symm
  have had' : a ≠ d := fun h => had h.symm
  have hae' : a ≠ e := fun h => hae h.symm
  refine Classical.byContradiction fun hcon => ?_
  have hall : ∀ x ∈ prodPart (p.oLit a b) (p.triLit a d e) b₁ g ++ prodPart (-(p.oLit a d)) (p.triLit a b e) b₂ g ++
      prodPart (p.oLit a e) (p.triLit a b d) b₃ g, ¬CodeLitHolds (S.tau U) x :=
    fun x hx h => hcon ⟨x, hx, h⟩
  have D1 : Dist p.n a d e := ⟨ha', hd, he, had', hae', by omega⟩
  have D2 : Dist p.n a b e := ⟨ha', hb, he, hab', hae', by omega⟩
  have D3 : Dist p.n a b d := ⟨ha', hb, hd, hab', had', by omega⟩
  have o1 := holds_o hp (by omega) S U ha' hb hab'
  have o2 := holds_neg_o hp (by omega) S U ha' hd had'
  have o3 := holds_o hp (by omega) S U ha' he hae'
  have q1 := (prodPart_false hp hK (oLit_ne a b) (triLit_ne a d e)
    (fun x hx => hall x (by simp only [List.mem_append]; exact Or.inl (Or.inl hx)))).2
  have q2 := (prodPart_false hp hK (u := -(p.oLit a d)) (by have := oLit_ne (p := p) a d; omega) (triLit_ne a b e)
    (fun x hx => hall x (by simp only [List.mem_append]; exact Or.inl (Or.inr hx)))).2
  have q3 := (prodPart_false hp hK (oLit_ne a e) (triLit_ne a b d)
    (fun x hx => hall x (by simp only [List.mem_append]; exact Or.inr hx))).2
  rw [o1, holds_tri S U D1] at q1
  rw [o2, holds_tri S U D2] at q2
  rw [o3, holds_tri S U D3] at q3
  obtain ⟨h1, h2⟩ := S.gp ha' hb hd he hab' had' hae' (by omega) (by omega) (by omega)
  cases g
  · simp only [Bool.false_eq_true, iff_false] at q1 q2 q3
    rcases h1 with h | h | h
    · exact q1 h
    · by_cases x : S.O a d <;> by_cases y : S.T a b e <;> simp [x, y] at h q2
    · exact q3 h
  · simp only [iff_true] at q1 q2 q3
    rcases h2 with h | h | h
    · exact h q1
    · by_cases x : S.O a d <;> by_cases y : S.T a b e <;> simp [x, y] at h q2
    · exact h q3

theorem acyc_holds : ∀ cl ∈ p.acycCl, ∃ x ∈ cl, CodeLitHolds (S.tau U) x := by
  intro cl hcl
  simp only [Par.acycCl, List.mem_flatMap, mem_rng] at hcl
  obtain ⟨a, ⟨-, ha⟩, b, ⟨hab, hb⟩, d, ⟨hbd, hd⟩, e, ⟨hde, he⟩, hcl⟩ := hcl
  have D1 : Dist p.n a b d := ⟨by omega, hb, hd, by omega, by omega, by omega⟩
  have D2 : Dist p.n a b e := ⟨by omega, hb, he, by omega, by omega, by omega⟩
  have D3 : Dist p.n a d e := ⟨by omega, hd, he, by omega, by omega, by omega⟩
  have D4 : Dist p.n b d e := ⟨by omega, hd, he, by omega, by omega, by omega⟩
  have h := S.acyc (a := a) (b := b) (d := d) (e := e) (by omega) hb hd he (by omega) (by omega) (by omega) (by omega)
    (by omega) (by omega)
  have p1 := holds_tri S U D1
  have p2 := holds_tri S U D2
  have p3 := holds_tri S U D3
  have p4 := holds_tri S U D4
  have n1 := holds_neg_tri S U D1
  have n2 := holds_neg_tri S U D2
  have n3 := holds_neg_tri S U D3
  have n4 := holds_neg_tri S U D4
  obtain ⟨h1, h2⟩ := h
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hcl
  by_cases t1 : S.T a b d <;> by_cases t2 : S.T a b e <;> by_cases t3 : S.T a d e <;> by_cases t4 : S.T b d e <;>
    simp only [t1, t2, t3, t4, not_true_eq_false, not_false_eq_true, or_true, true_or, or_false, false_or, or_self,
      iff_true, iff_false, Int.neg_neg] at h1 h2 hcl p1 p2 p3 p4 n1 n2 n3 n4 <;>
    rcases hcl with rfl | rfl <;>
    simp only [List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left, p1, p2, p3, p4, n1, n2, n3,
      n4, or_true, true_or, false_or]

theorem win_holds : ∀ cl ∈ p.winCl, ∃ x ∈ cl, CodeLitHolds (S.tau U) x := by
  intro cl hcl
  simp only [Par.winCl, List.mem_flatMap, List.mem_map, List.mem_filter, mem_rng, decide_eq_true_eq] at hcl
  obtain ⟨f, -, a, ⟨-, ha⟩, k, ⟨hk3, hkK⟩, y, hy, z, ⟨hz, hyz⟩, w, ⟨hw, hzw⟩, rfl⟩ := hcl
  have hy' := mem_win.1 hy
  have hz' := mem_win.1 hz
  have hw' := mem_win.1 hw
  have hn := t_le_n hp (show 0 < p.n by omega)
  have D : Dist p.n (p.at a y) (p.at a z) (p.at a w) := dist_at (by omega) hyz hzw hw'.2.1
  by_cases hu : CodeLitHolds (S.tau U) (-(p.fLit f k a y z))
  · split
    · exact ⟨_, List.mem_cons_self, hu⟩
    · exact ⟨_, List.mem_cons_self, hu⟩
  · have hC := c_of_not hp hK S U hk3 hkK ha hy'.1 hyz hz'.2.1 hu
    have hs : (S.T (p.at a y) (p.at a z) (p.at a w) ↔ f = true) ∨
        CodeLitHolds (S.tau U) (if f then -(p.triLit (p.at a y) (p.at a z) (p.at a w))
          else p.triLit (p.at a y) (p.at a z) (p.at a w)) := by
      cases f
      · simp only [Bool.false_eq_true, if_false, iff_false]
        rw [holds_tri S U D]
        exact (Classical.em _).symm
      · simp only [if_true, iff_true]
        rw [holds_neg_tri S U D]
        exact Classical.em _
    split
    · rename_i hlt
      rcases hs with hs | hs
      · exact ⟨p.fLit f (k + 1) a z w, by simp, (holds_c hp hK S U (by omega) hlt ha hz'.2.1 hw'.2.1).2
          (S.cext f k a y z w ha hy'.1 hyz hzw hw'.2.1 hk3 hlt hC hs)⟩
      · exact ⟨_, by simp, hs⟩
    · rename_i hlt
      rcases hs with hs | hs
      · refine ⟨-(p.oLit a (p.at a w)), by simp, ?_⟩
        rw [holds_neg_o hp (by omega) S U (by omega) (at_lt (by omega)) (ne_at (by omega) hw'.1 hw'.2.1)]
        intro hO
        exact S.clast f k a y z w ha hy'.1 hyz hzw hw'.2.1 hk3 (by omega) hC hO hs
      · exact ⟨_, by simp, hs⟩

theorem end_holds : ∀ cl ∈ p.endCl, ∃ x ∈ cl, CodeLitHolds (S.tau U) x := by
  intro cl hcl
  simp only [Par.endCl, List.mem_flatMap, List.mem_map, List.mem_filter, mem_rng, decide_eq_true_eq] at hcl
  obtain ⟨f, -, a, ⟨-, ha⟩, k, ⟨hk3, hkK⟩, y, hy, z, ⟨hz, hyz⟩, rfl⟩ := hcl
  have hy' := mem_win.1 hy
  have hz' := mem_win.1 hz
  by_cases hu : CodeLitHolds (S.tau U) (-(p.fLit f k a y z))
  · exact ⟨_, List.mem_cons_self, hu⟩
  · have hC := c_of_not hp hK S U hk3 hkK ha hy'.1 hyz hz'.2.1 hu
    exact ⟨p.gLit f k a z, by simp, (holds_g hp hK S U hkK ha hz'.2.1).2 (S.cend f k a y z ha hy'.1 hyz hz'.2.1 hC)⟩

theorem comb_holds : ∀ cl ∈ p.combCl, ∃ x ∈ cl, CodeLitHolds (S.tau U) x := by
  intro cl hcl
  simp only [Par.combCl, List.mem_flatMap, List.mem_map, mem_rng] at hcl
  obtain ⟨k, ⟨hk3, hkK⟩, a, ⟨-, ha⟩, z, hz, rfl⟩ := hcl
  have hz' := mem_win.1 hz
  have hn := t_le_n hp (show 0 < p.n by omega)
  by_cases h1 : S.G true k a z
  · by_cases h2 : S.G false (p.K + 2 - k) a z
    · refine ⟨-(p.oLit a (p.at a z)), by simp, ?_⟩
      rw [holds_neg_o hp (by omega) S U (by omega) (at_lt (by omega)) (ne_at (by omega) hz'.1 hz'.2.1)]
      intro hO
      exact S.comb k (p.K + 2 - k) a z hk3 (by omega) (by omega) ha hz'.1 hz'.2.1 hO h1 h2
    · refine ⟨-(p.gLit false (p.K + 2 - k) a z), by simp, ?_⟩
      rw [holds_neg (gLit_ne _ _ _ _), holds_g hp hK S U (by omega) ha hz'.2.1]
      exact h2
  · refine ⟨-(p.gLit true k a z), by simp, ?_⟩
    rw [holds_neg (gLit_ne _ _ _ _), holds_g hp hK S U hkK ha hz'.2.1]
    exact h1

theorem cyc_holds : ∀ cl ∈ p.cycCl, ∃ x ∈ cl, CodeLitHolds (S.tau U) x := by
  intro cl hcl
  simp only [Par.cycCl, Par.next, List.mem_flatMap, List.mem_append, List.mem_map, List.mem_filter, mem_rng] at hcl
  obtain ⟨a, ⟨-, ha⟩, b, ⟨⟨hab, hb⟩, -⟩, (hcl | hcl) | hcl⟩ := hcl
  all_goals have hn := t_le_n hp (show 0 < p.n by omega)
  · obtain ⟨y, ⟨⟨hby, hy⟩, -⟩, z, ⟨⟨hyz, hz⟩, -⟩, rfl⟩ := hcl
    have D1 : Dist p.n a b y := ⟨by omega, hb, hy, by omega, by omega, by omega⟩
    have D2 : Dist p.n b y z := ⟨hb, hy, hz, by omega, by omega, by omega⟩
    by_cases o1 : S.O a b
    · by_cases o2 : S.O b y
      · by_cases o3 : S.O y z
        · by_cases t1 : S.T a b y
          · by_cases t2 : S.T b y z
            · exact ⟨p.wLit 4 a b y z, by simp, (holds_w hp hK S U hK ha hb hy hz).2
                (S.w4 a b y z ha (by omega) (by omega) (by omega) hz o1 o2 o3 t1 t2)⟩
            · exact ⟨_, by simp, (holds_neg_tri S U D2).2 t2⟩
          · exact ⟨_, by simp, (holds_neg_tri S U D1).2 t1⟩
        · exact ⟨-(p.oLit y z), by simp, (holds_neg_o hp (by omega) S U hy hz (by omega)).2 o3⟩
      · exact ⟨-(p.oLit b y), by simp, (holds_neg_o hp (by omega) S U hb hy (by omega)).2 o2⟩
    · exact ⟨-(p.oLit a b), by simp, (holds_neg_o hp (by omega) S U (by omega) hb (by omega)).2 o1⟩
  · obtain ⟨k, ⟨hk4, hkK⟩, x, ⟨hbx, hx⟩, y, ⟨⟨hxy, hy⟩, -⟩, z, ⟨⟨hyz, hz⟩, -⟩, rfl⟩ := hcl
    have D : Dist p.n x y z := ⟨hx, hy, hz, by omega, by omega, by omega⟩
    by_cases hw : S.W k a b x y
    · by_cases o : S.O y z
      · by_cases t : S.T x y z
        · exact ⟨p.wLit (k + 1) a b y z, by simp, (holds_w hp hK S U (by omega) ha hb hy hz).2
            (S.wext k a b x y z ha hk4 (by omega) (by omega) (by omega) (by omega) (by omega) hz hw o t)⟩
        · exact ⟨_, by simp, (holds_neg_tri S U D).2 t⟩
      · exact ⟨-(p.oLit y z), by simp, (holds_neg_o hp (by omega) S U hy hz (by omega)).2 o⟩
    · refine ⟨-(p.wLit k a b x y), by simp, ?_⟩
      rw [holds_neg (wLit_ne _ _ _ _ _), holds_w hp hK S U (by omega) ha hb hx hy]
      exact hw
  · obtain ⟨x, ⟨hbx, hx⟩, y, ⟨⟨hxy, hy⟩, -⟩, z, ⟨⟨⟨hyz, hz⟩, -⟩, -⟩, rfl⟩ := hcl
    have D1 : Dist p.n x y z := ⟨hx, hy, hz, by omega, by omega, by omega⟩
    have D2 : Dist p.n y z a := ⟨hy, hz, by omega, by omega, by omega, by omega⟩
    have D3 : Dist p.n z a b := ⟨hz, by omega, hb, by omega, by omega, by omega⟩
    by_cases hw : S.W (p.K - 1) a b x y
    · by_cases o1 : S.O y z
      · by_cases o2 : S.O z a
        · by_cases t1 : S.T x y z
          · by_cases t2 : S.T y z a
            · by_cases t3 : S.T z a b
              · exact (S.wlast (p.K - 1) a b x y z ha (by omega) (by omega) (by omega) (by omega) (by omega) hz hw o1 o2
                  t1 t2 t3).elim
              · exact ⟨_, by simp, (holds_neg_tri S U D3).2 t3⟩
            · exact ⟨_, by simp, (holds_neg_tri S U D2).2 t2⟩
          · exact ⟨_, by simp, (holds_neg_tri S U D1).2 t1⟩
        · exact ⟨-(p.oLit z a), by simp, (holds_neg_o hp (by omega) S U hz (by omega) (by omega)).2 o2⟩
      · exact ⟨-(p.oLit y z), by simp, (holds_neg_o hp (by omega) S U hy hz (by omega)).2 o1⟩
    · refine ⟨-(p.wLit (p.K - 1) a b x y), by simp, ?_⟩
      rw [holds_neg (wLit_ne _ _ _ _ _), holds_w hp hK S U (by omega) ha hb hx hy]
      exact hw

end Families

end Tri
