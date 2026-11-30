import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Image
import Mathlib.Data.List.Nodup
import Mathlib.Data.Nat.Bitwise
import Mathlib.Tactic.IntervalCases
import Mathlib.Util.AssertNoSorry

/-! Triples in which every point of a set lies, which meet a six-point core twice, and which satisfy the
exchange rule of minimal obstructions. A short finite certificate shows that there are at most ten points. -/

namespace OmissionSearch

variable {α : Type*} [DecidableEq α]

/-- `T` is the family of omissions. The last field is all that is used about the nonconvex quadruples `q`:
for a pair `a, b` and another point `u`, some quadruple contains `u`, avoids `a` and `b`, and meets every omission. -/
structure Covering (W C : Finset α) (T : Finset α → Prop) : Prop where
  core : C ⊆ W
  six : C.card = 6
  three : ∀ t, T t → t.card = 3
  inside : ∀ t, T t → t ⊆ W
  meets : ∀ t, T t → 2 ≤ (C ∩ t).card
  cover : ∀ a ∈ W, ∃ t, T t ∧ a ∈ t
  exchange : ∀ a ∈ W, ∀ b ∈ W, a ≠ b → ∀ u ∈ W, u ≠ a → u ≠ b →
    ∃ q : Finset α, q.card = 4 ∧ u ∈ q ∧ a ∉ q ∧ b ∉ q ∧ ∀ t, T t → ∃ z ∈ t, z ∈ q

/-- Labels below `N` name different points, the labels 0 to 5 name the core. -/
structure Labelling (W C : Finset α) (N : ℕ) (f : ℕ → α) : Prop where
  inj : ∀ i < N, ∀ j < N, f i = f j → i = j
  mem : ∀ i < N, f i ∈ W
  front : ∀ i < 6, f i ∈ C
  back : ∀ i < N, 6 ≤ i → f i ∉ C

/-- Three labels. -/
abbrev Tri := ℕ × ℕ × ℕ

def image (f : ℕ → α) (t : Tri) : Finset α := {f t.1,f t.2.1,f t.2.2}

def Refuted (W C : Finset α) (T : Finset α → Prop) (N : ℕ) (F : List Tri) : Prop :=
  ∀ f, Labelling W C N f → (∀ t ∈ F, T (image f t)) → False

/-! ### The search for quadruples, on bit masks -/

def bit (i : ℕ) : ℕ := Nat.pow 2 i
def bits (t : Tri) : ℕ := Nat.lor (bit t.1) (Nat.lor (bit t.2.1) (bit t.2.2))
def clear (x y : ℕ) : Bool := Nat.beq (Nat.land x y) 0

/-- Is there a set containing `q`, with at most `k` further labels, avoiding `A`, and meeting all triples of `F`? -/
def hit (A : ℕ) (F : List Tri) : ℕ → ℕ → Bool
  | 0, q => F.all fun t => !clear q (bits t)
  | k+1, q => match F.find? (fun t => clear q (bits t)) with
    | none => true
    | some t => (clear A (bit t.1) && hit A F k (Nat.lor q (bit t.1))) ||
        ((clear A (bit t.2.1) && hit A F k (Nat.lor q (bit t.2.1))) ||
          (clear A (bit t.2.2) && hit A F k (Nat.lor q (bit t.2.2))))

theorem beq_true (x y : ℕ) : Nat.beq x y = true ↔ x = y := by rw [Nat.beq_eq]

theorem beq_false (x y : ℕ) : Nat.beq x y = false ↔ x ≠ y := by
  rw [← Bool.not_eq_true,beq_true]

theorem test_bit (i j : ℕ) : (bit i).testBit j = decide (i = j) := Nat.testBit_two_pow

theorem test_bits (t : Tri) (j : ℕ) : (bits t).testBit j = true ↔ j = t.1 ∨ j = t.2.1 ∨ j = t.2.2 := by
  simp only [bits]
  rw [show Nat.lor (bit t.1) (Nat.lor (bit t.2.1) (bit t.2.2)) = bit t.1 ||| (bit t.2.1 ||| bit t.2.2) from rfl]
  simp only [Nat.testBit_or,test_bit,Bool.or_eq_true,decide_eq_true_eq]
  constructor <;> (rintro (h | h | h) <;> simp [h])

theorem clear_iff (x y : ℕ) : clear x y = true ↔ ∀ j, x.testBit j = true → y.testBit j = true → False := by
  unfold clear
  rw [beq_true,show Nat.land x y = x &&& y from rfl]
  constructor
  · intro h j hx hy
    have : (x &&& y).testBit j = true := by rw [Nat.testBit_and,hx,hy]; rfl
    rw [h] at this
    simp at this
  · intro h
    apply Nat.eq_of_testBit_eq
    intro j
    rw [Nat.testBit_and,Nat.zero_testBit]
    cases hx : x.testBit j with
    | false => rfl
    | true =>
      cases hy : y.testBit j with
      | false => rfl
      | true => exact False.elim (h j hx hy)

theorem mem_image {f : ℕ → α} {t : Tri} {z : α} : z ∈ image f t ↔ ∃ i, (bits t).testBit i = true ∧ f i = z := by
  simp only [image,Finset.mem_insert,Finset.mem_singleton,test_bits]
  constructor
  · rintro (rfl | rfl | rfl)
    · exact ⟨_,Or.inl rfl,rfl⟩
    · exact ⟨_,Or.inr (Or.inl rfl),rfl⟩
    · exact ⟨_,Or.inr (Or.inr rfl),rfl⟩
  · rintro ⟨i,rfl | rfl | rfl,rfl⟩ <;> simp

def labels (t : Tri) (N : ℕ) : Bool := Nat.blt t.1 N && (Nat.blt t.2.1 N && Nat.blt t.2.2 N)

theorem labels_bits {t : Tri} {N i : ℕ} (h : labels t N = true) (hi : (bits t).testBit i = true) : i < N := by
  simp only [labels,Bool.and_eq_true,Nat.blt_eq] at h
  rcases (test_bits t i).mp hi with rfl | rfl | rfl
  · exact h.1
  · exact h.2.1
  · exact h.2.2

/-- The points named by a mask. -/
def named (f : ℕ → α) (N q : ℕ) : Finset α := ((Finset.range N).filter (fun i => q.testBit i = true)).image f

theorem mem_named {f : ℕ → α} {N q : ℕ} {z : α} : z ∈ named f N q ↔ ∃ i < N, q.testBit i = true ∧ f i = z := by
  simp only [named,Finset.mem_image,Finset.mem_filter,Finset.mem_range]
  constructor
  · rintro ⟨i,⟨h,b⟩,e⟩; exact ⟨i,h,b,e⟩
  · rintro ⟨i,h,b,e⟩; exact ⟨i,⟨h,b⟩,e⟩

theorem hit_complete {W C : Finset α} {N : ℕ} {f : ℕ → α} (lab : Labelling W C N f) {F : List Tri}
    (low : ∀ t ∈ F, labels t N = true) {A : ℕ} {Q : Finset α} (away : ∀ i < N, A.testBit i = true → f i ∉ Q)
    (meet : ∀ t ∈ F, ∃ z ∈ image f t, z ∈ Q) (k : ℕ) (q : ℕ) (count : (Q \ named f N q).card ≤ k) :
    hit A F k q = true := by
  have label {t : Tri} (ht : t ∈ F) : ∃ i < N, (bits t).testBit i = true ∧ f i ∈ Q := by
    obtain ⟨z,hz,zQ⟩ := meet t ht
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hz
    exact ⟨i,labels_bits (low t ht) hi,hi,zQ⟩
  induction k generalizing q with
  | zero =>
    have sub : Q ⊆ named f N q := Finset.sdiff_eq_empty_iff_subset.mp (Finset.card_eq_zero.mp (Nat.le_zero.mp count))
    simp only [hit,List.all_eq_true]
    intro t ht
    obtain ⟨i,lt,bi,iQ⟩ := label ht
    obtain ⟨j,jlt,bj,e⟩ := mem_named.mp (sub iQ)
    have same := lab.inj j jlt i lt e
    subst same
    rw [Bool.not_eq_true',← Bool.not_eq_true,clear_iff]
    exact fun h => h j bj bi
  | succ k ih =>
    simp only [hit]
    split
    · rfl
    · next t found =>
      have ht := List.mem_of_find?_eq_some found
      have free : clear q (bits t) = true := by simpa using List.find?_some found
      obtain ⟨i,lt,bi,iQ⟩ := label ht
      have iq : q.testBit i ≠ true := fun h => (clear_iff _ _).mp free i h bi
      have ok : clear A (bit i) = true := by
        rw [clear_iff]
        intro j ja jb
        rw [test_bit,decide_eq_true_eq] at jb
        subst jb
        exact away i lt ja iQ
      have go : hit A F k (Nat.lor q (bit i)) = true := by
        apply ih
        have fresh : f i ∈ Q \ named f N q := by
          refine Finset.mem_sdiff.mpr ⟨iQ,fun h => ?_⟩
          obtain ⟨j,jlt,bj,e⟩ := mem_named.mp h
          exact iq (lab.inj j jlt i lt e ▸ bj)
        have sub : Q \ named f N (Nat.lor q (bit i)) ⊆ (Q \ named f N q).erase (f i) := by
          intro z hz
          obtain ⟨zQ,zo⟩ := Finset.mem_sdiff.mp hz
          refine Finset.mem_erase.mpr ⟨?_,Finset.mem_sdiff.mpr ⟨zQ,fun h => ?_⟩⟩
          · rintro rfl
            apply zo
            refine mem_named.mpr ⟨i,lt,?_,rfl⟩
            rw [show Nat.lor q (bit i) = q ||| bit i from rfl,Nat.testBit_or,test_bit]
            simp
          · obtain ⟨j,jlt,bj,e⟩ := mem_named.mp h
            apply zo
            refine mem_named.mpr ⟨j,jlt,?_,e⟩
            rw [show Nat.lor q (bit i) = q ||| bit i from rfl,Nat.testBit_or,bj]
            simp
        have c := Finset.card_le_card sub
        rw [Finset.card_erase_of_mem fresh] at c
        have := Finset.card_pos.mpr ⟨_,fresh⟩
        omega
      rcases (test_bits t i).mp bi with e | e | e
      · rw [← e,ok,go]; rfl
      · rw [← e,ok,go]; simp
      · rw [← e,ok,go]; simp

/-! ### Certificates -/

def cut (N : ℕ) (F : List Tri) (a b u : ℕ) : Bool :=
  Nat.blt a N && (Nat.blt b N && (Nat.blt u N && (!Nat.beq a b && (!Nat.beq u a && (!Nat.beq u b &&
    !hit (Nat.lor (bit a) (bit b)) F 3 (bit u))))))

theorem refuted_of_cut {W C : Finset α} {T : Finset α → Prop} (cov : Covering W C T) {N : ℕ} {F : List Tri}
    (low : ∀ t ∈ F, labels t N = true) {a b u : ℕ} (ok : cut N F a b u = true) : Refuted W C T N F := by
  intro f lab hold
  simp only [cut,Bool.and_eq_true,Nat.blt_eq,Bool.not_eq_true',beq_false] at ok
  obtain ⟨ha,hb,hu,ab,ua,ub,none⟩ := ok
  have ne {i j : ℕ} (hi : i < N) (hj : j < N) (h : i ≠ j) : f i ≠ f j := fun e => h (lab.inj i hi j hj e)
  obtain ⟨q,four,uq,aq,bq,meet⟩ := cov.exchange _ (lab.mem a ha) _ (lab.mem b hb) (ne ha hb ab) _ (lab.mem u hu)
    (ne hu ha ua) (ne hu hb ub)
  have yes : hit (Nat.lor (bit a) (bit b)) F 3 (bit u) = true := by
    apply hit_complete lab low (Q := q)
    · intro i hi bi
      rw [show Nat.lor (bit a) (bit b) = bit a ||| bit b from rfl,Nat.testBit_or,test_bit,test_bit,
        Bool.or_eq_true,decide_eq_true_eq,decide_eq_true_eq] at bi
      rcases bi with rfl | rfl
      · exact aq
      · exact bq
    · intro t ht
      exact meet _ (hold t ht)
    · have mem : f u ∈ named f N (bit u) := mem_named.mpr ⟨u,hu,by rw [test_bit]; simp,rfl⟩
      have sub : q \ named f N (bit u) ⊆ q.erase (f u) := by
        intro z hz
        obtain ⟨zq,zo⟩ := Finset.mem_sdiff.mp hz
        exact Finset.mem_erase.mpr ⟨fun e => zo (e ▸ mem),zq⟩
      have c := Finset.card_le_card sub
      rw [Finset.card_erase_of_mem uq] at c
      omega
  rw [none] at yes
  exact Bool.noConfusion yes

inductive Step where
  | cut (a b u : ℕ)
  | same (j : ℕ) (π : List ℕ)

inductive Rule where
  /-- All possible omissions of the exterior point with label `x`. -/
  | ext (x : ℕ)
  /-- All possible omissions of the core point with label `v`. -/
  | cov (v : ℕ)

structure Fact where
  given : List Tri
  rule : Rule
  steps : List Step

def edges : List (ℕ × ℕ) := (List.range 6).flatMap fun a => ((List.range 6).filter fun b => Nat.blt a b).map fun b => (a,b)

theorem mem_edges {a b : ℕ} (ab : a < b) (hb : b < 6) : (a,b) ∈ edges := by
  simp only [edges,List.mem_flatMap,List.mem_range,List.mem_map,List.mem_filter,Nat.blt_eq]
  exact ⟨a,by omega,b,⟨hb,ab⟩,rfl⟩

def coreTriples (N v : ℕ) : List Tri := (List.range 6).flatMap fun c =>
  ((List.range N).filter fun z => !Nat.beq c v && (!Nat.beq z v && (!Nat.beq z c && (Nat.ble 6 z || Nat.blt c z)))).map
    fun z => (v,c,z)

theorem mem_coreTriples {N v c z : ℕ} (hc : c < 6) (hz : z < N) (cv : c ≠ v) (zv : z ≠ v) (zc : z ≠ c)
    (large : 6 ≤ z ∨ c < z) : (v,c,z) ∈ coreTriples N v := by
  simp only [coreTriples,List.mem_flatMap,List.mem_range,List.mem_map,List.mem_filter,Bool.and_eq_true,
    Bool.not_eq_true',beq_false,Bool.or_eq_true,Nat.ble_eq,Nat.blt_eq]
  exact ⟨c,hc,z,⟨hz,cv,zv,zc,large⟩,rfl⟩

def children (N : ℕ) (F : List Tri) : Rule → List (List Tri)
  | .ext x => edges.map fun e => (e.1,e.2,x) :: F
  | .cov v => (coreTriples N v).map fun t => t :: F

def apply (π : List ℕ) (i : ℕ) : ℕ := π.getD i 0

def relabels (N : ℕ) (π : List ℕ) : Bool :=
  Nat.beq π.length N && (decide π.Nodup && (π.all (fun i => Nat.blt i N) &&
    ((List.range 6).all (fun i => Nat.blt (apply π i) 6) &&
      (List.range N).all (fun i => Nat.blt i 6 || Nat.ble 6 (apply π i)))))

def checkStep (N : ℕ) (done : List (List Tri)) (F : List Tri) : Step → Bool
  | .cut a b u => cut N F a b u
  | .same j π => match done[j]? with
    | none => false
    | some G => relabels N π && G.all fun t => F.any fun s =>
        Nat.beq (bits s) (bits (apply π t.1,apply π t.2.1,apply π t.2.2))

def checkSteps (N : ℕ) (done : List (List Tri)) : List (List Tri) → List Step → Bool
  | [], [] => true
  | F :: Fs, s :: ss => checkStep N done F s && checkSteps N done Fs ss
  | _, _ => false

def checkRule (N : ℕ) (full : Bool) : Rule → Bool
  | .ext x => Nat.ble 6 x && Nat.blt x N
  | .cov v => full && Nat.blt v 6

def checkFacts (N : ℕ) (full : Bool) : List (List Tri) → List Fact → Bool
  | done, [] => done.any List.isEmpty
  | done, p :: ps => p.given.all (fun t => labels t N) && (checkRule N full p.rule &&
      (checkSteps N done (children N p.given p.rule) p.steps && checkFacts N full (done ++ [p.given]) ps))

/-! ### Soundness -/

section

variable {W C : Finset α} {T : Finset α → Prop} {N : ℕ}

theorem refuted_of_same {F G : List Tri} (prior : Refuted W C T N G) {π : List ℕ}
    (perm : relabels N π = true)
    (maps : (G.all fun t => F.any fun s => Nat.beq (bits s) (bits (apply π t.1,apply π t.2.1,apply π t.2.2))) = true) :
    Refuted W C T N F := by
  intro f lab hold
  simp only [relabels,Bool.and_eq_true,beq_true,decide_eq_true_eq,List.all_eq_true,Nat.blt_eq,List.mem_range,
    Bool.or_eq_true,Nat.ble_eq] at perm
  obtain ⟨len,nodup,bound,front,back⟩ := perm
  have at' {i : ℕ} (hi : i < N) : apply π i = π[i]'(by omega) :=
    List.getD_eq_getElem _ _ (by omega)
  have lt {i : ℕ} (hi : i < N) : apply π i < N := by rw [at' hi]; exact bound _ (List.getElem_mem _)
  refine prior (fun i => f (apply π i)) ⟨?_,?_,?_,?_⟩ ?_
  · intro i hi j hj e
    have same := lab.inj _ (lt hi) _ (lt hj) e
    rw [at' hi,at' hj] at same
    exact (List.Nodup.getElem_inj_iff nodup).mp same
  · exact fun i hi => lab.mem _ (lt hi)
  · exact fun i hi => lab.front _ (front i hi)
  · intro i hi large
    exact lab.back _ (lt hi) ((back i hi).resolve_left (by omega))
  · intro t ht
    obtain ⟨s,hs,eq⟩ := List.any_eq_true.mp (List.all_eq_true.mp maps t ht)
    rw [beq_true] at eq
    have same : image (fun i => f (apply π i)) t = image f s := by
      have step : image (fun i => f (apply π i)) t = image f (apply π t.1,apply π t.2.1,apply π t.2.2) := rfl
      rw [step]
      ext z
      rw [mem_image,mem_image,eq]
    rw [same]
    exact hold s hs

theorem refuted_of_step (cov : Covering W C T) {done : List (List Tri)}
    (prior : ∀ G ∈ done, Refuted W C T N G) {F : List Tri} (low : ∀ t ∈ F, labels t N = true) {s : Step}
    (ok : checkStep N done F s = true) : Refuted W C T N F := by
  cases s with
  | cut a b u => exact refuted_of_cut cov low ok
  | same j π =>
    simp only [checkStep] at ok
    split at ok
    · exact Bool.noConfusion ok
    · next G found =>
      rw [Bool.and_eq_true] at ok
      exact refuted_of_same (prior G (List.mem_of_getElem? found)) ok.1 ok.2

theorem refuted_of_steps (cov : Covering W C T) {done : List (List Tri)}
    (prior : ∀ G ∈ done, Refuted W C T N G) {Fs : List (List Tri)} {ss : List Step}
    (low : ∀ F ∈ Fs, ∀ t ∈ F, labels t N = true) (ok : checkSteps N done Fs ss = true) :
    ∀ F ∈ Fs, Refuted W C T N F := by
  induction Fs generalizing ss with
  | nil => simp
  | cons F Fs ih =>
    cases ss with
    | nil => exact Bool.noConfusion ok
    | cons s ss =>
      simp only [checkSteps,Bool.and_eq_true] at ok
      intro G hG
      rcases List.mem_cons.mp hG with rfl | h
      · exact refuted_of_step cov prior (low _ List.mem_cons_self) ok.1
      · exact ih (fun G hG => low G (List.mem_cons_of_mem _ hG)) ok.2 G h

theorem label_of_core (cov : Covering W C T) (hN : 6 ≤ N) {f : ℕ → α} (lab : Labelling W C N f) {z : α} (hz : z ∈ C) :
    ∃ i < 6, f i = z := by
  have inj : Set.InjOn f (Finset.range 6 : Finset ℕ) := by
    intro i hi j hj e
    simp only [Finset.coe_range,Set.mem_Iio] at hi hj
    exact lab.inj i (by omega) j (by omega) e
  have sub : (Finset.range 6).image f ⊆ C := by
    intro y hy
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hy
    exact lab.front i (Finset.mem_range.mp hi)
  have eq := Finset.eq_of_subset_of_card_le sub (by rw [Finset.card_image_of_injOn inj,Finset.card_range,cov.six])
  rw [← eq] at hz
  obtain ⟨i,hi,e⟩ := Finset.mem_image.mp hz
  exact ⟨i,Finset.mem_range.mp hi,e⟩

theorem label_of_point {f : ℕ → α} (lab : Labelling W C N f) (size : W.card = N) {z : α} (hz : z ∈ W) :
    ∃ i < N, f i = z := by
  have inj : Set.InjOn f (Finset.range N : Finset ℕ) := by
    intro i hi j hj e
    simp only [Finset.coe_range,Set.mem_Iio] at hi hj
    exact lab.inj i hi j hj e
  have sub : (Finset.range N).image f ⊆ W := by
    intro y hy
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hy
    exact lab.mem i (Finset.mem_range.mp hi)
  have eq := Finset.eq_of_subset_of_card_le sub (by rw [Finset.card_image_of_injOn inj,Finset.card_range,size])
  rw [← eq] at hz
  obtain ⟨i,hi,e⟩ := Finset.mem_image.mp hz
  exact ⟨i,Finset.mem_range.mp hi,e⟩

/-- An omission through an exterior point consists of it and two core points. -/
theorem refuted_of_ext (cov : Covering W C T) (hN : 6 ≤ N) {F : List Tri} {x : ℕ} (large : 6 ≤ x) (hx : x < N)
    (all : ∀ G ∈ children N F (.ext x), Refuted W C T N G) : Refuted W C T N F := by
  intro f lab hold
  obtain ⟨t,ht,xt⟩ := cov.cover _ (lab.mem x hx)
  have out := lab.back x hx large
  have sub : C ∩ t ⊆ t.erase (f x) := by
    intro z hz
    obtain ⟨zc,zt⟩ := Finset.mem_inter.mp hz
    exact Finset.mem_erase.mpr ⟨fun e => out (e ▸ zc),zt⟩
  have two : (t.erase (f x)).card = 2 := by rw [Finset.card_erase_of_mem xt,cov.three t ht]
  have eq := Finset.eq_of_subset_of_card_le sub (by rw [two]; exact cov.meets t ht)
  obtain ⟨p,q,pq,pair⟩ := Finset.card_eq_two.mp two
  have inCore {z : α} (hz : z ∈ ({p,q} : Finset α)) : z ∈ C := by
    rw [← pair,← eq] at hz
    exact (Finset.mem_inter.mp hz).1
  obtain ⟨i,hi,rfl⟩ := label_of_core cov hN lab (inCore (Finset.mem_insert_self _ _))
  obtain ⟨j,hj,rfl⟩ := label_of_core cov hN lab (inCore (Finset.mem_insert_of_mem (Finset.mem_singleton_self _)))
  have ij : i ≠ j := fun e => pq (e ▸ rfl)
  have full : t = insert (f x) {f i,f j} := by rw [← pair,Finset.insert_erase xt]
  have close {a b : ℕ} (ab : a < b) (hb : b < 6) (same : image f (a,b,x) = t) : False := by
    refine all ((a,b,x) :: F) (List.mem_map.mpr ⟨(a,b),mem_edges ab hb,rfl⟩) f lab ?_
    intro s hs
    rcases List.mem_cons.mp hs with rfl | h
    · rw [same]; exact ht
    · exact hold s h
  rcases Nat.lt_or_gt_of_ne ij with lt | lt
  · refine close lt hj ?_
    rw [full]
    ext z
    simp only [image,Finset.mem_insert,Finset.mem_singleton]
    tauto
  · refine close lt hi ?_
    rw [full]
    ext z
    simp only [image,Finset.mem_insert,Finset.mem_singleton]
    tauto

theorem refuted_of_cov (cov : Covering W C T) (hN : 6 ≤ N) (size : W.card = N) {F : List Tri} {v : ℕ} (hv : v < 6)
    (all : ∀ G ∈ children N F (.cov v), Refuted W C T N G) : Refuted W C T N F := by
  intro f lab hold
  obtain ⟨t,ht,vt⟩ := cov.cover _ (lab.mem v (by omega))
  have two : (t.erase (f v)).card = 2 := by rw [Finset.card_erase_of_mem vt,cov.three t ht]
  have part : 1 ≤ (C ∩ t.erase (f v)).card := by
    have sub : C ∩ t ⊆ insert (f v) (C ∩ t.erase (f v)) := by
      intro z hz
      obtain ⟨zc,zt⟩ := Finset.mem_inter.mp hz
      by_cases e : z = f v
      · exact e ▸ Finset.mem_insert_self _ _
      · exact Finset.mem_insert_of_mem (Finset.mem_inter.mpr ⟨zc,Finset.mem_erase.mpr ⟨e,zt⟩⟩)
    have c := (Finset.card_le_card sub).trans (Finset.card_insert_le _ _)
    have := cov.meets t ht
    omega
  obtain ⟨p,hp⟩ := Finset.card_pos.mp (show 0 < (C ∩ t.erase (f v)).card by omega)
  obtain ⟨pc,pe⟩ := Finset.mem_inter.mp hp
  have one : ((t.erase (f v)).erase p).card = 1 := by rw [Finset.card_erase_of_mem pe,two]
  obtain ⟨q,hq⟩ := Finset.card_eq_one.mp one
  have qe : q ∈ (t.erase (f v)).erase p := by rw [hq]; exact Finset.mem_singleton_self _
  obtain ⟨qp,qe'⟩ := Finset.mem_erase.mp qe
  obtain ⟨qv,qt⟩ := Finset.mem_erase.mp qe'
  obtain ⟨pv,pt⟩ := Finset.mem_erase.mp pe
  obtain ⟨c,hc,rfl⟩ := label_of_core cov hN lab pc
  obtain ⟨z,hz,rfl⟩ := label_of_point lab size (cov.inside t ht qt)
  have full : t = insert (f v) (insert (f c) {f z}) := by
    rw [← hq,Finset.insert_erase pe,Finset.insert_erase vt]
  have cv : c ≠ v := fun e => pv (e ▸ rfl)
  have zv : z ≠ v := fun e => qv (e ▸ rfl)
  have zc : z ≠ c := fun e => qp (e ▸ rfl)
  have close {a b : ℕ} (ha : a < 6) (hb : b < N) (av : a ≠ v) (bv : b ≠ v) (ba : b ≠ a) (big : 6 ≤ b ∨ a < b)
      (same : image f (v,a,b) = t) : False := by
    refine all ((v,a,b) :: F) (List.mem_map.mpr ⟨(v,a,b),mem_coreTriples ha hb av bv ba big,rfl⟩) f lab ?_
    intro s hs
    rcases List.mem_cons.mp hs with rfl | h
    · rw [same]; exact ht
    · exact hold s h
  by_cases big : 6 ≤ z ∨ c < z
  · exact close hc hz cv zv zc big (by rw [full]; rfl)
  · push_neg at big
    refine close big.1 (by omega) zv cv zc.symm (Or.inr (by omega)) ?_
    rw [full]
    ext y
    simp only [image,Finset.mem_insert,Finset.mem_singleton]
    tauto

theorem refuted_of_rule (cov : Covering W C T) (hN : 6 ≤ N) {full : Bool} (size : full = true → W.card = N) {F : List Tri}
    {r : Rule} (ok : checkRule N full r = true) (all : ∀ G ∈ children N F r, Refuted W C T N G) : Refuted W C T N F := by
  cases r with
  | ext x =>
    simp only [checkRule,Bool.and_eq_true,Nat.ble_eq,Nat.blt_eq] at ok
    exact refuted_of_ext cov hN ok.1 ok.2 all
  | cov v =>
    simp only [checkRule,Bool.and_eq_true,Nat.blt_eq] at ok
    exact refuted_of_cov cov hN (size ok.1) ok.2 all

theorem children_low (hN : 6 ≤ N) {full : Bool} {F : List Tri} {r : Rule} (ok : checkRule N full r = true)
    (low : ∀ t ∈ F, labels t N = true) : ∀ G ∈ children N F r, ∀ t ∈ G, labels t N = true := by
  intro G hG t ht
  cases r with
  | ext x =>
    simp only [checkRule,Bool.and_eq_true,Nat.ble_eq,Nat.blt_eq] at ok
    obtain ⟨e,he,rfl⟩ := List.mem_map.mp hG
    rcases List.mem_cons.mp ht with rfl | h
    · simp only [edges,List.mem_flatMap,List.mem_range,List.mem_map,List.mem_filter,Nat.blt_eq] at he
      obtain ⟨a,ha,b,⟨hb,_⟩,rfl⟩ := he
      simp only [labels,Bool.and_eq_true,Nat.blt_eq]
      exact ⟨by omega,by omega,ok.2⟩
    · exact low t h
  | cov v =>
    simp only [checkRule,Bool.and_eq_true,Nat.blt_eq] at ok
    obtain ⟨e,he,rfl⟩ := List.mem_map.mp hG
    rcases List.mem_cons.mp ht with rfl | h
    · simp only [coreTriples,List.mem_flatMap,List.mem_range,List.mem_map,List.mem_filter] at he
      obtain ⟨c,hc,z,⟨hz,_⟩,rfl⟩ := he
      simp only [labels,Bool.and_eq_true,Nat.blt_eq]
      exact ⟨by omega,by omega,hz⟩
    · exact low t h

theorem refuted_of_facts (cov : Covering W C T) (hN : 6 ≤ N) {full : Bool} (size : full = true → W.card = N)
    {done : List (List Tri)} (prior : ∀ G ∈ done, Refuted W C T N G) {facts : List Fact}
    (ok : checkFacts N full done facts = true) : Refuted W C T N [] := by
  induction facts generalizing done with
  | nil =>
    obtain ⟨G,hG,empty⟩ := List.any_eq_true.mp ok
    have e : G = [] := List.isEmpty_iff.mp empty
    exact e ▸ prior G hG
  | cons p ps ih =>
    simp only [checkFacts,Bool.and_eq_true,List.all_eq_true] at ok
    obtain ⟨low,rule,steps,rest⟩ := ok
    apply ih _ rest
    intro G hG
    rcases List.mem_append.mp hG with h | h
    · exact prior G h
    · rw [List.mem_singleton.mp h]
      exact refuted_of_rule cov hN size rule (refuted_of_steps cov prior (children_low hN rule low) steps)

/-- A labelling of the whole set or of a part of it. -/
theorem exists_labelling (cov : Covering W C T) (hN : 6 ≤ N) (le : N ≤ W.card) : ∃ f, Labelling W C N f := by
  classical
  have ne : W.Nonempty := Finset.card_pos.mp (by omega)
  obtain ⟨w0,_⟩ := ne
  let l := C.toList ++ (W \ C).toList
  have len : l.length = W.card := by
    simp only [l,List.length_append,Finset.length_toList]
    rw [Finset.card_sdiff_of_subset cov.core]
    have := Finset.card_le_card cov.core
    omega
  have nodup : l.Nodup := by
    refine List.Nodup.append (Finset.nodup_toList _) (Finset.nodup_toList _) ?_
    intro z h1 h2
    rw [Finset.mem_toList] at h1 h2
    exact (Finset.mem_sdiff.mp h2).2 h1
  have six : C.toList.length = 6 := by rw [Finset.length_toList,cov.six]
  have value {i : ℕ} (hi : i < N) : l.getD i w0 = l[i]'(by omega) := List.getD_eq_getElem _ _ (by omega)
  refine ⟨fun i => l.getD i w0,⟨?_,?_,?_,?_⟩⟩
  · intro i hi j hj e
    simp only [value hi,value hj] at e
    exact (List.Nodup.getElem_inj_iff nodup).mp e
  · intro i hi
    simp only [value hi]
    have mem : l[i]'(by omega) ∈ l := List.getElem_mem _
    rcases List.mem_append.mp mem with h | h
    · exact cov.core (Finset.mem_toList.mp h)
    · exact (Finset.mem_sdiff.mp (Finset.mem_toList.mp h)).1
  · intro i hi
    simp only [value (show i < N by omega)]
    have e : l[i]'(by omega) = C.toList[i]'(by omega) := List.getElem_append_left _
    rw [e]
    exact Finset.mem_toList.mp (List.getElem_mem _)
  · intro i hi large
    simp only [value hi]
    have e : l[i]'(by omega) = (W \ C).toList[i - C.toList.length]'(by
        rw [six,Finset.length_toList,Finset.card_sdiff_of_subset cov.core,cov.six]; omega) :=
      List.getElem_append_right (by omega)
    rw [e]
    exact (Finset.mem_sdiff.mp (Finset.mem_toList.mp (List.getElem_mem _))).2

theorem impossible (cov : Covering W C T) (hN : 6 ≤ N) (le : N ≤ W.card) {full : Bool} (size : full = true → W.card = N)
    {facts : List Fact} (ok : checkFacts N full [] facts = true) : False := by
  obtain ⟨f,lab⟩ := exists_labelling cov hN le
  exact refuted_of_facts cov hN size (by simp) ok f lab (by simp)

end

end OmissionSearch

assert_no_sorry OmissionSearch.impossible
#print axioms OmissionSearch.hit_complete
#print axioms OmissionSearch.impossible
