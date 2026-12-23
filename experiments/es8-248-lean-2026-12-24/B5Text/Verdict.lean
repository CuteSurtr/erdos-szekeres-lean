import B5Text.Sound
import B5Text.Formulas

/-!
# From refuted cubes to "no model"

`Refuted` is the named solver verdict: the formula of every cube is unsatisfiable. `Refuted.no_mod` works for every row set, all
caps, every size and every flag of `Opt`; for `nf = true` the model must be in normal form.
-/

open TwoCase Std.Sat

namespace B5Text

/-- **The verdict**: for every assignment of the names `cores` the common body with the unit clauses of the assignment is unsatisfiable. -/
def Refuted (R : Rows) (K : List (Rows × ℕ)) (m : ℕ) (O : Opt) (G : GenOut) (cores : List ℕ) : Prop :=
  ∀ P ∈ patterns cores, (body R K m O G ++ units G P).Unsat

section
variable {R : Rows} {K : List (Rows × ℕ)} {h5 n : ℕ} {M : Mod R K h5 n}

/-! ### The counting blocks -/

theorem count_names (hN : (names R).Nodup) (P : Nm → Prop) [DecidablePred P] (p : ℕ → Bool)
    (hp : ∀ a < (names R).length, p a = true ↔ ∃ v, M.At a v ∧ P (M.nm v)) :
    (List.range (names R).length).countP p = (Finset.univ.filter fun v => P (M.nm v)).card := by
  choose pos hpos using M.at_exists
  have inj : Function.Injective pos := fun u v e => (hpos u).inj (e ▸ hpos v)
  rw [List.countP_eq_length_filter, ← List.toFinset_card_of_nodup (List.nodup_range.filter _), ← Finset.card_image_of_injective _ inj]
  congr 1
  ext a
  simp only [List.mem_toFinset, List.mem_filter, List.mem_range, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
  constructor
  · rintro ⟨ha, h⟩
    obtain ⟨v, hv, hP⟩ := (hp a ha).mp h
    exact ⟨v, hP, List.getElem?_inj (lt_of_get (hpos v)) hN ((hpos v).trans hv.symm)⟩
  · rintro ⟨v, hP, rfl⟩
    exact ⟨lt_of_get (hpos v), (hp _ (lt_of_get (hpos v))).mpr ⟨v, hpos v, hP⟩⟩

theorem bounds_blocks (hN : (names R).Nodup) {m : ℕ} (hm : m ≤ n) : Bounds M (blocks R K m) := by
  classical
  intro b B hB
  simp only [blocks, List.getElem?_toArray] at hB
  rcases b with _ | b
  · obtain rfl := Option.some.inj hB
    have h1 := count_names (M := M) hN (fun _ => True) (fun a => decide (OVal M (a, true))) fun a _ => by simp [OVal]
    have h2 := List.length_eq_countP_add_countP (fun a => decide (OVal M (a, true))) (l := List.range (names R).length)
    simp only [Finset.filter_true, Finset.card_univ, Fintype.card_fin] at h1
    rw [h1, List.length_range] at h2
    have h3 : (((List.range (names R).length).map (·, false)).countP fun x => decide (OVal M x)) =
        (List.range (names R).length).countP fun a => decide ¬ decide (OVal M (a, true)) = true := by
      rw [List.countP_map]
      exact List.countP_congr fun a _ => by simp [OVal]
    show List.countP _ ((List.range (names R).length).map (·, false)) ≤ (names R).length - m
    rw [h3]
    omega
  · rw [List.getElem?_cons_succ, List.getElem?_map, Option.map_eq_some_iff] at hB
    obtain ⟨q, hq, rfl⟩ := hB
    show List.countP _ (List.filterMap _ _) ≤ q.2
    rw [List.countP_filterMap]
    refine (count_names (M := M) hN (fun x => x.inRows q.1 = true) _ fun a ha => ?_).trans_le (M.count q (List.mem_of_getElem? hq))
    have ha' := List.getElem?_eq_getElem ha
    rw [List.getD_eq_getElem?_getD, ha', Option.getD_some]
    have key (v) (h : M.At a v) : M.nm v = (names R)[a] := Option.some.inj (h.symm.trans ha')
    by_cases h : ((names R)[a]).inRows q.1 = true
    · simp only [h, if_true, Option.map_some, Option.getD_some, OVal, iff_true, decide_eq_true_eq]
      exact ⟨fun ⟨v, hv⟩ => ⟨v, hv, key v hv ▸ h⟩, fun ⟨v, hv, _⟩ => ⟨v, hv⟩⟩
    · simp only [h, if_false, Option.map_none, Option.getD_none, Bool.false_eq_true, false_iff]
      rintro ⟨v, hv, hP⟩
      exact h (key v hv ▸ hP)

/-! ### Numbering and cubes -/

open Classical in
/-- the assignment that a model gives to the numbered variables -/
noncomputable def tau (M : Mod R K h5 n) (Bs : Array Block) (G : GenOut) (i : ℕ) : Bool :=
  match G.order[i]? with
  | some v => decide (Sem M Bs v)
  | none => false

theorem tau_var {Bs : Array Block} {G : GenOut} {v : Var} {i : ℕ} (h : G.var v = some i) : tau M Bs G i = true ↔ Sem M Bs v := by
  unfold GenOut.var at h
  split at h
  · split at h
    · next e =>
      obtain rfl := Option.some.inj h
      simp [tau, e]
    · exact absurd h (by simp)
  · exact absurd h (by simp)

theorem clause_sound {Bs : Array Block} {G : GenOut} {c : List Lit} {d : CNF.Clause ℕ} (h : G.clause c = some d)
    (hc : ∃ l ∈ c, Val M Bs l) : d.eval (tau M Bs G) = true := by
  induction c generalizing d with
  | nil => obtain ⟨l, hl, -⟩ := hc; exact absurd hl List.not_mem_nil
  | cons l c ih =>
    rw [List.exists_mem_cons_iff] at hc
    cases l with
    | T => exact absurd h (by simp [GenOut.clause])
    | F => exact ih h (hc.resolve_left id)
    | p v =>
      simp only [GenOut.clause] at h
      split at h
      · next i d' h1 h2 =>
        obtain rfl := Option.some.inj h
        rw [CNF.Clause.eval_cons, Bool.or_eq_true]
        exact hc.imp (fun hv => by simpa using (tau_var h1).mpr hv) (ih h2)
      · exact absurd h (by simp)
    | n v =>
      simp only [GenOut.clause] at h
      split at h
      · next i d' h1 h2 =>
        obtain rfl := Option.some.inj h
        rw [CNF.Clause.eval_cons, Bool.or_eq_true]
        refine hc.imp (fun hv => ?_) (ih h2)
        have : ¬ tau M Bs G i = true := fun e => hv ((tau_var h1).mp e)
        simpa using this
      · exact absurd h (by simp)

/-- The assignments of `cores` cover all cases. -/
theorem cover (M : Mod R K h5 n) (cores : List ℕ) : ∃ P ∈ patterns cores, ∀ x ∈ P, OVal M x := by
  induction cores with
  | nil => exact ⟨[], by simp [patterns], by simp⟩
  | cons a l ih =>
    obtain ⟨P, hP, h⟩ := ih
    by_cases ha : ∃ v, M.At a v
    · exact ⟨(a, true) :: P, List.mem_flatMap.mpr ⟨P, hP, by simp⟩, List.forall_mem_cons.mpr ⟨by simpa [OVal] using ha, h⟩⟩
    · exact ⟨(a, false) :: P, List.mem_flatMap.mpr ⟨P, hP, by simp⟩, List.forall_mem_cons.mpr ⟨by simpa [OVal] using ha, h⟩⟩

theorem Refuted.no_mod {m : ℕ} {O : Opt} {G : GenOut} {cores : List ℕ} (V : Refuted R K m O G cores) (hN : (names R).Nodup)
    (hm : m ≤ n) (M : Mod R K O.h5 n) (hnf : O.nf = true → M.NF) : False := by
  obtain ⟨P, hP, h⟩ := cover M cores
  have := V P hP (tau M (blocks R K m) G)
  rw [CNF.eval_append, Bool.and_eq_false_iff] at this
  rcases this with e | e
  · refine absurd (List.all_eq_true.mpr fun d hd => ?_) (Bool.eq_false_iff.mp e)
    obtain ⟨i, -, hi⟩ := List.mem_filterMap.mp hd
    obtain ⟨c, hc, hd⟩ := Option.bind_eq_some_iff.mp hi
    exact clause_sound hd (raw_sound hN rfl hnf id (bounds_blocks hN hm) i hc)
  · refine absurd (List.all_eq_true.mpr fun d hd => ?_) (Bool.eq_false_iff.mp e)
    obtain ⟨x, hx, hd⟩ := List.mem_filterMap.mp hd
    exact clause_sound (Bs := blocks R K m) hd ⟨_, List.mem_singleton_self _, (val_oLit x).mpr (h x hx)⟩

end

theorem names_eq (R : Rows) : (names R).map toNm = B5M.names R := by
  simp only [names, B5M.names, List.map_append, List.map_flatMap, List.map_map]
  rfl

/-! ### The square -/

/-- **Verdict for the square**: the 16 formulas `cube4 P` (the 16 files `sq302_*`) are unsatisfiable. -/
def SquareVerdict : Prop := ∀ P ∈ patterns cores4, (cube4 P).Unsat

theorem noModel_square (V : SquareVerdict) : B5M.NoModel B5M.R4 B5M.K4 21 := by
  refine fun n hn => ⟨fun M => ?_⟩
  obtain ⟨M'⟩ := mod_of_model (h := 0) (names_eq R4) (M : B5M.Model R4 K4 n) (absurd rfl)
  exact Refuted.no_mod (O := {}) V (by decide) hn M' (fun h => absurd h (by decide))

end B5Text

#print axioms B5Text.noModel_square
