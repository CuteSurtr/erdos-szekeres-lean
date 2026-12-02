import Ang.Enc

/-!
# Soundness of the angular encoder (Std-only)

`Sem p s` lists what the clauses say about a labelled configuration; `base_holds`, `edge_holds`, … show that every clause
has a true literal under the assignment `Sem.tau`.
-/

set_option linter.unusedSimpArgs false

namespace Ang
open EncB HT

/-- Elementary facts about the parameters. -/
structure ParOk (p : Par) : Prop where
  tpos : 0 < p.t
  nt : p.n = p.m * p.t
  posShift : ∀ a b, a < p.n → b < p.n → p.pos ((a + p.t) % p.n) ((b + p.t) % p.n) = p.pos a b
  posIrrefl : ∀ a, a < p.n → p.pos a a = false

/-- What the clauses say about a labelled configuration (`s`: representatives of excluded symmetric polygons). -/
structure Sem (p : Par) (s : Nat) where
  T : Nat → Nat → Nat → Prop
  cyc : ∀ {a b d}, T a b d → T b d a
  swap : ∀ {a b d}, a < p.n → b < p.n → d < p.n → a ≠ b → a ≠ d → b ≠ d → (T b a d ↔ ¬T a b d)
  shift : ∀ {a b d}, a < p.n → b < p.n → d < p.n →
    (T ((a + p.t) % p.n) ((b + p.t) % p.n) ((d + p.t) % p.n) ↔ T a b d)
  ins : ∀ {a b d}, a < p.n → b < p.n → d < p.n → a ≠ b → a ≠ d → b ≠ d →
    p.pos b a = false → p.pos d b = false → p.pos a d = false → T a b d
  gp : ∀ {a b d e}, a < p.n → b < p.n → d < p.n → e < p.n → a ≠ b → a ≠ d → a ≠ e → b ≠ d → b ≠ e → d ≠ e →
    (p.pos a b || p.pos b a) = true → (p.pos a d || p.pos d a) = true → (p.pos a e || p.pos e a) = true →
    ((p.pos a b = true ↔ T a d e) ∨ ¬(p.pos a d = true ↔ T a b e) ∨ (p.pos a e = true ↔ T a b d)) ∧
    (¬(p.pos a b = true ↔ T a d e) ∨ (p.pos a d = true ↔ T a b e) ∨ ¬(p.pos a e = true ↔ T a b d))
  acyc : ∀ {a b d e}, a < p.n → b < p.n → d < p.n → e < p.n → a ≠ b → a ≠ d → a ≠ e → b ≠ d → b ≠ e → d ≠ e →
    (T a b d ∨ ¬T a b e ∨ T a d e ∨ ¬T b d e) ∧ (¬T a b d ∨ T a b e ∨ ¬T a d e ∨ T b d e)
  C : Bool → Nat → Nat → Nat → Nat → Prop
  c3 : ∀ f a y z, a < p.t → y ∈ p.win a → z ∈ p.win a → y < z → (T a (p.at a y) (p.at a z) ↔ f = true) → C f 3 a y z
  cext : ∀ f k a y z w, a < p.t → y ∈ p.win a → z ∈ p.win a → w ∈ p.win a → y < z → z < w → 3 ≤ k → k + 1 < p.K →
    C f k a y z → (T (p.at a y) (p.at a z) (p.at a w) ↔ f = true) → C f (k + 1) a z w
  clast : ∀ f k a y z w, a < p.t → y ∈ p.win a → z ∈ p.win a → w ∈ p.win a → y < z → z < w → 3 ≤ k → k + 1 = p.K →
    C f k a y z → ¬(T (p.at a y) (p.at a z) (p.at a w) ↔ f = true)
  G : Bool → Nat → Nat → Nat → Prop
  cend : ∀ f k a y z, a < p.t → y ∈ p.win a → z ∈ p.win a → y < z → C f k a y z → G f k a z
  comb : ∀ k l a z, 3 ≤ k → 3 ≤ l → k + l = p.K + 2 → a < p.t → z ∈ p.win a → G true k a z → G false l a z → False
  W : Nat → Nat → Nat → Nat → Nat → Prop
  w4 : ∀ a b y z, a < p.t → a < b → b < y → y < z → z < p.n → p.pos a b = true → p.pos b y = true →
    p.pos y z = true → T a b y → T b y z → W 4 a b y z
  wext : ∀ k a b x y z, a < p.t → 4 ≤ k → k + 1 < p.K → a < b → b < x → x < y → y < z → z < p.n → p.pos a b = true →
    p.pos x y = true → p.pos y z = true → W k a b x y → T x y z → W (k + 1) a b y z
  wlast : ∀ k a b x y z, a < p.t → k + 1 = p.K → a < b → b < x → x < y → y < z → z < p.n → p.pos a b = true →
    p.pos x y = true → p.pos y z = true → p.pos z a = true → W k a b x y → T x y z → T y z a → T z a b → False
  sym : ∀ L ∈ combos s 0 p.t, (∀ u ∈ p.symTurns L, T u.1 u.2.1 u.2.2) → False

variable {p : Par} {s : Nat}

/-- The hull edges of the points outside the used orbits. -/
def Sem.Edge (S : Sem p s) (U : List Nat) (x y : Nat) : Prop :=
  x ∈ p.free U ∧ y ∈ p.free U ∧ p.pos x y = true ∧ ∀ z ∈ p.free U, z ≠ x → z ≠ y → S.T x y z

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
    else S.Edge U y z

theorem code_parts {n tag a b y z : Nat} (ha : a < n) (hb : b < n) (hy : y < n) (hz : z < n) :
    (code n tag a b y z - 2) / n / n / n / n = tag ∧ (code n tag a b y z - 2) / n / n / n % n = a ∧
      (code n tag a b y z - 2) / n / n % n = b ∧ (code n tag a b y z - 2) / n % n = y ∧
      (code n tag a b y z - 2) % n = z := by
  have h1 : code n tag a b y z - 2 = (((tag * n + a) * n + b) * n + y) * n + z := by unfold code; omega
  rw [h1, div_mul_add hz, mod_mul_add hz, div_mul_add hy, mod_mul_add hy, div_mul_add hb, mod_mul_add hb,
    div_mul_add ha, mod_mul_add ha]
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem code_ge (n tag a b y z : Nat) : 2 ≤ code n tag a b y z := by unfold code; omega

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
    if_neg (by omega), if_neg (by omega), if_neg (by omega)]

end Tau

/-! ## Triples -/

/-- Three distinct labels below `n`. -/
def Dist (n a b d : Nat) : Prop := a < n ∧ b < n ∧ d < n ∧ a ≠ b ∧ a ≠ d ∧ b ≠ d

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

theorem shift_iff (hp : ParOk p) (S : Sem p s) {a b d : Nat} (h : Dist p.n a b d) : ∀ k : Nat,
    (S.T ((a + k * p.t) % p.n) ((b + k * p.t) % p.n) ((d + k * p.t) % p.n) ↔ S.T a b d)
  | 0 => by
    obtain ⟨ha, hb, hd, -⟩ := h
    simp only [Nat.zero_mul, Nat.add_zero, Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb, Nat.mod_eq_of_lt hd]
  | k + 1 => by
    have hk := shift_dist k h
    rw [← shift_iff hp S h k, ← S.shift hk.1 hk.2.1 hk.2.2.1]
    have e : ∀ x : Nat, (x + (k + 1) * p.t) % p.n = ((x + k * p.t) % p.n + p.t) % p.n := by
      intro x
      rw [Nat.mod_add_mod, Nat.add_mul, Nat.one_mul, Nat.add_assoc]
    rw [e, e, e]

/-- The value of a candidate of the orbit. -/
theorem cand_spec (hp : ParOk p) (S : Sem p s) (U : List Nat) {x y z : Nat} (h : Dist p.n x y z) (k : Nat) :
    ((p.cand x y z k).2 = true → (S.tau U (p.cand x y z k).1 ↔ S.T x y z)) ∧
      ((p.cand x y z k).2 = false → (S.tau U (p.cand x y z k).1 ↔ ¬S.T x y z)) ∧ 2 ≤ (p.cand x y z k).1 := by
  have hk := shift_dist k h
  obtain ⟨⟨h1, h2, h3, -⟩, h5, h6⟩ := sort3_spec S hk
  have hs := shift_iff hp S h k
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

/-- **The literal of a triple.** -/
theorem holds_tri (hp : ParOk p) (S : Sem p s) (U : List Nat) {a b d : Nat} (h : Dist p.n a b d) :
    CodeLitHolds (S.tau U) (p.triLit a b d) ↔ S.T a b d := by
  obtain ⟨hs, h5, h6⟩ := sort3_spec S h
  unfold Par.triLit
  simp only
  split
  · rename_i hin
    simp only [Par.inside, Bool.and_eq_true, Bool.not_eq_true'] at hin
    have hT := S.ins hs.1 hs.2.1 hs.2.2.1 hs.2.2.2.1 hs.2.2.2.2.1 hs.2.2.2.2.2 hin.1.1 hin.1.2 hin.2
    split
    · rename_i hf
      exact ⟨fun _ => (h5 hf).1 hT, fun _ => holds_one S U⟩
    · rename_i hf
      rw [holds_neg (by decide)]
      have hf' : (sort3 a b d).2.2.2 = false := by simpa using hf
      exact ⟨fun h' => absurd (holds_one S U) h', fun h' => absurd h' ((h6 hf').1 hT)⟩
  · obtain ⟨k, hk⟩ := repr_mem (p := p) (sort3 a b d).1 (sort3 a b d).2.1 (sort3 a b d).2.2.1
    rw [hk]
    obtain ⟨c1, c2, c3⟩ := cand_spec hp S U hs k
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

theorem holds_neg_tri (hp : ParOk p) (S : Sem p s) (U : List Nat) {a b d : Nat} (h : Dist p.n a b d) :
    CodeLitHolds (S.tau U) (-(p.triLit a b d)) ↔ ¬S.T a b d := by
  rw [holds_neg (triLit_ne a b d), holds_tri hp S U h]

/-! ## The clause families -/

theorem mem_win {a d : Nat} : d ∈ p.win a ↔ 1 ≤ d ∧ d < p.n ∧ p.pos a (p.at a d) = true := by
  simp only [Par.win, List.mem_filter, mem_rng, and_assoc]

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

/-- Three increasing offsets give three distinct labels. -/
theorem dist_at {a x y z : Nat} (hn : 0 < p.n) (hxy : x < y) (hyz : y < z) (hz : z < p.n) :
    Dist p.n (p.at a x) (p.at a y) (p.at a z) :=
  ⟨at_lt hn, at_lt hn, at_lt hn, at_ne (by omega) (by omega) (by omega), at_ne (by omega) (by omega) (by omega),
    at_ne (by omega) (by omega) (by omega)⟩

theorem dist_at0 {a y z : Nat} (ha : a < p.n) (hy : 1 ≤ y) (hyz : y < z) (hz : z < p.n) :
    Dist p.n a (p.at a y) (p.at a z) := by
  have h := dist_at (p := p) (a := a) (x := 0) (y := y) (z := z) (by omega) (by omega) hyz hz
  rwa [at_zero ha] at h

/-- The literal of a triple with the polarity of the family: far chains need `T`, near chains `¬T`. -/
theorem holds_fam (hp : ParOk p) (S : Sem p s) (U : List Nat) {f : Bool} {a b d : Nat} (h : Dist p.n a b d) :
    CodeLitHolds (S.tau U) (if f then p.triLit a b d else -(p.triLit a b d)) ↔ (S.T a b d ↔ f = true) := by
  cases f
  · simp only [Bool.false_eq_true, if_false, iff_false]
    exact holds_neg_tri hp S U h
  · simp only [if_true, iff_true]
    exact holds_tri hp S U h

theorem fLit_ne (f : Bool) (k a y z : Nat) : p.fLit f k a y z ≠ 0 := by
  unfold Par.fLit
  split
  · have := triLit_ne (p := p) a (p.at a y) (p.at a z)
    split <;> omega
  · have := code_ge p.n (if f then k else p.K + k) a 0 y z
    omega

theorem t_le_n (hp : ParOk p) (hm : 0 < p.m) : p.t ≤ p.n := by
  rw [hp.nt]
  exact Nat.le_mul_of_pos_left _ hm

/-- If the negated chain literal fails, the chain exists. -/
theorem c_of_not (hp : ParOk p) (hm : 0 < p.m) (S : Sem p s) (U : List Nat) {f : Bool} {k a y z : Nat} (h3 : 3 ≤ k)
    (hkK : k < p.K) (ha : a < p.t) (hy : y ∈ p.win a) (hz : z ∈ p.win a) (hyz : y < z)
    (h : ¬CodeLitHolds (S.tau U) (-(p.fLit f k a y z))) : S.C f k a y z := by
  rw [holds_neg (fLit_ne f k a y z)] at h
  have h := Classical.not_not.1 h
  have hn := t_le_n hp hm
  have hy' := mem_win.1 hy
  have hz' := mem_win.1 hz
  rcases Nat.lt_or_ge 3 k with h3' | h3'
  · unfold Par.fLit at h
    rw [if_neg (by omega), holds_pos (by have := code_ge p.n (if f then k else p.K + k) a 0 y z; omega),
      tau_c S U (by omega) hkK (by omega) (by omega) (by omega)] at h
    exact h
  · obtain rfl : k = 3 := by omega
    unfold Par.fLit at h
    rw [if_pos (by omega), holds_fam hp S U (dist_at0 (by omega) hy'.1 hyz hz'.2.1)] at h
    exact S.c3 f a y z ha hy hz hyz h

theorem holds_c (hp : ParOk p) (hm : 0 < p.m) (S : Sem p s) (U : List Nat) {f : Bool} {k a y z : Nat} (h3 : 3 < k)
    (hkK : k < p.K) (ha : a < p.t) (hy : y ∈ p.win a) (hz : z ∈ p.win a) :
    CodeLitHolds (S.tau U) (p.fLit f k a y z) ↔ S.C f k a y z := by
  have hn := t_le_n hp hm
  have hy' := mem_win.1 hy
  have hz' := mem_win.1 hz
  unfold Par.fLit
  rw [if_neg (by omega), holds_pos (by have := code_ge p.n (if f then k else p.K + k) a 0 y z; omega),
    tau_c S U (by omega) hkK (by omega) (by omega) (by omega)]

theorem holds_g (hp : ParOk p) (hm : 0 < p.m) (S : Sem p s) (U : List Nat) {f : Bool} {k a z : Nat} (hkK : k < p.K)
    (ha : a < p.t) (hz : z ∈ p.win a) : CodeLitHolds (S.tau U) (p.gLit f k a z) ↔ S.G f k a z := by
  have hn := t_le_n hp hm
  have hz' := mem_win.1 hz
  unfold Par.gLit
  rw [holds_pos (by have := code_ge p.n (if f then 2 * p.K + k else 3 * p.K + k) a 0 0 z; omega),
    tau_g S U hkK (by omega) (by omega)]

theorem holds_w (hp : ParOk p) (hm : 0 < p.m) (S : Sem p s) (U : List Nat) {k a b y z : Nat} (hkK : k < p.K)
    (ha : a < p.t) (hb : b < p.n) (hy : y < p.n) (hz : z < p.n) :
    CodeLitHolds (S.tau U) (p.wLit k a b y z) ↔ S.W k a b y z := by
  have hn := t_le_n hp hm
  unfold Par.wLit
  rw [holds_pos (by have := code_ge p.n (4 * p.K + k) a b y z; omega), tau_w S U hkK (by omega) hb hy hz]

theorem wLit_ne (k a b y z : Nat) : p.wLit k a b y z ≠ 0 := by
  unfold Par.wLit
  have := code_ge p.n (4 * p.K + k) a b y z
  omega

theorem gLit_ne (f : Bool) (k a z : Nat) : p.gLit f k a z ≠ 0 := by
  unfold Par.gLit
  have := code_ge p.n (if f then 2 * p.K + k else 3 * p.K + k) a 0 0 z
  omega

section Families
set_option linter.unusedSectionVars false
variable (hp : ParOk p) (hm : 0 < p.m) (S : Sem p s) (U : List Nat)
include hp hm

theorem gp_holds : ∀ cl ∈ p.gpCl, ∃ x ∈ cl, CodeLitHolds (S.tau U) x := by
  intro cl hcl
  have hn := t_le_n hp hm
  simp only [Par.gpCl, List.mem_flatMap, List.mem_filter, mem_rng, Bool.or_eq_true, decide_eq_true_eq] at hcl
  obtain ⟨a, ⟨-, ha⟩, b, ⟨⟨-, hb⟩, hpb⟩, d, ⟨⟨⟨-, hd⟩, hpd⟩, hbd⟩, e, ⟨⟨⟨-, he⟩, hpe⟩, hde⟩, hcl⟩ := hcl
  have ha' : a < p.n := by omega
  have ne : ∀ {x : Nat}, (p.pos a x = true ∨ p.pos x a = true) → a ≠ x := by
    rintro x h rfl
    rw [hp.posIrrefl a ha'] at h
    simp at h
  have hab := ne hpb
  have had := ne hpd
  have hae := ne hpe
  have D1 : Dist p.n a d e := ⟨ha', hd, he, had, hae, by omega⟩
  have D2 : Dist p.n a b e := ⟨ha', hb, he, hab, hae, by omega⟩
  have D3 : Dist p.n a b d := ⟨ha', hb, hd, hab, had, by omega⟩
  have h := S.gp ha' hb hd he hab had hae (by omega) (by omega) (by omega) (by simpa using hpb) (by simpa using hpd)
    (by simpa using hpe)
  have p1 := holds_tri hp S U D1
  have p2 := holds_tri hp S U D2
  have p3 := holds_tri hp S U D3
  have n1 := holds_neg_tri hp S U D1
  have n2 := holds_neg_tri hp S U D2
  have n3 := holds_neg_tri hp S U D3
  obtain ⟨h1, h2⟩ := h
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hcl
  by_cases b1 : p.pos a b = true <;> by_cases b2 : p.pos a d = true <;> by_cases b3 : p.pos a e = true <;>
    by_cases t1 : S.T a d e <;> by_cases t2 : S.T a b e <;> by_cases t3 : S.T a b d <;>
    simp only [b1, b2, b3, t1, t2, t3, if_true, if_false, true_iff, false_iff, iff_true, iff_false, not_true_eq_false,
      not_false_eq_true, or_true, true_or, or_false, false_or, or_self, Bool.false_eq_true, Int.neg_neg]
      at h1 h2 hcl p1 p2 p3 n1 n2 n3 <;>
    rcases hcl with rfl | rfl <;>
    simp only [List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left, p1, p2, p3, n1, n2, n3,
      or_true, true_or, false_or, Int.neg_neg]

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
  have p1 := holds_tri hp S U D1
  have p2 := holds_tri hp S U D2
  have p3 := holds_tri hp S U D3
  have p4 := holds_tri hp S U D4
  have n1 := holds_neg_tri hp S U D1
  have n2 := holds_neg_tri hp S U D2
  have n3 := holds_neg_tri hp S U D3
  have n4 := holds_neg_tri hp S U D4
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
  have hn := t_le_n hp hm
  simp only [Par.winCl, List.mem_flatMap, List.mem_map, List.mem_filter, mem_rng, decide_eq_true_eq] at hcl
  obtain ⟨f, -, a, ⟨-, ha⟩, k, ⟨hk3, hkK⟩, y, hy, z, ⟨hz, hyz⟩, w, ⟨hw, hzw⟩, rfl⟩ := hcl
  have hy' := mem_win.1 hy
  have hz' := mem_win.1 hz
  have hw' := mem_win.1 hw
  have D : Dist p.n (p.at a y) (p.at a z) (p.at a w) := dist_at (by omega) hyz hzw hw'.2.1
  by_cases hu : CodeLitHolds (S.tau U) (-(p.fLit f k a y z))
  · split
    · exact ⟨_, List.mem_cons_self, hu⟩
    · exact ⟨_, List.mem_cons_self, hu⟩
  · have hC := c_of_not hp hm S U hk3 hkK ha hy hz hyz hu
    have hs : (S.T (p.at a y) (p.at a z) (p.at a w) ↔ f = true) ∨
        CodeLitHolds (S.tau U) (if f then -(p.triLit (p.at a y) (p.at a z) (p.at a w))
          else p.triLit (p.at a y) (p.at a z) (p.at a w)) := by
      cases f
      · simp only [Bool.false_eq_true, if_false, iff_false]
        rw [holds_tri hp S U D]
        exact (Classical.em _).symm
      · simp only [if_true, iff_true]
        rw [holds_neg_tri hp S U D]
        exact Classical.em _
    split
    · rename_i hlt
      rcases hs with hs | hs
      · exact ⟨p.fLit f (k + 1) a z w, by simp, (holds_c hp hm S U (by omega) hlt ha hz hw).2
          (S.cext f k a y z w ha hy hz hw hyz hzw hk3 hlt hC hs)⟩
      · exact ⟨_, by simp, hs⟩
    · rename_i hlt
      rcases hs with hs | hs
      · exact absurd hs (S.clast f k a y z w ha hy hz hw hyz hzw hk3 (by omega) hC)
      · exact ⟨_, by simp, hs⟩

theorem end_holds : ∀ cl ∈ p.endCl, ∃ x ∈ cl, CodeLitHolds (S.tau U) x := by
  intro cl hcl
  simp only [Par.endCl, List.mem_flatMap, List.mem_map, List.mem_filter, mem_rng, decide_eq_true_eq] at hcl
  obtain ⟨f, -, a, ⟨-, ha⟩, k, ⟨hk3, hkK⟩, y, hy, z, ⟨hz, hyz⟩, rfl⟩ := hcl
  by_cases hu : CodeLitHolds (S.tau U) (-(p.fLit f k a y z))
  · exact ⟨_, List.mem_cons_self, hu⟩
  · have hC := c_of_not hp hm S U hk3 hkK ha hy hz hyz hu
    exact ⟨p.gLit f k a z, by simp, (holds_g hp hm S U hkK ha hz).2 (S.cend f k a y z ha hy hz hyz hC)⟩

theorem comb_holds : ∀ cl ∈ p.combCl, ∃ x ∈ cl, CodeLitHolds (S.tau U) x := by
  intro cl hcl
  simp only [Par.combCl, List.mem_flatMap, List.mem_map, mem_rng] at hcl
  obtain ⟨k, ⟨hk3, hkK⟩, a, ⟨-, ha⟩, z, hz, rfl⟩ := hcl
  by_cases h1 : S.G true k a z
  · refine ⟨-(p.gLit false (p.K + 2 - k) a z), by simp, ?_⟩
    rw [holds_neg (gLit_ne _ _ _ _), holds_g hp hm S U (by omega) ha hz]
    intro h2
    exact S.comb k (p.K + 2 - k) a z hk3 (by omega) (by omega) ha hz h1 h2
  · refine ⟨-(p.gLit true k a z), by simp, ?_⟩
    rw [holds_neg (gLit_ne _ _ _ _), holds_g hp hm S U hkK ha hz]
    exact h1

theorem cyc_holds (hK : 4 < p.K) : ∀ cl ∈ p.cycCl, ∃ x ∈ cl, CodeLitHolds (S.tau U) x := by
  intro cl hcl
  simp only [Par.cycCl, List.mem_flatMap, List.mem_append, List.mem_map, List.mem_filter, mem_rng,
    Bool.and_eq_true] at hcl
  obtain ⟨a, ⟨-, ha⟩, b, ⟨⟨hab, hb⟩, pab⟩, (hcl | hcl) | hcl⟩ := hcl
  · obtain ⟨y, ⟨⟨hby, hy⟩, pby⟩, z, ⟨⟨hyz, hz⟩, pyz⟩, rfl⟩ := hcl
    have D1 : Dist p.n a b y := ⟨by omega, hb, hy, by omega, by omega, by omega⟩
    have D2 : Dist p.n b y z := ⟨hb, hy, hz, by omega, by omega, by omega⟩
    by_cases t1 : S.T a b y
    · by_cases t2 : S.T b y z
      · exact ⟨p.wLit 4 a b y z, by simp, (holds_w hp hm S U hK ha hb hy hz).2
          (S.w4 a b y z ha (by omega) (by omega) (by omega) hz pab pby pyz t1 t2)⟩
      · exact ⟨_, by simp, (holds_neg_tri hp S U D2).2 t2⟩
    · exact ⟨_, by simp, (holds_neg_tri hp S U D1).2 t1⟩
  · obtain ⟨k, ⟨hk4, hkK⟩, x, ⟨hbx, hx⟩, y, ⟨⟨hxy, hy⟩, pxy⟩, z, ⟨⟨hyz, hz⟩, pyz⟩, rfl⟩ := hcl
    have D : Dist p.n x y z := ⟨hx, hy, hz, by omega, by omega, by omega⟩
    by_cases hw : S.W k a b x y
    · by_cases t : S.T x y z
      · exact ⟨p.wLit (k + 1) a b y z, by simp, (holds_w hp hm S U (by omega) ha hb hy hz).2
          (S.wext k a b x y z ha hk4 (by omega) (by omega) (by omega) (by omega) (by omega) hz pab pxy pyz hw t)⟩
      · exact ⟨_, by simp, (holds_neg_tri hp S U D).2 t⟩
    · refine ⟨-(p.wLit k a b x y), by simp, ?_⟩
      rw [holds_neg (wLit_ne _ _ _ _ _), holds_w hp hm S U (by omega) ha hb hx hy]
      exact hw
  · obtain ⟨x, ⟨hbx, hx⟩, y, ⟨⟨hxy, hy⟩, pxy⟩, z, ⟨⟨hyz, hz⟩, pyz, pza⟩, rfl⟩ := hcl
    have D1 : Dist p.n x y z := ⟨hx, hy, hz, by omega, by omega, by omega⟩
    have D2 : Dist p.n y z a := ⟨hy, hz, by omega, by omega, by omega, by omega⟩
    have D3 : Dist p.n z a b := ⟨hz, by omega, hb, by omega, by omega, by omega⟩
    by_cases hw : S.W (p.K - 1) a b x y
    · by_cases t1 : S.T x y z
      · by_cases t2 : S.T y z a
        · by_cases t3 : S.T z a b
          · exact (S.wlast (p.K - 1) a b x y z ha (by omega) (by omega) (by omega) (by omega) (by omega) hz pab pxy pyz
              pza hw t1 t2 t3).elim
          · exact ⟨_, by simp, (holds_neg_tri hp S U D3).2 t3⟩
        · exact ⟨_, by simp, (holds_neg_tri hp S U D2).2 t2⟩
      · exact ⟨_, by simp, (holds_neg_tri hp S U D1).2 t1⟩
    · refine ⟨-(p.wLit (p.K - 1) a b x y), by simp, ?_⟩
      rw [holds_neg (wLit_ne _ _ _ _ _), holds_w hp hm S U (by omega) ha hb hx hy]
      exact hw

end Families

/-! ## Symmetric polygons, base formula -/

theorem mem_combos : ∀ {s lo hi : Nat} {L : List Nat}, L ∈ combos s lo hi →
    L.length = s ∧ (∀ x ∈ L, lo ≤ x ∧ x < hi) ∧ L.Pairwise (· < ·)
  | 0, lo, hi, L, h => by
    simp only [combos, List.mem_singleton] at h
    subst h
    exact ⟨rfl, by simp, List.Pairwise.nil⟩
  | s + 1, lo, hi, L, h => by
    simp only [combos, List.mem_flatMap, List.mem_map, mem_rng] at h
    obtain ⟨x, ⟨hlo, hhi⟩, L', hL', rfl⟩ := h
    obtain ⟨h1, h2, h3⟩ := mem_combos hL'
    refine ⟨by simp [h1], ?_, ?_⟩
    · intro y hy
      rcases List.mem_cons.1 hy with rfl | hy
      · exact ⟨hlo, hhi⟩
      · have := h2 y hy
        omega
    · refine List.Pairwise.cons ?_ h3
      intro y hy
      have := h2 y hy
      omega

/-- The entries of `L ++ L.map (· + t)`: increasing, below `2 t`. -/
theorem seq_getD {t : Nat} {L : List Nat} (hlt : ∀ x ∈ L, x < t) {i : Nat} (hi : i < 2 * L.length) :
    (L ++ L.map (· + t)).getD i 0 = if i < L.length then L.getD i 0 else L.getD (i - L.length) 0 + t := by
  split
  · rename_i h
    rw [List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_append_left h]
  · rename_i h
    rw [List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_append_right (by omega),
      List.getElem?_map, List.getElem?_eq_getElem (show i - L.length < L.length by omega)]
    rfl

theorem getD_mem {L : List Nat} {i : Nat} (hi : i < L.length) : L.getD i 0 ∈ L := by
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi]
  exact List.getElem_mem hi

theorem getD_lt {L : List Nat} (h : L.Pairwise (· < ·)) {i j : Nat} (hij : i < j) (hj : j < L.length) :
    L.getD i 0 < L.getD j 0 := by
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem (show i < L.length by omega),
    List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hj]
  exact List.pairwise_iff_getElem.1 h i j (by omega) hj hij

theorem symTurns_dist (hp : ParOk p) (hm : 2 ≤ p.m) {s : Nat} (hs : 2 ≤ s) {L : List Nat} (hL : L ∈ combos s 0 p.t)
    {u : Nat × Nat × Nat} (hu : u ∈ p.symTurns L) : Dist p.n u.1 u.2.1 u.2.2 := by
  obtain ⟨hlen, hb, hpw⟩ := mem_combos hL
  have hlt : ∀ x ∈ L, x < p.t := fun x hx => (hb x hx).2
  have h2t : 2 * p.t ≤ p.n := by rw [hp.nt]; exact Nat.mul_le_mul_right _ hm
  simp only [Par.symTurns, List.mem_map, List.mem_range] at hu
  obtain ⟨i, hi, rfl⟩ := hu
  have val : ∀ j, j < 2 * L.length → (L ++ L.map (· + p.t)).getD j 0 < p.n := by
    intro j hj
    rw [seq_getD hlt hj]
    split
    · have := hlt _ (getD_mem (L := L) (i := j) (by omega)); omega
    · have := hlt _ (getD_mem (L := L) (i := j - L.length) (by omega)); omega
  have mono : ∀ j k, j < k → k < 2 * L.length →
      (L ++ L.map (· + p.t)).getD j 0 < (L ++ L.map (· + p.t)).getD k 0 := by
    intro j k hjk hk
    rw [seq_getD hlt (by omega), seq_getD hlt hk]
    split <;> split
    · exact getD_lt hpw hjk (by omega)
    · have := hlt _ (getD_mem (L := L) (i := j) (by omega)); omega
    · omega
    · have := getD_lt hpw (i := j - L.length) (j := k - L.length) (by omega) (by omega); omega
  have m1 := mono i (i + 1) (by omega) (by omega)
  have m2 := mono (i + 1) (i + 2) (by omega) (by omega)
  refine ⟨val _ (by omega), val _ (by omega), val _ (by omega), ?_, ?_, ?_⟩ <;> dsimp only <;> omega

theorem sym_holds (hp : ParOk p) (hm : 2 ≤ p.m) (hs : 2 ≤ s) (S : Sem p s) (U : List Nat) :
    ∀ cl ∈ p.symCl s, ∃ x ∈ cl, CodeLitHolds (S.tau U) x := by
  intro cl hcl
  simp only [Par.symCl, List.mem_map] at hcl
  obtain ⟨L, hL, rfl⟩ := hcl
  refine Classical.byContradiction fun hn => S.sym L hL fun u hu => Classical.byContradiction fun ht => hn ?_
  exact ⟨-(p.triLit u.1 u.2.1 u.2.2), List.mem_map.2 ⟨u, hu, rfl⟩,
    (holds_neg_tri hp S U (symTurns_dist hp hm hs hL hu)).2 ht⟩

/-- **Every clause of the base formula has a true literal.** -/
theorem base_holds (hp : ParOk p) (hm : 2 ≤ p.m) (hs : 2 ≤ s) (hK : 4 < p.K) (S : Sem p s) (U : List Nat) :
    ∀ cl ∈ p.baseCl s, ∃ x ∈ cl, CodeLitHolds (S.tau U) x := by
  intro cl hcl
  have hm' : 0 < p.m := by omega
  simp only [Par.baseCl, List.mem_append] at hcl
  rcases hcl with ((((((hcl | hcl) | hcl) | hcl) | hcl) | hcl) | hcl) | hcl
  · rw [trueCl, List.mem_singleton] at hcl
    subst hcl
    exact ⟨1, by simp, holds_one S U⟩
  · exact gp_holds hp hm' S U cl hcl
  · exact acyc_holds hp hm' S U cl hcl
  · exact win_holds hp hm' S U cl hcl
  · exact end_holds hp hm' S U cl hcl
  · exact comb_holds hp hm' S U cl hcl
  · exact sym_holds hp hm hs S U cl hcl
  · exact cyc_holds hp hm' S U hK cl hcl

/-! ## Hull edges -/

theorem mem_free {U : List Nat} {z : Nat} : z ∈ p.free U ↔ z < p.n ∧ z % p.t ∉ U := by
  simp only [Par.free, List.mem_filter, mem_rng, Bool.not_eq_true', List.contains_eq_mem, decide_eq_false_iff_not]
  constructor
  · rintro ⟨⟨-, h⟩, h'⟩; exact ⟨h, h'⟩
  · rintro ⟨h, h'⟩; exact ⟨⟨Nat.zero_le _, h⟩, h'⟩

theorem mod_mod_t (hp : ParOk p) (x : Nat) : x % p.n % p.t = x % p.t := by
  rw [hp.nt]
  exact Nat.mod_mul_left_mod x p.m p.t

theorem free_shift (hp : ParOk p) {U : List Nat} {z : Nat} (hz : z < p.n) :
    (z + p.t) % p.n ∈ p.free U ↔ z ∈ p.free U := by
  have hn : 0 < p.n := by omega
  rw [mem_free, mem_free, mod_mod_t hp, Nat.add_mod_right]
  exact ⟨fun h => ⟨hz, h.2⟩, fun h => ⟨Nat.mod_lt _ hn, h.2⟩⟩

/-- The rotation by `t` is onto. -/
theorem shift_surj (hp : ParOk p) {z : Nat} (hz : z < p.n) : ∃ y, y < p.n ∧ (y + p.t) % p.n = z := by
  have ht := t_le_n hp (by
    rcases Nat.eq_zero_or_pos p.m with h | h
    · have := hp.nt; rw [h, Nat.zero_mul] at this; omega
    · exact h)
  have hn : 0 < p.n := by omega
  refine ⟨(z + (p.n - p.t)) % p.n, Nat.mod_lt _ hn, ?_⟩
  rw [Nat.mod_add_mod, Nat.add_assoc, Nat.sub_add_cancel ht, Nat.add_mod_right, Nat.mod_eq_of_lt hz]

theorem edge_shift (hp : ParOk p) (S : Sem p s) {U : List Nat} {x y : Nat} (hx : x < p.n) (hy : y < p.n) :
    S.Edge U ((x + p.t) % p.n) ((y + p.t) % p.n) ↔ S.Edge U x y := by
  unfold Sem.Edge
  rw [free_shift hp hx, free_shift hp hy, hp.posShift x y hx hy]
  refine and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ => ?_
  have inj : ∀ {u v : Nat}, u < p.n → v < p.n → (u + p.t) % p.n = (v + p.t) % p.n → u = v := by
    intro u v hu hv he
    refine Classical.byContradiction fun hne => ?_
    exact at_ne (p := p) (a := p.t) hu hv hne (by unfold Par.at; rw [Nat.add_comm p.t u, Nat.add_comm p.t v]; exact he)
  constructor
  · intro h z hz hzx hzy
    have hz' := (mem_free.1 hz).1
    rw [← S.shift hx hy hz']
    exact h _ ((free_shift hp hz').2 hz) (fun he => hzx (inj hz' hx he)) (fun he => hzy (inj hz' hy he))
  · intro h z hz hzx hzy
    obtain ⟨w, hw, rfl⟩ := shift_surj hp (mem_free.1 hz).1
    rw [S.shift hx hy hw]
    exact h w ((free_shift hp hw).1 hz) (fun he => hzx (by rw [he])) (fun he => hzy (by rw [he]))

theorem edge_shifts (hp : ParOk p) (S : Sem p s) {U : List Nat} {x y : Nat} (hx : x < p.n) (hy : y < p.n) : ∀ k,
    S.Edge U ((x + k * p.t) % p.n) ((y + k * p.t) % p.n) ↔ S.Edge U x y
  | 0 => by simp only [Nat.zero_mul, Nat.add_zero, Nat.mod_eq_of_lt hx, Nat.mod_eq_of_lt hy]
  | k + 1 => by
    have hn : 0 < p.n := by omega
    have e : ∀ x : Nat, (x + (k + 1) * p.t) % p.n = ((x + k * p.t) % p.n + p.t) % p.n := by
      intro x
      rw [Nat.mod_add_mod, Nat.add_mul, Nat.one_mul, Nat.add_assoc]
    rw [e x, e y, edge_shift hp S (Nat.mod_lt _ hn) (Nat.mod_lt _ hn), edge_shifts hp S hx hy k]

theorem eLit_ne (x y : Nat) : p.eLit x y ≠ 0 := by
  unfold Par.eLit
  have := code_ge p.n (5 * p.K) 0 0 (x % p.t) ((y + p.n - (x - x % p.t)) % p.n)
  omega

theorem holds_e (hp : ParOk p) (hK : 0 < p.K) (S : Sem p s) (U : List Nat) {x y : Nat} (hx : x < p.n) (hy : y < p.n) :
    CodeLitHolds (S.tau U) (p.eLit x y) ↔ S.Edge U x y := by
  have hn : 0 < p.n := by omega
  have hxt : x % p.t < p.t := Nat.mod_lt _ hp.tpos
  have hxm : x % p.t ≤ x := Nat.mod_le _ _
  have hdiv : x - x % p.t = x / p.t * p.t := by
    have := Nat.div_add_mod x p.t
    rw [Nat.mul_comm] at this
    omega
  have hle : x - x % p.t ≤ p.n := by omega
  unfold Par.eLit
  rw [holds_pos (by have := code_ge p.n (5 * p.K) 0 0 (x % p.t) ((y + p.n - (x - x % p.t)) % p.n); omega),
    tau_e S U hK (by omega) (Nat.mod_lt _ hn),
    ← edge_shifts hp S (U := U) (x := x % p.t) (y := (y + p.n - (x - x % p.t)) % p.n) (by omega) (Nat.mod_lt _ hn)
      (x / p.t)]
  have e1 : (x % p.t + x / p.t * p.t) % p.n = x := by
    rw [← hdiv, Nat.add_sub_cancel' hxm, Nat.mod_eq_of_lt hx]
  have e2 : ((y + p.n - (x - x % p.t)) % p.n + x / p.t * p.t) % p.n = y := by
    rw [Nat.mod_add_mod, ← hdiv]
    have : y + p.n - (x - x % p.t) + (x - x % p.t) = y + p.n := by omega
    rw [this, Nat.add_mod_right, Nat.mod_eq_of_lt hy]
  rw [e1, e2]

/-- **Edge variables**: the clauses hold if some edge exists and every edge has a successor. -/
theorem edge_holds (hp : ParOk p) (hK : 0 < p.K) (S : Sem p s) (U : List Nat) (hex : ∃ x y, S.Edge U x y)
    (hnext : ∀ w x, S.Edge U w x → ∃ y, S.Edge U x y) :
    ∀ cl ∈ p.edgeCl U, ∃ x ∈ cl, CodeLitHolds (S.tau U) x := by
  intro cl hcl
  simp only [Par.edgeCl, List.mem_append, List.mem_flatMap, List.mem_map, List.mem_filter, decide_eq_true_eq,
    List.mem_singleton, Bool.and_eq_true, bne_iff_ne, ne_eq] at hcl
  rcases hcl with (hcl | hcl) | hcl
  · obtain ⟨x, ⟨hx, hxt⟩, y, ⟨hy, pxy⟩, z, ⟨hz, hzx, hzy⟩, rfl⟩ := hcl
    have hx' := (mem_free.1 hx).1
    have hy' := (mem_free.1 hy).1
    have hz' := (mem_free.1 hz).1
    have hxy : x ≠ y := by
      rintro rfl
      rw [hp.posIrrefl x hx'] at pxy
      exact absurd pxy (by simp)
    by_cases hE : S.Edge U x y
    · exact ⟨p.triLit x y z, by simp, (holds_tri hp S U ⟨hx', hy', hz', hxy, Ne.symm hzx, Ne.symm hzy⟩).2
        (hE.2.2.2 z hz hzx hzy)⟩
    · refine ⟨-(p.eLit x y), by simp, ?_⟩
      rw [holds_neg (eLit_ne x y), holds_e hp hK S U hx' hy']
      exact hE
  · subst hcl
    obtain ⟨x, y, hE⟩ := hex
    have hx' := (mem_free.1 hE.1).1
    have hy' := (mem_free.1 hE.2.1).1
    have hn : 0 < p.n := by omega
    -- rotate the edge so that its first point is a representative
    have hdiv := Nat.div_add_mod x p.t
    rw [Nat.mul_comm] at hdiv
    have hxq : x / p.t < p.m := by
      rw [Nat.div_lt_iff_lt_mul hp.tpos, ← hp.nt]; exact hx'
    have e1 : (x + (p.m - x / p.t) * p.t) % p.n = x % p.t := by
      have h1 : x + (p.m - x / p.t) * p.t = x % p.t + p.n := by
        rw [Nat.sub_mul, ← hp.nt]
        have : x / p.t * p.t ≤ p.n := by omega
        omega
      rw [h1, Nat.add_mod_right, Nat.mod_eq_of_lt (Nat.lt_of_le_of_lt (Nat.mod_le _ _) hx')]
    have hE' := (edge_shifts hp S hx' hy' (p.m - x / p.t)).2 hE
    rw [e1] at hE'
    have hy'' := (mem_free.1 hE'.2.1).1
    refine ⟨p.eLit (x % p.t) ((y + (p.m - x / p.t) * p.t) % p.n), ?_, ?_⟩
    · simp only [List.mem_flatMap, List.mem_map, List.mem_filter, decide_eq_true_eq]
      exact ⟨x % p.t, ⟨hE'.1, Nat.mod_lt _ hp.tpos⟩, _, ⟨hE'.2.1, hE'.2.2.1⟩, rfl⟩
    · exact (holds_e hp hK S U (mem_free.1 hE'.1).1 hy'').2 hE'
  · obtain ⟨x, ⟨hx, hxt⟩, w, ⟨hw, pwx⟩, rfl⟩ := hcl
    have hx' := (mem_free.1 hx).1
    have hw' := (mem_free.1 hw).1
    by_cases hE : S.Edge U w x
    · obtain ⟨y, hE'⟩ := hnext w x hE
      refine ⟨p.eLit x y, ?_, (holds_e hp hK S U hx' (mem_free.1 hE'.2.1).1).2 hE'⟩
      simp only [List.mem_cons, List.mem_map, List.mem_filter]
      exact Or.inr ⟨y, ⟨hE'.2.1, hE'.2.2.1⟩, rfl⟩
    · refine ⟨-(p.eLit w x), by simp, ?_⟩
      rw [holds_neg (eLit_ne w x), holds_e hp hK S U hw' hx']
      exact hE

theorem start_holds (hp : ParOk p) (hK : 0 < p.K) (S : Sem p s) (hst : ∃ w, S.Edge [] 0 w) :
    ∀ cl ∈ p.startCl, ∃ x ∈ cl, CodeLitHolds (S.tau []) x := by
  intro cl hcl
  rw [Par.startCl, List.mem_singleton] at hcl
  subst hcl
  obtain ⟨w, hE⟩ := hst
  refine ⟨p.eLit 0 w, ?_, (holds_e hp hK S [] (mem_free.1 hE.1).1 (mem_free.1 hE.2.1).1).2 hE⟩
  simp only [List.mem_map, List.mem_filter, mem_rng]
  exact ⟨w, ⟨⟨Nat.zero_le _, (mem_free.1 hE.2.1).1⟩, hE.2.2.1⟩, rfl⟩

/-- The edges of a layer hold. -/
def Sem.Layer (S : Sem p s) (U L : List Nat) : Prop := ∀ e ∈ p.layerEdges L, S.Edge U e.1 e.2

end Ang
