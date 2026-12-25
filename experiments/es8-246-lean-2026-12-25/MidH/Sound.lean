import MidH.Text
import MidH.Normal
import Mid.Reduce
import B5Text.H5

/-!
# The clauses of the mirror form of rule H5 are sound, and a refuted run bounds the systems that obey the rule

`Mod.H5`: the rule for the types of a model on names. `rawH_sound`: every clause `rawH` is true in such a model. `windowH`: from a run with the
rule to `ValidH 2` (labels that leave a point, `H5m`) for the window, and by reflection to `ValidH 1` (`H5`: labels that enter a point; the
labels "5 - p, 7 - q" of every configuration obey it, `H5.outLabel`) for the mirror window. `ValidH` quantifies over all words for which the labels
form a system; that the words are the down-closures of the labels is not used.
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3 TwoCase Std.Sat

namespace TwoCase

/-! ### The mirror image of rule H5 -/

variable {n : ℕ} {c : Configuration n} {f : Fin n → Fin n → ℕ × ℕ} {A B m : ℕ} {F : List ℕ → Bool}

/-- The labels of `LSys.reverse` obey the mirror form. -/
theorem H5.reverse (H : H5 c f) (A B : ℕ) :
    H5m (horizReflect c) fun u v => (A - 1 - (f v.rev u.rev).1, B + 1 - (f v.rev u.rev).2) := fun x y z xy yz => by
  have := H z.rev y.rev x.rev (Fin.rev_lt_rev.mpr yz) (Fin.rev_lt_rev.mpr xy)
  rw [horizReflect_cup]
  exact ⟨fun h => by have := this.1 h; dsimp only; omega, fun h => by have := this.2 h; dsimp only; omega⟩

/-- A capacity proved with the mirror form holds for the mirror family under H5. -/
theorem ValidH.reverse (V : ValidH 2 A B F m) : ValidH 1 A B (fun w => F (rev B w)) m :=
  fun n c _ _ oct S H hF => V n (horizReflect c) _ _ (horizReflect_no_gon c oct) S.reverse (H5.reverse H A B) fun v => hF v.rev

end TwoCase

namespace Mid

open B5Text (Nm Rows R6 Var Lit Block oLit)
open B5M (inI)

/-! ### Soundness of the clauses -/

section
variable {κ : Cls} {R : Rows} {K : List (Rows × ℕ)} {m n : ℕ} {M : Mod κ R K n} {Bs : Array Block}

/-- the mirror form of rule H5 for the types of a model -/
def Mod.H5 (M : Mod κ R K n) : Prop := ∀ u v w, u < v → v < w → okH (M.cap u v w) (M.lab u w) (M.lab u v) = true

/-- **The clause schema is sound.** -/
theorem rawH_sound (H : M.H5) (i : InstH) : ∃ l ∈ rawH (mkCtx κ R) i, Val M Bs l := by
  obtain ⟨q, a, b, c, s⟩ := i
  by_contra hn
  simp only [not_exists, not_and] at hn
  have neg {l : Lit} (hl : l.neg ∈ rawH (mkCtx κ R) ⟨q, a, b, c, s⟩) : Val M Bs l := by
    have := hn _ hl; rwa [val_neg, not_not] at this
  obtain ⟨u, v, hu, hv, uv, -⟩ := neg (l := .p (.e a b)) (by simp [rawH, Lit.neg])
  obtain ⟨v', w, hv', hw, vw, -⟩ := neg (l := .p (.e b c)) (by simp [rawH, Lit.neg])
  obtain rfl := hv.inj hv'
  have h1 := (val_litZ hu hw (uv.trans vw) s).mp (neg (by simp [rawH]))
  have h2 := (val_litC q hu hv hw uv vw).mp (neg (by simp [rawH]))
  have e := H u v w uv vw
  rw [h1, h2] at e
  obtain ⟨l, hl, hx⟩ := mem_L (Bs := Bs) hu hv uv (f := fun t => okH q s t) e
  exact hn l (List.mem_append_right _ hl) hx

theorem refuteH {G : GenOut} {I : Array InstH} {P : List (ℕ × Bool)} (V : (bodyH κ R K m G I ++ units G P).Unsat) (hN : (names κ R).Nodup)
    (hm : m ≤ n) (M : Mod κ R K n) (hnf : M.NF) (H : M.H5) (hP : ∀ x ∈ P, OVal M x) : False := by
  have := V (tau M (blocks κ R K m) G)
  rw [CNF.eval_append, Bool.and_eq_false_iff] at this
  rcases this with e | e
  · refine absurd (List.all_eq_true.mpr fun d hd => ?_) (Bool.eq_false_iff.mp e)
    simp only [bodyH, List.mem_append, List.mem_filterMap] at hd
    rcases hd with ⟨i, -, hi⟩ | ⟨i, -, hi⟩ | ⟨i, -, hi⟩
    · obtain ⟨c, hc, hd⟩ := Option.bind_eq_some_iff.mp hi
      exact clause_sound hd (raw_sound hN hnf id (bounds_blocks hN hm) i hc)
    · exact clause_sound hi (rawH_sound H i)
    · obtain ⟨c, hc, hd⟩ := Option.bind_eq_some_iff.mp hi
      exact clause_sound hd (raw_sound hN hnf id (bounds_blocks hN hm) i hc)
  · refine absurd (List.all_eq_true.mpr fun d hd => ?_) (Bool.eq_false_iff.mp e)
    obtain ⟨x, hx, hd⟩ := List.mem_filterMap.mp hd
    exact clause_sound (Bs := blocks κ R K m) hd ⟨_, List.mem_singleton_self _, (val_oLit x).mpr (hP x hx)⟩

/-- **The verdict of a run with the mirror form of rule H5**: every cube of the list `PP` for `m + 1` points is unsatisfiable. -/
def RunH (κ : Cls) (R : Rows) (K : List (Rows × ℕ)) (m : ℕ) (PP : List (List (ℕ × Bool))) : Prop := ∀ P ∈ PP, (cubeH κ R K (m + 1) P).Unsat

theorem RunH.le {PP : List (List (ℕ × Bool))} (V : RunH κ R K m PP) (hN : (names κ R).Nodup) {vs : List ℕ} (hc : covers vs PP = true)
    (M : Mod κ R K n) (H : M.H5) : n ≤ m := by
  by_contra hn
  obtain ⟨M', nf, -, hl, hk⟩ := M.normalH
  obtain ⟨P, hP, h⟩ := covers_spec hc fun a => ∃ v, M'.At a v
  exact refuteH (V P hP) hN (by omega) M' nf (fun u v w uv vw => by rw [hl, hk]; exact H u v w uv vw) h

end

/-! ### From a system to a model -/

section
variable {A B : ℕ} {D : List ℕ} {f : ℕ}

/-- the order of two live cells passes to their types -/
def h5B (A B : ℕ) (D : List ℕ) (f : ℕ) : Bool :=
  let L := liveOf A B (table A B D f)
  L.all fun p => L.all fun q => !(Nat.ble p.1 q.1 && Nat.ble q.2 p.2) || (okH true (ty D f q) (ty D f p) && okH false (ty D f p) (ty D f q))

/-- The cap `q` holds in the window for the systems that obey the rule in the form 2. -/
def ProvedCapH (A B : ℕ) (D : List ℕ) (f : ℕ) (q : Rows × ℕ) : Prop :=
  ∃ F, ValidH 2 A B F q.2 ∧ ∀ x ∈ names (clsOf (A + B) D f) R6, x.inRows q.1 = true → F (word (A + B) D f A x) = true

theorem ProvedCap.toH {q : Rows × ℕ} : ProvedCap A B D f q → ProvedCapH A B D f q := fun ⟨F, V, h⟩ => ⟨F, V.validH 2, h⟩

/-- `mod_of_sys` (`Mid.Reduce`) for a system that obeys the rule: the model obeys it too. -/
theorem mod_of_sysH (hA : A ≤ 5) (hB : B ≤ 6) (T : Tab A B D f) (T5 : h5B A B D f = true) {K : List (Rows × ℕ)}
    (hK : ∀ q ∈ K, ProvedCapH A B D f q) {n : ℕ} {c : Configuration n} {w : Fin n → List ℕ} {g : Fin n → Fin n → ℕ × ℕ}
    (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (S : LSys c A B w g) (H : H5m c g)
    (hw : ∀ v, ∃ x ∈ names (clsOf (A + B) D f) R6, word (A + B) D f A x = w v) : ∃ M : Mod (clsOf (A + B) D f) R6 K n, M.H5 := by
  choose nm hm he using hw
  have hl {u v} (uv : u < v) : g u v ∈ liveOf A B (table A B D f) ∧ inI (word (A + B) D f A (nm u)) (g u v) = false ∧
      inI (word (A + B) D f A (nm v)) (g u v) = true := by
    have s := S.source uv
    have t := S.target uv
    have hA := hgt_pos_lt (w := w v) (i := (g u v).1) (by omega)
    rw [(S.word v).len] at hA
    have hB := t.trans ((S.word v).le _)
    have i1 : inI (word (A + B) D f A (nm u)) (g u v) = false := by
      rw [he, inI, ← Bool.not_eq_true, Nat.ble_eq]; omega
    have i2 : inI (word (A + B) D f A (nm v)) (g u v) = true := by rw [he, inI, Nat.ble_eq]; exact t
    refine ⟨List.mem_filter.mpr ⟨?_, ?_⟩, i1, i2⟩
    · simp only [cells, List.mem_flatMap, List.mem_range, List.mem_map, List.mem_range'_1]
      exact ⟨_, hA, _, ⟨by omega, by omega⟩, rfl⟩
    · rw [Bool.and_eq_true, List.any_eq_true, List.any_eq_true]
      exact ⟨⟨_, mem_table (hm v), i2⟩, _, mem_table (hm u), by rw [i1]; rfl⟩
  have col {u v z} (uv : u < v) (vz : v < z) := T.ok (hm v) (hl uv).1 (hl uv).2.2 (hl vz).1 (hl vz).2.1
  have mono {u v u' v'} (uv : u < v) (uv' : u' < v') (h1 : (g u v).1 ≤ (g u' v').1) (h2 : (g u' v').2 ≤ (g u v).2) :
      okH true (ty D f (g u' v')) (ty D f (g u v)) = true ∧ okH false (ty D f (g u v)) (ty D f (g u' v')) = true := by
    have := List.all_eq_true.mp (List.all_eq_true.mp T5 _ (hl uv).1) _ (hl uv').1
    rw [Nat.ble_eq_true_of_le h1, Nat.ble_eq_true_of_le h2] at this
    simpa using this
  refine ⟨{ nm, lab := fun u v => ty D f (g u v), cap := fun u v z => !c.cup u v z, mem := hm, inj := ?_, label := ?_, col := ?_,
            four := ?_, len := ?_, octagon := ?_, count := ?_ }, ?_⟩
  · intro u v e; exact S.injective (by rw [← he, ← he, e])
  · intro u v uv
    exact T.adm (hl uv).1 (hm u) (hl uv).2.1 (hm v) (hl uv).2.2
  · intro u v z uv vz
    cases e : c.cup u v z
    · exact (col uv vz).1 (S.cap uv vz e)
    · exact (col uv vz).2 (S.cup uv vz e)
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
    refine (Finset.card_le_card fun v hv => ?_).trans (V.count oct S H)
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, by rw [← he]; exact hF _ (hm v) (Finset.mem_filter.mp hv).2⟩
  · intro u v z uv vz
    show okH (!c.cup u v z) (ty D f (g u z)) (ty D f (g u v)) = true
    have h := H u v z uv vz
    cases e : c.cup u v z
    · exact (mono uv (uv.trans vz) (h.2 e).1 (h.2 e).2).1
    · exact (mono (uv.trans vz) uv (h.1 e).1 (h.1 e).2).2

/-- **From a run to the window and its mirror image**, in the two forms of the rule. -/
theorem windowH (hA : A ≤ 5) (hB : B ≤ 6) (T : Tab A B D f) (T5 : h5B A B D f = true) {K : List (Rows × ℕ)} {m : ℕ}
    {PP : List (List (ℕ × Bool))} (V : RunH (clsOf (A + B) D f) R6 K m PP) (hN : (names (clsOf (A + B) D f) R6).Nodup) {vs : List ℕ}
    (hc : covers vs PP = true) (hK : ∀ q ∈ K, ProvedCapH A B D f q) :
    ValidH 2 A B (inMid (A + B) D f) m ∧ ValidH 1 A B (inMid (A + B) (D.map (A + B + 1 - ·)) (A + B - 2 - f)) m := by
  have h2 : ValidH 2 A B (inMid (A + B) D f) m := fun n c w g oct S H hw => by
    obtain ⟨M, h⟩ := mod_of_sysH hA hB T T5 hK oct S H fun v => by
      obtain ⟨x, hx, e⟩ := List.any_eq_true.mp (or_of (List.all_eq_true.mp T.mem _ (mem_words (S.word v))) (by simp only [hw v]; rfl))
      obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
      exact ⟨y, hy, eq_of_beq e⟩
    exact V.le hN hc M h
  refine ⟨h2, fun n c w g oct S H hw => h2.reverse n c w g oct S H fun v => ?_⟩
  have := List.all_eq_true.mp T.mir _ (mem_words (S.word v))
  rw [beq_iff_eq] at this
  show inMid (A + B) D f (rev B (w v)) = true
  rw [← this]; exact hw v

end

end Mid
