import Ends.Codes
import Ends.Text

/-! # A fact about the two ends of an edge holds as soon as one text is refuted -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks ES8H3 EncB TwoCase TwoCase.B5M
open LockPts (Ch F E mx lit lit_sat tag_spec no_cap no_cup)
open SixPts (code t f)
open Five hiding Sit gd ν_code t_sat f_sat g_sat L_sat G_sat H_sat tn tn' Gn Hn Gt Ht

namespace Ends

variable {n : ℕ} {c : Configuration n}

/-- The edge between `p` and `w` has a chain with `k` edges of colour `q` on the side of `w`. `out`: `w` is behind `p` and the chain begins with `p w`;
otherwise `w` is in front of `p` and the chain ends with `w p`. -/
def Side (c : Configuration n) (out q : Bool) (k : ℕ) (p w : Fin n) : Prop := if out then HP c q k p w else GP c q k w p

/-- **The meaning of an atom** for the points `v < y`. -/
def Atom.Holds (c : Configuration n) (v y : Fin n) (a : Atom) : Prop :=
  if a.free then ∃ w, Side c a.out false a.r (if a.y then y else v) w ∧ Side c a.out true a.j (if a.y then y else v) w
  else Side c a.out false a.r (if a.y then y else v) (if a.y then v else y) ∧ Side c a.out true a.j (if a.y then y else v) (if a.y then v else y)

/-- the points of a chain counted from the end `p` -/
def Arm (c : Configuration n) (out q : Bool) (k : ℕ) (g : ℕ → Fin n) : Prop :=
  (∀ m < k, if out then g m < g (m + 1) else g (m + 1) < g m) ∧
  ∀ m, m + 1 < k → (if out then c.cup (g m) (g (m + 1)) (g (m + 2)) else c.cup (g (m + 2)) (g (m + 1)) (g m)) = q

theorem Side.arm {out q : Bool} {k : ℕ} {p w : Fin n} (h : Side c out q k p w) : ∃ g, Arm c out q k g ∧ g 0 = p ∧ g 1 = w := by
  cases out
  · obtain ⟨g, C, h1, h2⟩ : GP c q k w p := h
    refine ⟨fun m => g (k - m), ⟨fun m hm => ?_, fun m hm => ?_⟩, h2, h1⟩
    · have := C.1 (k - (m + 1)) (by omega)
      rw [show k - (m + 1) + 1 = k - m by omega] at this; exact this
    · have := C.2 (k - (m + 2)) (by omega)
      rw [show k - (m + 2) + 1 = k - (m + 1) by omega, show k - (m + 2) + 2 = k - m by omega] at this; exact this
  · obtain ⟨g, C, h1, h2⟩ : HP c q k p w := h
    exact ⟨g, C, h1, h2⟩

theorem Arm.side {out q : Bool} {k : ℕ} {g : ℕ → Fin n} (hk : 1 ≤ k) (A : Arm c out q k g) : Side c out q k (g 0) (g 1) := by
  cases out
  · refine ⟨fun m => g (k - m), ⟨fun m hm => ?_, fun m hm => ?_⟩, by dsimp only; congr 1; omega, by simp⟩
    · have := A.1 (k - (m + 1)) (by omega)
      rw [if_neg (by simp), show k - (m + 1) + 1 = k - m by omega] at this; exact this
    · have := A.2 (k - (m + 2)) (by omega)
      rw [if_neg (by simp), show k - (m + 2) + 1 = k - (m + 1) by omega, show k - (m + 2) + 2 = k - m by omega] at this; exact this
  · exact ⟨g, A, rfl, rfl⟩

/-- an edge is a chain with one edge -/
theorem side_one {out q : Bool} {p w : Fin n} (h : if out then p < w else w < p) : Side c out q 1 p w := by
  cases out
  · refine ⟨fun m => if m = 0 then w else p, ⟨fun m hm => ?_, fun m hm => by omega⟩, rfl, rfl⟩
    obtain rfl : m = 0 := by omega
    exact h
  · refine ⟨fun m => if m = 0 then p else w, ⟨fun m hm => ?_, fun m hm => by omega⟩, rfl, rfl⟩
    obtain rfl : m = 0 := by omega
    exact h

/-- The names of `pos` are points for which all atoms of `pos` hold, and no atom of `neg` holds. -/
structure Sit (c : Configuration n) (pos neg : List Atom) (φ : ℕ → Fin n) : Prop where
  lt : φ 1 < φ 2
  arm : ∀ i A, pos[i]? = some A → i < 5 → ∀ q, A.len q ≤ mx q → Arm c A.out q (A.len q) fun m => φ (A.nm i q m)
  neg : ∀ A ∈ neg, ¬ A.Holds c (φ 1) (φ 2)

theorem fin_le (A : Atom) : 1 ≤ A.fin ∧ A.fin ≤ 2 := by unfold Atom.fin; split <;> omega

theorem nm_lt {A : Atom} {i m : ℕ} {q : Bool} (hi : i < 5) (h : m ≤ mx q) : A.nm i q m < 61 := by
  have h1 := fin_le A
  have h2 : m + 4 * q.toNat ≤ 10 := by
    cases q
    · exact Nat.le_trans h (by decide)
    · exact Nat.add_le_add_right (show m ≤ 6 from h) 4
  have h3 : A.nm i q m = A.fin ∨ A.nm i q m = 3 + 10 * i ∨ A.nm i q m = 3 - A.fin ∨ A.nm i q m = 2 + 10 * i + m + 4 * q.toNat := by
    unfold Atom.nm; split
    · exact .inl rfl
    · split
      · split
        · exact .inr (.inl rfl)
        · exact .inr (.inr (.inl rfl))
      · exact .inr (.inr (.inr rfl))
  generalize q.toNat = z at h2 h3
  omega

theorem ns {φ : ℕ → Fin n} {a b : ℕ} (ha : a < 61) (hb : b < 61) (h : ¬ φ a < φ b) : Sat (ν c φ) (no a b) :=
  sat1 ((L_sat ha hb).mpr (iff_of_false h (by simp)))

/-- the condition "if `a` is in front of `b`" may be used -/
theorem gd {φ : ℕ → Fin n} {a b : ℕ} {cl : List ℤ} (ha : a < 61) (hb : b < 61) (h : φ a < φ b → Sat (ν c φ) cl) : Sat (ν c φ) (cl ++ no a b) := by
  by_cases e : φ a < φ b
  · exact (h e).left
  · exact (ns ha hb e).right

theorem ord_sat {φ : ℕ → Fin n} {A : Atom} {s : Bool} {x y : ℕ} (hx : x < 61) (hy : y < 61) :
    LitSat (ν c φ) (A.ord s x y) ↔ ((if A.out then φ x < φ y else φ y < φ x) ↔ s = true) := by
  unfold Atom.ord
  cases A.out
  · simp only [Bool.false_eq_true, if_false]; exact L_sat hy hx
  · simp only [if_true]; exact L_sat hx hy

theorem has_sat {φ : ℕ → Fin n} {A : Atom} {s q : Bool} {k p w : ℕ} (hk : k < 61) (hp : p < 61) (hw : w < 61) :
    LitSat (ν c φ) (A.has s q k p w) ↔ (Side c A.out q k (φ p) (φ w) ↔ s = true) := by
  unfold Atom.has Side
  cases A.out
  · simp only [Bool.false_eq_true, if_false]; exact G_sat hk hw hp
  · simp only [if_true]; exact H_sat hk hp hw

theorem Sit.row_true {pos neg : List Atom} {φ : ℕ → Fin n} (S : Sit c pos neg φ) (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    ∀ r : Five.Row, good pos neg r = true → Sat (ν c φ) (clause pos neg r) := by
  rintro ⟨k, a, b, d, e, q, j⟩ hr
  simp only [good, Bool.and_eq_true, decide_eq_true_eq] at hr
  obtain ⟨⟨a5, b5, d5, e5⟩, hr⟩ := hr
  have m6 : mx q ≤ 6 := by cases q <;> decide
  match k, hr with
  | 0, _ =>
    simp only [clause]
    refine gd d5 e5 fun h3 => gd b5 d5 fun h2 => gd a5 b5 fun h1 => ?_
    have s := (OneLetter.orientation c).sig h1 h2 h3
    split <;> simp only [sat_cons, sat_nil, or_false, t_sat, a5, b5, d5, e5] <;>
      revert s <;> generalize c.cup (φ a) (φ b) (φ d) = x1 <;> generalize c.cup (φ a) (φ b) (φ e) = x2 <;>
      generalize c.cup (φ a) (φ d) (φ e) = x3 <;> generalize c.cup (φ b) (φ d) (φ e) = x4 <;>
      cases x1 <;> cases x2 <;> cases x3 <;> cases x4 <;> cases q <;> simp [OneLetter.sigOk]
  | 1, _ =>
    simp only [clause]
    by_cases h1 : φ a < φ b
    · by_cases h2 : φ b < φ d
      · exact Sat.right (sat1 ((L_sat a5 d5).mpr (iff_of_true (h1.trans h2) rfl)))
      · exact (ns b5 d5 h2).right.left
    · exact (ns a5 b5 h1).left.left
  | 2, _ =>
    simp only [clause]
    rcases lt_trichotomy (φ a) (φ b) with h | h | h
    · exact Sat.right (sat_cons.mpr (.inl ((L_sat a5 b5).mpr (iff_of_true h rfl))))
    · refine Sat.left ?_
      split <;> simp only [sat_cons, sat_nil, or_false, t_sat, a5, b5, d5, e5, h] <;>
        exact (Bool.eq_or_eq_not _ _)
    · exact Sat.right (sat_cons.mpr (.inr (sat1 ((L_sat b5 a5).mpr (iff_of_true h rfl)))))
  | 3, hr =>
    have m2 : 2 ≤ mx q := by cases q <;> decide
    exact gd b5 d5 fun h2 => gd a5 b5 fun h1 => cl2 fun h =>
      (f_sat le_rfl m2 a5 b5 d5 (of_decide_eq_true hr)).mpr (iff_of_true (LockPts.F.first h1 h2 (tn a5 b5 d5 h)) rfl)
  | 4, hr =>
    obtain ⟨b0, -, j2, jm⟩ := of_decide_eq_true hr
    refine cl2 fun h => (g_sat j2 jm a5 d5).mpr ?_
    rw [f_sat j2 jm a5 b5 d5 b0] at h
    obtain ⟨g, C, g0, -, g2⟩ : F c φ q j a b d := by simpa using h
    exact iff_of_true ⟨g, C, g0, g2⟩ rfl
  | 5, hr =>
    obtain ⟨b0, d0, j2, jm⟩ := of_decide_eq_true hr
    refine gd d5 e5 fun h3 => cl3' fun h h' => ?_
    rw [f_sat j2 jm a5 b5 d5 b0] at h
    obtain ⟨g, C, g0, g1, g2⟩ := LockPts.F.next j2 (show F c φ q j a b d by simpa using h) h3 (tn b5 d5 e5 h')
    have hm : j < mx q := lt_of_le_of_ne jm fun e => top nc oct (e ▸ C)
    exact ⟨hm, (f_sat (by omega) hm a5 d5 e5 d0).mpr (iff_of_true ⟨g, C, g0, g1, g2⟩ rfl)⟩
  | 6, hr =>
    obtain ⟨j2, j5⟩ := of_decide_eq_true hr
    refine cl2 fun h => (g_sat (by omega) (by simp only [mx]; simp; omega) a5 b5).mpr (iff_of_false (fun h2 => ?_) (by simp))
    rw [g_sat j2 (by simpa [mx] using j5) a5 b5] at h
    obtain ⟨g, C, g0, g1⟩ : E c φ false j a b := by simpa using h
    obtain ⟨h, D, h0, h1⟩ := h2
    exact oct (octagon_of_chains c j2 (by omega) (by omega) C D (g0.trans h0.symm) (g1.trans h1.symm))
  | 7, hr =>
    obtain ⟨j2, jm⟩ := of_decide_eq_true hr
    exact cl2 fun h => (H_sat (by omega) a5 b5).mpr (iff_of_false (join nc oct j2 jm (Gn (by omega) a5 b5 h)) (by simp))
  | 8, _ => exact gd b5 d5 fun h2 => gd a5 b5 fun h1 => cl2 fun h => Gt (by omega) b5 d5 (GP.first h1 h2 (tn a5 b5 d5 h))
  | 9, _ => exact gd b5 d5 fun h2 => gd a5 b5 fun h1 => cl2 fun h => Ht (by omega) a5 b5 (HP.first h1 h2 (tn a5 b5 d5 h))
  | 10, hr =>
    obtain ⟨j2, jm⟩ := of_decide_eq_true hr
    refine gd b5 d5 fun h2 => cl3' fun h h' => ?_
    have N := GP.next (by omega) (Gn (by omega) a5 b5 h') h2 (tn a5 b5 d5 h)
    exact ⟨lt_of_le_of_ne jm fun e => by obtain ⟨g, C, -⟩ := N; exact top nc oct (e ▸ C), Gt (by omega) b5 d5 N⟩
  | 11, hr =>
    obtain ⟨j2, jm⟩ := of_decide_eq_true hr
    refine gd a5 b5 fun h1 => cl3' fun h h' => ?_
    have N := HP.next (by omega) (Hn (by omega) b5 d5 h') h1 (tn a5 b5 d5 h)
    exact ⟨lt_of_le_of_ne jm fun e => by obtain ⟨g, C, -⟩ := N; exact top nc oct (e ▸ C), Ht (by omega) a5 b5 N⟩
  | 12, hr =>
    obtain ⟨j2, jm⟩ := of_decide_eq_true hr
    exact gd b5 d5 fun h2 => gd a5 b5 fun h1 => cl3 fun h h' => Gt (by omega) a5 d5 (GP.up j2 (Gn (by omega) a5 b5 h') h1 h2 (tn a5 b5 d5 h))
  | 13, hr =>
    obtain ⟨j2, jm⟩ := of_decide_eq_true hr
    exact gd b5 d5 fun h2 => gd a5 b5 fun h1 => cl3 fun h h' => Ht (by omega) a5 d5 (HP.up j2 (Hn (by omega) b5 d5 h') h1 h2 (tn a5 b5 d5 h))
  | 14, hr =>
    obtain ⟨j2, jm⟩ := of_decide_eq_true hr
    exact gd b5 d5 fun h2 => gd a5 b5 fun h1 => cl3 fun h h' => Ht (by omega) b5 d5 (HP.down j2 (Hn (by omega) a5 d5 h') h1 h2 (tn' a5 b5 d5 h))
  | 15, hr =>
    obtain ⟨j2, jm⟩ := of_decide_eq_true hr
    exact gd b5 d5 fun h2 => gd a5 b5 fun h1 => cl3 fun h h' => Gt (by omega) a5 b5 (GP.down j2 (Gn (by omega) a5 d5 h') h1 h2 (tn' a5 b5 d5 h))
  | 16, _ =>
    simp only [clause, sat_cons, sat_nil, or_false, L_sat a5 b5, L_sat b5 a5, Bool.false_eq_true, iff_false]
    by_cases h : φ a < φ b
    · exact .inr h.asymm
    · exact .inl h
  | 17, _ => exact sat1 ((L_sat (by omega) (by omega)).mpr (iff_of_true S.lt rfl))
  | 18, hr =>
    simp only [clause]
    cases hA : pos[a]? with
    | none => simp [hA] at hr
    | some A =>
      simp only [hA, decide_eq_true_eq] at hr
      obtain ⟨a4, jl, lm⟩ := hr
      exact sat1 ((ord_sat (nm_lt a4 (by omega)) (nm_lt a4 (by omega))).mpr (iff_of_true ((S.arm a A hA a4 q lm).1 j jl) rfl))
  | 19, hr =>
    simp only [clause]
    cases hA : pos[a]? with
    | none => simp [hA] at hr
    | some A =>
      simp only [hA, decide_eq_true_eq] at hr
      obtain ⟨a4, jl, lm⟩ := hr
      have h := (S.arm a A hA a4 q lm).2 j jl
      have h0 := nm_lt (A := A) (q := q) a4 (show j ≤ mx q by omega)
      have h1 := nm_lt (A := A) (q := q) a4 (show j + 1 ≤ mx q by omega)
      have h2 := nm_lt (A := A) (q := q) a4 (show j + 2 ≤ mx q by omega)
      refine sat1 ?_
      unfold Atom.dir
      split at h <;> rename_i ho
      · rw [if_pos ho]; exact (t_sat h0 h1 h2).mpr h
      · rw [if_neg ho]; exact (t_sat h2 h1 h0).mpr h
  | 20, hr =>
    simp only [clause]
    cases hA : pos[a]? with
    | none => simp [hA] at hr
    | some A =>
      simp only [hA, decide_eq_true_eq] at hr
      obtain ⟨a4, l1, lm⟩ := hr
      exact sat1 ((has_sat (by omega) (nm_lt a4 (by omega)) (nm_lt a4 (by omega))).mpr (iff_of_true ((S.arm a A hA a4 q lm).side l1) rfl))
  | 21, hr =>
    simp only [clause]
    cases hA : neg[a]? with
    | none => simp [hA] at hr
    | some A =>
      simp only [hA, decide_eq_true_eq] at hr
      obtain ⟨r1, r5, j1, j6, hb⟩ := hr
      have N := S.neg A (List.mem_of_getElem? hA)
      have p5 : A.fin < 61 := by unfold Atom.fin; split <;> omega
      have eP : (if A.y then φ 2 else φ 1) = φ A.fin := by unfold Atom.fin; split <;> rfl
      have eW : (if A.y then φ 1 else φ 2) = φ (3 - A.fin) := by unfold Atom.fin; split <;> rfl
      rw [Atom.Holds, eP, eW] at N
      -- if the edge has both chains on its side, the atom holds
      have key (hs : if A.out then φ A.fin < φ b else φ b < φ A.fin) :
          Sat (ν c φ) ((if 1 < A.r then [A.has false false A.r A.fin b] else []) ++ (if 1 < A.j then [A.has false true A.j A.fin b] else [])) := by
        by_contra H
        have h1 : Side c A.out false A.r (φ A.fin) (φ b) := by
          by_cases l : 1 < A.r
          · by_contra h
            exact H (Sat.left (by rw [if_pos l]; exact sat1 ((has_sat (by omega) p5 b5).mpr (iff_of_false h (by simp)))))
          · obtain e : A.r = 1 := by omega
            rw [e]; exact side_one hs
        have h2 : Side c A.out true A.j (φ A.fin) (φ b) := by
          by_cases l : 1 < A.j
          · by_contra h
            exact H (Sat.right (by rw [if_pos l]; exact sat1 ((has_sat (by omega) p5 b5).mpr (iff_of_false h (by simp)))))
          · obtain e : A.j = 1 := by omega
            rw [e]; exact side_one hs
        rcases hb with hb | hb
        · rw [if_pos hb] at N; exact N ⟨_, h1, h2⟩
        · obtain ⟨-, hb⟩ := hb
          split at N
          · exact N ⟨_, h1, h2⟩
          · subst hb; exact N ⟨h1, h2⟩
      show Sat _ (_ ++ _ ++ _)
      rw [List.append_assoc]
      by_cases hs : if A.out then φ A.fin < φ b else φ b < φ A.fin
      · exact (key hs).right
      · by_cases fr : A.free = true
        · rw [if_pos fr]
          exact Sat.left (sat1 ((ord_sat p5 b5).mpr (iff_of_false hs (by simp))))
        · obtain ⟨hy, hb⟩ := hb.resolve_left fr
          refine absurd ?_ hs
          subst hb
          unfold Atom.fin
          cases ho : A.out <;> rw [ho] at hy <;> simp [hy, S.lt]
  | k + 22, hr => simp at hr

end Ends
