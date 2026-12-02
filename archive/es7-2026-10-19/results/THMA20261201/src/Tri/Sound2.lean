import Tri.Sound

/-!
# Symmetric polygons, the base formula, hull edges, covers and pieces (Std-only)
-/

set_option linter.unusedSimpArgs false

namespace Tri
open EncB HT Ang

variable {p : Par} {s : Nat}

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
    (holds_neg_tri S U (symTurns_dist hp hm hs hL hu)).2 ht⟩

/-- **Every clause of the base formula has a true literal.** -/
theorem base_holds (hp : ParOk p) (hm : 2 ≤ p.m) (hs : 2 ≤ s) (hK : 4 < p.K) (S : Sem p s) (U : List Nat) :
    ∀ cl ∈ p.baseCl s, ∃ x ∈ cl, CodeLitHolds (S.tau U) x := by
  intro cl hcl
  simp only [Par.baseCl, List.mem_append] at hcl
  rcases hcl with ((((((((hcl | hcl) | hcl) | hcl) | hcl) | hcl) | hcl) | hcl) | hcl) | hcl
  · rw [trueCl, List.mem_singleton] at hcl
    subst hcl
    exact ⟨1, by simp, holds_one S U⟩
  · exact mono_holds hp hK S U cl hcl
  · exact ins_holds hp hK S U cl hcl
  · exact gp_holds hp hK S U cl hcl
  · exact acyc_holds hp hK S U cl hcl
  · exact win_holds hp hK S U cl hcl
  · exact end_holds hp hK S U cl hcl
  · exact comb_holds hp hK S U cl hcl
  · exact sym_holds hp hm hs S U cl hcl
  · exact cyc_holds hp hK S U cl hcl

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

theorem shift_surj (hp : ParOk p) {z : Nat} (hz : z < p.n) : ∃ y, y < p.n ∧ (y + p.t) % p.n = z := by
  have ht := t_le_n hp (by omega)
  have hn : 0 < p.n := by omega
  refine ⟨(z + (p.n - p.t)) % p.n, Nat.mod_lt _ hn, ?_⟩
  rw [Nat.mod_add_mod, Nat.add_assoc, Nat.sub_add_cancel ht, Nat.add_mod_right, Nat.mod_eq_of_lt hz]

theorem shift_inj {u v : Nat} (hu : u < p.n) (hv : v < p.n) (he : (u + p.t) % p.n = (v + p.t) % p.n) : u = v := by
  refine Classical.byContradiction fun hne => ?_
  exact at_ne (p := p) (a := p.t) hu hv hne (by unfold Par.at; rw [Nat.add_comm p.t u, Nat.add_comm p.t v]; exact he)

theorem edge_shift (hp : ParOk p) (S : Sem p s) {U : List Nat} {x y : Nat} (hx : x < p.n) (hy : y < p.n) :
    S.Edge U ((x + p.t) % p.n) ((y + p.t) % p.n) ↔ S.Edge U x y := by
  unfold Sem.Edge
  rw [free_shift hp hx, free_shift hp hy, S.oShift hx hy]
  refine and_congr_right fun _ => and_congr_right fun _ => and_congr ?_ (and_congr_right fun _ => ?_)
  · exact ⟨fun h he => h (by rw [he]), fun h he => h (shift_inj hx hy he)⟩
  constructor
  · intro h z hz hzx hzy
    have hz' := (mem_free.1 hz).1
    rw [← S.shift hx hy hz']
    exact h _ ((free_shift hp hz').2 hz) (fun he => hzx (shift_inj hz' hx he)) (fun he => hzy (shift_inj hz' hy he))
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

theorem holds_e (hp : ParOk p) (hK : 0 < p.K) (S : Sem p s) (U : List Nat) {x y : Nat} (hx : x < p.n) (hy : y < p.n) :
    CodeLitHolds (S.tau U) (p.eLit x y) ↔ S.Edge U x y := by
  obtain ⟨h1, h2, h3, h4⟩ := reduce_pair hp hx hy
  unfold Par.eLit
  rw [holds_pos (by have := code_ge p.n (5 * p.K) 0 0 (x % p.t) ((y + p.n - (x - x % p.t)) % p.n); omega),
    tau_e S U hK h1 h2, ← edge_shifts hp S h1 h2 (x / p.t), h3, h4]

/-- An edge has a bracket that may be positive. -/
theorem edge_kn (S : Sem p s) {U : List Nat} {x y : Nat} (hE : S.Edge U x y) : p.kn x y ≠ some false := by
  intro hk
  have := (S.oKn (mem_free.1 hE.1).1 (mem_free.1 hE.2.1).1 hk).1 hE.2.2.2.1
  exact absurd this (by decide)

theorem mem_succ {Q : List Nat} {x y : Nat} : y ∈ p.succ Q x ↔ y ∈ Q ∧ y ≠ x ∧ p.kn x y ≠ some false := by
  simp only [Par.succ, List.mem_filter, Bool.and_eq_true, bne_iff_ne, ne_eq]

theorem edge_succ (S : Sem p s) {U : List Nat} {x y : Nat} (hE : S.Edge U x y) : y ∈ p.succ (p.free U) x :=
  mem_succ.2 ⟨hE.2.1, Ne.symm hE.2.2.1, edge_kn S hE⟩

/-- **Edge variables**: the clauses hold if some edge exists and every edge has a successor. -/
theorem edge_holds (hp : ParOk p) (hK : 4 < p.K) (S : Sem p s) (U : List Nat) (hex : ∃ x y, S.Edge U x y)
    (hnext : ∀ w x, S.Edge U w x → ∃ y, S.Edge U x y) :
    ∀ cl ∈ p.edgeCl U, ∃ x ∈ cl, CodeLitHolds (S.tau U) x := by
  intro cl hcl
  have hK0 : 0 < p.K := by omega
  simp only [Par.edgeCl, List.mem_append, List.mem_flatMap, List.mem_map, List.mem_filter, decide_eq_true_eq,
    List.mem_singleton, Bool.and_eq_true, bne_iff_ne, ne_eq, List.mem_cons, List.not_mem_nil, or_false,
    mem_succ] at hcl
  rcases hcl with (hcl | hcl) | hcl
  · obtain ⟨x, ⟨hx, hxt⟩, y, ⟨hy, hyx, hk⟩, hcl⟩ := hcl
    have hx' := (mem_free.1 hx).1
    have hy' := (mem_free.1 hy).1
    by_cases hE : S.Edge U x y
    · rcases hcl with rfl | ⟨z, ⟨hz, hzx, hzy⟩, rfl⟩
      · exact ⟨p.oLit x y, by simp, (holds_o hp hK0 S U hx' hy' (Ne.symm hyx)).2 hE.2.2.2.1⟩
      · exact ⟨p.triLit x y z, by simp, (holds_tri S U ⟨hx', hy', (mem_free.1 hz).1, Ne.symm hyx, Ne.symm hzx,
          Ne.symm hzy⟩).2 (hE.2.2.2.2 z hz hzx hzy)⟩
    · have hn : CodeLitHolds (S.tau U) (-(p.eLit x y)) := by
        rw [holds_neg (eLit_ne x y), holds_e hp hK0 S U hx' hy']
        exact hE
      rcases hcl with rfl | ⟨z, -, rfl⟩
      · exact ⟨_, List.mem_cons_self, hn⟩
      · exact ⟨_, List.mem_cons_self, hn⟩
  · subst hcl
    obtain ⟨x, y, hE⟩ := hex
    have hx' := (mem_free.1 hE.1).1
    have hy' := (mem_free.1 hE.2.1).1
    have hn : 0 < p.n := by omega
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
      exact ⟨x % p.t, ⟨hE'.1, Nat.mod_lt _ hp.tpos⟩, _, edge_succ S hE', rfl⟩
    · exact (holds_e hp hK0 S U (mem_free.1 hE'.1).1 hy'').2 hE'
  · obtain ⟨x, ⟨hx, hxt⟩, w, ⟨hw, -, -⟩, rfl⟩ := hcl
    have hx' := (mem_free.1 hx).1
    have hw' := (mem_free.1 hw).1
    by_cases hE : S.Edge U w x
    · obtain ⟨y, hE'⟩ := hnext w x hE
      refine ⟨p.eLit x y, ?_, (holds_e hp hK0 S U hx' (mem_free.1 hE'.2.1).1).2 hE'⟩
      simp only [List.mem_cons, List.mem_map]
      exact Or.inr ⟨y, edge_succ S hE', rfl⟩
    · refine ⟨-(p.eLit w x), by simp, ?_⟩
      rw [holds_neg (eLit_ne w x), holds_e hp hK0 S U hw' hx']
      exact hE

theorem start_holds (hp : ParOk p) (hK : 0 < p.K) (S : Sem p s) (hst : ∃ w, S.Edge [] 0 w) :
    ∀ cl ∈ p.startCl, ∃ x ∈ cl, CodeLitHolds (S.tau []) x := by
  intro cl hcl
  rw [Par.startCl, List.mem_singleton] at hcl
  subst hcl
  obtain ⟨w, hE⟩ := hst
  refine ⟨p.eLit 0 w, ?_, (holds_e hp hK S [] (mem_free.1 hE.1).1 (mem_free.1 hE.2.1).1).2 hE⟩
  simp only [List.mem_map]
  refine ⟨w, mem_succ.2 ⟨?_, Ne.symm hE.2.2.1, edge_kn S hE⟩, rfl⟩
  rw [mem_rng]
  exact ⟨Nat.zero_le _, (mem_free.1 hE.2.1).1⟩

/-- The edges of a layer hold. -/
def Sem.Layer (S : Sem p s) (U L : List Nat) : Prop := ∀ e ∈ p.layerEdges L, S.Edge U e.1 e.2

theorem notLayer_holds (hp : ParOk p) (hK : 0 < p.K) (S : Sem p s) (U L : List Nat)
    (hlt : ∀ e ∈ p.layerEdges L, e.1 < p.n ∧ e.2 < p.n) (h : ¬S.Layer U L) :
    ∃ x ∈ p.notLayer L, CodeLitHolds (S.tau U) x := by
  refine Classical.byContradiction fun hn => h fun e he => Classical.byContradiction fun hE => hn ?_
  refine ⟨-(p.eLit e.1 e.2), List.mem_map.2 ⟨e, he, rfl⟩, ?_⟩
  rw [holds_neg (eLit_ne e.1 e.2), holds_e hp hK S U (hlt e he).1 (hlt e he).2]
  exact hE

theorem layerUnits_hold (S : Sem p s) (U U' L : List Nat) (h : S.Layer U L) :
    ∀ cl ∈ p.layerUnits U L, ∃ x ∈ cl, CodeLitHolds (S.tau U') x := by
  intro cl hcl
  simp only [Par.layerUnits, List.mem_flatMap, List.mem_map, List.mem_filter, Bool.and_eq_true, bne_iff_ne,
    ne_eq] at hcl
  obtain ⟨e, he, z, ⟨hz, hz1, hz2⟩, rfl⟩ := hcl
  obtain ⟨h1, h2, hne, -, h4⟩ := h e he
  exact ⟨_, List.mem_singleton.2 rfl, (holds_tri S U' ⟨(mem_free.1 h1).1, (mem_free.1 h2).1, (mem_free.1 hz).1, hne,
    Ne.symm hz1, Ne.symm hz2⟩).2 (h4 z hz hz1 hz2)⟩

/-- **A cover**: if the cover text is unsatisfiable and the other clauses hold, some layer of the list holds. -/
theorem layer_of_cover {bound : Nat} (hp : ParOk p) (hK : 0 < p.K) (S : Sem p s) (U : List Nat) (pre : List (List Int))
    (Ls : List (List Nat)) (hlt : ∀ L ∈ Ls, ∀ e ∈ p.layerEdges L, e.1 < p.n ∧ e.2 < p.n)
    (hpre : ∀ cl ∈ pre, ∃ x ∈ cl, CodeLitHolds (S.tau U) x)
    (h : TextUnsat (textT bound (pre ++ Ls.map p.notLayer))) : ∃ L ∈ Ls, S.Layer U L := by
  refine Classical.byContradiction fun hn => no_model_of_textT h (S.tau U) (tau_one S U) ?_
  intro cl hcl
  rw [List.mem_append] at hcl
  rcases hcl with hcl | hcl
  · exact hpre cl hcl
  · obtain ⟨L, hL, rfl⟩ := List.mem_map.1 hcl
    exact notLayer_holds hp hK S U L (hlt L hL) fun hl => hn ⟨L, hL, hl⟩

theorem layerEdges_lt (hp : ParOk p) (hm : 2 ≤ p.m) {L : List Nat} (h : ∀ x ∈ L, x < p.t) :
    ∀ e ∈ p.layerEdges L, e.1 < p.n ∧ e.2 < p.n := by
  have h2t : 2 * p.t ≤ p.n := by rw [hp.nt]; exact Nat.mul_le_mul_right _ hm
  have ht := hp.tpos
  intro e he
  simp only [Par.layerEdges, List.mem_map, List.mem_range] at he
  obtain ⟨i, hi, rfl⟩ := he
  have hhead : L.headD 0 < p.t := by
    cases L with
    | nil => exact ht
    | cons a L => exact h a (by simp)
  have hval : ∀ j, (L ++ [L.headD 0 + p.t]).getD j 0 < p.n := by
    intro j
    rw [List.getD_eq_getElem?_getD]
    cases hj : (L ++ [L.headD 0 + p.t])[j]? with
    | none => simp; omega
    | some v =>
      have hv := List.mem_of_getElem? hj
      rw [List.mem_append, List.mem_singleton] at hv
      rcases hv with hv | hv
      · have := h v hv
        simp; omega
      · simp; omega
  exact ⟨hval i, hval (i + 1)⟩

end Tri
