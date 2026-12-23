import Typed.Cover
import Typed.Edges

/-!
# 345 edge classes (Lemmas S1 and S2)

`k = 1`: `p = 5` and the first point is in `K ∪ V`; then the class is `(5,1,1,6,1,0)`. `k = 2`: `q = 6`, `p ≤ 4` and the first point is
in `K`; then the second point starts a 6-cap, is not in `L` and is an ordinary point of the mirror image. `ks`: the same in the mirror image.

`real_classes`: a real point set satisfies the hypotheses of `Typed.interval_system` with these classes. The abstract part, the types and
the walk are those of `Typed`.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets ErdosSzekeres.Omission.ResidualRanks
  L13.WordDeletion ES301Rows ES8H3 TwoCase.Typed

namespace TwoCase.Wide

variable {n : ℕ}

structure Cls where
  p : ℕ
  q : ℕ
  ps : ℕ
  qs : ℕ
  k : ℕ
  ks : ℕ

/-- The class of the edge in the mirror image. -/
def Cls.mir (e : Cls) : Cls := ⟨e.ps, e.qs, e.p, e.q, e.ks, e.k⟩

/-- The 345 classes. -/
structure Cls.Ok (e : Cls) : Prop where
  p1 : 1 ≤ e.p
  s1 : 1 ≤ e.ps
  p6 : e.p + e.ps ≤ 6
  q1 : 1 ≤ e.q
  t1 : 1 ≤ e.qs
  q7 : e.q + e.qs ≤ 7
  k2 : e.k ≤ 2
  l2 : e.ks ≤ 2
  one : e.k = 0 ∨ e.ks = 0
  hk : e.k = 1 → e.p = 5 ∧ e.qs = 6
  hs : e.ks = 1 → e.ps = 5 ∧ e.q = 6
  gk : e.k = 2 → e.p ≤ 4 ∧ e.q = 6
  gs : e.ks = 2 → e.ps ≤ 4 ∧ e.qs = 6

/-- Root label. -/
def Cls.lb (e : Cls) : ℕ × ℕ := (5 - e.p, 7 - e.q)

/-- First point of the edge, outgoing word and kind. -/
def FstA (e : Cls) (w : List ℕ) (k : Kind) : Prop :=
  hgt w (5 - e.p) < 7 - e.q ∧ (e.p = 5 → (e.k = 1 ↔ k.kv = true)) ∧ (e.q = 6 → (e.k = 2 ↔ k = .K)) ∧ (e.ks = 2 → k = .o)

/-- Second point of the edge, outgoing word and kind. -/
def SndA (e : Cls) (w : List ℕ) (k : Kind) : Prop :=
  7 - e.q ≤ hgt w (5 - e.p) ∧ (e.p = 1 ∨ hgt w (6 - e.p) < 6) ∧ (e.q = 1 ∨ hgt w 4 < 8 - e.q) ∧ (e.k = 1 → k = .L) ∧
    (e.k = 2 → hgt w 0 < 6 ∧ k ≠ .L)

def condV (e : Cls) (t : PType) : Prop := e.Ok ∧ FstA e t.o t.k ∧ SndA e.mir t.i t.ks
def condY (e : Cls) (t : PType) : Prop := e.Ok ∧ SndA e t.o t.k ∧ FstA e.mir t.i t.ks

open Classical in
/-- The entry `k` of the class of the edge `u v`. -/
noncomputable def ek (c : Configuration n) (kd : Fin n → Kind) (u v : Fin n) : ℕ :=
  if rank n c.cup false u v = 6 ∧ (kd u).kv = true then 1 else if rank n c.cup true u v = 7 ∧ kd u = .K then 2 else 0

theorem ek_one {c : Configuration n} {kd : Fin n → Kind} {u v : Fin n} :
    ek c kd u v = 1 ↔ rank n c.cup false u v = 6 ∧ (kd u).kv = true := by
  unfold ek; split_ifs <;> simp_all

theorem ek_two {c : Configuration n} {kd : Fin n → Kind} {u v : Fin n} :
    ek c kd u v = 2 ↔ rank n c.cup false u v ≠ 6 ∧ rank n c.cup true u v = 7 ∧ kd u = .K := by
  unfold ek; split_ifs with h1 h2
  · simp only [OfNat.one_ne_ofNat, false_iff]; exact fun h => h.1 h1.1
  · simp only [true_iff]; exact ⟨fun h => h1 ⟨h, by rw [h2.2]; rfl⟩, h2⟩
  · simp only [false_iff]; exact fun h => h2 h.2

theorem ek_le {c : Configuration n} {kd : Fin n → Kind} {u v : Fin n} : ek c kd u v ≤ 2 := by
  unfold ek; split_ifs <;> omega

noncomputable def cls (c : Configuration n) (kd kd' : Fin n → Kind) (u v : Fin n) : Cls where
  p := rank n c.cup false u v - 1
  q := rank n c.cup true u v - 1
  ps := rank n (horizReflect c).cup false v.rev u.rev - 1
  qs := rank n (horizReflect c).cup true v.rev u.rev - 1
  k := ek c kd u v
  ks := ek (horizReflect c) kd' v.rev u.rev

/-- `kd` is a typing and its kinds are the sets `K`, `V`, `L`. -/
structure Sets (c : Configuration n) (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (kd : Fin n → Kind) :
    Prop where
  ty : Typing c kd
  L v : kd v = .L ↔ v ∈ lockSet c nc oct
  K v : kd v = .K ↔ v ∈ lockOwners c
  V v : kd v = .V ↔ v ∈ penultUnion c nc oct

theorem sets_exists (c : Configuration n) (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (h66 : N66Bound 54) (h67 : N67Bound 94) : ∃ kd, Sets c nc oct kd :=
  (typing_all c nc oct h66 h67).imp fun _ h => ⟨h.1, h.2.1, h.2.2.1, h.2.2.2⟩

theorem Sets.cast {c c₂ : Configuration n} (h : c₂ = c) {nc oct} {kd : Fin n → Kind} (T : Sets c nc oct kd) (nc₂ oct₂) :
    Sets c₂ nc₂ oct₂ kd := by subst h; exact T

section Real

variable {c : Configuration n} {nc : ¬ c.HasCap 7} {oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)}
  {nc' : ¬ (horizReflect c).HasCap 7} {oct' : ¬ HasConvexNGon 8 (Finset.univ.image (horizReflect c).point)}
  {kd kd' : Fin n → Kind}

/-- **S2** in terms of words and kinds. -/
theorem owner_right (T : Sets c nc oct kd) (T' : Sets (horizReflect c) nc' oct' kd') {u v : Fin n} (uv : u < v) (hu : kd u = .K)
    (h : rank n c.cup true u v = 7) : hgt (rootWord c v) 0 < 6 ∧ kd v ≠ .L ∧ kd' v.rev = .o := by
  obtain ⟨hB, h1, h2, h3⟩ := owner_edge c nc oct nc' oct' uv ((T.K u).mp hu) h.ge
  have h0 : hgt (rootWord c v) 0 ≠ 6 := fun h => (col_zero_iff c nc oct v).mp h hB
  have le := (isWord_rootWord c v).le 0
  refine ⟨by omega, fun h => h0 ?_, ?_⟩
  · have := T.ty.ok v
    rw [h] at this; simp only [kindOK, Bool.and_eq_true, Nat.beq_eq] at this; exact this.1.1
  · cases h : kd' v.rev with
    | o => rfl
    | K => exact absurd ((T'.K _).mp h) h1
    | V => exact absurd ((T'.V _).mp h) h2
    | L => exact absurd ((T'.L _).mp h) h3

/-- One side of an edge `u v`. -/
theorem side (T : Sets c nc oct kd) (T' : Sets (horizReflect c) nc' oct' kd') {u v : Fin n} (uv : u < v) {e : Cls}
    (hp : e.p = rank n c.cup false u v - 1) (hq : e.q = rank n c.cup true u v - 1) (hk : e.k = ek c kd u v)
    (hs : e.ks = 2 → kd u = .o) :
    1 ≤ e.p ∧ e.p ≤ 5 ∧ 1 ≤ e.q ∧ e.q ≤ 6 ∧ (e.k = 1 → e.p = 5 ∧ (kd u).kv = true) ∧
      (e.k = 2 → e.p ≤ 4 ∧ e.q = 6 ∧ kd' v.rev = .o) ∧ FstA e (rootWord c u) (kd u) ∧ SndA e (rootWord c v) (kd v) := by
  have t := T.ty
  have uv' : u.val < v.val := uv
  have r1 := start_rank_lt_cap7 c nc uv' v.isLt
  have r2 := start_rank_lt_cup8 c oct uv' v.isLt
  have t1 := rank_two (cup := c.cup) (col := false) uv' v.isLt
  have t2 := rank_two (cup := c.cup) (col := true) uv' v.isLt
  obtain ⟨a1, a2, a3, a4, a5, F, G⟩ := Typed.side nc oct t uv
    (e := ⟨e.p, e.q, 0, 0, decide (rank n c.cup false u v = 6) && (kd u).kv, false⟩) hp hq rfl
  dsimp only at a1 a2 a3 a4 a5
  have k1 : e.k = 1 ↔ rank n c.cup false u v = 6 ∧ (kd u).kv = true := by rw [hk, ek_one]
  have k2 : e.k = 2 ↔ rank n c.cup false u v ≠ 6 ∧ rank n c.cup true u v = 7 ∧ kd u = .K := by rw [hk, ek_two]
  refine ⟨a1, a2, a3, a4, fun h => ⟨by have := (k1.mp h).1; omega, (k1.mp h).2⟩, fun h => ?_, ⟨F.1, fun h => ?_, fun h => ?_, hs⟩,
    ⟨G.1, G.2.1, G.2.2.1, fun h => ?_, fun h => ?_⟩⟩
  · obtain ⟨b1, b2, b3⟩ := k2.mp h
    exact ⟨by omega, by omega, (owner_right T T' uv b3 b2).2.2⟩
  · rw [k1]; exact ⟨fun h => h.2, fun h' => ⟨by omega, h'⟩⟩
  · rw [k2]
    refine ⟨fun h => h.2.2, fun h' => ⟨fun h6 => ?_, by omega, h'⟩⟩
    have := (a5 (by rw [h6, h']; rfl)).2
    omega
  · exact G.2.2.2 (by have := k1.mp h; simp [this])
  · obtain ⟨_, b2, b3⟩ := k2.mp h
    have := owner_right T T' uv b3 b2
    exact ⟨this.1, this.2.1⟩

/-- **E1 to E4 with S1 and S2.** The 345 classes and the types of a real point set satisfy the hypotheses of `interval_system`. -/
theorem real_classes (T : Sets c nc oct kd) (T' : Sets (horizReflect c) nc' oct' kd') :
    Classes c (ptype c kd kd') (cls c kd kd') condV condY Cls.lb := by
  have hcc : horizReflect (horizReflect c) = c := horizReflect_horizReflect c
  have nc₂ : ¬ (horizReflect (horizReflect c)).HasCap 7 := by rwa [hcc]
  have oct₂ : ¬ HasConvexNGon 8 (Finset.univ.image (horizReflect (horizReflect c)).point) := by rwa [hcc]
  have T₂ := T.cast hcc nc₂ oct₂
  have E {u v : Fin n} (uv : u < v) : condV (cls c kd kd' u v) (ptype c kd kd' u) ∧
      condY (cls c kd kd' u v) (ptype c kd kd' v) := by
    have vu : v.rev < u.rev := Fin.rev_lt_rev.mpr uv
    have A := side T T' uv (e := cls c kd kd' u v) rfl rfl rfl fun h => by
      have := (owner_right T' T₂ vu (ek_two.mp h).2.2 (ek_two.mp h).2.1).2.2
      rwa [Fin.rev_rev] at this
    have B := side T' T₂ vu (e := (cls c kd kd' u v).mir) rfl rfl rfl fun h =>
      (owner_right T T' uv (ek_two.mp h).2.2 (ek_two.mp h).2.1).2.2
    simp only [rootWord_mirror, Fin.rev_rev] at B
    obtain ⟨a, b, ab, bn, g1⟩ := edge_glue c (col := false) uv
    obtain ⟨a', b', ab', bn', g2⟩ := edge_glue c (col := true) uv
    have r1 := start_rank_lt_cap7 c nc ab bn
    have r2 := start_rank_lt_cup8 c oct ab' bn'
    obtain ⟨A1, A2, A3, A4, A5, A6, A7, A8⟩ := A
    obtain ⟨B1, B2, B3, B4, B5, B6, B7, B8⟩ := B
    have p6 : (cls c kd kd' u v).p + (cls c kd kd' u v).ps ≤ 6 := by simp only [cls, Cls.mir] at *; omega
    have q7 : (cls c kd kd' u v).q + (cls c kd kd' u v).qs ≤ 7 := by simp only [cls, Cls.mir] at *; omega
    -- a point of `K ∪ V` ends a 6-cup
    have four {w o : List ℕ} {k : Kind} (h : k.kv = true) (ok : kindOK k w o = true) : hgt w 4 ≤ 1 := by
      cases k <;> simp only [Kind.kv, kindOK, Bool.and_eq_true, Nat.ble_eq] at h ok
      · simp at h
      · exact ok.2
      · exact ok.2
      · simp at h
    have ok : (cls c kd kd' u v).Ok := by
      refine ⟨A1, B1, p6, A3, B3, q7, ek_le, ek_le, ?_, fun h => ⟨(A5 h).1, ?_⟩, fun h => ⟨(B5 h).1, ?_⟩,
        fun h => ⟨(A6 h).1, (A6 h).2.1⟩, fun h => ⟨(B6 h).1, (B6 h).2.1⟩⟩
      · by_contra hne
        rw [not_or] at hne
        have l1 : (cls c kd kd' u v).k ≤ 2 := ek_le
        have l2 : (cls c kd kd' u v).ks ≤ 2 := ek_le
        obtain h1 | h1 : (cls c kd kd' u v).k = 1 ∨ (cls c kd kd' u v).k = 2 := by omega
        · obtain h2 | h2 : (cls c kd kd' u v).ks = 1 ∨ (cls c kd kd' u v).ks = 2 := by omega
          · have := (A5 h1).1; have := (B5 h2).1; simp only [Cls.mir] at *; omega
          · have := (A5 h1).2; rw [(B6 h2).2.2] at this; simp [Kind.kv] at this
        · have o := (A6 h1).2.2
          obtain h2 | h2 : (cls c kd kd' u v).ks = 1 ∨ (cls c kd kd' u v).ks = 2 := by omega
          · have := (B5 h2).2; rw [o] at this; simp [Kind.kv] at this
          · have := (ek_two.mp h2).2.2; rw [o] at this; simp at this
      · have f := four (A5 h).2 (T.ty.ok u)
        have g := B8.1
        have := (A5 h).1
        simp only [Cls.mir] at g B1 B3 B4
        rw [show 5 - (cls c kd kd' u v).ps = 4 by omega] at g
        omega
      · have f := four (B5 h).2 (T'.ty.ok v.rev)
        rw [inWord_mirror] at f
        have g := A8.1
        have := (B5 h).1
        simp only [Cls.mir] at this
        rw [show 5 - (cls c kd kd' u v).p = 4 by omega] at g
        omega
    exact ⟨⟨ok, A7, B8⟩, ⟨ok, A8, B7⟩⟩
  refine ⟨fun uv => (E uv).1, fun uv => (E uv).2, fun {u v z} uv vz h => ?_, fun {u v z} uv vz h => ?_⟩
  · have g := rank_growth n c.cup false _ _ _ (show u.val < v.val from uv) (show v.val < z.val from vz) z.isLt h
    have := (E uv).1.1.p6; have := (E vz).1.1.p1; have := (E uv).1.1.s1
    simp only [Cls.lb, cls] at *; omega
  · have g := rank_growth n c.cup true _ _ _ (show u.val < v.val from uv) (show v.val < z.val from vz) z.isLt h
    have := (E uv).1.1.q7; have := (E vz).1.1.q1; have := (E uv).1.1.t1
    simp only [Cls.lb, cls] at *; omega

end Real

end TwoCase.Wide

#print axioms TwoCase.Wide.real_classes
