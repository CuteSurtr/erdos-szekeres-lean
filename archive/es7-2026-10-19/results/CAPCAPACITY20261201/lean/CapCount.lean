/-!
# The counting argument

`Sys` is a finite two-coloured set with a strict containment relation `sub` and an antichain order `prec`,
together with the excluded patterns. The theorem `Sys.card_le` says that such a set has at most eight elements.
The argument is purely combinatorial and does not mention the plane. This file has no imports.
-/

namespace ErdosSzekeres.CapOrbit

structure Sys (α : Type) where
  /-- the cap family -/
  col : α → Bool
  /-- hull order of incomparable orbits -/
  prec : α → α → Prop
  /-- proper containment -/
  sub : α → α → Prop
  ptrans : ∀ {x y z}, prec x y → prec y z → prec x z
  pirr : ∀ {x}, ¬ prec x x
  trich : ∀ {x y}, x ≠ y → sub x y ∨ sub y x ∨ prec x y ∨ prec y x
  opp : ∀ {x y}, sub x y → col x = col y
  inhl : ∀ {c p z}, sub c p → col z ≠ col c → prec p z → prec c z
  inhr : ∀ {c p z}, sub c p → col z ≠ col c → prec z p → prec z c
  /-- height two -/
  p3 : ∀ {x y z}, sub z y → sub y x → False
  /-- width four -/
  p5 : ∀ {u v w x y}, col v = col u → col w = col u → col x = col u → col y = col u →
    prec u v → prec v w → prec w x → prec x y → False
  /-- end insertion -/
  p41 : ∀ {u v w x d}, col v = col u → col w = col u → col x = col u → col d ≠ col u →
    prec u v → prec v w → prec w x → prec x d → False
  p14 : ∀ {u v w x d}, col v = col u → col w = col u → col x = col u → col d ≠ col u →
    prec d u → prec u v → prec v w → prec w x → False
  /-- weighted end insertion -/
  p31 : ∀ {u v w d e}, col v = col u → col w = col u → col d ≠ col u → sub e d →
    prec u v → prec v w → prec w d → False
  p13 : ∀ {u v w d e}, col v = col u → col w = col u → col d ≠ col u → sub e d →
    prec d u → prec u v → prec v w → False
  /-- two-end insertion -/
  p131 : ∀ {x y d e f}, col y = col x → col d ≠ col x → col e ≠ col x → col f ≠ col x →
    prec x d → prec d e → prec e f → prec f y → False
  /-- two-end insertion with a child -/
  pA : ∀ {x y z d e}, col y = col x → col d ≠ col x → col e ≠ col x → sub z x →
    prec x d → prec d e → prec e y → False
  pB : ∀ {x y z d e}, col y = col x → col d ≠ col x → col e ≠ col x → sub z y →
    prec x d → prec d e → prec e y → False
  /-- nested pairs on both sides of an opposite orbit -/
  pC : ∀ {x y z w d}, col y = col x → col d ≠ col x → sub z x → sub w y →
    prec x d → prec d y → False

namespace Sys

variable {α : Type} (S : Sys α)

theorem asymm {x y : α} (h : S.prec x y) : ¬ S.prec y x := fun h' => S.pirr (S.ptrans h h')

theorem ne {x y : α} (h : S.prec x y) : x ≠ y := fun e => by subst e; exact S.pirr h

theorem cmp {x y : α} (h : S.col x ≠ S.col y) : S.prec x y ∨ S.prec y x := by
  have hne : x ≠ y := fun e => h (by rw [e])
  rcases S.trich hne with k | k | k | k
  · exact (h (S.opp k)).elim
  · exact (h (S.opp k).symm).elim
  · exact Or.inl k
  · exact Or.inr k

theorem no_before {u v w x d : α} (h1 : S.col v = S.col u) (h2 : S.col w = S.col u)
    (h3 : S.col x = S.col u) (hd : S.col d ≠ S.col u) (a : S.prec u v) (b : S.prec v w)
    (c : S.prec w x) : S.prec u d ∧ S.prec d x := by
  constructor
  · rcases S.cmp (x := u) (y := d) (fun e => hd e.symm) with k | k
    · exact k
    · exact (S.p14 h1 h2 h3 hd k a b c).elim
  · rcases S.cmp (x := d) (y := x) (fun e => hd (e.trans h3)) with k | k
    · exact k
    · exact (S.p41 h1 h2 h3 hd a b c k).elim

/-- four of one colour and three of the other cannot form two antichains -/
theorem n2 {s1 s2 s3 s4 t1 t2 t3 : α} (h2 : S.col s2 = S.col s1) (h3 : S.col s3 = S.col s1)
    (h4 : S.col s4 = S.col s1) (k1 : S.col t1 ≠ S.col s1) (k2 : S.col t2 ≠ S.col s1)
    (k3 : S.col t3 ≠ S.col s1) (a : S.prec s1 s2) (b : S.prec s2 s3) (c : S.prec s3 s4)
    (d : S.prec t1 t2) (e : S.prec t2 t3) : False :=
  S.p131 h4 k1 k2 k3 (S.no_before h2 h3 h4 k1 a b c).1 d e (S.no_before h2 h3 h4 k3 a b c).2

theorem up_l {n m y : α} (s : S.sub n m) (hc : S.col y ≠ S.col n) (h : S.prec n y) : S.prec m y := by
  have hm : S.col m = S.col n := (S.opp s).symm
  rcases S.cmp (x := m) (y := y) (fun e => hc (by rw [← e, hm])) with k | k
  · exact k
  · exact (S.asymm h (S.inhr s hc k)).elim

theorem up_r {n m y : α} (s : S.sub n m) (hc : S.col y ≠ S.col n) (h : S.prec y n) : S.prec y m := by
  have hm : S.col m = S.col n := (S.opp s).symm
  rcases S.cmp (x := y) (y := m) (fun e => hc (by rw [e, hm])) with k | k
  · exact k
  · exact (S.asymm h (S.inhl s hc k)).elim

/-- four nonmaximal elements of one colour exclude the other colour -/
theorem lemB {n1 n2 n3 n4 m1 m4 y : α} (h2 : S.col n2 = S.col n1) (h3 : S.col n3 = S.col n1)
    (h4 : S.col n4 = S.col n1) (hy : S.col y ≠ S.col n1) (a : S.prec n1 n2) (b : S.prec n2 n3)
    (c : S.prec n3 n4) (s1 : S.sub n1 m1) (s4 : S.sub n4 m4) : False := by
  obtain ⟨q1, q2⟩ := S.no_before h2 h3 h4 hy a b c
  have hm1 := S.opp s1
  have hm4 := S.opp s4
  exact S.pC (x := m1) (y := m4) (d := y) (by rw [← hm1, ← hm4, h4]) (by rw [← hm1]; exact hy) s1 s4
    (S.up_l s1 hy q1) (S.up_r s4 (by rw [h4]; exact hy) q2)

/-- three nonmaximal elements of one colour exclude an active element of the other -/
theorem lemC {n1 n2 n3 m1 m3 e f : α} (h2 : S.col n2 = S.col n1) (h3 : S.col n3 = S.col n1)
    (he : S.col e ≠ S.col n1) (a : S.prec n1 n2) (b : S.prec n2 n3)
    (s1 : S.sub n1 m1) (s3 : S.sub n3 m3) (sf : S.sub f e) : False := by
  have q1 : S.prec n1 e := by
    rcases S.cmp (x := n1) (y := e) (fun k => he k.symm) with k | k
    · exact k
    · exact (S.p13 h2 h3 he sf k a b).elim
  have q2 : S.prec e n3 := by
    rcases S.cmp (x := e) (y := n3) (fun k => he (k.trans h3)) with k | k
    · exact k
    · exact (S.p31 h2 h3 he sf a b k).elim
  have hm1 := S.opp s1
  have hm3 := S.opp s3
  exact S.pC (x := m1) (y := m3) (d := e) (by rw [← hm1, ← hm3, h3]) (by rw [← hm1]; exact he) s1 s3
    (S.up_l s1 he q1) (S.up_r s3 (by rw [h3]; exact he) q2)

/-- the cross inequality -/
theorem lemX {c1 c2 c3 m n e1 e2 f1 f2 : α} (h2 : S.col c2 = S.col c1) (h3 : S.col c3 = S.col c1)
    (hm : S.col m = S.col c1) (he1 : S.col e1 ≠ S.col c1) (he2 : S.col e2 ≠ S.col c1)
    (a : S.prec c1 c2) (b : S.prec c2 c3) (sn : S.sub n m) (s1 : S.sub f1 e1) (s2 : S.sub f2 e2)
    (hf : S.prec f1 f2) : False := by
  have e12 : S.col e2 = S.col e1 := by
    cases h : S.col c1 <;> cases h' : S.col e1 <;> cases h'' : S.col e2 <;> simp_all
  have f1c : S.col f1 = S.col e1 := S.opp s1
  have f2c : S.col f2 = S.col e2 := S.opp s2
  have mne : ∀ {z : α}, S.col z ≠ S.col c1 → S.col m ≠ S.col z := fun h k => h (by rw [← k, hm])
  -- an element of the first colour is not between the two active elements
  have nob : ∀ {z : α}, S.col z = S.col c1 → S.prec z e1 → S.prec z e2 := by
    intro z hz k
    rcases S.cmp (x := z) (y := e2) (fun q => he2 (by rw [← q, hz])) with q | q
    · exact q
    · exact (S.pC (x := e2) (y := e1) (d := z) e12.symm (fun r => he2 (by rw [← r, hz])) s2 s1 q k).elim
  have noa : ∀ {z : α}, S.col z = S.col c1 → S.prec e1 z → S.prec e2 z := by
    intro z hz k
    rcases S.cmp (x := z) (y := e2) (fun q => he2 (by rw [← q, hz])) with q | q
    · exact (S.pC (x := e1) (y := e2) (d := z) e12 (fun r => he1 (by rw [← r, hz])) s1 s2 k q).elim
    · exact q
  have hf1 : S.col f1 ≠ S.col c1 := by rw [f1c]; exact he1
  have hf2 : S.col f2 ≠ S.col c1 := by rw [f2c]; exact he2
  rcases S.cmp (x := m) (y := e1) (mne he1) with k | k
  · have k2 := nob hm k
    have q1 : S.prec e1 c3 := by
      rcases S.cmp (x := e1) (y := c3) (fun q => he1 (q.trans h3)) with q | q
      · exact q
      · exact (S.p31 h2 h3 he1 s1 a b q).elim
    have q2 := noa h3 q1
    have r1 : S.prec m f1 := S.inhr s1 (fun q => hf1 (by rw [← q, hm])) k
    have r2 : S.prec f2 c3 := S.inhl s2 (fun q => hf2 (by rw [← q, h3])) q2
    exact S.pA (x := m) (y := c3) (d := f1) (e := f2) (h3.trans hm.symm) (fun q => hf1 (q.trans hm))
      (fun q => hf2 (q.trans hm)) sn r1 hf r2
  · have k2 := noa hm k
    have q1 : S.prec c1 e1 := by
      rcases S.cmp (x := c1) (y := e1) (fun q => he1 q.symm) with q | q
      · exact q
      · exact (S.p13 h2 h3 he1 s1 q a b).elim
    have q2 := nob rfl q1
    have r1 : S.prec c1 f1 := S.inhr s1 (fun q => hf1 q.symm) q1
    have r2 : S.prec f2 m := S.inhl s2 (fun q => hf2 (by rw [← q, hm])) k2
    exact S.pB (x := c1) (y := m) (d := f1) (e := f2) hm hf1 hf2 sn r1 hf r2

/-! ### Sorting antichains -/

theorem insert_sorted (a : α) : ∀ (B : List α), B.Pairwise S.prec → (∀ y ∈ B, S.prec a y ∨ S.prec y a) →
    ∃ B' : List α, B'.length = B.length + 1 ∧ (∀ x, x ∈ B' ↔ x = a ∨ x ∈ B) ∧ B'.Pairwise S.prec
  | [], _, _ => ⟨[a], rfl, by simp, by simp⟩
  | b :: t, hp, hc => by
    have hp' := List.pairwise_cons.1 hp
    rcases hc b (by simp) with h | h
    · refine ⟨a :: b :: t, by simp, by simp, ?_⟩
      refine List.pairwise_cons.2 ⟨?_, hp⟩
      intro y hy
      rcases List.mem_cons.1 hy with e | hy
      · rw [e]; exact h
      · exact S.ptrans h (hp'.1 y hy)
    · obtain ⟨B', h1, h2, h3⟩ := insert_sorted a t hp'.2 (fun y hy => hc y (List.mem_cons_of_mem _ hy))
      refine ⟨b :: B', by simp [h1], ?_, ?_⟩
      · intro x
        rw [List.mem_cons, h2, List.mem_cons]
        constructor
        · rintro (k | k | k)
          · exact Or.inr (Or.inl k)
          · exact Or.inl k
          · exact Or.inr (Or.inr k)
        · rintro (k | k | k)
          · exact Or.inr (Or.inl k)
          · exact Or.inl k
          · exact Or.inr (Or.inr k)
      · refine List.pairwise_cons.2 ⟨?_, h3⟩
        intro y hy
        rcases (h2 y).1 hy with e | hy
        · rw [e]; exact h
        · exact hp'.1 y hy

theorem sort_anti : ∀ (A : List α), A.Nodup → (∀ x ∈ A, ∀ y ∈ A, x ≠ y → S.prec x y ∨ S.prec y x) →
    ∃ B : List α, B.length = A.length ∧ (∀ x, x ∈ B ↔ x ∈ A) ∧ B.Pairwise S.prec
  | [], _, _ => ⟨[], rfl, by simp, by simp⟩
  | a :: t, hn, hc => by
    have hn' := List.nodup_cons.1 hn
    obtain ⟨B, h1, h2, h3⟩ := sort_anti t hn'.2
      (fun x hx y hy => hc x (List.mem_cons_of_mem _ hx) y (List.mem_cons_of_mem _ hy))
    obtain ⟨B', k1, k2, k3⟩ := S.insert_sorted a B h3 (fun y hy => by
      have hy' := (h2 y).1 hy
      exact hc a (by simp) y (List.mem_cons_of_mem _ hy') (fun e => hn'.1 (by rw [e]; exact hy')))
    refine ⟨B', by simp [k1, h1], ?_, k3⟩
    intro x
    rw [k2, h2, List.mem_cons]

theorem get2 {r : α → α → Prop} : ∀ {B : List α}, B.Pairwise r → 2 ≤ B.length →
    ∃ u v, u ∈ B ∧ v ∈ B ∧ r u v
  | u :: v :: t, h, _ => by
    simp only [List.pairwise_cons, List.mem_cons] at h
    exact ⟨u, v, by simp, by simp, h.1 v (Or.inl rfl)⟩
  | [_], _, h => by simp at h
  | [], _, h => by simp at h

theorem get3 {r : α → α → Prop} : ∀ {B : List α}, B.Pairwise r → 3 ≤ B.length →
    ∃ u v w, u ∈ B ∧ v ∈ B ∧ w ∈ B ∧ r u v ∧ r v w
  | u :: v :: w :: t, h, _ => by
    simp only [List.pairwise_cons, List.mem_cons] at h
    exact ⟨u, v, w, by simp, by simp, by simp, h.1 v (Or.inl rfl), h.2.1 w (Or.inl rfl)⟩
  | [_, _], _, h => by simp at h
  | [_], _, h => by simp at h
  | [], _, h => by simp at h

theorem get4 {r : α → α → Prop} : ∀ {B : List α}, B.Pairwise r → 4 ≤ B.length →
    ∃ u v w x, u ∈ B ∧ v ∈ B ∧ w ∈ B ∧ x ∈ B ∧ r u v ∧ r v w ∧ r w x
  | u :: v :: w :: x :: t, h, _ => by
    simp only [List.pairwise_cons, List.mem_cons] at h
    exact ⟨u, v, w, x, by simp, by simp, by simp, by simp, h.1 v (Or.inl rfl), h.2.1 w (Or.inl rfl),
      h.2.2.1 x (Or.inl rfl)⟩
  | [_, _, _], _, h => by simp at h
  | [_, _], _, h => by simp at h
  | [_], _, h => by simp at h
  | [], _, h => by simp at h

theorem get5 {r : α → α → Prop} : ∀ {B : List α}, B.Pairwise r → 5 ≤ B.length →
    ∃ u v w x y, u ∈ B ∧ v ∈ B ∧ w ∈ B ∧ x ∈ B ∧ y ∈ B ∧ r u v ∧ r v w ∧ r w x ∧ r x y
  | u :: v :: w :: x :: y :: t, h, _ => by
    simp only [List.pairwise_cons, List.mem_cons] at h
    exact ⟨u, v, w, x, y, by simp, by simp, by simp, by simp, by simp, h.1 v (Or.inl rfl),
      h.2.1 w (Or.inl rfl), h.2.2.1 x (Or.inl rfl), h.2.2.2.1 y (Or.inl rfl)⟩
  | [_, _, _, _], _, h => by simp at h
  | [_, _, _], _, h => by simp at h
  | [_, _], _, h => by simp at h
  | [_], _, h => by simp at h
  | [], _, h => by simp at h

/-- five pairwise incomparable elements of one colour do not exist -/
theorem no_five {A : List α} {k : Bool} (hn : A.Nodup) (hk : ∀ x ∈ A, S.col x = k)
    (hc : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → S.prec x y ∨ S.prec y x) : A.length ≤ 4 := by
  obtain ⟨B, h1, h2, h3⟩ := S.sort_anti A hn hc
  by_cases hl : 5 ≤ B.length
  · obtain ⟨u, v, w, x, y, hu, hv, hw, hx, hy, a, b, c, d⟩ := get5 h3 hl
    have e : ∀ {z}, z ∈ B → S.col z = k := fun h => hk _ ((h2 _).1 h)
    exact (S.p5 (by rw [e hv, e hu]) (by rw [e hw, e hu]) (by rw [e hx, e hu]) (by rw [e hy, e hu])
      a b c d).elim
  · omega

theorem length_split (p : α → Bool) (L : List α) :
    L.length = (L.filter p).length + (L.filter (fun x => !p x)).length := by
  induction L with
  | nil => rfl
  | cons a t ih =>
    cases h : p a <;> simp [h] <;> omega

/-- four maximal and two nonmaximal elements against two maximal ones, one of them active -/
theorem lemE1 {c1 c2 c3 c4 n1 n2 e e' f : α} (L : List α) {k : Bool}
    (kc1 : S.col c1 = k) (kc2 : S.col c2 = k) (kc3 : S.col c3 = k) (kc4 : S.col c4 = k)
    (kn1 : S.col n1 = k) (kn2 : S.col n2 = k) (ke : S.col e ≠ k) (ke' : S.col e' ≠ k)
    (m1 : ∀ y ∈ L, ¬ S.sub c1 y) (m2 : ∀ y ∈ L, ¬ S.sub c2 y) (m3 : ∀ y ∈ L, ¬ S.sub c3 y)
    (m4 : ∀ y ∈ L, ¬ S.sub c4 y) (ln1 : n1 ∈ L) (ln2 : n2 ∈ L)
    (x1 : ¬ ∀ y ∈ L, ¬ S.sub n1 y) (x2 : ¬ ∀ y ∈ L, ¬ S.sub n2 y)
    (a : S.prec c1 c2) (b : S.prec c2 c3) (c : S.prec c3 c4) (d : S.prec n1 n2)
    (hee : S.prec e e' ∨ S.prec e' e) (sf : S.sub f e) : False := by
  have t2 : S.col c2 = S.col c1 := by rw [kc1, kc2]
  have t3 : S.col c3 = S.col c1 := by rw [kc1, kc3]
  have t4 : S.col c4 = S.col c1 := by rw [kc1, kc4]
  have ue : S.col e ≠ S.col c1 := by rw [kc1]; exact ke
  have ue' : S.col e' ≠ S.col c1 := by rw [kc1]; exact ke'
  obtain ⟨p1, p2⟩ := S.no_before t2 t3 t4 ue a b c
  obtain ⟨q1, q2⟩ := S.no_before t2 t3 t4 ue' a b c
  have in1 : ∀ z, ¬ S.sub z c1 := by
    intro z hz
    rcases hee with h | h
    · exact S.pA t4 ue ue' hz p1 h q2
    · exact S.pA t4 ue' ue hz q1 h p2
  have in4 : ∀ z, ¬ S.sub z c4 := by
    intro z hz
    rcases hee with h | h
    · exact S.pB t4 ue ue' hz p1 h q2
    · exact S.pB t4 ue' ue hz q1 h p2
  have mid2 : S.prec c2 e := by
    rcases S.cmp (x := c2) (y := e) (by rw [kc2]; exact fun h => ke h.symm) with h | h
    · exact h
    · exact (S.p13 (u := c2) (v := c3) (w := c4) (by rw [kc2, kc3]) (by rw [kc2, kc4])
        (by rw [kc2]; exact ke) sf h b c).elim
  have mid3 : S.prec e c3 := by
    rcases S.cmp (x := e) (y := c3) (by rw [kc3]; exact ke) with h | h
    · exact h
    · exact (S.p31 (u := c1) (v := c2) (w := c3) t2 t3 ue sf a b h).elim
  -- an isolated maximum is incomparable with the nonmaximal elements
  have iso : ∀ {m n : α}, (∀ y ∈ L, ¬ S.sub m y) → (∀ z, ¬ S.sub z m) → n ∈ L →
      (¬ ∀ y ∈ L, ¬ S.sub n y) → m ≠ n ∧ (S.prec m n ∨ S.prec n m) := by
    intro m n hm hz hn hx
    have hne : m ≠ n := fun h => hx (h ▸ hm)
    refine ⟨hne, ?_⟩
    rcases S.trich hne with h | h | h | h
    · exact (hm n hn h).elim
    · exact (hz n h).elim
    · exact Or.inl h
    · exact Or.inr h
  have fin : ∀ ci : α, S.col ci = k → (∀ y ∈ L, ¬ S.sub ci y) → (∀ z, ¬ S.sub z ci) →
      S.prec c1 ci → S.prec ci c4 → False := by
    intro ci kci mci ici h1 h4
    have i11 := iso m1 in1 ln1 x1
    have i12 := iso m1 in1 ln2 x2
    have i41 := iso m4 in4 ln1 x1
    have i42 := iso m4 in4 ln2 x2
    have j1 := iso mci ici ln1 x1
    have j2 := iso mci ici ln2 x2
    have h14 := S.ptrans h1 h4
    have hl := S.no_five (A := [c1, ci, c4, n1, n2]) (k := k)
      (by
        simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or]
        exact ⟨⟨S.ne h1, S.ne h14, i11.1, i12.1⟩, ⟨S.ne h4, j1.1, j2.1⟩, ⟨i41.1, i42.1⟩, S.ne d, by simp⟩)
      (by
        intro x hx
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with h | h | h | h | h <;> rw [h] <;> assumption)
      (by
        intro x hx y hy hne
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hx hy
        rcases hx with rfl | rfl | rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl | rfl | rfl <;>
          first
          | exact (hne rfl).elim
          | exact Or.inl ‹S.prec _ _›
          | exact Or.inr ‹S.prec _ _›
          | exact i11.2 | exact i11.2.symm | exact i12.2 | exact i12.2.symm
          | exact i41.2 | exact i41.2.symm | exact i42.2 | exact i42.2.symm
          | exact j1.2 | exact j1.2.symm | exact j2.2 | exact j2.2.symm)
    simp at hl
  by_cases act2 : ∃ z, S.sub z c2
  · by_cases act3 : ∃ z, S.sub z c3
    · obtain ⟨z, hz⟩ := act2
      obtain ⟨w, hw⟩ := act3
      exact S.pC (x := c2) (y := c3) (d := e) (by rw [kc2, kc3]) (by rw [kc2]; exact ke) hz hw mid2 mid3
    · exact fin c3 kc3 m3 (fun z hz => act3 ⟨z, hz⟩) (S.ptrans a b) c
  · exact fin c2 kc2 m2 (fun z hz => act2 ⟨z, hz⟩) a (S.ptrans b c)

/-- four maximal and three nonmaximal elements against two incomparable ones -/
theorem lemE2 {c1 c2 c3 c4 n1 n2 n3 y1 y2 : α} (L : List α) {k : Bool}
    (kc1 : S.col c1 = k) (kc2 : S.col c2 = k) (kc3 : S.col c3 = k) (kc4 : S.col c4 = k)
    (kn1 : S.col n1 = k) (kn2 : S.col n2 = k) (kn3 : S.col n3 = k)
    (ky1 : S.col y1 ≠ k) (ky2 : S.col y2 ≠ k)
    (m1 : ∀ y ∈ L, ¬ S.sub c1 y) (m4 : ∀ y ∈ L, ¬ S.sub c4 y)
    (ln1 : n1 ∈ L) (ln2 : n2 ∈ L) (ln3 : n3 ∈ L)
    (x1 : ¬ ∀ y ∈ L, ¬ S.sub n1 y) (x2 : ¬ ∀ y ∈ L, ¬ S.sub n2 y) (x3 : ¬ ∀ y ∈ L, ¬ S.sub n3 y)
    (a : S.prec c1 c2) (b : S.prec c2 c3) (c : S.prec c3 c4) (d : S.prec n1 n2) (d' : S.prec n2 n3)
    (hy : S.prec y1 y2) : False := by
  have t2 : S.col c2 = S.col c1 := by rw [kc1, kc2]
  have t3 : S.col c3 = S.col c1 := by rw [kc1, kc3]
  have t4 : S.col c4 = S.col c1 := by rw [kc1, kc4]
  have u1 : S.col y1 ≠ S.col c1 := by rw [kc1]; exact ky1
  have u2 : S.col y2 ≠ S.col c1 := by rw [kc1]; exact ky2
  have p1 := (S.no_before t2 t3 t4 u1 a b c).1
  have p2 := (S.no_before t2 t3 t4 u2 a b c).2
  have in1 : ∀ z, ¬ S.sub z c1 := fun z hz => S.pA t4 u1 u2 hz p1 hy p2
  have in4 : ∀ z, ¬ S.sub z c4 := fun z hz => S.pB t4 u1 u2 hz p1 hy p2
  have iso : ∀ {m n : α}, (∀ y ∈ L, ¬ S.sub m y) → (∀ z, ¬ S.sub z m) → n ∈ L →
      (¬ ∀ y ∈ L, ¬ S.sub n y) → m ≠ n ∧ (S.prec m n ∨ S.prec n m) := by
    intro m n hm hz hn hx
    have hne : m ≠ n := fun h => hx (h ▸ hm)
    refine ⟨hne, ?_⟩
    rcases S.trich hne with h | h | h | h
    · exact (hm n hn h).elim
    · exact (hz n h).elim
    · exact Or.inl h
    · exact Or.inr h
  have i11 := iso m1 in1 ln1 x1
  have i12 := iso m1 in1 ln2 x2
  have i13 := iso m1 in1 ln3 x3
  have i41 := iso m4 in4 ln1 x1
  have i42 := iso m4 in4 ln2 x2
  have i43 := iso m4 in4 ln3 x3
  have h14 : S.prec c1 c4 := S.ptrans a (S.ptrans b c)
  have d13 : S.prec n1 n3 := S.ptrans d d'
  have hl := S.no_five (A := [c1, c4, n1, n2, n3]) (k := k)
    (by
      simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or]
      exact ⟨⟨S.ne h14, i11.1, i12.1, i13.1⟩, ⟨i41.1, i42.1, i43.1⟩, ⟨S.ne d, S.ne d13⟩, S.ne d', by simp⟩)
    (by
      intro x hx
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with h | h | h | h | h <;> rw [h] <;> assumption)
    (by
      intro x hx y hy hne
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx hy
      rcases hx with rfl | rfl | rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl | rfl | rfl <;>
        first
        | exact (hne rfl).elim
        | exact Or.inl ‹S.prec _ _›
        | exact Or.inr ‹S.prec _ _›
        | exact i11.2 | exact i11.2.symm | exact i12.2 | exact i12.2.symm | exact i13.2 | exact i13.2.symm
        | exact i41.2 | exact i41.2.symm | exact i42.2 | exact i42.2.symm | exact i43.2 | exact i43.2.symm)
  simp at hl

/-- two maximal and three nonmaximal elements against three incomparable ones -/
theorem lemE3 {c1 c2 n1 n2 n3 r1 r2 r3 y1 y2 y3 : α} (L : List α) {k : Bool}
    (kc1 : S.col c1 = k) (kc2 : S.col c2 = k)
    (kn1 : S.col n1 = k) (kn2 : S.col n2 = k) (kn3 : S.col n3 = k)
    (ky1 : S.col y1 ≠ k) (ky2 : S.col y2 ≠ k) (ky3 : S.col y3 ≠ k)
    (m1 : ∀ y ∈ L, ¬ S.sub c1 y) (m2 : ∀ y ∈ L, ¬ S.sub c2 y)
    (ln1 : n1 ∈ L) (ln2 : n2 ∈ L) (ln3 : n3 ∈ L)
    (x1 : ¬ ∀ y ∈ L, ¬ S.sub n1 y) (x2 : ¬ ∀ y ∈ L, ¬ S.sub n2 y) (x3 : ¬ ∀ y ∈ L, ¬ S.sub n3 y)
    (s1 : S.sub n1 r1) (s2 : S.sub n2 r2) (s3 : S.sub n3 r3)
    (_ : S.prec c1 c2) (d : S.prec n1 n2) (d' : S.prec n2 n3)
    (hy : S.prec y1 y2) (hy' : S.prec y2 y3) : False := by
  have d13 : S.prec n1 n3 := S.ptrans d d'
  have y12 : S.col y2 = S.col y1 := by
    cases h1 : S.col y1 <;> cases h2 : S.col y2 <;> cases h3 : k <;> simp_all
  have y13 : S.col y3 = S.col y1 := by
    cases h1 : S.col y1 <;> cases h2 : S.col y3 <;> cases h3 : k <;> simp_all
  -- an isolated maximum together with the nonmaximal elements is an antichain of four
  have fin : ∀ ci : α, S.col ci = k → (∀ y ∈ L, ¬ S.sub ci y) → (∀ z, ¬ S.sub z ci) → False := by
    intro ci kci mci ici
    have iso : ∀ {n : α}, n ∈ L → (¬ ∀ y ∈ L, ¬ S.sub n y) → ci ≠ n ∧ (S.prec ci n ∨ S.prec n ci) := by
      intro n hn hx
      have hne : ci ≠ n := fun h => hx (h ▸ mci)
      refine ⟨hne, ?_⟩
      rcases S.trich hne with h | h | h | h
      · exact (mci n hn h).elim
      · exact (ici n h).elim
      · exact Or.inl h
      · exact Or.inr h
    have i1 := iso ln1 x1
    have i2 := iso ln2 x2
    have i3 := iso ln3 x3
    obtain ⟨B, hB1, hB2, hB3⟩ := S.sort_anti [ci, n1, n2, n3]
      (by
        simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or]
        exact ⟨⟨i1.1, i2.1, i3.1⟩, ⟨S.ne d, S.ne d13⟩, S.ne d', by simp⟩)
      (by
        intro x hx y hy hne
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hx hy
        rcases hx with rfl | rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl | rfl <;>
          first
          | exact (hne rfl).elim
          | exact Or.inl ‹S.prec _ _›
          | exact Or.inr ‹S.prec _ _›
          | exact i1.2 | exact i1.2.symm | exact i2.2 | exact i2.2.symm | exact i3.2 | exact i3.2.symm)
    have hlen : 4 ≤ B.length := by rw [hB1]; simp
    obtain ⟨u, v, w, x, hu, hv, hw, hx, r1, r2, r3⟩ := get4 hB3 hlen
    have cl : ∀ {z}, z ∈ B → S.col z = k := by
      intro z hz
      have := (hB2 z).1 hz
      simp only [List.mem_cons, List.not_mem_nil, or_false] at this
      rcases this with h | h | h | h <;> rw [h] <;> assumption
    exact S.n2 (by rw [cl hv, cl hu]) (by rw [cl hw, cl hu]) (by rw [cl hx, cl hu])
      (by rw [cl hu]; exact ky1) (by rw [cl hu]; exact ky2) (by rw [cl hu]; exact ky3) r1 r2 r3 hy hy'
  by_cases act1 : ∃ z, S.sub z c1
  · by_cases act2 : ∃ z, S.sub z c2
    · obtain ⟨z1, hz1⟩ := act1
      obtain ⟨z2, hz2⟩ := act2
      have nobet : ∀ {u v y zu zv : α}, S.col u = k → S.col v = k → S.sub zu u → S.sub zv v →
          S.col y ≠ k → S.prec u y → S.prec y v → False := by
        intro u v y zu zv ku kv su sv hk p q
        exact S.pC (x := u) (y := v) (d := y) (by rw [ku, kv]) (by rw [ku]; exact hk) su sv p q
      have side : ∀ {y : α}, S.col y ≠ k → S.prec y c1 ∨ S.prec c2 y := by
        intro y hk
        rcases S.cmp (x := y) (y := c1) (by rw [kc1]; exact hk) with h | h
        · exact Or.inl h
        · rcases S.cmp (x := y) (y := c2) (by rw [kc2]; exact hk) with h' | h'
          · exact (nobet kc1 kc2 hz1 hz2 hk h h').elim
          · exact Or.inr h'
      rcases side ky3 with h3 | h3
      · exact S.p31 (u := y1) (v := y2) (w := y3) (d := c1) y12 y13
          (by rw [kc1]; exact fun h => ky1 h.symm) hz1 hy hy' h3
      · rcases side ky1 with h1 | h1
        · -- the three nonmaximal elements lie between `y1` and `y3`
          have bet : ∀ {n r : α}, S.col n = k → S.sub n r → S.prec y1 n ∧ S.prec n y3 := by
            intro n r kn sr
            have kr : S.col r = k := by rw [← S.opp sr, kn]
            constructor
            · rcases S.cmp (x := y1) (y := r) (by rw [kr]; exact ky1) with q | q
              · exact S.inhr sr (by rw [kn]; exact ky1) q
              · exact (nobet kr kc1 sr hz1 ky1 q h1).elim
            · rcases S.cmp (x := r) (y := y3) (by rw [kr]; exact fun h => ky3 h.symm) with q | q
              · exact S.inhl sr (by rw [kn]; exact ky3) q
              · exact (nobet kc2 kr hz2 sr ky3 h3 q).elim
          have e1 := bet kn1 s1
          have e3 := bet kn3 s3
          exact S.p131 (x := y1) (y := y3) (d := n1) (e := n2) (f := n3) y13
            (by rw [kn1]; exact fun h => ky1 h.symm) (by rw [kn2]; exact fun h => ky1 h.symm)
            (by rw [kn3]; exact fun h => ky1 h.symm) e1.1 d d' e3.2
        · exact S.p13 (u := y1) (v := y2) (w := y3) (d := c2) y12 y13
            (by rw [kc2]; exact fun h => ky1 h.symm) hz2 h1 hy hy'
    · exact fin c2 kc2 m2 (fun z hz => act2 ⟨z, hz⟩)
  · exact fin c1 kc1 m1 (fun z hz => act1 ⟨z, hz⟩)

/-- The numerical restrictions on the numbers `P, Q` of maximal and nonmaximal elements of the first colour and
`P', Q'` of the second colour. -/
structure LevelFacts (P Q P' Q' : Nat) : Prop where
  a1 : P ≤ 4
  a2 : P' ≤ 4
  a3 : Q ≤ 4
  a4 : Q' ≤ 4
  b1 : ¬ (4 ≤ P ∧ 3 ≤ P')
  b2 : ¬ (4 ≤ P' ∧ 3 ≤ P)
  b3 : ¬ (4 ≤ P ∧ 3 ≤ Q')
  b4 : ¬ (4 ≤ P' ∧ 3 ≤ Q)
  c1 : ¬ (4 ≤ Q ∧ 1 ≤ P')
  c2 : ¬ (4 ≤ Q' ∧ 1 ≤ P)
  d1 : ¬ (3 ≤ Q ∧ 1 ≤ Q')
  d2 : ¬ (3 ≤ Q' ∧ 1 ≤ Q)
  e1 : ¬ (1 ≤ Q ∧ 2 ≤ Q' ∧ 3 ≤ P)
  e2 : ¬ (1 ≤ Q' ∧ 2 ≤ Q ∧ 3 ≤ P')
  h1 : ¬ (4 ≤ P ∧ 2 ≤ Q ∧ 2 ≤ P' ∧ 1 ≤ Q')
  h2 : ¬ (4 ≤ P' ∧ 2 ≤ Q' ∧ 2 ≤ P ∧ 1 ≤ Q)
  i1 : ¬ (4 ≤ P ∧ 3 ≤ Q ∧ 2 ≤ P')
  i2 : ¬ (4 ≤ P' ∧ 3 ≤ Q' ∧ 2 ≤ P)
  j1 : ¬ (2 ≤ P ∧ 3 ≤ Q ∧ 3 ≤ P')
  j2 : ¬ (2 ≤ P' ∧ 3 ≤ Q' ∧ 3 ≤ P)
  k1 : 1 ≤ Q → 1 ≤ P
  k2 : 1 ≤ Q' → 1 ≤ P'

theorem LevelFacts.symm {P Q P' Q' : Nat} (f : LevelFacts P Q P' Q') : LevelFacts P' Q' P Q :=
  ⟨f.a2, f.a1, f.a4, f.a3, f.b2, f.b1, f.b4, f.b3, f.c2, f.c1, f.d2, f.d1, f.e2, f.e1, f.h2, f.h1,
    f.i2, f.i1, f.j2, f.j1, f.k2, f.k1⟩

/-- The numerical case analysis. -/
theorem numeric_key {P Q P' Q' : Nat} (f : LevelFacts P Q P' Q') : P + Q + (P' + Q') ≤ 8 := by
  obtain ⟨a1, a2, a3, a4, b1, b2, b3, b4, c1, c2, d1, d2, e1, e2, h1, h2, i1, i2, j1, j2, k1, k2⟩ := f
  have hP : P = 0 ∨ P = 1 ∨ P = 2 ∨ P = 3 ∨ P = 4 := by omega
  have hP' : P' = 0 ∨ P' = 1 ∨ P' = 2 ∨ P' = 3 ∨ P' = 4 := by omega
  have hQ : Q = 0 ∨ Q = 1 ∨ Q = 2 ∨ Q = 3 ∨ Q = 4 := by omega
  have hQ' : Q' = 0 ∨ Q' = 1 ∨ Q' = 2 ∨ Q' = 3 ∨ Q' = 4 := by omega
  rcases hP with rfl | rfl | rfl | rfl | rfl <;> rcases hP' with rfl | rfl | rfl | rfl | rfl <;>
    rcases hQ with rfl | rfl | rfl | rfl | rfl <;> rcases hQ' with rfl | rfl | rfl | rfl | rfl <;>
    first | decide | (exfalso; first | exact b1 (by decide) | exact b2 (by decide) | exact b3 (by decide) | exact b4 (by decide) | exact c1 (by decide) | exact c2 (by decide) | exact d1 (by decide) | exact d2 (by decide) | exact e1 (by decide) | exact e2 (by decide) | exact h1 (by decide) | exact h2 (by decide) | exact i1 (by decide) | exact i2 (by decide) | exact j1 (by decide) | exact j2 (by decide) | exact absurd (k1 (by decide)) (by decide) | exact absurd (k2 (by decide)) (by decide))

/-- The eleven level patterns for a total of eight, with the first colour at least as large as the second. -/
def EqualityPattern (P Q P' Q' : Nat) : Prop :=
  (P, Q, P', Q') ∈ [(4, 4, 0, 0), (4, 3, 1, 0), (4, 2, 1, 1), (3, 3, 2, 0), (4, 2, 2, 0), (4, 1, 2, 1),
    (3, 2, 2, 1), (3, 2, 3, 0), (3, 1, 3, 1), (2, 2, 2, 2), (4, 0, 2, 2)]

instance (P Q P' Q' : Nat) : Decidable (EqualityPattern P Q P' Q') := by
  unfold EqualityPattern; infer_instance

set_option maxHeartbeats 1000000 in
theorem numeric_equality {P Q P' Q' : Nat} (f : LevelFacts P Q P' Q') (h8 : P + Q + (P' + Q') = 8) :
    EqualityPattern P Q P' Q' ∨ EqualityPattern P' Q' P Q := by
  obtain ⟨a1, a2, a3, a4, b1, b2, b3, b4, c1, c2, d1, d2, e1, e2, h1, h2, i1, i2, j1, j2, k1, k2⟩ := f
  have hP : P = 0 ∨ P = 1 ∨ P = 2 ∨ P = 3 ∨ P = 4 := by omega
  have hP' : P' = 0 ∨ P' = 1 ∨ P' = 2 ∨ P' = 3 ∨ P' = 4 := by omega
  have hQ : Q = 0 ∨ Q = 1 ∨ Q = 2 ∨ Q = 3 ∨ Q = 4 := by omega
  have hQ' : Q' = 0 ∨ Q' = 1 ∨ Q' = 2 ∨ Q' = 3 ∨ Q' = 4 := by omega
  rcases hP with rfl | rfl | rfl | rfl | rfl <;> rcases hP' with rfl | rfl | rfl | rfl | rfl <;>
    rcases hQ with rfl | rfl | rfl | rfl | rfl <;> rcases hQ' with rfl | rfl | rfl | rfl | rfl <;>
    first
    | exact absurd h8 (by decide)
    | decide
    | (exfalso; first | exact b1 (by decide) | exact b2 (by decide) | exact b3 (by decide) | exact b4 (by decide) | exact c1 (by decide) | exact c2 (by decide) | exact d1 (by decide) | exact d2 (by decide) | exact e1 (by decide) | exact e2 (by decide) | exact h1 (by decide) | exact h2 (by decide) | exact i1 (by decide) | exact i2 (by decide) | exact j1 (by decide) | exact j2 (by decide) | exact absurd (k1 (by decide)) (by decide) | exact absurd (k2 (by decide)) (by decide))

/-- maximality inside the list -/
noncomputable def isMax (S : Sys α) (L : List α) (x : α) : Bool :=
  @decide (∀ y ∈ L, ¬ S.sub x y) (Classical.propDecidable _)

/-- the members of colour `k` -/
def colour (S : Sys α) (L : List α) (k : Bool) : List α := L.filter (fun x => S.col x == k)

/-- the maximal members of colour `k` -/
noncomputable def maxOf (S : Sys α) (L : List α) (k : Bool) : List α := (S.colour L k).filter (S.isMax L)

/-- the nonmaximal members of colour `k` -/
noncomputable def nonmaxOf (S : Sys α) (L : List α) (k : Bool) : List α :=
  (S.colour L k).filter (fun x => !S.isMax L x)

/-- **Level facts.** Splitting by colour and maximality, and the numerical restrictions on the four levels. -/
theorem level_facts (S : Sys α) (L : List α) (hL : L.Nodup) :
    L.length = (S.maxOf L true).length + (S.nonmaxOf L true).length +
      ((S.maxOf L false).length + (S.nonmaxOf L false).length) ∧
    LevelFacts (S.maxOf L true).length (S.nonmaxOf L true).length
      (S.maxOf L false).length (S.nonmaxOf L false).length := by
  -- levels
  let mx : α → Bool := S.isMax L
  let Lk : Bool → List α := S.colour L
  let M : Bool → List α := S.maxOf L
  let N : Bool → List α := S.nonmaxOf L
  have memM : ∀ {k x}, x ∈ M k ↔ x ∈ L ∧ S.col x = k ∧ ∀ y ∈ L, ¬ S.sub x y := by
    intro k x
    simp only [M, maxOf, colour, List.mem_filter, beq_iff_eq]
    exact ⟨fun h => ⟨h.1.1, h.1.2, @of_decide_eq_true _ (Classical.propDecidable _) h.2⟩,
      fun h => ⟨⟨h.1, h.2.1⟩, @decide_eq_true _ (Classical.propDecidable _) h.2.2⟩⟩
  have memN : ∀ {k x}, x ∈ N k ↔ x ∈ L ∧ S.col x = k ∧ ¬ ∀ y ∈ L, ¬ S.sub x y := by
    intro k x
    simp only [N, nonmaxOf, colour, List.mem_filter, beq_iff_eq, Bool.not_eq_true']
    exact ⟨fun h => ⟨h.1.1, h.1.2, @of_decide_eq_false _ (Classical.propDecidable _) h.2⟩,
      fun h => ⟨⟨h.1, h.2.1⟩, @decide_eq_false _ (Classical.propDecidable _) h.2.2⟩⟩
  have total : L.length = (M true).length + (N true).length + ((M false).length + (N false).length) := by
    have h1 := length_split (fun x => S.col x == true) L
    have h2 : (L.filter (fun x => !(S.col x == true))) = Lk false := by
      apply List.filter_congr
      intro x _
      cases S.col x <;> rfl
    have h3 := length_split mx (Lk true)
    have h4 := length_split mx (Lk false)
    rw [h2] at h1
    have h5 : (L.filter (fun x => S.col x == true)).length = (Lk true).length := rfl
    have h6 : ((Lk true).filter mx).length = (M true).length := rfl
    have h7 : ((Lk true).filter (fun x => !mx x)).length = (N true).length := rfl
    have h8 : ((Lk false).filter mx).length = (M false).length := rfl
    have h9 : ((Lk false).filter (fun x => !mx x)).length = (N false).length := rfl
    omega
  have nodM : ∀ k, (M k).Nodup := fun k => (hL.filter _).filter _
  have nodN : ∀ k, (N k).Nodup := fun k => (hL.filter _).filter _
  -- parents
  have par : ∀ {k x}, x ∈ N k → ∃ m, m ∈ M k ∧ S.sub x m := by
    intro k x hx
    obtain ⟨hxL, hxk, hnx⟩ := memN.1 hx
    have : ∃ y, y ∈ L ∧ S.sub x y := Classical.byContradiction fun h =>
      hnx fun y hy hs => h ⟨y, hy, hs⟩
    obtain ⟨y, hy, hs⟩ := this
    exact ⟨y, memM.2 ⟨hy, by rw [← S.opp hs, hxk], fun z _ hz => S.p3 hs hz⟩, hs⟩
  have cmpM : ∀ {k}, ∀ x ∈ M k, ∀ y ∈ M k, x ≠ y → S.prec x y ∨ S.prec y x := by
    intro k x hx y hy hne
    obtain ⟨hxL, _, hxm⟩ := memM.1 hx
    obtain ⟨hyL, _, hym⟩ := memM.1 hy
    rcases S.trich hne with h | h | h | h
    · exact (hxm y hyL h).elim
    · exact (hym x hxL h).elim
    · exact Or.inl h
    · exact Or.inr h
  have cmpN : ∀ {k}, ∀ x ∈ N k, ∀ y ∈ N k, x ≠ y → S.prec x y ∨ S.prec y x := by
    intro k x hx y hy hne
    obtain ⟨mx', _, hsx⟩ := par hx
    obtain ⟨my', _, hsy⟩ := par hy
    rcases S.trich hne with h | h | h | h
    · exact (S.p3 h hsy).elim
    · exact (S.p3 h hsx).elim
    · exact Or.inl h
    · exact Or.inr h
  -- sorted levels
  have sM : ∀ k, ∃ B : List α, B.length = (M k).length ∧ (∀ x, x ∈ B ↔ x ∈ M k) ∧ B.Pairwise S.prec :=
    fun k => S.sort_anti (M k) (nodM k) cmpM
  have sN : ∀ k, ∃ B : List α, B.length = (N k).length ∧ (∀ x, x ∈ B ↔ x ∈ N k) ∧ B.Pairwise S.prec :=
    fun k => S.sort_anti (N k) (nodN k) cmpN
  have colM : ∀ {k x}, x ∈ M k → S.col x = k := fun h => (memM.1 h).2.1
  have colN : ∀ {k x}, x ∈ N k → S.col x = k := fun h => (memN.1 h).2.1
  have bn : ∀ {k : Bool}, (!k) ≠ k := by intro k; cases k <;> simp
  -- numerical facts, for either colour k
  have f1 : ∀ k, (M k).length ≤ 4 := fun k => S.no_five (nodM k) (fun x hx => colM hx) cmpM
  have f2 : ∀ k, (N k).length ≤ 4 := fun k => S.no_five (nodN k) (fun x hx => colN hx) cmpN
  -- four against three, for any two sorted antichains
  have f3 : ∀ (k : Bool) (A B : List α), (∀ x ∈ A, S.col x = k) → (∀ x ∈ B, S.col x = !k) →
      A.Pairwise S.prec → B.Pairwise S.prec → 4 ≤ A.length → 3 ≤ B.length → False := by
    intro k A B hA hB pA pB lA lB
    obtain ⟨u, v, w, x, hu, hv, hw, hx, r1, r2, r3⟩ := get4 pA lA
    obtain ⟨t1, t2, t3, h1, h2, h3, q1, q2⟩ := get3 pB lB
    exact S.n2 (by rw [hA v hv, hA u hu]) (by rw [hA w hw, hA u hu]) (by rw [hA x hx, hA u hu])
      (by rw [hB t1 h1, hA u hu]; exact bn) (by rw [hB t2 h2, hA u hu]; exact bn)
      (by rw [hB t3 h3, hA u hu]; exact bn) r1 r2 r3 q1 q2
  have g1 : ∀ k, 4 ≤ (M k).length → 3 ≤ (M (!k)).length → False := by
    intro k h1 h2
    obtain ⟨A, a1, a2, a3⟩ := sM k
    obtain ⟨B, b1, b2, b3⟩ := sM (!k)
    exact f3 k A B (fun x hx => colM ((a2 x).1 hx)) (fun x hx => colM ((b2 x).1 hx)) a3 b3
      (by omega) (by omega)
  have g2 : ∀ k, 4 ≤ (M k).length → 3 ≤ (N (!k)).length → False := by
    intro k h1 h2
    obtain ⟨A, a1, a2, a3⟩ := sM k
    obtain ⟨B, b1, b2, b3⟩ := sN (!k)
    exact f3 k A B (fun x hx => colM ((a2 x).1 hx)) (fun x hx => colN ((b2 x).1 hx)) a3 b3
      (by omega) (by omega)
  -- four nonmaximal
  have g3 : ∀ k, 4 ≤ (N k).length → ∀ y ∈ L, S.col y = !k → False := by
    intro k h1 y _ hy
    obtain ⟨A, a1, a2, a3⟩ := sN k
    obtain ⟨u, v, w, x, hu, hv, hw, hx, r1, r2, r3⟩ := get4 a3 (by omega)
    have cu := colN ((a2 u).1 hu)
    have cv := colN ((a2 v).1 hv)
    have cw := colN ((a2 w).1 hw)
    have cx := colN ((a2 x).1 hx)
    obtain ⟨m1, _, s1⟩ := par ((a2 u).1 hu)
    obtain ⟨m4, _, s4⟩ := par ((a2 x).1 hx)
    exact S.lemB (by rw [cv, cu]) (by rw [cw, cu]) (by rw [cx, cu]) (by rw [hy, cu]; exact bn) r1 r2 r3 s1 s4
  -- three nonmaximal
  have g4 : ∀ k, 3 ≤ (N k).length → 1 ≤ (N (!k)).length → False := by
    intro k h1 h2
    obtain ⟨A, a1, a2, a3⟩ := sN k
    obtain ⟨u, v, w, hu, hv, hw, r1, r2⟩ := get3 a3 (by omega)
    have cu := colN ((a2 u).1 hu)
    have cv := colN ((a2 v).1 hv)
    have cw := colN ((a2 w).1 hw)
    obtain ⟨m1, _, s1⟩ := par ((a2 u).1 hu)
    obtain ⟨m3, _, s3⟩ := par ((a2 w).1 hw)
    obtain ⟨f, hf⟩ := List.exists_mem_of_length_pos (l := N (!k)) (by omega)
    obtain ⟨e, he, sf⟩ := par hf
    exact S.lemC (by rw [cv, cu]) (by rw [cw, cu]) (by rw [colM he, cu]; exact bn) r1 r2 s1 s3 sf
  -- cross inequality
  have g5 : ∀ k, 1 ≤ (N k).length → 2 ≤ (N (!k)).length → 3 ≤ (M k).length → False := by
    intro k h1 h2 h3
    obtain ⟨n, hn⟩ := List.exists_mem_of_length_pos (l := N k) (by omega)
    obtain ⟨m, hm, sn⟩ := par hn
    obtain ⟨B, b1, b2, b3⟩ := sN (!k)
    obtain ⟨f1', f2', hf1, hf2, hff⟩ := get2 b3 (by omega)
    obtain ⟨e1, he1, s1⟩ := par ((b2 _).1 hf1)
    obtain ⟨e2, he2, s2⟩ := par ((b2 _).1 hf2)
    obtain ⟨A, a1, a2, a3⟩ := sM k
    obtain ⟨u, v, w, hu, hv, hw, r1, r2⟩ := get3 a3 (by omega)
    have cu := colM ((a2 u).1 hu)
    have cv := colM ((a2 v).1 hv)
    have cw := colM ((a2 w).1 hw)
    exact S.lemX (by rw [cv, cu]) (by rw [cw, cu]) (by rw [colM hm, cu]) (by rw [colM he1, cu]; exact bn)
      (by rw [colM he2, cu]; exact bn) r1 r2 sn s1 s2 hff
  -- four maximal, two nonmaximal
  have g6 : ∀ k, 4 ≤ (M k).length → 2 ≤ (N k).length → 2 ≤ (M (!k)).length → 1 ≤ (N (!k)).length → False := by
    intro k h1 h2 h3 h4
    obtain ⟨A, a1, a2, a3⟩ := sM k
    obtain ⟨u, v, w, x, hu, hv, hw, hx, r1, r2, r3⟩ := get4 a3 (by omega)
    obtain ⟨B, b1, b2, b3⟩ := sN k
    obtain ⟨n1, n2, hn1, hn2, hnn⟩ := get2 b3 (by omega)
    obtain ⟨f, hf⟩ := List.exists_mem_of_length_pos (l := N (!k)) (by omega)
    obtain ⟨e, he, sf⟩ := par hf
    -- another maximal element of the other colour
    obtain ⟨C, c1, c2, c3⟩ := sM (!k)
    obtain ⟨y1, y2, hy1, hy2, hyy⟩ := get2 c3 (by omega)
    have : ∃ e', e' ∈ M (!k) ∧ e ≠ e' := by
      by_cases h : e = y1
      · exact ⟨y2, (c2 _).1 hy2, by rw [h]; exact S.ne hyy⟩
      · exact ⟨y1, (c2 _).1 hy1, h⟩
    obtain ⟨e', he', hee⟩ := this
    have mu := memM.1 ((a2 u).1 hu)
    have mv := memM.1 ((a2 v).1 hv)
    have mw := memM.1 ((a2 w).1 hw)
    have mx' := memM.1 ((a2 x).1 hx)
    have nn1 := memN.1 ((b2 n1).1 hn1)
    have nn2 := memN.1 ((b2 n2).1 hn2)
    exact S.lemE1 L mu.2.1 mv.2.1 mw.2.1 mx'.2.1 nn1.2.1 nn2.2.1 (by rw [colM he]; exact bn)
      (by rw [colM he']; exact bn) mu.2.2 mv.2.2 mw.2.2 mx'.2.2 nn1.1 nn2.1 nn1.2.2 nn2.2.2
      r1 r2 r3 hnn (cmpM e he e' he' hee) sf
  have g7 : ∀ k, 4 ≤ (M k).length → 3 ≤ (N k).length → 2 ≤ (M (!k)).length → False := by
    intro k h1 h2 h3
    obtain ⟨A, a1, a2, a3⟩ := sM k
    obtain ⟨u, v, w, x, hu, hv, hw, hx, r1, r2, r3⟩ := get4 a3 (by omega)
    obtain ⟨B, b1, b2, b3⟩ := sN k
    obtain ⟨n1, n2, n3, hn1, hn2, hn3, q1, q2⟩ := get3 b3 (by omega)
    obtain ⟨C, c1, c2, c3⟩ := sM (!k)
    obtain ⟨y1, y2, hy1, hy2, hyy⟩ := get2 c3 (by omega)
    have mu := memM.1 ((a2 u).1 hu)
    have mv := memM.1 ((a2 v).1 hv)
    have mw := memM.1 ((a2 w).1 hw)
    have mx' := memM.1 ((a2 x).1 hx)
    have nn1 := memN.1 ((b2 n1).1 hn1)
    have nn2 := memN.1 ((b2 n2).1 hn2)
    have nn3 := memN.1 ((b2 n3).1 hn3)
    exact S.lemE2 L mu.2.1 mv.2.1 mw.2.1 mx'.2.1 nn1.2.1 nn2.2.1 nn3.2.1
      (by rw [colM ((c2 _).1 hy1)]; exact bn) (by rw [colM ((c2 _).1 hy2)]; exact bn) mu.2.2 mx'.2.2
      nn1.1 nn2.1 nn3.1 nn1.2.2 nn2.2.2 nn3.2.2 r1 r2 r3 q1 q2 hyy
  have g8 : ∀ k, 2 ≤ (M k).length → 3 ≤ (N k).length → 3 ≤ (M (!k)).length → False := by
    intro k h1 h2 h3
    obtain ⟨A, a1, a2, a3⟩ := sM k
    obtain ⟨u, v, hu, hv, r1⟩ := get2 a3 (by omega)
    obtain ⟨B, b1, b2, b3⟩ := sN k
    obtain ⟨n1, n2, n3, hn1, hn2, hn3, q1, q2⟩ := get3 b3 (by omega)
    obtain ⟨C, c1, c2, c3⟩ := sM (!k)
    obtain ⟨y1, y2, y3, hy1, hy2, hy3, hyy, hyy'⟩ := get3 c3 (by omega)
    have mu := memM.1 ((a2 u).1 hu)
    have mv := memM.1 ((a2 v).1 hv)
    have nn1 := memN.1 ((b2 n1).1 hn1)
    have nn2 := memN.1 ((b2 n2).1 hn2)
    have nn3 := memN.1 ((b2 n3).1 hn3)
    obtain ⟨p1, _, s1⟩ := par ((b2 n1).1 hn1)
    obtain ⟨p2, _, s2⟩ := par ((b2 n2).1 hn2)
    obtain ⟨p3, _, s3⟩ := par ((b2 n3).1 hn3)
    exact S.lemE3 L mu.2.1 mv.2.1 nn1.2.1 nn2.2.1 nn3.2.1
      (by rw [colM ((c2 _).1 hy1)]; exact bn) (by rw [colM ((c2 _).1 hy2)]; exact bn)
      (by rw [colM ((c2 _).1 hy3)]; exact bn) mu.2.2 mv.2.2
      nn1.1 nn2.1 nn3.1 nn1.2.2 nn2.2.2 nn3.2.2 s1 s2 s3 r1 q1 q2 hyy hyy'
  have g9 : ∀ k, 1 ≤ (N k).length → 1 ≤ (M k).length := by
    intro k h
    obtain ⟨n, hn⟩ := List.exists_mem_of_length_pos (l := N k) (by omega)
    obtain ⟨m, hm, _⟩ := par hn
    exact List.length_pos_of_mem hm
  have g3M : ∀ k, 4 ≤ (N k).length → 1 ≤ (M (!k)).length → False := by
    intro k h1 h2
    obtain ⟨y, hy⟩ := List.exists_mem_of_length_pos (l := M (!k)) (by omega)
    exact g3 k h1 y (memM.1 hy).1 (colM hy)
  have a1 := f1 true
  have a2 := f1 false
  have a3 := f2 true
  have a4 := f2 false
  have b1 : ¬ (4 ≤ (M true).length ∧ 3 ≤ (M false).length) := fun h => g1 true h.1 h.2
  have b2 : ¬ (4 ≤ (M false).length ∧ 3 ≤ (M true).length) := fun h => g1 false h.1 h.2
  have b3 : ¬ (4 ≤ (M true).length ∧ 3 ≤ (N false).length) := fun h => g2 true h.1 h.2
  have b4 : ¬ (4 ≤ (M false).length ∧ 3 ≤ (N true).length) := fun h => g2 false h.1 h.2
  have c1 : ¬ (4 ≤ (N true).length ∧ 1 ≤ (M false).length) := fun h => g3M true h.1 h.2
  have c2 : ¬ (4 ≤ (N false).length ∧ 1 ≤ (M true).length) := fun h => g3M false h.1 h.2
  have d1 : ¬ (3 ≤ (N true).length ∧ 1 ≤ (N false).length) := fun h => g4 true h.1 h.2
  have d2 : ¬ (3 ≤ (N false).length ∧ 1 ≤ (N true).length) := fun h => g4 false h.1 h.2
  have e1 : ¬ (1 ≤ (N true).length ∧ 2 ≤ (N false).length ∧ 3 ≤ (M true).length) :=
    fun h => g5 true h.1 h.2.1 h.2.2
  have e2 : ¬ (1 ≤ (N false).length ∧ 2 ≤ (N true).length ∧ 3 ≤ (M false).length) :=
    fun h => g5 false h.1 h.2.1 h.2.2
  have h1 : ¬ (4 ≤ (M true).length ∧ 2 ≤ (N true).length ∧ 2 ≤ (M false).length ∧ 1 ≤ (N false).length) :=
    fun h => g6 true h.1 h.2.1 h.2.2.1 h.2.2.2
  have h2 : ¬ (4 ≤ (M false).length ∧ 2 ≤ (N false).length ∧ 2 ≤ (M true).length ∧ 1 ≤ (N true).length) :=
    fun h => g6 false h.1 h.2.1 h.2.2.1 h.2.2.2
  have i1 : ¬ (4 ≤ (M true).length ∧ 3 ≤ (N true).length ∧ 2 ≤ (M false).length) :=
    fun h => g7 true h.1 h.2.1 h.2.2
  have i2 : ¬ (4 ≤ (M false).length ∧ 3 ≤ (N false).length ∧ 2 ≤ (M true).length) :=
    fun h => g7 false h.1 h.2.1 h.2.2
  have j1 : ¬ (2 ≤ (M true).length ∧ 3 ≤ (N true).length ∧ 3 ≤ (M false).length) :=
    fun h => g8 true h.1 h.2.1 h.2.2
  have j2 : ¬ (2 ≤ (M false).length ∧ 3 ≤ (N false).length ∧ 3 ≤ (M true).length) :=
    fun h => g8 false h.1 h.2.1 h.2.2
  have k1 := g9 true
  have k2 := g9 false
  exact ⟨total, a1, a2, a3, a4, b1, b2, b3, b4, c1, c2, d1, d2, e1, e2, h1, h2, i1, i2, j1, j2, k1, k2⟩

/-- **Counting theorem.** -/
theorem card_le (S : Sys α) (L : List α) (hL : L.Nodup) : L.length ≤ 8 := by
  obtain ⟨h1, h2⟩ := S.level_facts L hL
  rw [h1]
  exact numeric_key h2

/-- **Equality.** Eight elements have one of eleven level patterns, up to exchanging the colours. -/
theorem equality_levels (S : Sys α) (L : List α) (hL : L.Nodup) (h8 : L.length = 8) :
    EqualityPattern (S.maxOf L true).length (S.nonmaxOf L true).length
      (S.maxOf L false).length (S.nonmaxOf L false).length ∨
    EqualityPattern (S.maxOf L false).length (S.nonmaxOf L false).length
      (S.maxOf L true).length (S.nonmaxOf L true).length := by
  obtain ⟨h1, h2⟩ := S.level_facts L hL
  exact numeric_equality h2 (by omega)

/-- Width four on each level of one colour. -/
theorem one_colour (S : Sys α) (L : List α) (hL : L.Nodup) (k : Bool) :
    (S.maxOf L k).length ≤ 4 ∧ (S.nonmaxOf L k).length ≤ 4 := by
  obtain ⟨_, h2⟩ := S.level_facts L hL
  cases k
  · exact ⟨h2.a2, h2.a4⟩
  · exact ⟨h2.a1, h2.a3⟩

/-- An antichain has at most six elements (four and two, or three and three, or one colour only). -/
theorem antichain_le_six (S : Sys α) (L : List α) (hL : L.Nodup) (h : ∀ x ∈ L, ∀ y ∈ L, ¬ S.sub x y) :
    L.length ≤ 6 := by
  have cmp : ∀ x ∈ L, ∀ y ∈ L, x ≠ y → S.prec x y ∨ S.prec y x := by
    intro x hx y hy hne
    rcases S.trich hne with k | k | k | k
    · exact (h x hx y hy k).elim
    · exact (h y hy x hx k).elim
    · exact Or.inl k
    · exact Or.inr k
  let Lk : Bool → List α := fun k => L.filter (fun x => S.col x == k)
  have mk : ∀ {k x}, x ∈ Lk k ↔ x ∈ L ∧ S.col x = k := by
    intro k x
    simp only [Lk, List.mem_filter, beq_iff_eq]
  have total : L.length = (Lk true).length + (Lk false).length := by
    have h1 := length_split (fun x => S.col x == true) L
    have h2 : (L.filter (fun x => !(S.col x == true))) = Lk false := by
      apply List.filter_congr
      intro x _
      cases S.col x <;> rfl
    rw [h2] at h1
    exact h1
  have nod : ∀ k, (Lk k).Nodup := fun k => hL.filter _
  have cmpk : ∀ k, ∀ x ∈ Lk k, ∀ y ∈ Lk k, x ≠ y → S.prec x y ∨ S.prec y x :=
    fun k x hx y hy hne => cmp x (mk.1 hx).1 y (mk.1 hy).1 hne
  have w : ∀ k, (Lk k).length ≤ 4 := fun k => S.no_five (nod k) (fun x hx => (mk.1 hx).2) (cmpk k)
  have bn : ∀ {k : Bool}, (!k) ≠ k := by intro k; cases k <;> simp
  have f : ∀ k, 4 ≤ (Lk k).length → 3 ≤ (Lk (!k)).length → False := by
    intro k h1 h2
    obtain ⟨A, a1, a2, a3⟩ := S.sort_anti (Lk k) (nod k) (cmpk k)
    obtain ⟨B, b1, b2, b3⟩ := S.sort_anti (Lk (!k)) (nod (!k)) (cmpk (!k))
    obtain ⟨u, v, w', x, hu, hv, hw, hx, r1, r2, r3⟩ := get4 a3 (by omega)
    obtain ⟨t1, t2, t3, g1, g2, g3, q1, q2⟩ := get3 b3 (by omega)
    have cA : ∀ {z}, z ∈ A → S.col z = k := fun hz => (mk.1 ((a2 _).1 hz)).2
    have cB : ∀ {z}, z ∈ B → S.col z = !k := fun hz => (mk.1 ((b2 _).1 hz)).2
    exact S.n2 (by rw [cA hv, cA hu]) (by rw [cA hw, cA hu]) (by rw [cA hx, cA hu])
      (by rw [cB g1, cA hu]; exact bn) (by rw [cB g2, cA hu]; exact bn)
      (by rw [cB g3, cA hu]; exact bn) r1 r2 r3 q1 q2
  have w1 := w true
  have w2 := w false
  have f1 : ¬ (4 ≤ (Lk true).length ∧ 3 ≤ (Lk false).length) := fun q => f true q.1 q.2
  have f2 : ¬ (4 ≤ (Lk false).length ∧ 3 ≤ (Lk true).length) := fun q => f false q.1 q.2
  rw [total]
  generalize (Lk true).length = p at *
  generalize (Lk false).length = q at *
  clear total nod cmpk w f mk cmp
  omega

end Sys

end ErdosSzekeres.CapOrbit
