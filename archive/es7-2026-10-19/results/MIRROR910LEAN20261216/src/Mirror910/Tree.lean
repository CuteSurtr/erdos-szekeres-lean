/-!
# Exact integer branch-and-bound omission tree checker (Std-only)

Checks that no Boolean hole vector `h : Nat → Bool` over `{0, …, N - 1}` with at most `budget` holes
(`(List.range N).countP h ≤ budget`), fixed zeros `f0`, and fixed ones `f1` can satisfy a list of linear
omission rows `r.rhs ≤ r.support.countP h`.
-/

namespace Mirror910

/-- An omission row: at least `rhs` states in `support` must be holes (`h v = true`). -/
structure ORow where
  support : List Nat
  rhs : Nat
  deriving Repr

/-- A branch-and-bound exclusion tree. -/
inductive OTree where
  | leaf (cap : Nat) (weights : List (Nat × Nat))
  | branch (v : Nat) (zero one : OTree)
  deriving Repr

/-- Effective right-hand side of row `r` after accounting for already-fixed holes `f1`. -/
def effRhs (f1 : List Nat) (r : ORow) : Nat :=
  r.rhs - r.support.countP (fun v => decide (v ∈ f1))

/-- Weighted sum of effective right-hand sides. -/
def leafLhs (rows : List ORow) (f1 : List Nat) (weights : List (Nat × Nat)) : Nat :=
  weights.foldl (fun acc p => acc + p.2 * effRhs f1 (rows.getD p.1 ⟨[], 0⟩)) 0

/-- Weighted column sum of vertex `v` across pre-resolved `(weight, support)` pairs. -/
def colWeightW (wrows : List (Nat × List Nat)) (v : Nat) : Nat :=
  wrows.foldl (fun acc pw => acc + if v ∈ pw.2 then pw.1 else 0) 0

/-- Weighted column sum of vertex `v` across `weights`. -/
def colWeight (rows : List ORow) (weights : List (Nat × Nat)) (v : Nat) : Nat :=
  weights.foldl (fun acc p => acc + if v ∈ (rows.getD p.1 ⟨[], 0⟩).support then p.2 else 0) 0

/-- Sum of positive column excesses `max(0, colWeight v - cap)` over free vertices `v ∉ f0 ∪ f1`,
    valid because each binary hole variable satisfies `h v ≤ 1`. -/
def colExcessW (N : Nat) (wrows : List (Nat × List Nat)) (f0 f1 : List Nat) (cap : Nat) : Nat :=
  (List.range N).foldl (fun acc v =>
    acc + if v ∈ f0 || v ∈ f1 then 0 else colWeightW wrows v - cap) 0

/-- Check a single leaf using the exact dual inequality with `0 ≤ h v ≤ 1`:
    `cap * (budget - |f1|) + ∑_{v free} max(0, colWeight v - cap) < leafLhs`. -/
def checkLeaf (N : Nat) (rows : List ORow) (budget : Nat) (f0 f1 : List Nat)
    (cap : Nat) (weights : List (Nat × Nat)) : Bool :=
  if budget < f1.length then true
  else
    let wrows := weights.map (fun p => (p.2, (rows.getD p.1 ⟨[], 0⟩).support))
    weights.all (fun p => decide (p.1 < rows.length)) &&
    decide (cap * (budget - f1.length) + colExcessW N wrows f0 f1 cap < leafLhs rows f1 weights)

/-- Check an exclusion tree. -/
def checkTree (N : Nat) (rows : List ORow) (budget : Nat) (f0 f1 : List Nat) : OTree → Bool
  | .leaf cap weights => checkLeaf N rows budget f0 f1 cap weights
  | .branch v zero one =>
    if v < N then
      let f0' := if v ∈ f0 then f0 else v :: f0
      let f1' := if v ∈ f1 then f1 else v :: f1
      checkTree N rows budget f0' f1 zero && checkTree N rows budget f0 f1' one
    else false

/-! ### Helper lemmas on `countP` and `foldl` -/

theorem foldl_add_shift {α : Type} (f : α → Nat) : ∀ (l : List α) (a : Nat),
    l.foldl (fun acc x => acc + f x) a = a + l.foldl (fun acc x => acc + f x) 0
  | [], a => by simp
  | x :: l, a => by
    simp only [List.foldl_cons, Nat.zero_add]
    rw [foldl_add_shift f l (a + f x), foldl_add_shift f l (f x)]
    omega

theorem countP_split (p q : Nat → Bool) : ∀ (l : List Nat),
    l.countP p ≤ l.countP q + l.countP (fun x => p x && !q x)
  | [] => by simp
  | a :: l => by
    have ih := countP_split p q l
    simp only [List.countP_cons]
    cases p a <;> cases q a <;> simp <;> omega

theorem countP_le_of_imp {p q : Nat → Bool} (h : ∀ x, p x = true → q x = true) :
    ∀ (l : List Nat), l.countP p ≤ l.countP q
  | [] => by simp
  | a :: l => by
    have ih := countP_le_of_imp h l
    simp only [List.countP_cons]
    cases hp : p a
    · simp; omega
    · rw [h a hp]; simp; omega

theorem countP_subset_nodup {p : Nat → Bool} : ∀ {l1 l2 : List Nat},
    l1.Nodup → (∀ x ∈ l1, x ∈ l2) → l1.countP p ≤ l2.countP p
  | [], l2, _, _ => Nat.zero_le _
  | a :: l1, l2, hnd, hsub => by
    rw [List.nodup_cons] at hnd
    have ha : a ∈ l2 := hsub a List.mem_cons_self
    have hperm : l2.Perm (a :: l2.erase a) := List.perm_cons_erase ha
    have hcount := hperm.countP_eq p
    rw [List.countP_cons] at hcount
    rw [List.countP_cons, hcount]
    have hsub' : ∀ x ∈ l1, x ∈ l2.erase a := by
      intro x hx
      have hne : x ≠ a := fun e => hnd.1 (e ▸ hx)
      exact (List.mem_erase_of_ne hne).2 (hsub x (List.mem_cons_of_mem a hx))
    have ih := countP_subset_nodup (p := p) hnd.2 hsub'
    omega

theorem countP_mem_le_of_nodup {s l : List Nat} {h : Nat → Bool}
    (hs : s.Nodup) (hsub : ∀ x ∈ s, x ∈ l) :
    s.countP h ≤ l.countP (fun x => h x && decide (x ∈ s)) := by
  have e : s.countP h = s.countP (fun x => h x && decide (x ∈ s)) := by
    apply List.countP_congr
    intro x hx
    simp [hx]
  rw [e]
  exact countP_subset_nodup hs hsub

theorem countP_true_eq_length {l : List Nat} {p : Nat → Bool} (h : ∀ x ∈ l, p x = true) :
    l.countP p = l.length := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [List.countP_cons, h a List.mem_cons_self, List.length_cons, ↓reduceIte]
    rw [ih (fun x hx => h x (List.mem_cons_of_mem a hx))]

theorem countP_and_not_eq (h q : Nat → Bool) : ∀ (l : List Nat),
    l.countP h = l.countP (fun x => h x && q x) + l.countP (fun x => h x && !q x)
  | [] => by simp
  | a :: l => by
    have ih := countP_and_not_eq h q l
    simp only [List.countP_cons]
    cases h a <;> cases q a <;> simp <;> omega

/-- Interchange of summation over weights and over free vertices `l`. -/
theorem sum_weights_countP (rows : List ORow) (p : Nat → Bool) :
    ∀ (weights : List (Nat × Nat)) (l : List Nat),
      weights.foldl (fun acc pw => acc + pw.2 * l.countP (fun v => p v && decide (v ∈ (rows.getD pw.1 ⟨[], 0⟩).support))) 0 =
      l.foldl (fun acc v => acc + if p v then colWeight rows weights v else 0) 0
  | [], l => by
    simp only [List.foldl_nil, colWeight]
    have hz : ∀ (xs : List Nat) (a : Nat), xs.foldl (fun acc v => acc + if p v = true then 0 else 0) a = a := by
      intro xs
      induction xs with
      | nil => intro a; rfl
      | cons v xs ih =>
        intro a
        rw [List.foldl_cons]
        have : a + (if p v = true then 0 else 0) = a := by split <;> omega
        rw [this]
        exact ih a
    exact (hz l 0).symm
  | pw :: ws, l => by
    simp only [List.foldl_cons, Nat.zero_add]
    rw [foldl_add_shift _ ws, sum_weights_countP rows p ws l]
    -- show the RHS decomposes into `pw` + `ws`
    have hstep : ∀ (xs : List Nat) (a b : Nat),
        xs.foldl (fun acc v => acc + if p v then colWeight rows (pw :: ws) v else 0) (a + b) =
        a + xs.foldl (fun acc v => acc + if p v then (if v ∈ (rows.getD pw.1 ⟨[], 0⟩).support then pw.2 else 0) else 0) 0 +
          (b + xs.foldl (fun acc v => acc + if p v then colWeight rows ws v else 0) 0) := by
      intro xs
      induction xs with
      | nil => intro a b; simp
      | cons v xs ih =>
        intro a b
        simp only [List.foldl_cons, Nat.zero_add]
        have hcw : colWeight rows (pw :: ws) v =
            (if v ∈ (rows.getD pw.1 ⟨[], 0⟩).support then pw.2 else 0) + colWeight rows ws v := by
          unfold colWeight
          simp only [List.foldl_cons, Nat.zero_add]
          exact foldl_add_shift _ ws _
        have h1 : (if p v then colWeight rows (pw :: ws) v else 0) =
            (if p v then (if v ∈ (rows.getD pw.1 ⟨[], 0⟩).support then pw.2 else 0) else 0) +
            (if p v then colWeight rows ws v else 0) := by
          cases p v <;> simp [hcw]
        rw [h1, show a + b + ((if p v then (if v ∈ (rows.getD pw.1 ⟨[], 0⟩).support then pw.2 else 0) else 0) +
            (if p v then colWeight rows ws v else 0)) =
            (a + if p v then (if v ∈ (rows.getD pw.1 ⟨[], 0⟩).support then pw.2 else 0) else 0) +
            (b + if p v then colWeight rows ws v else 0) by omega]
        rw [ih]
        have hf1 := foldl_add_shift (fun v => if p v then (if v ∈ (rows.getD pw.1 ⟨[], 0⟩).support then pw.2 else 0) else 0) xs
            (if p v then (if v ∈ (rows.getD pw.1 ⟨[], 0⟩).support then pw.2 else 0) else 0)
        have hf2 := foldl_add_shift (fun v => if p v then colWeight rows ws v else 0) xs
            (if p v then colWeight rows ws v else 0)
        rw [hf1, hf2]
        omega
    have h0 := hstep l 0 0
    simp only [Nat.zero_add] at h0
    rw [h0]
    congr 1
    -- show `pw.2 * l.countP ... = l.foldl ...`
    clear h0 hstep
    induction l with
    | nil => simp
    | cons v l ih =>
      simp only [List.countP_cons, List.foldl_cons, Nat.zero_add]
      rw [foldl_add_shift _ l, ← ih]
      cases p v with
      | false => simp
      | true =>
        by_cases hm : v ∈ (rows.getD pw.1 ⟨[], 0⟩).support
        · simp only [hm, decide_true, Bool.and_true, ↓reduceIte, Nat.mul_add, Nat.mul_one, Nat.add_comm]
        · simp only [hm, decide_false, Bool.and_false, Bool.false_eq_true, ↓reduceIte, Nat.add_zero, Nat.zero_add]

theorem colWeightW_map (rows : List ORow) (v : Nat) :
    ∀ (weights : List (Nat × Nat)) (a : Nat),
      (weights.map (fun p => (p.2, (rows.getD p.1 ⟨[], 0⟩).support))).foldl
        (fun acc pw => acc + if v ∈ pw.2 then pw.1 else 0) a =
      weights.foldl (fun acc p => acc + if v ∈ (rows.getD p.1 ⟨[], 0⟩).support then p.2 else 0) a
  | [], _ => rfl
  | _ :: ws, _ => colWeightW_map rows v ws _

theorem colWeightW_eq (rows : List ORow) (weights : List (Nat × Nat)) (v : Nat) :
    colWeightW (weights.map (fun p => (p.2, (rows.getD p.1 ⟨[], 0⟩).support))) v =
    colWeight rows weights v :=
  colWeightW_map rows v weights 0

theorem foldl_le_cap_excess {f : Nat → Nat} {p skip : Nat → Bool} {cap : Nat} :
    ∀ (l : List Nat), (∀ v ∈ l, p v = true → skip v = false) →
      l.foldl (fun acc v => acc + if p v then f v else 0) 0 ≤
        cap * l.countP p + l.foldl (fun acc v => acc + if skip v then 0 else f v - cap) 0
  | [], _ => by simp
  | v :: l, hskip => by
    simp only [List.foldl_cons, List.countP_cons, Nat.zero_add]
    rw [foldl_add_shift (fun x => if p x then f x else 0) l,
        foldl_add_shift (fun x => if skip x then 0 else f x - cap) l]
    have ih := foldl_le_cap_excess (f := f) (cap := cap) l (fun x hx => hskip x (List.mem_cons_of_mem v hx))
    cases hp : p v with
    | false =>
      simp only [Bool.false_eq_true, ↓reduceIte, Nat.zero_add, Nat.add_zero]
      omega
    | true =>
      have hs := hskip v List.mem_cons_self hp
      simp only [hs, Bool.false_eq_true, ↓reduceIte]
      rw [Nat.mul_add, Nat.mul_one]
      omega

/-- Soundness of a checked leaf. -/
theorem checkLeaf_sound {N : Nat} {rows : List ORow} {budget : Nat} {f0 f1 : List Nat}
    {cap : Nat} {weights : List (Nat × Nat)}
    (hchk : checkLeaf N rows budget f0 f1 cap weights = true)
    (h : Nat → Bool)
    (hbud : (List.range N).countP h ≤ budget)
    (hf0 : ∀ v ∈ f0, h v = false)
    (hf1 : ∀ v ∈ f1, v < N ∧ h v = true)
    (hnd1 : f1.Nodup)
    (hrows : ∀ r ∈ rows, r.rhs ≤ r.support.countP h)
    (hrwf : ∀ r ∈ rows, r.support.Nodup ∧ ∀ v ∈ r.support, v < N) :
    False := by
  have hf1_le : f1.length ≤ (List.range N).countP (fun v => h v && decide (v ∈ f1)) := by
    have h1 : f1.length = f1.countP (fun v => h v && decide (v ∈ f1)) := by
      rw [countP_true_eq_length]
      intro v hv
      simp [(hf1 v hv).2, hv]
    rw [h1]
    exact countP_subset_nodup hnd1 (fun v hv => List.mem_range.2 (hf1 v hv).1)
  have hf1_bud : f1.length ≤ budget := by
    have hle := countP_le_of_imp (p := fun v => h v && decide (v ∈ f1)) (q := h)
      (fun x hx => (Bool.and_eq_true _ _).mp hx |>.1) (List.range N)
    omega
  unfold checkLeaf at hchk
  rw [if_neg (by omega)] at hchk
  simp only [Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at hchk
  obtain ⟨hidx, hstrict⟩ := hchk
  -- Let `freeH v := h v && !decide (v ∈ f1)`
  let freeH : Nat → Bool := fun v => h v && !decide (v ∈ f1)
  -- Step 1: `freeH` has count ≤ budget - f1.length
  have hfree_cnt : (List.range N).countP freeH ≤ budget - f1.length := by
    have hsp := countP_and_not_eq h (fun v => decide (v ∈ f1)) (List.range N)
    change (List.range N).countP (fun v => h v && !decide (v ∈ f1)) ≤ budget - f1.length
    omega
  -- Step 2: `leafLhs ≤ sum_weights_countP freeH`
  have hlhs_le : leafLhs rows f1 weights ≤
      weights.foldl (fun acc pw => acc + pw.2 * (List.range N).countP (fun v => freeH v && decide (v ∈ (rows.getD pw.1 ⟨[], 0⟩).support))) 0 := by
    have hgen : ∀ (ws : List (Nat × Nat)), (∀ pw ∈ ws, pw.1 < rows.length) →
        ws.foldl (fun acc pw => acc + pw.2 * effRhs f1 (rows.getD pw.1 ⟨[], 0⟩)) 0 ≤
        ws.foldl (fun acc pw => acc + pw.2 * (List.range N).countP (fun v => freeH v && decide (v ∈ (rows.getD pw.1 ⟨[], 0⟩).support))) 0 := by
      intro ws hws
      induction ws with
      | nil => simp
      | cons pw ws ih =>
        simp only [List.foldl_cons, Nat.zero_add]
        rw [foldl_add_shift (fun pw => pw.2 * effRhs f1 (rows.getD pw.1 ⟨[], 0⟩)) ws,
            foldl_add_shift (fun pw => pw.2 * (List.range N).countP (fun v => freeH v && decide (v ∈ (rows.getD pw.1 ⟨[], 0⟩).support))) ws]
        have hih := ih (fun x hx => hws x (List.mem_cons_of_mem pw hx))
        have hlt := hws pw List.mem_cons_self
        have hmem : rows.getD pw.1 ⟨[], 0⟩ ∈ rows := by
          rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hlt, Option.getD_some]
          exact List.getElem_mem hlt
        have hr := hrows _ hmem
        have ⟨hrnd, hrlt⟩ := hrwf _ hmem
        have hsplit := countP_split h (fun v => decide (v ∈ f1)) (rows.getD pw.1 ⟨[], 0⟩).support
        have hsub : (rows.getD pw.1 ⟨[], 0⟩).support.countP freeH ≤
            (List.range N).countP (fun v => freeH v && decide (v ∈ (rows.getD pw.1 ⟨[], 0⟩).support)) :=
          countP_mem_le_of_nodup hrnd (fun x hx => List.mem_range.2 (hrlt x hx))
        have hrow_le : effRhs f1 (rows.getD pw.1 ⟨[], 0⟩) ≤
            (List.range N).countP (fun v => freeH v && decide (v ∈ (rows.getD pw.1 ⟨[], 0⟩).support)) := by
          unfold effRhs
          change (rows.getD pw.1 ⟨[], 0⟩).rhs - (rows.getD pw.1 ⟨[], 0⟩).support.countP (fun v => decide (v ∈ f1)) ≤
            (List.range N).countP (fun v => freeH v && decide (v ∈ (rows.getD pw.1 ⟨[], 0⟩).support))
          have hsub' : (rows.getD pw.1 ⟨[], 0⟩).support.countP (fun x => h x && !decide (x ∈ f1)) ≤
              (List.range N).countP (fun v => freeH v && decide (v ∈ (rows.getD pw.1 ⟨[], 0⟩).support)) := hsub
          omega
        have hmul := Nat.mul_le_mul_left pw.2 hrow_le
        omega
    exact hgen weights hidx
  -- Step 3: interchange sum and bound by `cap * (List.range N).countP freeH + colExcessW`
  rw [sum_weights_countP] at hlhs_le
  have hbound : (List.range N).foldl (fun acc v => acc + if freeH v then colWeight rows weights v else 0) 0 ≤
      cap * (List.range N).countP freeH +
      (List.range N).foldl (fun acc v => acc + if (v ∈ f0 || v ∈ f1) then 0 else colWeight rows weights v - cap) 0 := by
    apply foldl_le_cap_excess
    intro v _ hfv
    have ⟨hhv, hnf1⟩ := (Bool.and_eq_true _ _).mp hfv
    have hnf1' : v ∉ f1 := by simpa using hnf1
    have hnf0' : v ∉ f0 := fun hm => by rw [hf0 v hm] at hhv; exact Bool.false_ne_true hhv
    simp [hnf0', hnf1']
  have hex_eq : (List.range N).foldl (fun acc v => acc + if (v ∈ f0 || v ∈ f1) then 0 else colWeight rows weights v - cap) 0 =
      colExcessW N (weights.map (fun p => (p.2, (rows.getD p.1 ⟨[], 0⟩).support))) f0 f1 cap := by
    unfold colExcessW
    simp only [colWeightW_eq]
  rw [hex_eq] at hbound
  have hmul_bud : cap * (List.range N).countP freeH ≤ cap * (budget - f1.length) :=
    Nat.mul_le_mul_left cap hfree_cnt
  omega

/-- **Soundness of `checkTree`:** if `checkTree N rows budget f0 f1 t = true`, no hole vector `h` satisfies
the budget, fixed assignments, and rows. -/
theorem checkTree_sound {N : Nat} {rows : List ORow} {budget : Nat} :
    ∀ (f0 f1 : List Nat) (t : OTree),
      checkTree N rows budget f0 f1 t = true →
      ∀ (h : Nat → Bool),
        (List.range N).countP h ≤ budget →
        (∀ v ∈ f0, h v = false) →
        (∀ v ∈ f1, v < N ∧ h v = true) →
        f1.Nodup →
        (∀ r ∈ rows, r.rhs ≤ r.support.countP h) →
        (∀ r ∈ rows, r.support.Nodup ∧ ∀ v ∈ r.support, v < N) →
        False
  | f0, f1, .leaf cap weights, hchk, h, hbud, hf0, hf1, hnd1, hrows, hrwf =>
    checkLeaf_sound hchk h hbud hf0 hf1 hnd1 hrows hrwf
  | f0, f1, .branch v zero one, hchk, h, hbud, hf0, hf1, hnd1, hrows, hrwf => by
    unfold checkTree at hchk
    split at hchk
    · rename_i hvN
      have ⟨h0, h1⟩ := (Bool.and_eq_true _ _).mp hchk
      cases hhv : h v with
      | false =>
        refine checkTree_sound (if v ∈ f0 then f0 else v :: f0) f1 zero h0 h hbud ?_ hf1 hnd1 hrows hrwf
        intro x hx
        split at hx
        · exact hf0 x hx
        · rcases List.mem_cons.1 hx with rfl | hx
          · exact hhv
          · exact hf0 x hx
      | true =>
        refine checkTree_sound f0 (if v ∈ f1 then f1 else v :: f1) one h1 h hbud hf0 ?_ ?_ hrows hrwf
        · intro x hx
          split at hx
          · exact hf1 x hx
          · rcases List.mem_cons.1 hx with rfl | hx
            · exact ⟨hvN, hhv⟩
            · exact hf1 x hx
        · split
          · exact hnd1
          · rename_i hnm
            exact List.nodup_cons.2 ⟨hnm, hnd1⟩
    · exact absurd hchk (by decide)

end Mirror910
