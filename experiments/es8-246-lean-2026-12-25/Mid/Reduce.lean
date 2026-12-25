import Mid.Normal
import Mid.Defs
import Tree.Frame

/-!
# From verdicts to capacities

`mod_of_sys`: a labelled system whose words lie in a window is a model on names. `capacity`: refuted cubes of a class `κ'` that cover all cases bound
every window whose class is `≤ κ'`, in every box `A × B` with `A ≤ 5`, `B ≤ 6`, and its mirror image. So a text of the root box also serves the
windows of the faces.
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3 TwoCase

namespace Mid

open B5Text (Nm Rows R6 caps0)
open B5M (inI)

/-! ### Names of a smaller row set -/

/-- `y` is the name `x` with more rows -/
structure Nm.Ext (x y : Nm) : Prop where
  kind : x.kind = y.kind
  idx : x.idx = y.idx
  h1 : x.h1 = y.h1
  h2 : x.h2 = y.h2
  h3 : x.h3 = y.h3
  rows : ∀ r ∈ x.rows, r ∈ y.rows
  eq : x.kind = 3 ∨ x.kind = 4 ∨ x.rows = y.rows

theorem names_sub {κ : Cls} {R R' : Rows} (hR : ∀ r ∈ R, r ∈ R') {x : Nm} (hx : x ∈ names κ R) : ∃ y ∈ names κ R', Nm.Ext x y := by
  simp only [names, List.mem_append, List.mem_flatMap, List.mem_map] at hx ⊢
  rcases hx with (⟨r, hr, h⟩ | ⟨p, hp, rfl⟩) | ⟨i, hi, rfl⟩
  · exact ⟨x, Or.inl (Or.inl ⟨r, hR r hr, h⟩), rfl, rfl, rfl, rfl, rfl, fun _ h => h, .inr (.inr rfl)⟩
  · refine ⟨_, Or.inl (Or.inr ⟨p, hp, rfl⟩), rfl, rfl, rfl, rfl, rfl, fun r h => ?_, .inl rfl⟩
    have := List.mem_filter.mp h
    exact List.mem_filter.mpr ⟨hR r this.1, this.2⟩
  · refine ⟨_, Or.inr ⟨i, hi, rfl⟩, rfl, rfl, rfl, rfl, rfl, fun r h => ?_, .inr (.inl rfl)⟩
    have := List.mem_filter.mp h
    exact List.mem_filter.mpr ⟨hR r this.1, this.2⟩

theorem word_congr {x y : Nm} (hk : x.kind = y.kind) (hi : x.idx = y.idx) (hr : x.kind = 3 ∨ x.kind = 4 ∨ x.rows = y.rows)
    (S : ℕ) (D : List ℕ) (f A : ℕ) : word S D f A x = word S D f A y := by
  have : lettersOf S D f x = lettersOf S D f y := by
    unfold lettersOf
    rw [← hk, ← hi]
    rcases hr with h | h | h <;> rw [h]
  rw [word, word, this]

theorem Nm.Ext.adm {x x' y y' : Nm} (e : Nm.Ext x x') (e' : Nm.Ext y y') (κ : Cls) (l : ℕ) : adm κ l x y = adm κ l x' y' := by
  have h (i) : x.h i = x'.h i := by rcases i with _ | _ | _ | i <;> simp [B5Text.Nm.h, e.h1, e.h2, e.h3]
  have h' (i) : y.h i = y'.h i := by rcases i with _ | _ | _ | i <;> simp [B5Text.Nm.h, e'.h1, e'.h2, e'.h3]
  unfold Mid.adm
  simp only [e.kind, e.idx, e'.kind, e'.idx, h, h']

/-- A name that lies in a row of `R` has the word of a name for the rows `R`. -/
theorem name_of_inRows {κ : Cls} {R R' : Rows} {x : Nm} (hx : x ∈ names κ R') (h : x.inRows R = true) :
    ∃ y ∈ names κ R, x.kind = y.kind ∧ x.idx = y.idx ∧ (x.kind = 3 ∨ x.kind = 4 ∨ x.rows = y.rows) := by
  rw [mem_names] at hx
  rcases hx with ⟨r, -, hx⟩ | ⟨k, hx⟩
  · have hr : x.rows = [r] := by
      rcases hx with ⟨i, -, rfl⟩ | ⟨i, -, rfl⟩ | rfl | ⟨i, -, rfl⟩ | ⟨-, rfl⟩ <;> rfl
    have : r ∈ R := by simpa [B5Text.Nm.inRows, hr] using h
    exact ⟨x, mem_names.mpr (.inl ⟨r, this, hx⟩), rfl, rfl, .inr (.inr rfl)⟩
  · simp only [names, List.mem_append, List.mem_flatMap, List.mem_map] at hx ⊢
    rcases hx with (⟨r, -, hx⟩ | ⟨p, hp, rfl⟩) | ⟨i, hi, rfl⟩
    · exfalso
      rw [if_pos trivial] at hx
      rcases hx with (((⟨t, -, rfl⟩ | ⟨t, -, rfl⟩) | hx) | ⟨t, -, rfl⟩) | hx
      · exact absurd k (by simp)
      · exact absurd k (by simp)
      · rw [List.mem_singleton.mp hx] at k; exact absurd k (by simp)
      · exact absurd k (by simp)
      · exact absurd hx List.not_mem_nil
    · exact ⟨_, Or.inl (Or.inr ⟨p, hp, rfl⟩), rfl, rfl, .inl rfl⟩
    · exact ⟨_, Or.inr ⟨i, hi, rfl⟩, rfl, rfl, .inr (.inl rfl)⟩

/-! ### Tables for the named words -/

section
variable {A B : ℕ} {D : List ℕ} {f : ℕ}

theorem mem_table {x : Nm} (hx : x ∈ names (clsOf (A + B) D f) R6) : (x, word (A + B) D f A x) ∈ table A B D f :=
  List.mem_map.mpr ⟨x, hx, rfl⟩

theorem or_of {a b : Bool} (h : (a || b) = true) (ha : a = false) : b = true := by rw [ha] at h; exact h

theorem Tab.adm (T : Tab A B D f) {p : ℕ × ℕ} (hp : p ∈ liveOf A B (table A B D f)) {x y : Nm} (hx : x ∈ names (clsOf (A + B) D f) R6)
    (ex : inI (word (A + B) D f A x) p = false) (hy : y ∈ names (clsOf (A + B) D f) R6) (ey : inI (word (A + B) D f A y) p = true) :
    adm (clsOf (A + B) D f) (ty D f p) x y = true := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp T.label p hp) _ (mem_table hx)
  exact or_of (List.all_eq_true.mp (or_of h ex) _ (mem_table hy)) (by simp only [ey]; rfl)

theorem Tab.ok (T : Tab A B D f) {y : Nm} (hy : y ∈ names (clsOf (A + B) D f) R6) {s t : ℕ × ℕ} (hs : s ∈ liveOf A B (table A B D f))
    (es : inI (word (A + B) D f A y) s = true) (ht : t ∈ liveOf A B (table A B D f)) (et : inI (word (A + B) D f A y) t = false) :
    (s.1 < t.1 → ok true (ty D f s) y (ty D f t) = true) ∧ (s.2 < t.2 → ok false (ty D f s) y (ty D f t) = true) := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp T.colour _ (mem_table hy)) s hs
  have h := or_of (List.all_eq_true.mp (or_of h (by simp only [es]; rfl)) t ht) et
  rw [Bool.and_eq_true] at h
  exact ⟨fun l => or_of h.1 (by simp [Nat.blt_eq, l]), fun l => or_of h.2 (by simp [Nat.blt_eq, l])⟩

/-! ### Proved caps -/

/-- The cap `q` (rows, number) holds in the window. -/
def ProvedCap (A B : ℕ) (D : List ℕ) (f : ℕ) (q : Rows × ℕ) : Prop :=
  ∃ F, Valid A B F q.2 ∧ ∀ x ∈ names (clsOf (A + B) D f) R6, x.inRows q.1 = true → F (word (A + B) D f A x) = true

theorem spec_valid (h2 : WindowCap 2 12) (h3 : WindowCap 3 16) {s : Bool × List ℕ × ℕ × ℕ} {m : ℕ}
    (h : specCap A B s = some m) : Valid A B (specMem A B s) m := by
  obtain ⟨t, D, a, k⟩ := s
  cases t
  · exact B5M.win_valid h2 h3 h
  · exact (B5M.win_valid h2 h3 (A := B) (B := A) h).transpose

theorem mem_zip_left {α β : Type*} {l : List α} {l' : List β} (h : l.length = l'.length) {a : α} (ha : a ∈ l) : ∃ b, (a, b) ∈ l.zip l' := by
  induction l generalizing l' with
  | nil => exact absurd ha List.not_mem_nil
  | cons x l ih =>
    cases l' with
    | nil => exact absurd h (by simp)
    | cons y l' =>
      rcases List.mem_cons.mp ha with rfl | ha
      · exact ⟨y, List.mem_cons_self⟩
      · obtain ⟨b, hb⟩ := ih (by simpa using h) ha
        exact ⟨b, List.mem_cons_of_mem _ hb⟩

theorem Tab.spec (T : Tab A B D f) : ∀ q ∈ caps0, ∃ s, specCap A B s = some q.2 ∧
    (table A B D f).all (fun x => !x.1.inRows q.1 || specMem A B s x.2) = true := by
  intro q hq
  have h := T.cap
  rw [capB, Bool.and_eq_true] at h
  obtain ⟨s, hs⟩ := mem_zip_left (of_decide_eq_true h.1) hq
  have := List.all_eq_true.mp h.2 _ hs
  rw [Bool.and_eq_true] at this
  exact ⟨s, eq_of_beq this.1, this.2⟩

/-- The built-in caps follow from the window caps 12 and 16. -/
theorem Tab.builtin (T : Tab A B D f) (h2 : WindowCap 2 12) (h3 : WindowCap 3 16) : ∀ q ∈ caps0, ProvedCap A B D f q := by
  intro q hq
  obtain ⟨s, hs, h⟩ := T.spec q hq
  refine ⟨specMem A B s, spec_valid h2 h3 hs, fun x hx hr => ?_⟩
  have := List.all_eq_true.mp h _ (mem_table hx)
  rw [Bool.or_eq_true, Bool.not_eq_true', hr] at this
  exact this.resolve_left (by decide)

/-! ### A labelled system gives a model -/

theorem chain_col {n : ℕ} {c : Configuration n} {A B : ℕ} {w : Fin n → List ℕ} {g : Fin n → Fin n → ℕ × ℕ} (S : LSys c A B w g) {q : Bool}
    {h : ℕ → Fin n} {i : ℕ} (H : B5M.Chain (fun u v z => !c.cup u v z) q h i) : i ≤ if q then A else B := by
  have cell {u v} (uv : u < v) : (g u v).1 < A ∧ 1 ≤ (g u v).2 ∧ (g u v).2 ≤ B := by
    have s := S.source uv
    have t := S.target uv
    have := hgt_pos_lt (w := w v) (i := (g u v).1) (by omega)
    exact ⟨(S.word v).len ▸ this, by omega, t.trans ((S.word v).le _)⟩
  have key : ∀ k < i, (if q then (g (h k) (h (k + 1))).1 else (g (h k) (h (k + 1))).2 - 1) ≥ k := by
    intro k
    induction k with
    | zero => intro _; exact Nat.zero_le _
    | succ k ih =>
      intro hk
      have a := H.1 k (by omega)
      have b := H.1 (k + 1) hk
      have e := H.2 k hk
      have ih := ih (by omega)
      cases q
      · have := S.cup a b (by simpa using e)
        have := cell a
        simp only [Bool.false_eq_true, if_false] at ih ⊢; omega
      · have := S.cap a b (by simpa using e)
        simp only [if_true] at ih ⊢; omega
  rcases Nat.eq_zero_or_pos i with rfl | hi
  · exact Nat.zero_le _
  · have a := key (i - 1) (by omega)
    have b := cell (H.1 (i - 1) (by omega))
    cases q
    · simp only [Bool.false_eq_true, if_false] at a ⊢; omega
    · simp only [if_true] at a ⊢; omega

/-- **A labelled system in a window is a model** of the class of the window, for every row set and all proved caps. -/
theorem mod_of_sys (hA : A ≤ 5) (hB : B ≤ 6) (T : Tab A B D f) {R : Rows} (hR : ∀ r ∈ R, r ∈ R6) {K : List (Rows × ℕ)}
    (hK : ∀ q ∈ K, ProvedCap A B D f q) {n : ℕ} {c : Configuration n} {w : Fin n → List ℕ} {g : Fin n → Fin n → ℕ × ℕ}
    (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (S : LSys c A B w g)
    (hw : ∀ v, ∃ x ∈ names (clsOf (A + B) D f) R, word (A + B) D f A x = w v) : Nonempty (Mod (clsOf (A + B) D f) R K n) := by
  choose nm hm he using hw
  choose nm' hm' ex using fun v => names_sub hR (hm v)
  have he' (v) : word (A + B) D f A (nm' v) = w v := by rw [← word_congr (ex v).kind (ex v).idx (ex v).eq, he]
  have hl {u v} (uv : u < v) : g u v ∈ liveOf A B (table A B D f) ∧ inI (word (A + B) D f A (nm' u)) (g u v) = false ∧
      inI (word (A + B) D f A (nm' v)) (g u v) = true := by
    have s := S.source uv
    have t := S.target uv
    have hA := hgt_pos_lt (w := w v) (i := (g u v).1) (by omega)
    rw [(S.word v).len] at hA
    have hB := t.trans ((S.word v).le _)
    have i1 : inI (word (A + B) D f A (nm' u)) (g u v) = false := by
      rw [he', inI, ← Bool.not_eq_true, Nat.ble_eq]; omega
    have i2 : inI (word (A + B) D f A (nm' v)) (g u v) = true := by rw [he', inI, Nat.ble_eq]; exact t
    refine ⟨List.mem_filter.mpr ⟨?_, ?_⟩, i1, i2⟩
    · simp only [cells, List.mem_flatMap, List.mem_range, List.mem_map, List.mem_range'_1]
      exact ⟨_, hA, _, ⟨by omega, by omega⟩, rfl⟩
    · rw [Bool.and_eq_true, List.any_eq_true, List.any_eq_true]
      exact ⟨⟨_, mem_table (hm' v), i2⟩, _, mem_table (hm' u), by rw [i1]; rfl⟩
  have col {u v z} (uv : u < v) (vz : v < z) := T.ok (hm' v) (hl uv).1 (hl uv).2.2 (hl vz).1 (hl vz).2.1
  refine ⟨{ nm, lab := fun u v => ty D f (g u v), cap := fun u v z => !c.cup u v z, mem := hm, inj := ?_, label := ?_, col := ?_,
            four := ?_, len := ?_, octagon := ?_, count := ?_ }⟩
  · intro u v e; exact S.injective (by rw [← he, ← he, e])
  · intro u v uv
    rw [(ex u).adm (ex v)]
    exact T.adm (hl uv).1 (hm' u) (hl uv).2.1 (hm' v) (hl uv).2.2
  · intro u v z uv vz
    have hk := (ex v).kind
    have : ok (!c.cup u v z) (ty D f (g u v)) (nm' v) (ty D f (g v z)) = true := by
      cases e : c.cup u v z
      · exact (col uv vz).1 (S.cap uv vz e)
      · exact (col uv vz).2 (S.cup uv vz e)
    unfold ok at this ⊢; rwa [hk]
  · intro a b d e ab bd de
    have := (OneLetter.orientation c).sig ab bd de
    revert this
    generalize c.cup a b d = x1; generalize c.cup a b e = x2; generalize c.cup a d e = x3; generalize c.cup b d e = x4
    cases x1 <;> cases x2 <;> cases x3 <;> cases x4 <;> simp [OneLetter.sigOk, B5M.oneChange]
  · intro q h i H
    have := chain_col S H
    unfold mx; cases q <;> simp at this ⊢ <;> omega
  · intro i j g h hi hj ij G H h0 h1
    exact oct (B5M.octagon_of_chains c hi hj ij ⟨G.1, fun k hk => by simpa using G.2 k hk⟩
      ⟨H.1, fun k hk => by simpa using H.2 k hk⟩ h0 h1)
  · intro q hq
    obtain ⟨F, V, hF⟩ := hK q hq
    refine (Finset.card_le_card fun v hv => ?_).trans (V.count oct S)
    obtain ⟨r, h1, h2⟩ := List.any_eq_true.mp (Finset.mem_filter.mp hv).2
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, by
      rw [← he']; exact hF _ (hm' v) (List.any_eq_true.mpr ⟨r, (ex v).rows r h1, h2⟩)⟩

end

/-! ### Covering cubes -/

theorem covers_spec {vs : List ℕ} {PP : List (List (ℕ × Bool))} (h : covers vs PP = true) (val : ℕ → Prop) :
    ∃ P ∈ PP, ∀ x ∈ P, (val x.1 ↔ x.2 = true) := by
  classical
  induction vs generalizing PP with
  | nil =>
    obtain ⟨P, hP, e⟩ := List.any_eq_true.mp h
    rw [List.isEmpty_iff] at e
    subst e; exact ⟨[], hP, by simp⟩
  | cons v vs ih =>
    unfold covers at h
    dsimp only at h
    split at h
    · rw [Bool.and_eq_true] at h
      have key (b : Bool) (hb : val v ↔ b = true)
          (h : covers vs ((PP.filter fun P => !P.contains (v, !b)).map fun P => P.filter fun x => x.1 != v) = true) :
          ∃ P ∈ PP, ∀ x ∈ P, (val x.1 ↔ x.2 = true) := by
        obtain ⟨P', hP', H⟩ := ih h
        obtain ⟨P, hP, rfl⟩ := List.mem_map.mp hP'
        obtain ⟨hP, hc⟩ := List.mem_filter.mp hP
        refine ⟨P, hP, fun x hx => ?_⟩
        by_cases e : x.1 = v
        · have : x.2 ≠ !b := fun e2 => by
            rw [Bool.not_eq_true', ← Bool.not_eq_true, List.contains_iff_mem] at hc
            exact hc (by rw [← e, ← e2]; exact hx)
          rw [e, hb]
          revert this; cases x.2 <;> cases b <;> simp
        · exact H x (List.mem_filter.mpr ⟨hx, by simpa using e⟩)
      by_cases hv : val v
      · exact key true (by simpa using hv) h.1
      · exact key false (by simpa using hv) h.2
    · exact ih h

/-! ### Capacities -/

/-- **The verdict of a run**: every cube of the list `PP` for `m + 1` points is unsatisfiable. -/
def Run (κ : Cls) (R : Rows) (K : List (Rows × ℕ)) (m : ℕ) (PP : List (List (ℕ × Bool))) : Prop := ∀ P ∈ PP, (cube κ R K (m + 1) P).Unsat

section
variable {κ : Cls} {R : Rows} {K : List (Rows × ℕ)} {m n : ℕ} {PP : List (List (ℕ × Bool))}

/-- A run bounds the models in which the literals `N` hold, if the cubes without the literals `N` cover all cases. -/
theorem Run.lt (V : Run κ R K m PP) (hN : (names κ R).Nodup) {vs : List ℕ} {N : List (ℕ × Bool)}
    (hc : covers vs (PP.map fun P => P.filter fun x => !N.contains x) = true) (M : Mod κ R K n) (nf : M.NF) (h : ∀ x ∈ N, OVal M x) : n ≤ m := by
  by_contra hn
  obtain ⟨P', hP', H⟩ := covers_spec hc fun a => ∃ v, M.At a v
  obtain ⟨P, hP, rfl⟩ := List.mem_map.mp hP'
  refine refute (V P hP) hN (by omega) M nf fun x hx => ?_
  by_cases e : x ∈ N
  · exact h x e
  · exact H x (List.mem_filter.mpr ⟨hx, by simpa using e⟩)

/-- the literals that hold in the normal form of a window with one letter of `D` below the block -/
def known (κ κ' : Cls) (R : Rows) : List (ℕ × Bool) := if κ.r ≤ 1 then (b2 κ' R).map (·, false) else []

theorem Run.le (V : Run κ R K m PP) (hN : (names κ R).Nodup) {κ₀ : Cls} (h : κ₀.Le κ) {vs : List ℕ}
    (hc : covers vs (PP.map fun P => P.filter fun x => !(known κ₀ κ R).contains x) = true) (M : Mod κ₀ R K n) : n ≤ m := by
  obtain ⟨M', nf, hd⟩ := (M.mono h).normal
  refine V.lt hN hc M' nf fun x hx => ?_
  unfold known at hx
  split at hx
  · next hr =>
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hx
    simp only [OVal, Bool.false_eq_true, iff_false, not_exists]
    intro v hv
    have ha := (List.mem_filter.mp ha).2
    rw [show (names κ R)[a]? = some (M'.nm v) from hv, Option.getD_some, Bool.and_eq_true, beq_iff_eq, beq_iff_eq] at ha
    have k := hd v ha.1
    have hm := M.mem v
    have k1 : (M.nm v).kind = 2 := k.1
    have k2 : (M'.nm v).idx ≤ (M.nm v).idx := k.2
    rw [mem_names] at hm
    rcases hm with ⟨r, -, ⟨i, hi, e⟩ | ⟨i, hi, e⟩ | e | ⟨i, hi, e⟩ | ⟨-, e⟩⟩ | ⟨e, -⟩
    · rw [e] at k1; exact absurd k1 (by simp)
    · rw [e] at k1; exact absurd k1 (by simp)
    · rw [e] at k1; exact absurd k1 (by simp)
    · rw [e] at k2; dsimp only at k2; omega
    · rw [e] at k1; exact absurd k1 (by simp)
    · omega
  · exact absurd hx List.not_mem_nil

end

section
variable {A B : ℕ} {D : List ℕ} {f : ℕ}

/-- membership in the rows `R` of the window -/
def inRowsOf (A B : ℕ) (D : List ℕ) (f : ℕ) (R : Rows) (w : List ℕ) : Bool :=
  (names (clsOf (A + B) D f) R).any fun x => word (A + B) D f A x == w

/-- **From a run to a capacity**, for a row set inside the window -/
theorem capacity (hA : A ≤ 5) (hB : B ≤ 6) (T : Tab A B D f) {κ : Cls} {R : Rows} {K : List (Rows × ℕ)} {m : ℕ} {PP : List (List (ℕ × Bool))}
    (V : Run κ R K m PP) (hN : (names κ R).Nodup) (le : (clsOf (A + B) D f).Le κ) (hR : ∀ r ∈ R, r ∈ R6) {vs : List ℕ}
    (hc : covers vs (PP.map fun P => P.filter fun x => !(known (clsOf (A + B) D f) κ R).contains x) = true)
    (hK : ∀ q ∈ K, ProvedCap A B D f q) : Valid A B (inRowsOf A B D f R) m := by
  intro n c w g oct S hw
  obtain ⟨M⟩ := mod_of_sys hA hB T hR hK oct S fun v => by
    obtain ⟨x, hx, e⟩ := List.any_eq_true.mp (hw v)
    exact ⟨x, hx, by simpa using e⟩
  exact V.le hN le hc M

/-- A capacity of a row set is a proved cap; so a run for fewer rows may provide a cap for `K`. -/
theorem provedCap_of_capacity {R : Rows} {m : ℕ} (V : Valid A B (inRowsOf A B D f R) m) : ProvedCap A B D f (R, m) := by
  refine ⟨_, V, fun x hx hr => List.any_eq_true.mpr ?_⟩
  obtain ⟨y, hy, hk, hi, h⟩ := name_of_inRows hx hr
  exact ⟨y, hy, by rw [word_congr hk hi h]; exact beq_self_eq_true _⟩

/-- **The whole window and its mirror image** -/
theorem window (hA : A ≤ 5) (hB : B ≤ 6) (T : Tab A B D f) {κ : Cls} {K : List (Rows × ℕ)} {m : ℕ} {PP : List (List (ℕ × Bool))}
    (V : Run κ R6 K m PP) (hN : (names κ R6).Nodup) (le : (clsOf (A + B) D f).Le κ) {vs : List ℕ}
    (hc : covers vs (PP.map fun P => P.filter fun x => !(known (clsOf (A + B) D f) κ R6).contains x) = true)
    (hK : ∀ q ∈ K, ProvedCap A B D f q) :
    Valid A B (inMid (A + B) D f) m ∧ Valid A B (inMid (A + B) (D.map (A + B + 1 - ·)) (A + B - 2 - f)) m := by
  have V := capacity hA hB T V hN le (fun _ h => h) hc hK
  have h1 : Valid A B (inMid (A + B) D f) m := fun n c w g oct S hw => V n c w g oct S fun v => by
    obtain ⟨x, hx, e⟩ := List.any_eq_true.mp (or_of (List.all_eq_true.mp T.mem _ (mem_words (S.word v))) (by simp only [hw v]; rfl))
    obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
    exact List.any_eq_true.mpr ⟨y, hy, e⟩
  refine ⟨h1, fun n c w g oct S hw => h1.reverse n c w g oct S fun v => ?_⟩
  have := List.all_eq_true.mp T.mir _ (mem_words (S.word v))
  rw [beq_iff_eq] at this
  show inMid (A + B) D f (rev B (w v)) = true
  rw [← this]; exact hw v

end

end Mid
