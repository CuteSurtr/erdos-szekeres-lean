import ErdosSzekeres.OrientationConvexity
import ErdosSzekeres.OrientationPackets
import ErdosSzekeres.LowerBound.Defs
import Mathlib.Util.AssertNoSorry
import Mathlib.Data.Finset.Sort

/-! A convex set splits into a cup and a cap at its leftmost and rightmost points.
A table bounding both chains therefore bounds the cardinality of the set. -/

namespace ErdosSzekeres.ConvexChains

open ErdosSzekeres ErdosSzekeres.LowerBound

noncomputable def turn (p q r : Point) : Bool := decide (0 < orient p q r)

private theorem middle_signs : ∀ a b c d v : Bool,
    PacketValid a b c d → QuadConvexSigns a b c d → b=v → c=v → a=v ∧ d=v := by decide

private theorem first_signs : ∀ a b c d v : Bool,
    QuadConvexSigns a b c d → a=v → b=v → c=v → d=v := by decide

private theorem ne_of_xlt {p q : Point} (h : p 0 < q 0) : p ≠ q :=
  fun eq => h.ne (congrArg (· 0) eq)

theorem orient_ordered {W : Finset Point} (gp : GeneralPosition W) {a b c : Point}
    (ha : a ∈ W) (hb : b ∈ W) (hc : c ∈ W) (ab : a 0 < b 0) (bc : b 0 < c 0) :
    orient a b c ≠ 0 :=
  (generalPosition_iff_orient_ne_zero W).1 gp a ha b hb c hc (ne_of_xlt ab)
    (ne_of_xlt (ab.trans bc)) (ne_of_xlt bc)

private theorem convex_signs {W : Finset Point} (gp : GeneralPosition W) (cvx : ConvexPosition W)
    {a b c d : Point} (ha : a ∈ W) (hb : b ∈ W) (hc : c ∈ W) (hd : d ∈ W)
    (ab : a 0 < b 0) (bc : b 0 < c 0) (cd : c 0 < d 0) :
    QuadConvexSigns (turn a b c) (turn a b d) (turn a c d) (turn b c d) := by
  classical
  apply (convexPosition_four_iff_signs a b c d (orient_ordered gp ha hb hc ab bc)
    (orient_ordered gp ha hb hd ab (bc.trans cd)) (orient_ordered gp ha hc hd (ab.trans bc) cd)
    (orient_ordered gp hb hc hd bc cd)).1
  exact cvx.mono (by simp [Finset.insert_subset_iff,ha,hb,hc,hd])

/-- The two endpoints belong to both chains. An interior point is classified
by the turn made with the two endpoints. -/
noncomputable def side (H : Finset Point) (h e : Point) (v : Bool) :=
  H.filter fun p => p=h ∨ p=e ∨ turn h p e=v

theorem on_side {H h e v p} : p ∈ side H h e v ↔ p ∈ H ∧ (p=h ∨ p=e ∨ turn h p e=v) :=
  Finset.mem_filter

theorem side_subset (H h e v) : side H h e v ⊆ H := Finset.filter_subset _ _

theorem chain_turns {H : Finset Point} (gp : GeneralPosition H) (dx : DistinctX H)
    (cvx : ConvexPosition H) {h e : Point} (hh : h ∈ H) (he : e ∈ H)
    (left : ∀ p ∈ H, h 0 ≤ p 0) (right : ∀ p ∈ H, p 0 ≤ e 0) (v : Bool) :
    ∀ p ∈ side H h e v, ∀ q ∈ side H h e v, ∀ r ∈ side H h e v,
      p 0 < q 0 → q 0 < r 0 → turn p q r = v := by
  intro p ps q qs r rs pq qr
  have lh {u : Point} (hu : u ∈ H) (neq : u ≠ h) : h 0 < u 0 :=
    lt_of_le_of_ne (left u hu) (fun z => neq (dx hu hh z.symm))
  have rh {u : Point} (hu : u ∈ H) (neq : u ≠ e) : u 0 < e 0 :=
    lt_of_le_of_ne (right u hu) (fun z => neq (dx hu he z))
  have mid {u : Point} (hs : u ∈ side H h e v) (lo : h 0 < u 0) (hi : u 0 < e 0) :
      turn h u e = v := ((on_side.mp hs).2.resolve_left (ne_of_xlt lo).symm).resolve_left (ne_of_xlt hi)
  have pair {u z : Point} (us : u ∈ side H h e v) (zs : z ∈ side H h e v)
      (lo : h 0 < u 0) (uz : u 0 < z 0) (hi : z 0 < e 0) : turn h u z = v ∧ turn u z e = v :=
    middle_signs _ _ _ _ _ (packetValid_of_xordered _ _ _ _ lo uz hi)
      (convex_signs gp cvx hh (on_side.mp us).1 (on_side.mp zs).1 he lo uz hi)
      (mid us lo (uz.trans hi)) (mid zs (lo.trans uz) hi)
  have pm := (on_side.mp ps).1
  have qm := (on_side.mp qs).1
  have rm := (on_side.mp rs).1
  have hq := (left p pm).trans_lt pq
  have qe := qr.trans_le (right r rm)
  by_cases ph : p=h
  · subst p
    by_cases re : r=e
    · subst r; exact mid qs pq qr
    · exact (pair qs rs pq qr (rh rm re)).1
  · have hp := lh pm ph
    by_cases re : r=e
    · subst r; exact (pair ps qs hp pq qr).2
    · have re' := rh rm re
      exact first_signs _ _ _ _ _ (convex_signs gp cvx hh pm qm rm hp pq qr)
        (pair ps qs hp pq qe).1 (pair ps rs hp (pq.trans qr) re').1 (pair qs rs hq qr re').1

theorem split_chains {H : Finset Point} (gp : GeneralPosition H) (dx : DistinctX H)
    (cvx : ConvexPosition H) {h e : Point} (hh : h ∈ H) (he : e ∈ H) (ne : h ≠ e)
    (left : ∀ p ∈ H, h 0 ≤ p 0) (right : ∀ p ∈ H, p 0 ≤ e 0) :
    IsChain 1 (side H h e true) ∧ IsChain (-1) (side H h e false) ∧
    H.card + 2 ≤ (side H h e true).card + (side H h e false).card := by
  classical
  refine ⟨?_,?_,?_⟩
  · intro p hp q hq r hr pq qr
    have s := chain_turns gp dx cvx hh he left right true p hp q hq r hr pq qr
    simpa [turn] using s
  · intro p hp q hq r hr pq qr
    have s := chain_turns gp dx cvx hh he left right false p hp q hq r hr pq qr
    have no : ¬0 < orient p q r := by simpa [turn] using s
    have nonzero := orient_ordered gp (on_side.mp hp).1 (on_side.mp hq).1 (on_side.mp hr).1 pq qr
    simpa only [neg_one_mul,Left.neg_pos_iff] using lt_of_le_of_ne (le_of_not_gt no) nonzero
  · let L := side H h e true
    let U := side H h e false
    have cover : L ∪ U = H := by
      ext p
      constructor
      · intro mem; exact (Finset.mem_union.mp mem).elim (fun a => (on_side.mp a).1) (fun b => (on_side.mp b).1)
      · intro mem
        cases sign : turn h p e with
        | false => exact Finset.mem_union_right _ (on_side.mpr ⟨mem,Or.inr (Or.inr sign)⟩)
        | true => exact Finset.mem_union_left _ (on_side.mpr ⟨mem,Or.inr (Or.inr sign)⟩)
    have hside (b : Bool) : h ∈ side H h e b := on_side.mpr ⟨hh,Or.inl rfl⟩
    have eside (b : Bool) : e ∈ side H h e b := on_side.mpr ⟨he,Or.inr (Or.inl rfl)⟩
    have sub : ({h,e} : Finset Point) ⊆ L ∩ U := by
      simp only [Finset.insert_subset_iff,Finset.singleton_subset_iff]
      exact ⟨Finset.mem_inter.mpr ⟨hside _,hside _⟩,Finset.mem_inter.mpr ⟨eside _,eside _⟩⟩
    have size := Finset.card_le_card sub
    rw [Finset.card_pair ne] at size
    have counts := Finset.card_union_add_card_inter L U
    rw [cover] at counts
    change H.card+2 ≤ L.card+U.card
    omega


structure Bounds {n : Nat} (sign : Fin n → Fin n → Fin n → Bool) (limit : Nat) where
  height : Bool → Fin n → Fin n → Fin n → Nat
  endpoint : Bool → Fin n → Fin n → Nat
  pair : ∀ v h j, h < j → 2 ≤ height v h h j
  step : ∀ h i j k, h ≤ i → i < j → j < k → ∀ v, sign i j k=v →
    0 < height v h i j → height v h i j+1 ≤ height v h j k
  finish : ∀ h i j, h ≤ i → i < j → ∀ v, height v h i j ≤ endpoint v h j
  total : ∀ h e, h < e → endpoint true h e + endpoint false h e ≤ limit+2

theorem chain_length {n m limit : Nat} {sign : Fin n → Fin n → Fin n → Bool} (data : Bounds sign limit)
    {v : Bool} (f : Fin (m+2) → Fin n) (inc : StrictMono f)
    (turns : ∀ i j k, i < j → j < k → sign (f i) (f j) (f k)=v) :
    m+2 ≤ data.endpoint v (f 0) (f ⟨m+1,by omega⟩) := by
  have count (j : Nat) (hj : j ≤ m) :
      j+2 ≤ data.height v (f 0) (f ⟨j,by omega⟩) (f ⟨j+1,by omega⟩) := by
    induction j with
    | zero => exact data.pair v _ _ (inc (by change 0 < 0+1; omega))
    | succ j ih =>
      have prev := ih (show j ≤ m by omega)
      let a : Fin (m+2) := ⟨j,by omega⟩
      let b : Fin (m+2) := ⟨j+1,by omega⟩
      let c : Fin (m+2) := ⟨j+2,by omega⟩
      have ab : a < b := by change j < j+1; omega
      have bc : b < c := by change j+1 < j+2; omega
      have pos : 0 < data.height v (f 0) (f a) (f b) := lt_of_lt_of_le (by omega : 0 < j+2) prev
      have jump := data.step (f 0) (f a) (f b) (f c) (inc.monotone (Fin.zero_le a)) (inc ab) (inc bc)
        v (turns a b c ab bc) pos
      exact (Nat.add_le_add_right prev 1).trans jump
  let a : Fin (m+2) := ⟨m,by omega⟩
  let b : Fin (m+2) := ⟨m+1,by omega⟩
  exact (count m le_rfl).trans (data.finish (f 0) (f a) (f b) (inc.monotone (Fin.zero_le _))
    (inc (by change m < m+1;omega)) v)

private theorem finset_chain {n limit : Nat} {sign : Fin n → Fin n → Fin n → Bool} (data : Bounds sign limit)
    {C : Finset (Fin n)} {h e : Fin n} (hh : h ∈ C) (he : e ∈ C) (ne : h ≠ e)
    (low : ∀ i ∈ C, h ≤ i) (high : ∀ i ∈ C, i ≤ e) (v : Bool)
    (turns : ∀ i ∈ C, ∀ j ∈ C, ∀ k ∈ C, i < j → j < k → sign i j k=v) :
    C.card ≤ data.endpoint v h e := by
  have two : 2 ≤ C.card := by
    have sub : ({h,e} : Finset (Fin n)) ⊆ C := by simp [Finset.insert_subset_iff,hh,he]
    simpa [ne] using Finset.card_le_card sub
  let m := C.card-2
  have size : C.card=m+2 := by dsimp [m];omega
  let f := C.orderEmbOfFin size
  have covers (i : Fin n) (hi : i ∈ C) : ∃ j, f j=i := by
    have range := (Finset.range_orderEmbOfFin C size)
    exact (Set.ext_iff.mp range i).2 hi
  obtain ⟨j,hj⟩ := covers h hh
  obtain ⟨k,hk⟩ := covers e he
  have first : f 0=h := le_antisymm ((f.monotone (Fin.zero_le j)).trans_eq hj) (low _ (C.orderEmbOfFin_mem size _))
  let last : Fin (m+2) := ⟨m+1,by omega⟩
  have last' : k ≤ last := by change k.val ≤ m+1;omega
  have final' : f last=e := le_antisymm (high _ (C.orderEmbOfFin_mem size _)) (hk ▸ f.monotone last')
  have len := chain_length data f f.strictMono (v:=v)
    (fun i j k ij jk ↦ turns _ (C.orderEmbOfFin_mem size i) _ (C.orderEmbOfFin_mem size j) _ (C.orderEmbOfFin_mem size k) (f.strictMono ij) (f.strictMono jk))
  change m+2 ≤ data.endpoint v (f 0) (f last) at len
  rwa [first,final',←size] at len

/-- A checked table of chain heights bounds every convex subset of the real points. -/
theorem convex_upper {n limit : Nat} {P : Fin n → Point} {sign : Fin n → Fin n → Fin n → Bool}
    (data : Bounds sign limit) (atLeast : 2 ≤ limit) (xs : StrictMono fun i ↦ P i 0)
    (gp : GeneralPosition (Finset.univ.image P))
    (orientations : ∀ i j k, i < j → j < k → turn (P i) (P j) (P k)=sign i j k) :
    ConvexBound limit (Finset.univ.image P) := by
  classical
  intro H sub cvx
  by_cases few : H.card ≤ 1
  · omega
  have inj : Function.Injective P := fun i j eq ↦ xs.injective (congrArg (fun p : Point ↦ p 0) eq)
  let indices := fun U : Finset Point ↦ Finset.univ.filter (fun i : Fin n ↦ P i ∈ U)
  have member {U : Finset Point} {i : Fin n} : i ∈ indices U ↔ P i ∈ U := by simp [indices]
  have covered {U : Finset Point} (inc : U ⊆ Finset.univ.image P) : (indices U).image P=U := by
    ext u
    constructor
    · intro hu
      obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hu
      exact member.mp hi
    · intro hu
      obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp (inc hu)
      exact Finset.mem_image.mpr ⟨i,member.mpr hu,rfl⟩
  have card {U : Finset Point} (inc : U ⊆ Finset.univ.image P) : (indices U).card=U.card := by
    rw [← Finset.card_image_of_injective (indices U) inj,covered inc]
  let I := indices H
  have many : 1 < I.card := by rw [show I.card=H.card from card sub];omega
  have nonempty := Finset.card_pos.mp (by omega : 0 < I.card)
  let h := I.min' nonempty
  let e := I.max' nonempty
  have hh : h ∈ I := I.min'_mem _
  have he : e ∈ I := I.max'_mem _
  have low (i) (hi : i ∈ I) : h ≤ i := I.min'_le _ hi
  have high (i) (hi : i ∈ I) : i ≤ e := I.le_max' _ hi
  have ne : h < e := by
    by_contra! no
    have bound : I.card ≤ 1 := Finset.card_le_one.mpr (fun i hi j hj ↦
      le_antisymm ((high i hi).trans (no.trans (low j hj))) ((high j hj).trans (no.trans (low i hi))))
    omega
  have atH : P h ∈ H := member.mp hh
  have atE : P e ∈ H := member.mp he
  have left : ∀ p ∈ H, P h 0 ≤ p 0 := by
    intro p hp
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp (sub hp)
    exact xs.monotone (low _ (member.mpr hp))
  have right : ∀ p ∈ H, p 0 ≤ P e 0 := by
    intro p hp
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp (sub hp)
    exact xs.monotone (high _ (member.mpr hp))
  have dx : DistinctX H := by
    intro u hu v hv eq
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp (sub hu)
    obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp (sub hv)
    exact congrArg P (xs.injective eq)
  have partition := (split_chains (gp.mono sub) dx cvx atH atE (fun eq ↦ ne.ne (inj eq)) left right).2.2
  have half (v : Bool) : (side H (P h) (P e) v).card ≤ data.endpoint v h e := by
    let U := side H (P h) (P e) v
    have incl : U ⊆ H := side_subset ..
    have inside {i : Fin n} (hi : i ∈ indices U) : i ∈ I := member.mpr (incl (member.mp hi))
    have hs : h ∈ indices U := member.mpr (on_side.mpr ⟨atH,Or.inl rfl⟩)
    have es : e ∈ indices U := member.mpr (on_side.mpr ⟨atE,Or.inr (Or.inl rfl)⟩)
    have turns := chain_turns (gp.mono sub) dx cvx atH atE left right v
    have cap := finset_chain data hs es ne.ne (fun i hi ↦ low i (inside hi)) (fun i hi ↦ high i (inside hi))
      v (fun i hi j hj k hk ij jk ↦ (orientations i j k ij jk).symm.trans
        (turns _ (member.mp hi) _ (member.mp hj) _ (member.mp hk) (xs ij) (xs jk)))
    rw [card (incl.trans sub)] at cap
    exact cap
  have bound := data.total h e ne
  have yes := half true
  have no := half false
  omega

end ErdosSzekeres.ConvexChains
