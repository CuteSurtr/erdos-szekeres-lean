import Es7NearMiss.Chain

/-!
# What a successful check says about the translated points

`check_sound`: the facts about the list of translated points that the geometric part uses.
This file uses the core library of Lean only.
-/

namespace NearMiss

/-! ## Lists -/

theorem eqL_sound : ∀ l k : List NP, eqL l k = true → l = k
  | [], [], _ => rfl
  | [], _ :: _, h => by simp [eqL] at h
  | _ :: _, [], h => by simp [eqL] at h
  | a :: l, b :: k, h => by
    unfold eqL at h
    rw [Bool.and_eq_true, eqp_iff] at h
    rw [h.1, eqL_sound l k h.2]

theorem ins_perm (a : NP) : ∀ l : List NP, (ins a l).Perm (a :: l)
  | [] => List.Perm.refl _
  | b :: l => by
    unfold ins
    cases above b a
    · exact ((ins_perm a l).cons b).trans (List.Perm.swap a b l)
    · exact List.Perm.refl _

theorem isort_perm : ∀ l : List NP, (isort l).Perm l
  | [] => List.Perm.refl _
  | a :: l => (ins_perm a (isort l)).trans ((isort_perm l).cons a)

theorem nodupP_sound : ∀ l : List NP, nodupP l = true → l.Nodup
  | [], _ => List.nodup_nil
  | a :: l, h => by
    unfold nodupP at h
    rw [Bool.and_eq_true, List.all_eq_true] at h
    refine List.nodup_cons.mpr ⟨fun ha => ?_, nodupP_sound l h.2⟩
    have h1 := h.1 a ha
    rw [Bool.not_eq_true', eqp_false] at h1
    exact h1 rfl

/-! ## Strict supporting lines of a polygon -/

theorem supp_iff (a p b r : NP) : supp a p b r = true ↔ 0 < oz a p r + oz p b r := by
  rw [oz_eq, oz_eq]
  unfold supp
  rw [Nat.blt_eq]
  change (a.2 * p.1 + p.2 * r.1 + r.2 * a.1 + (p.2 * b.1 + b.2 * r.1 + r.2 * p.1) <
    a.1 * p.2 + p.1 * r.2 + r.1 * a.2 + (p.1 * b.2 + b.1 * r.2 + r.1 * p.2)) ↔ _
  omega

theorem mem_triples : ∀ (l : List NP) (a z v : NP), v ∈ l → ∃ t ∈ triples l a z, t.2.1 = v
  | [], _, _, v, hv => by simp at hv
  | [p], a, z, v, hv => ⟨(a, p, z), by simp [triples], (List.mem_singleton.mp hv).symm⟩
  | p :: q :: l, a, z, v, hv => by
    unfold triples
    rcases List.mem_cons.mp hv with rfl | hv
    · exact ⟨(a, v, q), by simp, rfl⟩
    · obtain ⟨t, ht, htv⟩ := mem_triples (q :: l) p z v hv
      exact ⟨t, List.mem_cons_of_mem _ ht, htv⟩

theorem convexOK_sound {H : List NP} (h : convexOK H = true) :
    ∀ v ∈ H, ∃ a b : NP, ∀ r ∈ H, r ≠ v → 0 < oz a v r + oz v b r := by
  intro v hv
  cases H with
  | nil => simp at hv
  | cons x l =>
    unfold convexOK at h
    obtain ⟨t, ht, htv⟩ := mem_triples (x :: l) ((x :: l).getLastD x) x v hv
    have h1 := (List.all_eq_true.mp ((List.all_eq_true.mp h) t ht))
    refine ⟨t.1, t.2.2, fun r hr hrv => ?_⟩
    have h2 := h1 r hr
    rw [Bool.or_eq_true, eqp_iff, htv, supp_iff] at h2
    exact h2.resolve_left hrv

structure PolyFacts (L H : List NP) : Prop where
  size : H.length = 7
  nodup : H.Nodup
  mem : ∀ v ∈ H, v ∈ L
  support : ∀ v ∈ H, ∃ a b : NP, ∀ r ∈ H, r ≠ v → 0 < oz a v r + oz v b r

theorem polyOK_sound {L H : List NP} (h : polyOK L H = true) : PolyFacts L H := by
  unfold polyOK at h
  rw [Bool.and_eq_true, Bool.and_eq_true, Bool.and_eq_true, Nat.beq_eq] at h
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
  refine ⟨h1, nodupP_sound H h2, fun v hv => ?_, convexOK_sound h4⟩
  obtain ⟨u, hu, huv⟩ := List.any_eq_true.mp ((List.all_eq_true.mp h3) v hv)
  rw [eqp_iff] at huv
  rw [huv]
  exact hu

theorem distinctPolys_sound : ∀ Hs : List (List NP), distinctPolys Hs = true →
    Hs.Pairwise fun H K => ∃ v ∈ H, v ∉ K
  | [], _ => List.Pairwise.nil
  | H :: Hs, h => by
    unfold distinctPolys at h
    rw [Bool.and_eq_true, List.all_eq_true] at h
    refine List.Pairwise.cons (fun K hK => ?_) (distinctPolys_sound Hs h.2)
    obtain ⟨v, hv, hvK⟩ := List.any_eq_true.mp (h.1 K hK)
    refine ⟨v, hv, fun hmem => ?_⟩
    have h1 := (List.all_eq_true.mp hvK) v hmem
    rw [Bool.not_eq_true', eqp_false] at h1
    exact h1 rfl

/-! ## The whole check -/

/-- What the geometric part uses. -/
structure CheckFacts (r : Record) (a : Aux) : Prop where
  rows : ∀ q ∈ r.rows, q.1.natAbs ≤ a.s ∧ q.2.natAbs ≤ a.s
  perm : a.L.Perm (r.rows.map (shiftPt a.s))
  nodup : a.L.Nodup
  comp : Comparable a.L
  index : ∀ h ∈ r.polys, ∀ i ∈ h, i < r.rows.length
  polys : ∀ H ∈ polyPts (r.rows.map (shiftPt a.s)) r.polys, PolyFacts a.L H
  distinct : (polyPts (r.rows.map (shiftPt a.s)) r.polys).Pairwise fun H K => ∃ v ∈ H, v ∉ K
  complete : ∀ T : List NP, T.Nodup → (∀ x ∈ T, x ∈ a.L) → ConvexSigns T → T.length = 7 →
    ∃ H ∈ polyPts (r.rows.map (shiftPt a.s)) r.polys, ∀ v ∈ H, v ∈ T

theorem okRow_sound {s : Nat} {q : Int × Int} (h : okRow s q = true) :
    q.1.natAbs ≤ s ∧ q.2.natAbs ≤ s := by
  unfold okRow at h
  rw [Bool.and_eq_true, Nat.ble_eq, Nat.ble_eq] at h
  exact h

theorem shiftPt_le {s : Nat} {q : Int × Int} (h : q.1.natAbs ≤ s ∧ q.2.natAbs ≤ s) :
    (shiftPt s q).1 ≤ 2 * s ∧ (shiftPt s q).2 ≤ 2 * s := by
  unfold shiftPt
  dsimp only
  omega

theorem check_sound {r : Record} {a : Aux} (h : check r a = true) : CheckFacts r a := by
  unfold check at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨hrows, hsort, hidx, ⟨hbound, hlen⟩, hpoly, hdist, hcore⟩ := h
  have hrows' : ∀ q ∈ r.rows, q.1.natAbs ≤ a.s ∧ q.2.natAbs ≤ a.s := fun q hq =>
    okRow_sound ((List.all_eq_true.mp hrows) q hq)
  have hsort' := eqL_sound _ _ hsort
  have hperm : a.L.Perm (r.rows.map (shiftPt a.s)) := hsort' ▸ isort_perm _
  have hL : ∀ x ∈ a.L, x.1 ≤ 2 * a.s ∧ x.2 ≤ 2 * a.s := by
    intro x hx
    obtain ⟨q, hq, rfl⟩ := List.mem_map.mp (hperm.mem_iff.mp hx)
    exact shiftPt_le (hrows' q hq)
  rw [Nat.blt_eq] at hbound hlen
  have hM : 3 * (2 * a.s * (2 * a.s)) < 2 ^ a.m := by
    have e : 3 * (2 * a.s * (2 * a.s)) = 12 * (a.s * a.s) := by grind
    rw [e]; exact hbound
  have hleft : ∀ b ∈ a.L, ∀ c ∈ a.L,
      leftMask (pkMap (2 ^ (a.m + 1)) (fun _ => 1) a.L)
        (pkMap (2 ^ (a.m + 1)) (fun _ => 2 ^ a.m) a.L) (2 ^ a.m - 1)
        (pkMap (2 ^ (a.m + 1)) (fun _ => 2 ^ a.m - 1) a.L) (pkMap (2 ^ (a.m + 1)) Prod.fst a.L)
        (pkMap (2 ^ (a.m + 1)) Prod.snd a.L) c b = maskOf (fun x => opos b c x) a.L :=
    fun b hb c hc => leftMask_eq hlen hM hL (hL b hb) (hL c hc)
  have hcols : a.L.map (col (2 ^ (a.m + 1))
      (pkMap (2 ^ (a.m + 1)) (fun _ => 1) a.L)
      (pkMap (2 ^ (a.m + 1)) (fun _ => 2 ^ a.m) a.L) (2 ^ a.m - 1)
      (pkMap (2 ^ (a.m + 1)) (fun _ => 2 ^ a.m - 1) a.L)
      (pkMap (2 ^ (a.m + 1)) Prod.fst a.L)
      (pkMap (2 ^ (a.m + 1)) Prod.snd a.L) a.L) = a.L.map (colM a.m a.L) := by
    apply List.map_congr_left
    intro c hc
    exact pkMap_congr _ fun b hb => hleft b hb c hc
  unfold core at hcore
  rw [Bool.and_eq_true, hcols] at hcore
  obtain ⟨hgp, hruns⟩ := hcore
  obtain ⟨hnodup, hcomp⟩ := comparable_of_gp (gp_sound hleft a.L (fun x hx => hx) hgp)
  refine ⟨hrows', hperm, hnodup, hcomp, ?_, ?_, distinctPolys_sound _ hdist, ?_⟩
  · intro p hp i hi
    have h1 := (List.all_eq_true.mp ((List.all_eq_true.mp hidx) p hp)) i hi
    rw [Nat.blt_eq] at h1
    exact h1
  · intro H hH
    exact polyOK_sound ((List.all_eq_true.mp hpoly) H hH)
  · intro T hnd hTL hconv hcard
    have hne : T ≠ [] := by rintro rfl; simp at hcard
    obtain ⟨p, hpT, hbot⟩ := exists_bottom T hne
    exact runs_sound hlen hcomp _ a.L [] rfl hruns T hnd hTL hconv hcard p (hTL p hpT) hpT hbot

end NearMiss
