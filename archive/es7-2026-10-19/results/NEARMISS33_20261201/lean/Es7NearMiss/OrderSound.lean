import Es7NearMiss.OrderCheck
import Es7NearMiss.CheckSound

/-!
# Soundness of the order type checks (combinatorial part)

`memberOK_sound`: the two lists have the same orientations, position by position.
`key_map`: the key of a list does not change when the points are permuted and mapped so that all
orientations are preserved, or all reversed. Core library only.
-/

namespace NearMiss

variable {α β : Type}

/-! ## Sums -/

theorem sumMap_nil (f : α → Nat) : sumMap f [] = 0 := rfl

theorem sumMap_cons (f : α → Nat) (a : α) (l : List α) : sumMap f (a :: l) = f a + sumMap f l := rfl

theorem sumMap_congr {f g : α → Nat} : ∀ {l : List α}, (∀ a ∈ l, f a = g a) → sumMap f l = sumMap g l
  | [], _ => rfl
  | a :: l, h => by
    rw [sumMap_cons, sumMap_cons, h a (by simp), sumMap_congr fun x hx => h x (by simp [hx])]

theorem sumMap_map (f : β → Nat) (h : α → β) :
    ∀ l : List α, sumMap f (l.map h) = sumMap (fun a => f (h a)) l
  | [] => rfl
  | a :: l => by rw [List.map_cons, sumMap_cons, sumMap_cons, sumMap_map f h l]

theorem sumMap_perm (f : α → Nat) {l k : List α} (h : l.Perm k) : sumMap f l = sumMap f k := by
  induction h with
  | nil => rfl
  | cons a _ ih => rw [sumMap_cons, sumMap_cons, ih]
  | swap a b l => simp only [sumMap_cons]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

/-! ## Counting -/

theorem pkMap_mod_pred (N : Nat) (f : α → Nat) :
    ∀ l : List α, pkMap (N + 1) f l % N = sumMap f l % N
  | [] => rfl
  | a :: l => by
    have ih := pkMap_mod_pred N f l
    rw [pkMap_cons, sumMap_cons]
    have e : f a + (N + 1) * pkMap (N + 1) f l = (f a + pkMap (N + 1) f l) + N * pkMap (N + 1) f l := by
      rw [Nat.add_mul]; omega
    rw [e, Nat.add_mul_mod_self_left, Nat.add_mod, ih, ← Nat.add_mod]

/-- The number of points `x` of the list with a counterclockwise triple `b, c, x`. -/
noncomputable def cnt (L : List NP) (b c : NP) : Nat := sumMap (fun x => cond (opos b c x) 1 0) L

theorem sumMap_cond_le (p : α → Bool) : ∀ l : List α, sumMap (fun x => cond (p x) 1 0) l ≤ l.length
  | [] => Nat.le_refl 0
  | a :: l => by
    have ih := sumMap_cond_le p l
    rw [sumMap_cons, List.length_cons]
    cases p a
    · exact Nat.le_trans (by simp) (Nat.le_succ_of_le ih)
    · simp only [cond_true]; omega

theorem leftCount_eq {m M : Nat} {L : List NP} (hlen : L.length + 1 < m) (hM : 3 * (M * M) < 2 ^ m)
    (hL : ∀ x ∈ L, x.1 ≤ M ∧ x.2 ≤ M) {b c : NP} (hb : b.1 ≤ M ∧ b.2 ≤ M)
    (hc : c.1 ≤ M ∧ c.2 ≤ M) :
    leftCount (2 ^ (m + 1)) (pkMap (2 ^ (m + 1)) (fun _ => 1) L)
      (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m) L) (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m - 1) L)
      (pkMap (2 ^ (m + 1)) Prod.fst L) (pkMap (2 ^ (m + 1)) Prod.snd L) b c = cnt L b c := by
  have hpos := Nat.two_pow_pos m
  have hw2 : 2 ^ (m + 1) = 2 * 2 ^ m := by rw [Nat.pow_succ, Nat.mul_comm]
  have hP : ∀ x ∈ L, x.2 * c.1 + x.1 * b.2 + (1 * (b.1 * c.2) + (2 ^ m - 1)) ≤
      3 * (M * M) + (2 ^ m - 1) := by
    intro x hx
    have h1 := Nat.mul_le_mul (hL x hx).2 hc.1
    have h2 := Nat.mul_le_mul (hL x hx).1 hb.2
    have h3 := Nat.mul_le_mul hb.1 hc.2
    omega
  have hN : ∀ x ∈ L, x.1 * c.2 + x.2 * b.1 + 1 * (b.2 * c.1) ≤ 3 * (M * M) := by
    intro x hx
    have h1 := Nat.mul_le_mul (hL x hx).1 hc.2
    have h2 := Nat.mul_le_mul (hL x hx).2 hb.1
    have h3 := Nat.mul_le_mul hb.2 hc.1
    omega
  have hplus : pkMap (2 ^ (m + 1)) Prod.snd L * c.1 + pkMap (2 ^ (m + 1)) Prod.fst L * b.2 +
      (b.1 * c.2 * pkMap (2 ^ (m + 1)) (fun _ => 1) L +
        pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m - 1) L) =
      pkMap (2 ^ (m + 1))
        (fun x : NP => x.2 * c.1 + x.1 * b.2 + (1 * (b.1 * c.2) + (2 ^ m - 1))) L := by
    rw [Nat.mul_comm (b.1 * c.2), pkMap_mul, pkMap_mul, pkMap_mul, pkMap_add, pkMap_add, pkMap_add]
  have hminus : pkMap (2 ^ (m + 1)) Prod.fst L * c.2 + pkMap (2 ^ (m + 1)) Prod.snd L * b.1 +
      b.2 * c.1 * pkMap (2 ^ (m + 1)) (fun _ => 1) L =
      pkMap (2 ^ (m + 1)) (fun x : NP => x.1 * c.2 + x.2 * b.1 + 1 * (b.2 * c.1)) L := by
    rw [Nat.mul_comm (b.2 * c.1), pkMap_mul, pkMap_mul, pkMap_mul, pkMap_add, pkMap_add]
  have hdiff : pkMap (2 ^ (m + 1))
        (fun x : NP => x.2 * c.1 + x.1 * b.2 + (1 * (b.1 * c.2) + (2 ^ m - 1))) L -
      pkMap (2 ^ (m + 1)) (fun x : NP => x.1 * c.2 + x.2 * b.1 + 1 * (b.2 * c.1)) L =
      pkMap (2 ^ (m + 1)) (fun x : NP => x.2 * c.1 + x.1 * b.2 + (1 * (b.1 * c.2) + (2 ^ m - 1)) -
        (x.1 * c.2 + x.2 * b.1 + 1 * (b.2 * c.1))) L := by
    apply Nat.sub_eq_of_eq_add
    rw [pkMap_add]
    apply pkMap_congr
    intro x hx
    have := hN x hx
    omega
  have hland : (pkMap (2 ^ (m + 1)) (fun x : NP => x.2 * c.1 + x.1 * b.2 +
        (1 * (b.1 * c.2) + (2 ^ m - 1)) - (x.1 * c.2 + x.2 * b.1 + 1 * (b.2 * c.1))) L &&&
        pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m) L) =
      pkMap (2 ^ (m + 1)) (fun x => cond (opos b c x) 1 0) L * 2 ^ m := by
    rw [pkMap_land (m + 1) _ (fun _ _ => Nat.pow_lt_pow_right (by decide) (by omega)), pkMap_mul]
    · apply pkMap_congr
      intro x hx
      have h1 := hP x hx
      have h2 := hN x hx
      rw [land_two_pow, testBit_top (by omega)]
      have hiff : (2 ^ m ≤ x.2 * c.1 + x.1 * b.2 + (1 * (b.1 * c.2) + (2 ^ m - 1)) -
          (x.1 * c.2 + x.2 * b.1 + 1 * (b.2 * c.1))) ↔ opos b c x = true := by
        unfold opos
        rw [Nat.blt_eq]
        have e1 : c.2 * x.1 = x.1 * c.2 := Nat.mul_comm _ _
        have e2 : c.1 * x.2 = x.2 * c.1 := Nat.mul_comm _ _
        rw [e1, e2]
        omega
      by_cases h : opos b c x = true
      · rw [decide_eq_true (hiff.mpr h), h]
      · rw [decide_eq_false (fun hh => h (hiff.mp hh))]
        rw [Bool.not_eq_true] at h
        rw [h]
    · intro x hx
      have h1 := hP x hx
      omega
  change (2 * ((pkMap (2 ^ (m + 1)) Prod.snd L * c.1 + pkMap (2 ^ (m + 1)) Prod.fst L * b.2 +
      (b.1 * c.2 * pkMap (2 ^ (m + 1)) (fun _ => 1) L +
        pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m - 1) L) -
      (pkMap (2 ^ (m + 1)) Prod.fst L * c.2 + pkMap (2 ^ (m + 1)) Prod.snd L * b.1 +
      b.2 * c.1 * pkMap (2 ^ (m + 1)) (fun _ => 1) L)) &&&
      pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m) L)) % (2 ^ (m + 1) - 1) = _
  rw [hplus, hminus, hdiff, hland]
  obtain ⟨N, hNN⟩ : ∃ N, 2 ^ (m + 1) = N + 1 := ⟨2 ^ (m + 1) - 1, by omega⟩
  have hle : cnt L b c ≤ L.length := sumMap_cond_le (fun x => opos b c x) L
  have hlt : cnt L b c < N := by
    have h1 : m < 2 ^ m := Nat.lt_two_pow_self
    omega
  have e : 2 * (pkMap (2 ^ (m + 1)) (fun x => cond (opos b c x) 1 0) L * 2 ^ m) =
      pkMap (2 ^ (m + 1)) (fun x => cond (opos b c x) 1 0) L +
        N * pkMap (2 ^ (m + 1)) (fun x => cond (opos b c x) 1 0) L := by
    generalize pkMap (2 ^ (m + 1)) (fun x => cond (opos b c x) 1 0) L = X
    have h1 : 2 * (X * 2 ^ m) = X * (2 * 2 ^ m) := by rw [Nat.mul_left_comm]
    rw [h1, ← hw2, hNN, Nat.mul_add, Nat.mul_one, Nat.mul_comm X N, Nat.add_comm]
  rw [e, hNN, Nat.add_sub_cancel, Nat.add_mul_mod_self_left, pkMap_mod_pred]
  exact Nat.mod_eq_of_lt hlt

/-! ## The key -/

/-- The weight function on relations. -/
noncomputable def wt (L : List NP) (b c : NP) : Nat := 64 ^ cnt L b c

theorem digest_congr {g h : NP → NP → Nat} {L : List NP} (H : ∀ b ∈ L, ∀ c ∈ L, g b c = h b c) :
    digest g L = digest h L := by
  have hS : ∀ c ∈ L, sumMap (fun b => g b c) L = sumMap (fun b => h b c) L := fun c hc =>
    sumMap_congr fun b hb => H b hb c hc
  unfold digest
  apply sumMap_congr
  intro c hc
  rw [hS c hc]
  congr 1
  apply sumMap_congr
  intro b hb
  rw [hS b hb, H b hb c hc]

theorem digest_perm (g : NP → NP → Nat) {L K : List NP} (h : L.Perm K) : digest g L = digest g K := by
  unfold digest
  rw [sumMap_perm _ h]
  apply sumMap_congr
  intro c _
  rw [sumMap_perm _ h, sumMap_perm _ h]
  congr 1
  apply sumMap_congr
  intro b _
  rw [sumMap_perm _ h]

theorem digest_map (g : NP → NP → Nat) (f : NP → NP) (L : List NP) :
    digest g (L.map f) = digest (fun b c => g (f b) (f c)) L := by
  unfold digest
  simp only [sumMap_map]

theorem keyOf_congr {g h : NP → NP → Nat} {L : List NP} (H : ∀ b ∈ L, ∀ c ∈ L, g b c = h b c) :
    keyOf g L = keyOf h L := by
  unfold keyOf
  rw [digest_congr H, digest_congr (g := fun b c => g c b) (h := fun b c => h c b)
    fun b hb c hc => H c hc b hb]

/-- The key of a list of points. -/
noncomputable def keyM (L : List NP) : Nat := keyOf (wt L) L

theorem key_eq {m M : Nat} {L : List NP} (hlen : L.length + 1 < m) (hM : 3 * (M * M) < 2 ^ m)
    (hL : ∀ x ∈ L, x.1 ≤ M ∧ x.2 ≤ M) : key m L = keyM L := by
  unfold key keyM
  apply keyOf_congr
  intro b hb c hc
  rw [leftCount_eq hlen hM hL (hL b hb) (hL c hc)]
  rfl

theorem cnt_perm {L K : List NP} (h : L.Perm K) (b c : NP) : cnt L b c = cnt K b c :=
  sumMap_perm _ h

theorem keyM_perm {L K : List NP} (h : L.Perm K) : keyM L = keyM K := by
  unfold keyM keyOf
  rw [digest_perm _ h, digest_perm _ h]
  have e : ∀ b c, wt L b c = wt K b c := fun b c => by unfold wt; rw [cnt_perm h]
  rw [digest_congr (g := wt L) (h := wt K) fun b _ c _ => e b c,
    digest_congr (g := fun b c => wt L c b) (h := fun b c => wt K c b) fun b _ c _ => e c b]

/-- All orientations are preserved. -/
theorem keyM_map {L : List NP} {f : NP → NP}
    (h : ∀ a ∈ L, ∀ b ∈ L, ∀ c ∈ L, opos (f a) (f b) (f c) = opos a b c) :
    keyM (L.map f) = keyM L := by
  have e : ∀ b ∈ L, ∀ c ∈ L, wt (L.map f) (f b) (f c) = wt L b c := by
    intro b hb c hc
    unfold wt cnt
    rw [sumMap_map, sumMap_congr fun x hx => by rw [h b hb c hc x hx]]
  unfold keyM keyOf
  rw [digest_map, digest_map, digest_congr e,
    digest_congr (g := fun b c => wt (L.map f) (f c) (f b)) (h := fun b c => wt L c b)
      fun b hb c hc => e c hc b hb]

/-- All orientations are reversed. -/
theorem keyM_map_rev {L : List NP} {f : NP → NP}
    (h : ∀ a ∈ L, ∀ b ∈ L, ∀ c ∈ L, opos (f a) (f b) (f c) = opos b a c) :
    keyM (L.map f) = keyM L := by
  have e : ∀ b ∈ L, ∀ c ∈ L, wt (L.map f) (f b) (f c) = wt L c b := by
    intro b hb c hc
    unfold wt cnt
    rw [sumMap_map, sumMap_congr fun x hx => by rw [h b hb c hc x hx]]
  unfold keyM keyOf
  rw [digest_map, digest_map, digest_congr e,
    digest_congr (g := fun b c => wt (L.map f) (f c) (f b)) (h := fun b c => wt L b c)
      fun b hb c hc => e c hc b hb]
  change (digest (fun b c => wt L c b) L * digest (wt L) L) % _ =
    (digest (wt L) L * digest (fun b c => wt L c b) L) % _
  rw [Nat.mul_comm]

/-! ## Members -/

theorem eqNat_sound : ∀ l k : List Nat, eqNat l k = true → l = k
  | [], [], _ => rfl
  | [], _ :: _, h => by simp [eqNat] at h
  | _ :: _, [], h => by simp [eqNat] at h
  | a :: l, b :: k, h => by
    unfold eqNat at h
    rw [Bool.and_eq_true, Nat.beq_eq] at h
    rw [h.1, eqNat_sound l k h.2]

theorem nodupN_sound : ∀ l : List Nat, nodupN l = true → l.Nodup
  | [], _ => List.nodup_nil
  | a :: l, h => by
    unfold nodupN at h
    rw [Bool.and_eq_true, List.all_eq_true] at h
    refine List.nodup_cons.mpr ⟨fun ha => ?_, nodupN_sound l h.2⟩
    have h1 := h.1 a ha
    rw [Bool.not_eq_true', ← Bool.not_eq_true, Nat.beq_eq] at h1
    exact h1 rfl

theorem nodupB_aux : ∀ (l : List Nat) (mask : Nat), nodupB mask l = true →
    l.Nodup ∧ ∀ a ∈ l, Nat.testBit mask a = false
  | [], _, _ => ⟨List.nodup_nil, by simp⟩
  | a :: l, mask, h => by
    unfold nodupB at h
    rw [Bool.and_eq_true, Bool.not_eq_true'] at h
    obtain ⟨h1, h2⟩ := nodupB_aux l _ h.2
    have h3 : ∀ b ∈ l, b ≠ a ∧ Nat.testBit mask b = false := by
      intro b hb
      have h4 : Nat.testBit (mask ||| 2 ^ a) b = false := h2 b hb
      rw [Nat.testBit_or, Bool.or_eq_false_iff, Nat.testBit_two_pow] at h4
      refine ⟨?_, h4.1⟩
      rintro rfl
      simp at h4
    refine ⟨List.nodup_cons.mpr ⟨fun ha => (h3 a ha).1 rfl, h1⟩, fun b hb => ?_⟩
    rcases List.mem_cons.mp hb with rfl | hb
    · exact h.1
    · exact (h3 b hb).2

theorem nodupB_sound (l : List Nat) (h : nodupB 0 l = true) : l.Nodup := (nodupB_aux l 0 h).1

theorem nodup_of_mod (N : Nat) {l : List Nat} (h : nodupB 0 (l.map (· % N)) = true) : l.Nodup := by
  have h1 := nodupB_sound _ h
  rw [List.Nodup, List.pairwise_map] at h1
  exact h1.imp fun hab heq => hab (by rw [heq])

/-- Two lists of different points: equal packed numbers have equal fields. -/
theorem pkMap_inj2 {w : Nat} {f : α → Nat} {g : β → Nat} : ∀ {l : List α} {k : List β},
    l.length = k.length → (∀ a ∈ l, f a < w) → (∀ a ∈ k, g a < w) → pkMap w f l = pkMap w g k →
      ∀ (i : Nat) (hi : i < l.length) (hi' : i < k.length), f l[i] = g k[i]
  | [], _, _, _, _, _, i, hi, _ => by simp at hi
  | _ :: _, [], hlen, _, _, _, _, _, _ => by simp at hlen
  | a :: l, b :: k, hlen, hf, hg, h, i, hi, hi' => by
    rw [pkMap_cons, pkMap_cons] at h
    have h1 := hf a (by simp)
    have h2 := hg b (by simp)
    have hmod := congrArg (· % w) h
    simp only [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt h1, Nat.mod_eq_of_lt h2] at hmod
    cases i with
    | zero => simpa using hmod
    | succ i =>
      have h3 : w * pkMap w f l = w * pkMap w g k := by omega
      have h4 := pkMap_inj2 (l := l) (k := k) (by simpa using hlen)
        (fun x hx => hf x (by simp [hx])) (fun x hx => hg x (by simp [hx]))
        (Nat.eq_of_mul_eq_mul_left (by omega) h3) i (by simpa using hi) (by simpa using hi')
      simpa using h4

theorem colsOf_eq {m M : Nat} {L : List NP} (hlen : L.length + 1 < m) (hM : 3 * (M * M) < 2 ^ m)
    (hL : ∀ x ∈ L, x.1 ≤ M ∧ x.2 ≤ M) : colsOf m L = L.map (colM m L) := by
  unfold colsOf
  apply List.map_congr_left
  intro c hc
  exact pkMap_congr _ fun b hb => leftMask_eq hlen hM hL (hL b hb) (hL c hc)

theorem sameSigns {m M M' : Nat} {L K : List NP} (hLK : L.length = K.length)
    (hlen : L.length + 1 < m) (hM : 3 * (M * M) < 2 ^ m) (hM' : 3 * (M' * M') < 2 ^ m)
    (hL : ∀ x ∈ L, x.1 ≤ M ∧ x.2 ≤ M) (hK : ∀ x ∈ K, x.1 ≤ M' ∧ x.2 ≤ M')
    (h : colsOf m L = colsOf m K) :
    ∀ (i j x : Nat) (hi : i < L.length) (hj : j < L.length) (hx : x < L.length),
      opos (L[i]) (L[j]) (L[x]) = opos (K[i]'(hLK ▸ hi)) (K[j]'(hLK ▸ hj)) (K[x]'(hLK ▸ hx)) := by
  intro i j x hi hj hx
  have hlenK : K.length + 1 < m := by omega
  rw [colsOf_eq hlen hM hL, colsOf_eq hlenK hM' hK] at h
  have hj' : j < K.length := hLK ▸ hj
  have hi' : i < K.length := hLK ▸ hi
  have hx' : x < K.length := hLK ▸ hx
  have h1 : colM m L L[j] = colM m K K[j] := by
    have h2 : (L.map (colM m L))[j]'(by simpa using hj) = (K.map (colM m K))[j]'(by simpa using hj') := by
      simp only [h]
    simpa using h2
  have h2 := pkMap_inj2 hLK (fun a _ => mask_lt_w hlen _) (fun a _ => mask_lt_w hlenK _) h1 i hi hi'
  have h3 := pkMap_inj2 hLK (fun a _ => cond_lt _) (fun a _ => cond_lt _) h2 x hx hx'
  revert h3
  cases opos L[i] L[j] L[x] <;> cases opos K[i] K[j] K[x] <;> simp

/-- What a successful member check says. -/
structure MemberFacts (a b : Aux) (perm : List Nat) : Prop where
  length : perm.length = a.L.length
  length' : b.L.length = a.L.length
  nodup : perm.Nodup
  lt : ∀ i ∈ perm, i < b.L.length
  signs : ∀ (i j x : Nat) (hi : i < a.L.length) (hj : j < a.L.length) (hx : x < a.L.length),
    opos (a.L[i]) (a.L[j]) (a.L[x]) =
      opos (b.L[perm[i]'(length ▸ hi)]'(lt _ (List.getElem_mem _)))
        (b.L[perm[j]'(length ▸ hj)]'(lt _ (List.getElem_mem _)))
        (b.L[perm[x]'(length ▸ hx)]'(lt _ (List.getElem_mem _)))

theorem memberOK_sound {m : Nat} {a b : Aux} {perm : List Nat} (h : memberOK m a b perm = true)
    (ha : ∀ x ∈ a.L, x.1 ≤ 2 * a.s ∧ x.2 ≤ 2 * a.s) (hb : ∀ x ∈ b.L, x.1 ≤ 2 * b.s ∧ x.2 ≤ 2 * b.s) :
    MemberFacts a b perm := by
  unfold memberOK at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨h1, h2⟩, ⟨h3, h4⟩, ⟨h5, h6⟩, h7, h8⟩ := h
  rw [Nat.blt_eq] at h1 h2 h3
  rw [Nat.beq_eq] at h4 h5
  have hlt : ∀ i ∈ perm, i < b.L.length := by
    intro i hi
    have := (List.all_eq_true.mp h7) i hi
    rwa [Nat.blt_eq] at this
  have hlenp : (pick b.L perm).length = a.L.length := by unfold pick; rw [List.length_map, h4]
  have hgetD : ∀ i (hi : i < b.L.length), b.L.getD i (0, 0) = b.L[i] := by
    intro i hi
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi, Option.getD_some]
  have hK : ∀ x ∈ pick b.L perm, x.1 ≤ 2 * b.s ∧ x.2 ≤ 2 * b.s := by
    intro x hx
    unfold pick at hx
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hx
    rw [hgetD i (hlt i hi)]
    exact hb _ (List.getElem_mem _)
  have hM : 3 * (2 * a.s * (2 * a.s)) < 2 ^ m := by
    have e : 3 * (2 * a.s * (2 * a.s)) = 12 * (a.s * a.s) := by grind
    rw [e]; exact h1
  have hM' : 3 * (2 * b.s * (2 * b.s)) < 2 ^ m := by
    have e : 3 * (2 * b.s * (2 * b.s)) = 12 * (b.s * b.s) := by grind
    rw [e]; exact h2
  refine ⟨h4, h5, nodupN_sound perm h6, hlt, ?_⟩
  intro i j x hi hj hx
  have hs := sameSigns hlenp.symm h3 hM hM' ha hK (eqNat_sound _ _ h8) i j x hi hj hx
  rw [hs]
  have hp : ∀ t (ht : t < (pick b.L perm).length) (ht' : t < perm.length),
      (pick b.L perm)[t] = b.L[perm[t]]'(hlt _ (List.getElem_mem _)) := by
    intro t ht ht'
    unfold pick
    rw [List.getElem_map]
    exact hgetD _ (hlt _ (List.getElem_mem _))
  rw [hp i _ (h4 ▸ hi), hp j _ (h4 ▸ hj), hp x _ (h4 ▸ hx)]

end NearMiss
