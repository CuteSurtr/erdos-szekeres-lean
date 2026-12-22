import ES8H3.BalancedException
import L13.Verdicts
import N857Geo.Main
import N66R15Geo.Final

/-!
# The 708-Reversal-Lock Identity and Four-Premise `ES(8) ≤ 287` Endpoint

Combines:
- Forward and horizontally-reflected `ES8H3.exact_budget_identity`,
- Forward and horizontally-reflected `ES8H3.universal_exchange_bound`,
- `ES8H3.reversal_lock_collision_bound` (Lock-Interval Disjointness + Seams 1 & 2),
to prove the exact nonnegative-slack **708-Reversal-Lock Identity**:
  `708 * n + 59 * (ρ + ρ') + 234 * (δ + δ') + 12 * (σ_ex + σ'_ex) + σ_coll = 115836 + 780 * u + 472 * T`,
yielding the unconditional parametric bound `177 * n ≤ 28959 + 195 * u + 118 * T`.

Headline results (ZERO new SAT certificates, ZERO `E302ZZ`, ZERO Baek `22`, ZERO `D_max = 116`):
- `ES8H3.esNumber_eight_le_287` / `ES8H3.forces_287_of_texts` / `ES8H3.forces_287_of_leanLrat`:
  `ForcesConvexNGon 287 8` and `esNumber 8 ≤ 287` from the exact 4 verified SAT families of `Verdicts288`.
- `ES8H3.forces_289_of_n66_54`: `ForcesConvexNGon 289 8` from `N66Bound 54` ALONE (734 obligations, zero `N857`, zero Baek).
- `ES8H3.forces_326_zero_sat`: `ForcesConvexNGon 326 8` with ZERO SAT certificates (`u = 70, T = 126`).
- `ES8H3.forces_287_of_n66_n857`: parametric forcing bound instantiating to `287` at `(54, 42)` and `286` at `(53, 42)` or `(54, 41)`.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks
  ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows N857Enc

namespace ES8H3

/-! ### Classical bounds (`N66Bound 70`, `N67Bound 126`) and `n67_of_n66` (`N66Bound u → N67Bound (9 * u / 5)`) -/

section AuxiliaryBounds

section Word45

variable {n : ℕ}

private noncomputable def inCol45 (c : Configuration n) (v : Fin n) (i : ℕ) : ℕ := by
  classical
  exact ((Finset.range 6).filter fun y =>
    y = 0 ∨ StateInterface.Incoming (ActualRanks.labels c.cup) v.val (i + 1, y)).max'
    ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inl rfl⟩⟩

private theorem inCol45_le_five (c : Configuration n) (v : Fin n) (i : ℕ) :
    inCol45 c v i ≤ 5 := by
  classical
  unfold inCol45
  set s := (Finset.range 6).filter fun y =>
    y = 0 ∨ StateInterface.Incoming (ActualRanks.labels c.cup) v.val (i + 1, y)
  have hne : s.Nonempty := ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inl rfl⟩⟩
  exact Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp (Finset.max'_mem s hne)).1)

private theorem inCol45_iff (c : Configuration n) (v : Fin n) (i y : ℕ)
    (hy1 : 1 ≤ y) (hy5 : y ≤ 5) :
    StateInterface.Incoming (ActualRanks.labels c.cup) v.val (i + 1, y) ↔ y ≤ inCol45 c v i := by
  classical
  constructor
  · intro h
    unfold inCol45
    exact Finset.le_max' _ y (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inr h⟩)
  · intro hle
    unfold inCol45 at hle
    set s := (Finset.range 6).filter fun y =>
      y = 0 ∨ StateInterface.Incoming (ActualRanks.labels c.cup) v.val (i + 1, y)
    have hne : s.Nonempty := ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inl rfl⟩⟩
    have hm := Finset.max'_mem s hne
    rcases (Finset.mem_filter.mp hm).2 with h0 | ⟨u, huv, h1, h2⟩
    · change y ≤ s.max' hne at hle; omega
    · exact ⟨u, huv, h1, le_trans hle h2⟩

private theorem inCol45_antitone (c : Configuration n) (v : Fin n) : Antitone (inCol45 c v) := by
  classical
  intro i j hij
  change inCol45 c v j ≤ inCol45 c v i
  unfold inCol45
  set sj := (Finset.range 6).filter fun y =>
    y = 0 ∨ StateInterface.Incoming (ActualRanks.labels c.cup) v.val (j + 1, y)
  have hnej : sj.Nonempty := ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), Or.inl rfl⟩⟩
  have hm := Finset.max'_mem sj hnej
  apply Finset.le_max'
  refine Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hm).1, ?_⟩
  rcases (Finset.mem_filter.mp hm).2 with h0 | ⟨u, huv, h1, h2⟩
  · exact Or.inl h0
  · exact Or.inr ⟨u, huv, by omega, h2⟩

private noncomputable def inWord45 (c : Configuration n) (v : Fin n) : List Bool :=
  L13.Boundary.path 4 5 (inCol45 c v)

private noncomputable def inBit45 (c : Configuration n) (v : Fin n) (k : Fin 9) : Bool :=
  (inWord45 c v).getD k.val false

private theorem inWord45_counts (c : Configuration n) (v : Fin n) :
    (inWord45 c v).count true = 4 ∧ (inWord45 c v).count false = 5 :=
  L13.Boundary.counts 4 5 (inCol45 c v) (inCol45_antitone c v) (inCol45_le_five c v 0)

private theorem inWord45_length (c : Configuration n) (v : Fin n) :
    (inWord45 c v).length = 9 :=
  list_length_of_counts _ 4 5 (inWord45_counts c v).1 (inWord45_counts c v).2

private theorem inBit45_ofFn (c : Configuration n) (v : Fin n) :
    List.ofFn (inBit45 c v) = inWord45 c v := by
  apply List.ext_getElem
  · simp [inWord45_length]
  · intro k h h'
    simp only [List.getElem_ofFn, inBit45, List.getD_eq_getElem _ _ h']

private theorem inWord45_admissible (c : Configuration n) (nc : ¬ c.HasCap 6) (nu : ¬ c.HasCup 7) :
    Admissible (· < ·) (fun u v w : Fin n => c.cup u v w = false)
      (fun u v w : Fin n => c.cup u v w = true) (inWord45 c) 4 5
      (fun u v => ActualRanks.labels c.cup u.val v.val) := by
  have avCap : Avoids n c.cup false 6 :=
    avoids_of_no_cap n 6 c.cup fun h => nc (ListGeometry.hasCap_of_list c h)
  have avCup : Avoids n c.cup true 7 :=
    avoids_of_no_cup n 7 c.cup fun h => nu (ListGeometry.hasCup_of_list c h)
  have inc := ActualRanks.labels_increasing n c.cup
  refine ⟨inWord45_counts c, ?_, fun {u v w} uv vw => (inc u.val v.val w.val uv vw w.isLt).1,
    fun {u v w} uv vw => (inc u.val v.val w.val uv vw w.isLt).2⟩
  intro u v uv
  let z := ActualRanks.labels c.cup u.val v.val
  have hc := rank_lt_of_avoids n c.cup false 6 (by omega) avCap u.val v.val uv v.isLt
  have hq := rank_lt_of_avoids n c.cup true 7 (by omega) avCup u.val v.val uv v.isLt
  have cl := (length_bounds (rank_attained c.cup false u.val v.val uv)).1
  have ql := (length_bounds (rank_attained c.cup true u.val v.val uv)).1
  have ha : 0 < z.1 := by simp only [z, ActualRanks.labels]; omega
  have hA : z.1 ≤ 4 := by simp only [z, ActualRanks.labels]; omega
  have hb : 0 < z.2 := by simp only [z, ActualRanks.labels]; omega
  have hB : z.2 ≤ 5 := by simp only [z, ActualRanks.labels]; omega
  have adm := actual_incoming_admissible n c.cup u.val v.val uv v.isLt
  have idx : z.1 - 1 + 1 = z.1 := by omega
  have eq (w : Fin n) : StateInterface.Incoming (ActualRanks.labels c.cup) w.val z ↔
      z.1 ≤ x (inWord45 c w) (z.1 + 5 - z.2) := by
    rw [inWord45, L13.Boundary.cell (inCol45_antitone c w) (inCol45_le_five c w 0) ha hA hB]
    simpa only [idx, Prod.mk.eta] using inCol45_iff c w (z.1 - 1) z.2 hb hB
  exact ⟨ha, hA, hb, hB, Nat.lt_of_not_ge (fun h => adm.2 ((eq u).mpr h)), (eq v).mp adm.1⟩

private noncomputable def inFalseFibre (c : Configuration n) (t : Fin 9) : Finset (Fin n) := by
  classical exact Finset.univ.filter fun v => inBit45 c v t = false

private theorem inFalseFibre_card_le {u : ℕ} (hu : N66Bound u) (c : Configuration n)
    (nc : ¬ c.HasCap 6) (nu : ¬ c.HasCup 7)
    (no : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (t : Fin 9) :
    (inFalseFibre c t).card ≤ u := by
  classical
  let S := inFalseFibre c t
  let emb : Fin S.card ↪o Fin n := S.orderEmbOfFin rfl
  let p : Fin 9 → Option Bool := fun k => if k = t then some false else none
  let data (v : Fin S.card) := inBit45 c (emb v)
  let W := mkSlots p data
  have weq (v : Fin S.card) : word W v = inWord45 c (emb v) := by
    rw [← inBit45_ofFn]
    apply word_mkSlots
    intro k b hk
    by_cases kt : k = t
    · subst kt
      simp only [p, ite_true, Option.some.injEq] at hk
      subst hk
      exact (Finset.mem_filter.mp (S.orderEmbOfFin_mem rfl v)).2
    · simp [p, kt] at hk
  have adm0 := inWord45_admissible c nc nu
  have adm : Admissible (· < ·)
      (fun u v w : Fin S.card => (restrict c S).cup u v w = false)
      (fun u v w : Fin S.card => (restrict c S).cup u v w = true)
      (word W) 4 5 (fun u v => ActualRanks.labels c.cup (emb u).val (emb v).val) := by
    refine ⟨fun v => weq v ▸ adm0.counts (emb v), ?_, ?_, ?_⟩
    · intro u v uv
      have eq : word W = fun v => inWord45 c (emb v) := funext weq
      rw [eq]
      have e := adm0.edge (emb.strictMono uv)
      exact ⟨e.xpos, e.xbound, e.ypos, e.ybound, e.source, e.target⟩
    · intro u v w uv vw turn
      apply adm0.cap_growth (emb.strictMono uv) (emb.strictMono vw)
      simpa only [cup_eq c S u v w u.isLt v.isLt w.isLt, enum_eq S u u.isLt,
        enum_eq S v v.isLt, enum_eq S w w.isLt] using turn
    · intro u v w uv vw turn
      apply adm0.cup_growth (emb.strictMono uv) (emb.strictMono vw)
      simpa only [cup_eq c S u v w u.isLt v.isLt w.isLt, enum_eq S u u.isLt,
        enum_eq S v v.isLt, enum_eq S w w.isLt] using turn
  have reduced := delete_prescribed adm
  have fT : fixed W true = 0 := by
    rw [fixed_mkSlots]
    have : ∀ k : Fin 9, (if p k = some true then 1 else 0) = 0 := by
      intro k; by_cases kt : k = t <;> simp [p, kt]
    simp [this]
  have fF : fixed W false = 1 := by
    rw [fixed_mkSlots]
    have : ∀ k : Fin 9, (if p k = some false then 1 else 0) = if k = t then 1 else 0 := by
      intro k; by_cases kt : k = t <;> simp [p, kt]
    simp [this]
  have noCap6 : ¬ (restrict c S).HasCap 6 := by
    have := cap_free_of_admissible reduced; rwa [fT] at this
  have noCup6 : ¬ (restrict c S).HasCup 6 := by
    have := cup_free_of_admissible reduced; rwa [fF] at this
  exact hu S.card (restrict c S) noCap6 noCup6 (restrict_no_octagon c S no)

end Word45

/-- Nine-face down-compression: `N(8, 6, 6) ≤ u → N(8, 6, 7) ≤ ⌊9u / 5⌋` (gives `97` at `u = 54`). -/
theorem n67_of_n66 {u : ℕ} (hu : N66Bound u) : N67Bound (9 * u / 5) := by
  classical
  intro n c nc nu no
  have sum_eq : ∑ t : Fin 9, (inFalseFibre c t).card = 5 * n := by
    have each (t : Fin 9) : (inFalseFibre c t).card = ∑ v : Fin n, if inBit45 c v t = false then 1 else 0 := by
      simp [inFalseFibre]
    simp_rw [each]
    rw [Finset.sum_comm]
    have row (v : Fin n) : (∑ t : Fin 9, if inBit45 c v t = false then 1 else 0) = 5 := by
      have h := countP_ofFn (inBit45 c v) (· == false)
      rw [inBit45_ofFn, ← List.count_eq_countP, (inWord45_counts c v).2] at h
      simpa using h.symm
    simp [row, Nat.mul_comm]
  have sum_le : ∑ t : Fin 9, (inFalseFibre c t).card ≤ 9 * u := by
    calc ∑ t : Fin 9, (inFalseFibre c t).card
        ≤ ∑ _t : Fin 9, u := Finset.sum_le_sum fun t _ => inFalseFibre_card_le hu c nc nu no t
      _ = 9 * u := by simp
  omega

/-- Classical zero-SAT Erdős–Szekeres bound `N(8, 6, 7) ≤ C(9, 4) = 126`. -/
theorem n67_classical : N67Bound 126 := by
  classical
  intro n c nc nu _
  have adm0 := inWord45_admissible c nc nu
  let S (v : Fin n) : Finset (Fin 9) := Finset.univ.filter fun k => inBit45 c v k = true
  have hcard (v : Fin n) : (S v).card = 4 := by
    have h := countP_ofFn (inBit45 c v) (· == true)
    rw [inBit45_ofFn, ← List.count_eq_countP, (inWord45_counts c v).1] at h
    simpa [S] using h.symm
  have hinj : Function.Injective S := by
    intro u v heq
    have hw : inWord45 c u = inWord45 c v := by
      rw [← inBit45_ofFn, ← inBit45_ofFn]
      congr 1; funext k
      have hk : k ∈ S u ↔ k ∈ S v := by rw [heq]
      simp only [S, Finset.mem_filter, Finset.mem_univ, true_and] at hk
      cases hu' : inBit45 c u k <;> cases hv' : inBit45 c v k <;> simp_all
    rcases lt_trichotomy u v with huv | rfl | hvu
    · have e := adm0.edge huv
      have hs := e.source; have ht := e.target
      rw [hw] at hs; exact False.elim (not_lt_of_ge ht hs)
    · rfl
    · have e := adm0.edge hvu
      have hs := e.source; have ht := e.target
      rw [← hw] at hs; exact False.elim (not_lt_of_ge ht hs)
  have hsub : Finset.univ.image S ⊆ (Finset.univ : Finset (Fin 9)).powersetCard 4 := by
    intro s hs
    obtain ⟨v, _, rfl⟩ := Finset.mem_image.mp hs
    exact Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, hcard v⟩
  calc n = (Finset.univ : Finset (Fin n)).card := by simp
    _ = (Finset.univ.image S).card := (Finset.card_image_of_injective _ hinj).symm
    _ ≤ ((Finset.univ : Finset (Fin 9)).powersetCard 4).card := Finset.card_le_card hsub
    _ = 126 := by rw [Finset.card_powersetCard, Finset.card_univ, Fintype.card_fin]; decide

end AuxiliaryBounds

/-! ### The 708-Reversal-Lock Identity and Parametric 177-Theorem -/

private theorem algebra_708 {n u T ρ ρ' ε ε' δ δ' ℓ ℓ' : ℕ}
    (hbud : 6 * n + ρ + ε + 5 * δ = 882 + 5 * u + 6 * T)
    (hbud' : 6 * n + ρ' + ε' + 5 * δ' = 882 + 5 * u + 6 * T)
    (hex : 10 * T ≤ 490 + 8 * u + ℓ + 5 * ε + 5 * δ)
    (hex' : 10 * T ≤ 490 + 8 * u + ℓ' + 5 * ε' + 5 * δ')
    (hcoll : 12 * (ℓ + ℓ') + ε + ε' + 2 * u ≤ 4 * T + δ + δ') :
    ∃ σ_ex σ'_ex σ_coll : ℕ,
      σ_ex + 10 * T = 490 + 8 * u + ℓ + 5 * ε + 5 * δ ∧
      σ'_ex + 10 * T = 490 + 8 * u + ℓ' + 5 * ε' + 5 * δ' ∧
      σ_coll + 12 * (ℓ + ℓ') + ε + ε' + 2 * u = 4 * T + δ + δ' ∧
      708 * n + 59 * (ρ + ρ') + 234 * (δ + δ') + 12 * (σ_ex + σ'_ex) + σ_coll =
        115836 + 780 * u + 472 * T :=
  ⟨490 + 8 * u + ℓ + 5 * ε + 5 * δ - 10 * T,
   490 + 8 * u + ℓ' + 5 * ε' + 5 * δ' - 10 * T,
   4 * T + δ + δ' - (12 * (ℓ + ℓ') + ε + ε' + 2 * u),
   by omega, by omega, by omega, by omega⟩

/-- **Exact Additive 708-Reversal-Lock Identity** (`708 * n + ... = 115836 + 780 * u + 472 * T`):
For every `Q_8` configuration `c : Configuration n` with `2 ≤ n`, there exist explicit natural-number
slacks `σ_ex, σ'_ex, σ_coll : ℕ` satisfying the exact additive identity
`708 * n + 59 * (ρ + ρ') + 234 * (δ + δ') + 12 * (σ_ex + σ'_ex) + σ_coll = 115836 + 780 * u + 472 * T`. -/
theorem exact_708_reversal_lock_identity {n u T : ℕ} (hu : N66Bound u) (hT : N67Bound T)
    (c : Configuration n) (hn : 2 ≤ n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    let nc' : ¬ (horizReflect c).HasCap 7 := fun h => nc ((horizReflect_hasCap_iff c).mp h)
    let noOct' : ¬ HasConvexNGon 8 (Finset.univ.image (horizReflect c).point) := horizReflect_no_gon c noOct
    let L := lockSet c nc noOct
    let L' := lockSet (horizReflect c) nc' noOct'
    let ρ := 882 - (n + 5 * (srcCup7 c \ srcCap6 c).card + 4 * (srcCap6 c \ srcCup7 c).card)
    let ρ' := 882 - (n + 5 * (srcCup7 (horizReflect c) \ srcCap6 (horizReflect c)).card +
      4 * (srcCap6 (horizReflect c) \ srcCup7 (horizReflect c)).card)
    let ε := T - (srcCap6 c \ srcCup7 c).card
    let ε' := T - (srcCap6 (horizReflect c) \ srcCup7 (horizReflect c)).card
    let δ := (u - (domainI c).card) + (T - (domainY c nc noOct).card) +
      (∑ q ∈ L, ((penultSet c nc noOct q).card - 1)) + (L \ sectorO c).card
    let δ' := (u - (domainI (horizReflect c)).card) + (T - (domainY (horizReflect c) nc' noOct').card) +
      (∑ q ∈ L', ((penultSet (horizReflect c) nc' noOct' q).card - 1)) +
      (L' \ sectorO (horizReflect c)).card
    ∃ σ_ex σ'_ex σ_coll : ℕ,
      σ_ex + 10 * T = 490 + 8 * u + L.card + 5 * ε + 5 * δ ∧
      σ'_ex + 10 * T = 490 + 8 * u + L'.card + 5 * ε' + 5 * δ' ∧
      σ_coll + 12 * (L.card + L'.card) + ε + ε' + 2 * u = 4 * T + δ + δ' ∧
      708 * n + 59 * (ρ + ρ') + 234 * (δ + δ') + 12 * (σ_ex + σ'_ex) + σ_coll =
        115836 + 780 * u + 472 * T :=
  algebra_708
    (exact_budget_identity hu hT c nc noOct)
    (exact_budget_identity hu hT (horizReflect c) (fun h => nc ((horizReflect_hasCap_iff c).mp h))
      (horizReflect_no_gon c noOct))
    (universal_exchange_bound hu hT c hn nc noOct)
    (universal_exchange_bound hu hT (horizReflect c) hn (fun h => nc ((horizReflect_hasCap_iff c).mp h))
      (horizReflect_no_gon c noOct))
    (reversal_lock_collision_bound hu hT c nc noOct)

/-- **Exact 708-Reversal-Lock Inequality** (`177 * n ≤ 28959 + 195 * u + 118 * T`):
For every `Q_8` configuration `c : Configuration n`, combining the forward and horizontally-reflected
sector-deficit budgets, universal exchange bounds, and reversal-lock packing bound gives
`708 * n ≤ 115836 + 780 * u + 472 * T` unconditionally (zero `D_max`, zero Baek, zero `u ≤ 70`). -/
theorem reversal_lock_asymmetric {u T : ℕ} (hu : N66Bound u) (hT : N67Bound T) :
    AsymmetricBound ((28959 + 195 * u + 118 * T) / 177) := by
  intro n c nc noOct
  by_cases hn : 2 ≤ n
  · obtain ⟨_, _, _, _, _, _, hid⟩ := exact_708_reversal_lock_identity hu hT c hn nc noOct
    omega
  · omega

/-- Combined best of `ES8H3` (`(882 + 5u + 6T)/6`) and the 177-Theorem (`(28959 + 195u + 118T)/177`). -/
theorem hybrid_asymmetric_of_n66_n67 {u T : ℕ} (hu : N66Bound u) (hT : N67Bound T) :
    AsymmetricBound (min ((882 + 5 * u + 6 * T) / 6) ((28959 + 195 * u + 118 * T) / 177)) := by
  intro n c nc noOct
  exact le_min (asymmetric_of_n66_n67 hu hT n c nc noOct)
    (reversal_lock_asymmetric hu hT n c nc noOct)

/-- Parametric forcing bound from `N66Bound u` and `N857Bound C`:
instantiates to `287` at `(54, 42)`, `286` at `(53, 42)` or `(54, 41)`, and `285` at `(53, 41)`. -/
theorem forces_287_of_n66_n857 {u C : ℕ} (hu : N66Bound u) (hC : N857Bound C) :
    ForcesConvexNGon
      (min ((882 + 5 * u + 6 * (9 * C / 4)) / 6) ((28959 + 195 * u + 118 * (9 * C / 4)) / 177) + 2) 8 :=
  forces_of_asymmetric_bound (hybrid_asymmetric_of_n66_n67 hu (n67_of_n857 hC))

/-! ### Headline Theorems (`ES(8) ≤ 287`, `H1 -> 289`, `Zero-SAT -> 326`, Future `286`) -/

theorem asymmetric_285_of_bounds (h66 : N66Bound 54) (h857 : N857Bound 42) :
    AsymmetricBound 285 :=
  reversal_lock_asymmetric h66 (n67_of_n857 h857)

/-- **Main Forcing Theorem (`ES(8) ≤ 287`):**
`N(8, 6, 6) ≤ 54` and `N(8, 5, 7) ≤ 42` imply `ForcesConvexNGon 287 8`,
with ZERO new SAT certificates, ZERO `E302ZZ`, ZERO Baek `22`, and ZERO `D_max = 116`. -/
theorem esNumber_eight_le_287_of_bounds (h66 : N66Bound 54) (h857 : N857Bound 42) :
    ForcesConvexNGon 287 8 :=
  forces_of_asymmetric_bound (asymmetric_285_of_bounds h66 h857)

/-- Numeric form: `N(8, 6, 6) ≤ 54` and `N(8, 5, 7) ≤ 42` imply `esNumber 8 ≤ 287`. -/
theorem esNumber_eight_le_287 (h66 : N66Bound 54) (h857 : N857Bound 42) :
    esNumber 8 ≤ 287 :=
  esNumber_le_of_forces (esNumber_eight_le_287_of_bounds h66 h857)

private theorem n857_42_of_verdicts' {accept} (sound : ∀ t, accept t → TextUnsat t)
    (hc : L13.CubeVerdicts accept) (hr : L13.RowVerdicts accept) : N857Bound 42 :=
  N857Geo.n857_bound_of_verdicts 13 (by decide) L13.rows L13.leaves L13.rows_nodup L13.covers
    (L13.cubes_of_verdicts sound hc) (L13.rows_of_verdicts sound hr)

theorem forces_287_of_verdicts {accept} (sound : ∀ t, accept t → TextUnsat t)
    (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat)
    (hc : L13.CubeVerdicts accept) (hr : L13.RowVerdicts accept) :
    ForcesConvexNGon 287 8 :=
  esNumber_eight_le_287_of_bounds (N66R15.n66_bound_54 c r) (n857_42_of_verdicts' sound hc hr)

theorem forces_287_of_texts (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat)
    (hc : L13.CubeVerdicts TextUnsat) (hr : L13.RowVerdicts TextUnsat) :
    ForcesConvexNGon 287 8 :=
  forces_287_of_verdicts (fun _ h => h) c r hc hr

theorem forces_287_of_leanLrat (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat)
    (hc : L13.CubeVerdicts L13.LeanLratVerdict) (hr : L13.RowVerdicts L13.LeanLratVerdict) :
    ForcesConvexNGon 287 8 :=
  forces_287_of_verdicts L13.leanLrat_sound c r hc hr

theorem esNumber_287_of_texts (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat)
    (hc : L13.CubeVerdicts TextUnsat) (hr : L13.RowVerdicts TextUnsat) :
    esNumber 8 ≤ 287 :=
  esNumber_le_of_forces (forces_287_of_texts c r hc hr)

theorem esNumber_287_of_leanLrat (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat)
    (hc : L13.CubeVerdicts L13.LeanLratVerdict) (hr : L13.RowVerdicts L13.LeanLratVerdict) :
    esNumber 8 ≤ 287 :=
  esNumber_le_of_forces (forces_287_of_leanLrat c r hc hr)

/-- **Bonus 1 (`ES(8) ≤ 289` from `N66Bound 54` ALONE):**
Uses ONLY `N(8, 6, 6) ≤ 54` (734 obligations) — ZERO `N(8, 5, 7)` and ZERO Baek `22`! -/
theorem forces_289_of_n66_54 (h66 : N66Bound 54) : ForcesConvexNGon 289 8 :=
  forces_of_asymmetric_bound (reversal_lock_asymmetric h66 (n67_of_n66 h66))

theorem esNumber_289_of_n66_54 (h66 : N66Bound 54) : esNumber 8 ≤ 289 :=
  esNumber_le_of_forces (forces_289_of_n66_54 h66)

theorem forces_289_of_n66_texts (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat) :
    ForcesConvexNGon 289 8 :=
  forces_289_of_n66_54 (N66R15.n66_bound_54 c r)

/-- **Bonus 2 (`ES(8) ≤ 326` with ZERO SAT certificates):**
Pure classical geometry (`u = 70, T = 126`), shaving 7 points off `ES8H3`'s zero-SAT `333`. -/
theorem forces_326_zero_sat : ForcesConvexNGon 326 8 :=
  forces_of_asymmetric_bound (reversal_lock_asymmetric n66_classical n67_classical)

theorem esNumber_326_zero_sat : esNumber 8 ≤ 326 :=
  esNumber_le_of_forces forces_326_zero_sat

/-- **Next-Step Instantiations (`ES(8) ≤ 286`):**
Dropping EITHER `N(8, 6, 6) ≤ 53` OR `N(8, 5, 7) ≤ 41` immediately yields `ForcesConvexNGon 286 8`. -/
theorem forces_286_of_n66_53_n857_42 (h66 : N66Bound 53) (h857 : N857Bound 42) :
    ForcesConvexNGon 286 8 :=
  forces_287_of_n66_n857 h66 h857

theorem forces_286_of_n66_54_n857_41 (h66 : N66Bound 54) (h857 : N857Bound 41) :
    ForcesConvexNGon 286 8 :=
  forces_287_of_n66_n857 h66 h857

end ES8H3
