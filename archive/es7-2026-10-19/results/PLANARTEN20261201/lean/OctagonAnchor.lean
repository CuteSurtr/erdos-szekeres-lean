import ErdosSzekeres.OrientationObstructions
import ErdosSzekeres.OrientationConvexity
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Nat.Bitwise
import Mathlib.Util.AssertNoSorry

/-! Seventeen integer points: no three on a line, no five-cap, no convex octagon, and an anchored seven-cup with no
one-point extension to a weak octagon extension. All finite facts are evaluated by the kernel. -/

namespace OctagonAnchor

open ErdosSzekeres

def coords : Fin 17 → Fin 2 → ℤ :=
  ![![0,34],![4,0],![20,6],![26,9],![38,20],![43,27],![44,14],![45,33],![48,25],![49,30],![50,4],![52,7],![56,11],![57,17],![59,23],![77,53],![80,73]]

/-- Bit 289i+17j+k is the sign of the turn i, j, k. -/
def table : ℕ := 3519583567832963212424450569098703826743185668560787989766746974346547874633557164909695815844542562254505762093633716445876424668311485012521392726645583906311535734379380100067444589791527040575373205956079091265055337603570230714461770821584517328063120824191266039972756396995937876984506847992841632491386789782378687354768257536558684758113189419206505363827026043031424408253015718813179332720511621166985485333091757676594834605230621039511080430985844286537096892894190156559573381060822520257781571991862472141202778341273912251388427778553982028054445508669035125406458464749417282247247060863780418000519297239727956296713704737970427403727920465869097378852104346296404604363361775305675058382805716480660806902890322798571876697623075997006122164947315379080588887668719484367125081534090441638751386065512814578958563431108238324431344482079097981916411884954243664762160687934699960447596514850143917677558855142736188102791671935679976529288484228206835428011906797992475951642664225565581474789618058762195338354303088807385098575845213188397089500102976305944015391425737132112485151887559916694999047524629617989131345130944362486670773415110600657543189143700353468458056552563595097245812360502401226582282930387642356818292508569033134384873877083376644205764027179131383316480

def gon7 : List (List ℕ) := [
  [5,6,9,10,11,13,14],[5,6,7,11,12,15,16],[5,6,7,10,12,15,16],[5,6,7,10,11,15,16],[5,6,7,10,11,14,16],
  [5,6,7,10,11,13,16],[5,6,7,10,11,13,14],[5,6,7,9,11,12,13],[5,6,7,9,10,12,13],[5,6,7,9,10,11,13],
  [4,6,7,11,12,15,16],[4,6,7,9,11,12,13],[4,5,9,10,11,13,14],[4,5,6,11,12,15,16],[4,5,6,9,11,13,14],
  [4,5,6,9,11,12,14],[4,5,6,9,11,12,13],[4,5,6,8,11,12,13],[3,5,9,10,11,13,14],[3,4,9,10,11,13,14],
  [3,4,8,10,11,13,14],[2,5,9,10,11,13,14],[2,4,8,10,11,13,14],[1,5,9,10,11,13,14],[1,4,8,10,11,13,14],
  [0,3,9,10,11,13,14],[0,3,7,10,11,13,14],[0,3,7,9,11,12,13],[0,3,7,9,10,12,13],[0,3,7,9,10,11,13],
  [0,3,5,10,11,13,14],[0,3,5,8,11,12,13],[0,3,5,8,10,12,13],[0,3,5,8,10,11,13],[0,2,9,10,11,13,14],
  [0,2,7,10,11,13,14],[0,2,7,9,11,12,13],[0,2,7,9,10,12,13],[0,2,7,9,10,11,13],[0,2,5,10,11,13,14],
  [0,2,5,8,11,12,13],[0,2,5,8,10,12,13],[0,2,5,8,10,11,13],[0,1,9,10,11,13,14],[0,1,7,10,11,13,14],
  [0,1,7,9,11,12,13],[0,1,7,9,10,12,13],[0,1,7,9,10,11,13],[0,1,5,10,11,13,14],[0,1,5,8,11,12,13],
  [0,1,5,8,10,12,13],[0,1,5,8,10,11,13],[0,1,2,3,8,15,16],[0,1,2,3,7,8,9],[0,1,2,3,4,5,7]]

def cap4 : List (List ℕ) := [
  [12,13,14,16],[12,13,14,15],[6,7,9,13],[6,7,9,12],[6,7,9,11],[6,7,9,10],[6,7,8,11],[6,7,8,10],[5,7,9,13],
  [5,7,9,12],[5,7,9,11],[5,7,9,10],[5,7,8,11],[5,7,8,10],[4,7,9,13],[4,7,9,12],[4,7,9,11],[4,7,9,10],[4,7,8,11],
  [4,7,8,10],[4,5,9,14],[4,5,9,13],[4,5,9,12],[4,5,9,11],[4,5,9,10],[4,5,8,13],[4,5,8,12],[4,5,8,11],[4,5,8,10],
  [3,7,9,13],[3,7,9,12],[3,7,9,11],[3,7,9,10],[3,7,8,11],[3,7,8,10],[3,5,9,14],[3,5,9,13],[3,5,9,12],[3,5,9,11],
  [3,5,9,10],[3,5,8,13],[3,5,8,12],[3,5,8,11],[3,5,8,10],[3,4,9,15],[3,4,9,14],[3,4,9,13],[3,4,9,12],[3,4,9,11],
  [3,4,9,10],[3,4,8,14],[3,4,8,13],[3,4,8,12],[3,4,8,11],[3,4,8,10],[3,4,6,10],[2,7,9,13],[2,7,9,12],[2,7,9,11],
  [2,7,9,10],[2,7,8,11],[2,7,8,10],[2,5,9,14],[2,5,9,13],[2,5,9,12],[2,5,9,11],[2,5,9,10],[2,5,8,13],[2,5,8,12],
  [2,5,8,11],[2,5,8,10],[2,4,8,14],[2,4,8,13],[2,4,8,12],[2,4,8,11],[2,4,8,10],[2,4,6,10],[2,3,6,13],[2,3,6,12],
  [2,3,6,11],[2,3,6,10],[1,7,9,13],[1,7,9,12],[1,7,9,11],[1,7,9,10],[1,7,8,11],[1,7,8,10],[1,5,9,14],[1,5,9,13],
  [1,5,9,12],[1,5,9,11],[1,5,9,10],[1,5,8,13],[1,5,8,12],[1,5,8,11],[1,5,8,10],[1,4,8,14],[1,4,8,13],[1,4,8,12],
  [1,4,8,11],[1,4,8,10],[1,4,6,10],[1,3,6,13],[1,3,6,12],[1,3,6,11],[1,3,6,10],[1,2,6,13],[1,2,6,12],[1,2,6,11],
  [1,2,6,10],[0,7,9,13],[0,7,9,12],[0,7,9,11],[0,7,9,10],[0,7,8,11],[0,7,8,10],[0,5,8,13],[0,5,8,12],[0,5,8,11],
  [0,5,8,10],[0,4,6,10]]

def cup7 : List (List ℕ) := [
  [0,1,2,3,8,15,16],[0,1,2,3,4,5,7]]

def pairHits : List (List ℕ) := [
  [13,14],[12,13],[11,13],[11,12],[10,11],[9,14],[9,13],[9,11],[9,10],[7,11],[7,9],[6,14],[6,13],[6,11],[6,10],
  [6,9],[5,13],[5,12],[5,11],[5,9],[5,7],[5,6],[4,13],[4,6],[4,5]]

def repairLists : List (List ℕ) := [
  [13,14],[12,13],[11,13],[11,13,14],[11,12],[11,12,14],[11,12,13],[10,13,14],[10,12,14],[10,12,13],[10,11],
  [10,11,14],[10,11,13],[10,11,13,14],[10,11,12],[10,11,12,14],[10,11,12,13],[9,14],[9,13],[9,13,14],[9,12,14],
  [9,12,13],[9,11],[9,11,14],[9,11,13],[9,11,13,14],[9,11,12],[9,11,12,14],[9,11,12,13],[9,10],[9,10,14],
  [9,10,13],[9,10,13,14],[9,10,12],[9,10,12,14],[9,10,12,13],[9,10,11],[9,10,11,14],[9,10,11,13],
  [9,10,11,13,14],[9,10,11,12],[9,10,11,12,14],[9,10,11,12,13],[7,13,14],[7,12,14],[7,12,13],[7,9],[7,9,14],
  [6,14],[6,9],[6,9,14],[6,7,14],[6,7,9],[6,7,9,14],[5,9],[5,7],[5,7,14],[5,7,9],[5,6],[5,6,14],[5,6,9],[5,6,7],
  [5,6,7,14],[5,6,7,9],[4,6],[4,6,7],[4,5],[4,5,7],[4,5,6],[4,5,6,7]]

abbrev I := Fin 17

def anchor : Finset I := {0,1,2,3,8,15,16}
def repair : Finset I := {13,14}

def point (i : I) : Point := fun k => (coords i k : ℝ)
noncomputable def W := (Finset.univ : Finset I).image point

theorem orient_cast (i j k : I) :
    orient (point i) (point j) (point k) = (orient (coords i) (coords j) (coords k) : ℤ) := by
  simp [point,orient]

private theorem no_zero : ∀ i j k : I, i ≠ j → i ≠ k → j ≠ k →
    orient (coords i) (coords j) (coords k) ≠ 0 := by decide +kernel

private theorem x_control : ∀ i j : I, (coords i 0 < coords j 0 ↔ i < j) := by decide +kernel

theorem x_lt (i j : I) : point i 0 < point j 0 ↔ i < j := by
  change (coords i 0 : ℝ) < (coords j 0 : ℝ) ↔ _
  exact_mod_cast x_control i j

theorem injective : Function.Injective point := by
  intro i j eq
  by_contra ne
  rcases lt_or_gt_of_ne ne with h | h
  · exact absurd ((x_lt i j).2 h) (by rw [eq]; exact lt_irrefl _)
  · exact absurd ((x_lt j i).2 h) (by rw [eq]; exact lt_irrefl _)

private theorem real_ne {i j k : I} (ab : i ≠ j) (ac : i ≠ k) (bc : j ≠ k) :
    orient (point i) (point j) (point k) ≠ 0 := by
  rw [orient_cast]
  exact_mod_cast no_zero i j k ab ac bc

theorem general_position : GeneralPosition W := by
  classical
  rintro a ha b hb c hc ab ac bc
  obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp ha
  obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hb
  obtain ⟨k,_,rfl⟩ := Finset.mem_image.mp hc
  rw [← orient_eq_zero_iff_collinear]
  exact real_ne (fun h => ab (congrArg point h)) (fun h => ac (congrArg point h)) (fun h => bc (congrArg point h))

def sign (i j k : I) := decide (0 < orient (coords i) (coords j) (coords k))
def valid (i j k l : I) := QuadConvexSigns (sign i j k) (sign i j l) (sign i k l) (sign j k l)
instance (i j k l : I) : Decidable (valid i j k l) := inferInstanceAs (Decidable (QuadConvexSigns _ _ _ _))

private theorem sign_cast (i j k : I) :
    decide (0 < orient (point i) (point j) (point k)) = sign i j k := by simp [orient_cast,sign]

theorem convex_four {i j k l : I} (ij : i<j) (jk : j<k) (kl : k<l) :
    ConvexPosition ({point i,point j,point k,point l} : Finset Point) ↔ valid i j k l := by
  rw [convexPosition_four_iff_signs _ _ _ _ (real_ne ij.ne (ij.trans jk).ne jk.ne)
    (real_ne ij.ne ((ij.trans jk).trans kl).ne (jk.trans kl).ne)
    (real_ne (ij.trans jk).ne ((ij.trans jk).trans kl).ne kl.ne) (real_ne jk.ne (jk.trans kl).ne kl.ne)]
  simp [valid,sign_cast]

def good (s : Finset I) : Prop := ∀ i ∈ s, ∀ j ∈ s, ∀ k ∈ s, ∀ l ∈ s,
  i < j → j < k → k < l → valid i j k l
instance (s : Finset I) : Decidable (good s) := by unfold good; infer_instance

theorem convex_iff_good {s : Finset I} (size : 4 ≤ s.card) :
    ConvexPosition (s.image point) ↔ good s := by
  classical
  constructor
  · intro cvx i hi j hj k hk l hl ij jk kl
    apply (convex_four ij jk kl).1 (cvx.mono ?_)
    simp [Finset.insert_subset_iff,Finset.mem_image_of_mem point hi,Finset.mem_image_of_mem point hj,
      Finset.mem_image_of_mem point hk,Finset.mem_image_of_mem point hl]
  · intro h
    apply convexPosition_image_of_increasing_quadruples point injective s size
    intro i hi j hj k hk l hl ij jk kl
    exact (convex_four ij jk kl).2 (h i hi j hj k hk l hl ij jk kl)

/-- All increasing-x triples turn in the indicated direction. -/
def Turns (up : Bool) (K : Finset Point) : Prop :=
  ∀ a ∈ K, ∀ b ∈ K, ∀ c ∈ K, a 0 < b 0 → b 0 < c 0 →
    if up then 0 < orient a b c else orient a b c < 0

def indexedTurns (up : Bool) (s : Finset I) : Prop :=
  ∀ i ∈ s, ∀ j ∈ s, ∀ k ∈ s, i < j → j < k → sign i j k = up
instance (u : Bool) (s : Finset I) : Decidable (indexedTurns u s) := by unfold indexedTurns; infer_instance

private theorem turn_sign (u : Bool) {i j k : I} (ij : i < j) (jk : j < k) :
    (if u then 0 < orient (point i) (point j) (point k) else orient (point i) (point j) (point k) < 0) ↔
      sign i j k = u := by
  rw [← sign_cast]
  have nz := real_ne ij.ne (ij.trans jk).ne jk.ne
  cases u
  · simp only [Bool.false_eq_true,if_false,decide_eq_false_iff_not,not_lt]
    exact ⟨le_of_lt,fun h => lt_of_le_of_ne h nz⟩
  · simp

theorem turns_iff_indexed {u : Bool} {s : Finset I} : Turns u (s.image point) ↔ indexedTurns u s := by
  constructor
  · intro h i hi j hj k hk ij jk
    exact (turn_sign u ij jk).1 (h _ (Finset.mem_image_of_mem _ hi) _ (Finset.mem_image_of_mem _ hj) _
      (Finset.mem_image_of_mem _ hk) ((x_lt _ _).2 ij) ((x_lt _ _).2 jk))
  · rintro h _ ha _ hb _ hc ab bc
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp ha
    obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hb
    obtain ⟨k,hk,rfl⟩ := Finset.mem_image.mp hc
    have ij := (x_lt _ _).1 ab
    have jk := (x_lt _ _).1 bc
    exact (turn_sign u ij jk).2 (h i hi j hj k hk ij jk)

def gons (k : ℕ) : Finset (Finset I) := ((Finset.univ : Finset I).powersetCard k).filter good
def chains (u : Bool) (k : ℕ) : Finset (Finset I) := ((Finset.univ : Finset I).powersetCard k).filter (indexedTurns u)

theorem mem_gons {q : Finset I} {k : ℕ} (hk : 4 ≤ k) :
    q ∈ gons k ↔ q.card = k ∧ ConvexPosition (q.image point) := by
  simp only [gons,Finset.mem_filter,Finset.mem_powersetCard,Finset.subset_univ,true_and]
  constructor
  · rintro ⟨sz,ok⟩; exact ⟨sz,(convex_iff_good (by omega)).2 ok⟩
  · rintro ⟨sz,cvx⟩; exact ⟨sz,(convex_iff_good (by omega)).1 cvx⟩

theorem mem_chains {q : Finset I} {k : ℕ} {u : Bool} :
    q ∈ chains u k ↔ q.card = k ∧ Turns u (q.image point) := by
  simp only [chains,Finset.mem_filter,Finset.mem_powersetCard,Finset.subset_univ,true_and,turns_iff_indexed]

/-! ### Increasing lists of labels -/

/-- A list is acceptable if each entry is acceptable with the entries after it. -/
def Accepted (ok : ℕ → List ℕ → Bool) : List ℕ → Prop
  | [] => True
  | x :: l => ok x l = true ∧ Accepted ok l

/-- All acceptable sublists. -/
def grow (ok : ℕ → List ℕ → Bool) : List ℕ → List (List ℕ)
  | [] => [[]]
  | x :: xs => grow ok xs ++ ((grow ok xs).filter (ok x)).map (x :: ·)

theorem mem_grow {ok : ℕ → List ℕ → Bool} {xs l : List ℕ} : l ∈ grow ok xs ↔ l.Sublist xs ∧ Accepted ok l := by
  induction xs generalizing l with
  | nil =>
    simp only [grow,List.mem_singleton,List.sublist_nil]
    exact ⟨fun h => ⟨h,h ▸ trivial⟩,fun h => h.1⟩
  | cons x xs ih =>
    simp only [grow,List.mem_append,List.mem_map,List.mem_filter,List.sublist_cons_iff]
    constructor
    · rintro (h | ⟨r,⟨hr,good⟩,rfl⟩)
      · exact ⟨Or.inl (ih.mp h).1,(ih.mp h).2⟩
      · exact ⟨Or.inr ⟨r,rfl,(ih.mp hr).1⟩,good,(ih.mp hr).2⟩
    · rintro ⟨h | ⟨r,rfl,hr⟩,acc⟩
      · exact Or.inl (ih.mpr ⟨h,acc⟩)
      · exact Or.inr ⟨r,⟨ih.mpr ⟨hr,acc.2⟩,acc.1⟩,rfl⟩

def onPairs (g : ℕ → ℕ → Bool) : List ℕ → Bool
  | [] => true
  | b :: t => t.all (g b) && onPairs g t

def onTriples (g : ℕ → ℕ → ℕ → Bool) : List ℕ → Bool
  | [] => true
  | a :: t => onPairs (g a) t && onTriples g t

theorem onPairs_iff {g : ℕ → ℕ → Bool} {l : List ℕ} (inc : l.Pairwise (· < ·)) :
    onPairs g l = true ↔ ∀ b ∈ l, ∀ c ∈ l, b < c → g b c = true := by
  induction l with
  | nil => simp [onPairs]
  | cons x l ih =>
    rw [List.pairwise_cons] at inc
    simp only [onPairs,Bool.and_eq_true,List.all_eq_true,ih inc.2]
    constructor
    · rintro ⟨first,rest⟩ b hb c hc bc
      rcases List.mem_cons.mp hb with eb | bl
      · rcases List.mem_cons.mp hc with ec | cl
        · exact absurd bc (by rw [eb,ec]; exact lt_irrefl _)
        · rw [eb]; exact first c cl
      · rcases List.mem_cons.mp hc with ec | cl
        · exact absurd bc (by rw [ec]; exact (inc.1 b bl).asymm)
        · exact rest b bl c cl bc
    · intro h
      exact ⟨fun c hc => h x List.mem_cons_self c (List.mem_cons_of_mem _ hc) (inc.1 c hc),
        fun b hb c hc bc => h b (List.mem_cons_of_mem _ hb) c (List.mem_cons_of_mem _ hc) bc⟩

theorem onTriples_iff {g : ℕ → ℕ → ℕ → Bool} {l : List ℕ} (inc : l.Pairwise (· < ·)) :
    onTriples g l = true ↔ ∀ a ∈ l, ∀ b ∈ l, ∀ c ∈ l, a < b → b < c → g a b c = true := by
  induction l with
  | nil => simp [onTriples]
  | cons x l ih =>
    rw [List.pairwise_cons] at inc
    simp only [onTriples,Bool.and_eq_true,onPairs_iff inc.2,ih inc.2]
    have below {b : ℕ} (hb : b ∈ x :: l) (lt : ∃ a ∈ x :: l, a < b) : b ∈ l := by
      obtain ⟨a,ha,ab⟩ := lt
      rcases List.mem_cons.mp hb with eb | h
      · rcases List.mem_cons.mp ha with ea | al
        · exact absurd ab (by rw [ea,eb]; exact lt_irrefl _)
        · exact absurd ab (by rw [eb]; exact (inc.1 a al).asymm)
      · exact h
    constructor
    · rintro ⟨first,rest⟩ a ha b hb c hc ab bc
      have bl := below hb ⟨a,ha,ab⟩
      have cl := below hc ⟨b,hb,bc⟩
      rcases List.mem_cons.mp ha with ea | al
      · rw [ea]; exact first b bl c cl bc
      · exact rest a al b bl c cl ab bc
    · intro h
      exact ⟨fun b hb c hc bc => h x List.mem_cons_self b (List.mem_cons_of_mem _ hb) c (List.mem_cons_of_mem _ hc)
          (inc.1 b hb) bc,
        fun a ha b hb c hc ab bc => h a (List.mem_cons_of_mem _ ha) b (List.mem_cons_of_mem _ hb) c
          (List.mem_cons_of_mem _ hc) ab bc⟩

/-- The sign table, read from the bits of one number. -/
def fast (i j k : ℕ) : Bool := Nat.beq (Nat.land (Nat.shiftRight table (289*i+17*j+k)) 1) 1

private theorem fast_sign : ∀ i j k : I, i < j → j < k → fast i j k = sign i j k := by decide +kernel

def same (a b : Bool) : Bool := cond a b (!b)
def quad (i j k l : ℕ) : Bool :=
  (same (fast i j k) (fast i j l) && same (fast i k l) (fast j k l)) ||
  ((!same (fast i j k) (fast i k l) && !same (fast i j l) (fast j k l)) ||
   (same (fast i j l) (fast i k l) && same (fast i j k) (fast j k l)))

private theorem same_iff : ∀ a b : Bool, same a b = true ↔ a = b := by decide

theorem quad_iff {i j k l : I} (ij : i < j) (jk : j < k) (kl : k < l) : quad i j k l = true ↔ valid i j k l := by
  simp only [quad,fast_sign i j k ij jk,fast_sign i j l ij (jk.trans kl),fast_sign i k l (ij.trans jk) kl,
    fast_sign j k l jk kl,Bool.or_eq_true,Bool.and_eq_true,Bool.not_eq_true',← Bool.not_eq_true,same_iff]
  rfl

def okGon (x : ℕ) (l : List ℕ) : Bool := onTriples (quad x) l
def okChain (u : Bool) (x : ℕ) (l : List ℕ) : Bool := onPairs (fun a b => same (fast x a b) u) l

/-! ### Sets and lists -/

def labelsOf (s : Finset I) : List ℕ := (List.range 17).filter fun i => decide (i ∈ s.image Fin.val)
def ofLabels (l : List ℕ) : Finset I := Finset.univ.filter fun i => i.val ∈ l

theorem mem_labelsOf {s : Finset I} {i : ℕ} : i ∈ labelsOf s ↔ ∃ j ∈ s, j.val = i := by
  simp only [labelsOf,List.mem_filter,List.mem_range,decide_eq_true_eq,Finset.mem_image]
  exact ⟨fun h => h.2,fun ⟨j,hj,e⟩ => ⟨e ▸ j.isLt,j,hj,e⟩⟩

theorem val_mem {s : Finset I} {i : I} : i.val ∈ labelsOf s ↔ i ∈ s := by
  rw [mem_labelsOf]
  exact ⟨fun ⟨j,hj,e⟩ => Fin.ext e ▸ hj,fun h => ⟨i,h,rfl⟩⟩

theorem labels_sublist (s : Finset I) : (labelsOf s).Sublist (List.range 17) := List.filter_sublist

theorem increasing {l : List ℕ} (h : l.Sublist (List.range 17)) : l.Pairwise (· < ·) := List.pairwise_lt_range.sublist h

theorem of_labels (s : Finset I) : ofLabels (labelsOf s) = s := by
  ext i
  simp [ofLabels,val_mem]

theorem labels_injective : Function.Injective labelsOf := Function.LeftInverse.injective of_labels

private theorem filter_of_sublist {l L : List ℕ} (h : l.Sublist L) (nd : L.Nodup) :
    (L.filter fun x => decide (x ∈ l)) = l := by
  induction h with
  | slnil => rfl
  | @cons l L a h ih =>
    rw [List.nodup_cons] at nd
    have out : a ∉ l := fun m => nd.1 (h.subset m)
    rw [List.filter_cons_of_neg (by simpa using out)]
    exact ih nd.2
  | @cons₂ l L a h ih =>
    rw [List.nodup_cons] at nd
    rw [List.filter_cons_of_pos (by simp)]
    congr 1
    rw [← ih nd.2]
    apply List.filter_congr
    intro x hx
    have ne : x ≠ a := fun e => nd.1 (e ▸ hx)
    simp [ne,ih nd.2]

theorem labels_of {l : List ℕ} (h : l.Sublist (List.range 17)) : labelsOf (ofLabels l) = l := by
  have e : labelsOf (ofLabels l) = (List.range 17).filter fun x => decide (x ∈ l) := by
    apply List.filter_congr
    intro x hx
    have lt := List.mem_range.mp hx
    apply decide_eq_decide.mpr
    simp only [ofLabels,Finset.mem_image,Finset.mem_filter,Finset.mem_univ,true_and]
    exact ⟨fun ⟨j,hj,e⟩ => e ▸ hj,fun hl => ⟨⟨x,lt⟩,hl,rfl⟩⟩
  rw [e]
  exact filter_of_sublist h List.nodup_range

theorem length_labels (s : Finset I) : (labelsOf s).length = s.card := by
  have nd : (labelsOf s).Nodup := List.nodup_range.sublist (labels_sublist s)
  rw [← List.toFinset_card_of_nodup nd,← Finset.card_image_of_injective s Fin.val_injective]
  congr 1
  ext i
  simp [mem_labelsOf]

theorem label_lt {s : Finset I} {i : ℕ} (h : i ∈ labelsOf s) : i < 17 := List.mem_range.mp ((labels_sublist s).subset h)

private theorem accepted_gon {l : List ℕ} (h : l.Sublist (List.range 17)) :
    Accepted okGon l ↔ good (ofLabels l) := by
  have inc := increasing h
  have low : ∀ x ∈ l, x < 17 := fun x hx => List.mem_range.mp (h.subset hx)
  clear h
  induction l with
  | nil => simp [Accepted,good,ofLabels]
  | cons x l ih =>
    rw [List.pairwise_cons] at inc
    have lowl : ∀ y ∈ l, y < 17 := fun y hy => low y (List.mem_cons_of_mem _ hy)
    have x17 := low x List.mem_cons_self
    constructor
    · rintro ⟨first,acc⟩ i hi j hj k hk m hm ij jk km
      rw [okGon,onTriples_iff inc.2] at first
      have rest := (ih inc.2 lowl).mp acc
      simp only [ofLabels,Finset.mem_filter,Finset.mem_univ,true_and] at hi hj hk hm
      have tail {p q : I} (hp : p.val ∈ x :: l) (hq : q.val ∈ x :: l) (pq : p < q) : q.val ∈ l := by
        rcases List.mem_cons.mp hq with e | hq
        · rcases List.mem_cons.mp hp with e' | hp
          · have : p.val < q.val := pq
            omega
          · have a : p.val < q.val := pq
            have b := inc.1 _ hp
            omega
        · exact hq
      have jl := tail hi hj ij
      have kl := tail hj hk jk
      have ml := tail hk hm km
      rcases List.mem_cons.mp hi with e | il
      · rw [← quad_iff ij jk km,e]
        exact first _ jl _ kl _ ml jk km
      · exact rest i (by simpa [ofLabels] using il) j (by simpa [ofLabels] using jl) k (by simpa [ofLabels] using kl)
          m (by simpa [ofLabels] using ml) ij jk km
    · intro all
      refine ⟨?_,(ih inc.2 lowl).mpr ?_⟩
      · rw [okGon,onTriples_iff inc.2]
        intro a ha b hb c hc ab bc
        have xa := inc.1 a ha
        exact (quad_iff (i := ⟨x,x17⟩) (j := ⟨a,lowl a ha⟩) (k := ⟨b,lowl b hb⟩) (l := ⟨c,lowl c hc⟩) xa ab bc).2
          (all _ (by simp [ofLabels]) _ (by simp [ofLabels,ha]) _ (by simp [ofLabels,hb]) _ (by simp [ofLabels,hc]) xa ab bc)
      · intro i hi j hj k hk m hm
        simp only [ofLabels,Finset.mem_filter,Finset.mem_univ,true_and] at hi hj hk hm
        exact all i (by simp [ofLabels,hi]) j (by simp [ofLabels,hj]) k (by simp [ofLabels,hk]) m (by simp [ofLabels,hm])

private theorem accepted_chain {u : Bool} {l : List ℕ} (h : l.Sublist (List.range 17)) :
    Accepted (okChain u) l ↔ indexedTurns u (ofLabels l) := by
  have inc := increasing h
  have low : ∀ x ∈ l, x < 17 := fun x hx => List.mem_range.mp (h.subset hx)
  clear h
  induction l with
  | nil => simp [Accepted,indexedTurns,ofLabels]
  | cons x l ih =>
    rw [List.pairwise_cons] at inc
    have lowl : ∀ y ∈ l, y < 17 := fun y hy => low y (List.mem_cons_of_mem _ hy)
    have x17 := low x List.mem_cons_self
    constructor
    · rintro ⟨first,acc⟩ i hi j hj k hk ij jk
      rw [okChain,onPairs_iff inc.2] at first
      have rest := (ih inc.2 lowl).mp acc
      simp only [ofLabels,Finset.mem_filter,Finset.mem_univ,true_and] at hi hj hk
      have tail {p q : I} (hp : p.val ∈ x :: l) (hq : q.val ∈ x :: l) (pq : p < q) : q.val ∈ l := by
        rcases List.mem_cons.mp hq with e | hq
        · rcases List.mem_cons.mp hp with e' | hp
          · have : p.val < q.val := pq
            omega
          · have a : p.val < q.val := pq
            have b := inc.1 _ hp
            omega
        · exact hq
      have jl := tail hi hj ij
      have kl := tail hj hk jk
      rcases List.mem_cons.mp hi with e | il
      · have f := first _ jl _ kl jk
        rw [same_iff,← e,fast_sign i j k ij jk] at f
        exact f
      · exact rest i (by simpa [ofLabels] using il) j (by simpa [ofLabels] using jl) k (by simpa [ofLabels] using kl) ij jk
    · intro all
      refine ⟨?_,(ih inc.2 lowl).mpr ?_⟩
      · rw [okChain,onPairs_iff inc.2]
        intro a ha b hb ab
        have xa := inc.1 a ha
        rw [same_iff]
        have f := all ⟨x,x17⟩ (by simp [ofLabels]) ⟨a,lowl a ha⟩ (by simp [ofLabels,ha]) ⟨b,lowl b hb⟩ (by simp [ofLabels,hb]) xa ab
        rw [← fast_sign _ _ _ xa ab] at f
        exact f
      · intro i hi j hj k hk
        simp only [ofLabels,Finset.mem_filter,Finset.mem_univ,true_and] at hi hj hk
        exact all i (by simp [ofLabels,hi]) j (by simp [ofLabels,hj]) k (by simp [ofLabels,hk])

/-! ### Kernel evaluations -/

private theorem gon_lists : (grow okGon (List.range 17)).filter (fun l => Nat.ble 7 l.length) = gon7 := by decide +kernel
private theorem cap_lists : (grow (okChain false) (List.range 17)).filter (fun l => Nat.ble 4 l.length) = cap4 := by decide +kernel
private theorem cup_lists : (grow (okChain true) (List.range 17)).filter (fun l => Nat.ble 7 l.length) = cup7 := by decide +kernel

private theorem gon_lengths : (gon7.all fun l => Nat.beq l.length 7) = true := by decide +kernel
private theorem cap_lengths : (cap4.all fun l => Nat.beq l.length 4) = true := by decide +kernel
private theorem cup_lengths : (cup7.all fun l => Nat.beq l.length 7) = true := by decide +kernel

theorem mem_gon7 {s : Finset I} {k : ℕ} (hk : 7 ≤ k) : s ∈ gons k ↔ k = 7 ∧ labelsOf s ∈ gon7 := by
  simp only [gons,Finset.mem_filter,Finset.mem_powersetCard,Finset.subset_univ,true_and]
  rw [← gon_lists,List.mem_filter,mem_grow,accepted_gon (labels_sublist s),of_labels,Nat.ble_eq,length_labels]
  constructor
  · rintro ⟨size,ok⟩
    have mem : labelsOf s ∈ gon7 := by
      rw [← gon_lists,List.mem_filter,mem_grow,accepted_gon (labels_sublist s),of_labels,Nat.ble_eq,length_labels]
      exact ⟨⟨labels_sublist s,ok⟩,by omega⟩
    have len := Nat.eq_of_beq_eq_true (List.all_eq_true.mp gon_lengths _ mem)
    rw [length_labels] at len
    exact ⟨by omega,⟨labels_sublist s,ok⟩,by omega⟩
  · rintro ⟨rfl,⟨_,ok⟩,big⟩
    have mem : labelsOf s ∈ gon7 := by
      rw [← gon_lists,List.mem_filter,mem_grow,accepted_gon (labels_sublist s),of_labels,Nat.ble_eq,length_labels]
      exact ⟨⟨labels_sublist s,ok⟩,big⟩
    have len := Nat.eq_of_beq_eq_true (List.all_eq_true.mp gon_lengths _ mem)
    rw [length_labels] at len
    exact ⟨len,ok⟩

theorem mem_cap4 {s : Finset I} {k : ℕ} (hk : 4 ≤ k) : s ∈ chains false k ↔ k = 4 ∧ labelsOf s ∈ cap4 := by
  simp only [chains,Finset.mem_filter,Finset.mem_powersetCard,Finset.subset_univ,true_and]
  have key : labelsOf s ∈ cap4 ↔ indexedTurns false s ∧ 4 ≤ s.card := by
    rw [← cap_lists,List.mem_filter,mem_grow,accepted_chain (labels_sublist s),of_labels,Nat.ble_eq,length_labels]
    exact ⟨fun h => ⟨h.1.2,h.2⟩,fun h => ⟨⟨labels_sublist s,h.1⟩,h.2⟩⟩
  have len (mem : labelsOf s ∈ cap4) : s.card = 4 := by
    rw [← length_labels]; exact Nat.eq_of_beq_eq_true (List.all_eq_true.mp cap_lengths _ mem)
  constructor
  · rintro ⟨size,ok⟩
    have mem := key.mpr ⟨ok,by omega⟩
    exact ⟨by have := len mem; omega,mem⟩
  · rintro ⟨rfl,mem⟩
    exact ⟨len mem,(key.mp mem).1⟩

theorem mem_cup7 {s : Finset I} : s ∈ chains true 7 ↔ labelsOf s ∈ cup7 := by
  simp only [chains,Finset.mem_filter,Finset.mem_powersetCard,Finset.subset_univ,true_and]
  have key : labelsOf s ∈ cup7 ↔ indexedTurns true s ∧ 7 ≤ s.card := by
    rw [← cup_lists,List.mem_filter,mem_grow,accepted_chain (labels_sublist s),of_labels,Nat.ble_eq,length_labels]
    exact ⟨fun h => ⟨h.1.2,h.2⟩,fun h => ⟨⟨labels_sublist s,h.1⟩,h.2⟩⟩
  constructor
  · rintro ⟨size,ok⟩
    exact key.mpr ⟨ok,by omega⟩
  · intro mem
    have len := Nat.eq_of_beq_eq_true (List.all_eq_true.mp cup_lengths _ mem)
    rw [length_labels] at len
    exact ⟨len,(key.mp mem).1⟩

/-- A family of sets, described by its lists of labels, has as many members as there are lists. -/
theorem card_of_lists {F : Finset (Finset I)} {L : List (List ℕ)} (mem : ∀ s, s ∈ F ↔ labelsOf s ∈ L) (nd : L.Nodup)
    (low : ∀ l ∈ L, l.Sublist (List.range 17)) : F.card = L.length := by
  classical
  rw [← Finset.card_image_of_injective F labels_injective,← List.toFinset_card_of_nodup nd]
  congr 1
  ext l
  simp only [Finset.mem_image,List.mem_toFinset]
  constructor
  · rintro ⟨s,hs,rfl⟩
    exact (mem s).mp hs
  · intro hl
    exact ⟨ofLabels l,(mem _).mpr (by rw [labels_of (low l hl)]; exact hl),labels_of (low l hl)⟩

private theorem gon_nodup : gon7.Nodup := by decide +kernel
private theorem gon_low : ∀ l ∈ gon7, l.Sublist (List.range 17) := by
  intro l hl
  rw [← gon_lists,List.mem_filter,mem_grow] at hl
  exact hl.1.1

def exterior := Finset.univ \ anchor
def exteriorList : List ℕ := [4,5,6,7,9,10,11,12,13,14]

private theorem anchor_labels : labelsOf anchor = [0,1,2,3,8,15,16] := by decide +kernel
private theorem exterior_labels : labelsOf exterior = exteriorList := by decide +kernel

theorem subset_iff (s t : Finset I) : s ⊆ t ↔ ∀ x ∈ labelsOf s, x ∈ labelsOf t := by
  constructor
  · intro h x hx
    obtain ⟨j,hj,rfl⟩ := mem_labelsOf.mp hx
    exact val_mem.mpr (h hj)
  · intro h i hi
    exact val_mem.mp (h _ (val_mem.mpr hi))

/-! ### Masks -/

def bit (i : ℕ) : ℕ := Nat.pow 2 i
def maskL : List ℕ → ℕ
  | [] => 0
  | x :: l => Nat.lor (bit x) (maskL l)

theorem test_maskL (l : List ℕ) (j : ℕ) : (maskL l).testBit j = true ↔ j ∈ l := by
  induction l with
  | nil => simp [maskL]
  | cons x l ih =>
    rw [maskL,show Nat.lor (bit x) (maskL l) = 2^x ||| maskL l from rfl,Nat.testBit_or,Nat.testBit_two_pow,
      Bool.or_eq_true,ih,decide_eq_true_eq,List.mem_cons,eq_comm]

def inside (x y : ℕ) : Bool := Nat.beq (Nat.land x y) x
def apart (x y : ℕ) : Bool := Nat.beq (Nat.land x y) 0

theorem inside_iff (l : List ℕ) (m : ℕ) : inside (maskL l) m = true ↔ ∀ x ∈ l, m.testBit x = true := by
  unfold inside
  rw [Nat.beq_eq,show Nat.land (maskL l) m = maskL l &&& m from rfl]
  constructor
  · intro h x hx
    have b := (test_maskL l x).mpr hx
    rw [← h,Nat.testBit_and,Bool.and_eq_true] at b
    exact b.2
  · intro h
    apply Nat.eq_of_testBit_eq
    intro j
    rw [Nat.testBit_and]
    cases b : (maskL l).testBit j with
    | false => rfl
    | true => rw [h j ((test_maskL l j).mp b)]; rfl

theorem apart_iff (l : List ℕ) (m : ℕ) : apart (maskL l) m = true ↔ ∀ x ∈ l, m.testBit x ≠ true := by
  unfold apart
  rw [Nat.beq_eq,show Nat.land (maskL l) m = maskL l &&& m from rfl]
  constructor
  · intro h x hx t
    have b : (maskL l &&& m).testBit x = true := by rw [Nat.testBit_and,(test_maskL l x).mpr hx,t]; rfl
    rw [h] at b
    simp at b
  · intro h
    apply Nat.eq_of_testBit_eq
    intro j
    rw [Nat.testBit_and,Nat.zero_testBit]
    cases b : (maskL l).testBit j with
    | false => rfl
    | true =>
      rw [eq_false_of_ne_true (h j ((test_maskL l j).mp b))]; rfl

def anchorMask : ℕ := maskL [0,1,2,3,8,15,16]
def capMasks : List ℕ := cap4.map maskL
def gonMasks : List ℕ := gon7.map maskL

def meetsGons (m : ℕ) : Bool := gonMasks.all fun g => !apart g m
def capFree (m : ℕ) : Bool := capMasks.all fun c => !inside c m

def joined (l : List ℕ) : ℕ := Nat.lor anchorMask (maskL l)

theorem test_joined (s : Finset I) (x : ℕ) : (joined (labelsOf s)).testBit x = true ↔ x ∈ labelsOf (anchor ∪ s) := by
  rw [joined,show Nat.lor anchorMask (maskL (labelsOf s)) = anchorMask ||| maskL (labelsOf s) from rfl,Nat.testBit_or,
    Bool.or_eq_true,test_maskL,anchorMask,test_maskL,← anchor_labels]
  simp only [mem_labelsOf,Finset.mem_union]
  constructor
  · rintro (⟨j,h,e⟩ | ⟨j,h,e⟩)
    · exact ⟨j,Or.inl h,e⟩
    · exact ⟨j,Or.inr h,e⟩
  · rintro ⟨j,h | h,e⟩
    · exact Or.inl ⟨j,h,e⟩
    · exact Or.inr ⟨j,h,e⟩

def allowed (s : Finset I) : Prop :=
  (∀ q ∈ chains false 4, ¬ q ⊆ s) ∧ ∀ q ∈ gons 7, ¬ q ⊆ Finset.univ \ s

theorem gons_met (s : Finset I) : (∀ q ∈ gons 7, ¬ q ⊆ Finset.univ \ (anchor ∪ s)) ↔ meetsGons (joined (labelsOf s)) = true := by
  simp only [meetsGons,gonMasks,List.all_map,List.all_eq_true,Function.comp,Bool.not_eq_true',← Bool.not_eq_true,apart_iff]
  constructor
  · intro h l hl out
    have lab := labels_of (gon_low l hl)
    apply h (ofLabels l) ((mem_gon7 (le_refl 7)).mpr ⟨rfl,by rw [lab]; exact hl⟩)
    rw [subset_iff,lab]
    intro x hx
    have lt := List.mem_range.mp ((gon_low l hl).subset hx)
    refine mem_labelsOf.mpr ⟨⟨x,lt⟩,Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,fun m => ?_⟩,rfl⟩
    exact out x hx ((test_joined s x).mpr (val_mem (i := ⟨x,lt⟩) |>.mpr m))
  · intro h q hq sub
    apply h _ ((mem_gon7 (le_refl 7)).mp hq).2
    intro x hx t
    have m := (test_joined s x).mp t
    obtain ⟨j,hj,rfl⟩ := mem_labelsOf.mp hx
    exact (Finset.mem_sdiff.mp (sub hj)).2 (val_mem.mp m)

theorem caps_avoided (s : Finset I) : (∀ q ∈ chains false 4, ¬ q ⊆ anchor ∪ s) ↔ capFree (joined (labelsOf s)) = true := by
  have cap_low : ∀ l ∈ cap4, l.Sublist (List.range 17) := by
    intro l hl
    rw [← cap_lists,List.mem_filter,mem_grow] at hl
    exact hl.1.1
  simp only [capFree,capMasks,List.all_map,List.all_eq_true,Function.comp,Bool.not_eq_true',← Bool.not_eq_true,inside_iff]
  constructor
  · intro h l hl all
    have lab := labels_of (cap_low l hl)
    apply h (ofLabels l) ((mem_cap4 (le_refl 4)).mpr ⟨rfl,by rw [lab]; exact hl⟩)
    rw [subset_iff,lab]
    exact fun x hx => (test_joined s x).mp (all x hx)
  · intro h q hq sub
    apply h _ ((mem_cap4 (le_refl 4)).mp hq).2
    intro x hx
    exact (test_joined s x).mpr ((subset_iff _ _).mp sub x hx)

theorem allowed_iff (s : Finset I) :
    allowed (anchor ∪ s) ↔ (capFree (joined (labelsOf s)) && meetsGons (joined (labelsOf s))) = true := by
  rw [allowed,caps_avoided,gons_met,Bool.and_eq_true]

instance (s : Finset I) : Decidable (allowed s) := by unfold allowed; infer_instance

def repairs (k : ℕ) := (exterior.powersetCard k).filter (fun s => allowed (anchor ∪ s))
def hitters (k : ℕ) := (exterior.powersetCard k).filter
  (fun s => ∀ q ∈ gons 7, ¬ q ⊆ Finset.univ \ (anchor ∪ s))

theorem mem_repairs {k : ℕ} {s : Finset I} : s ∈ repairs k ↔ s ⊆ exterior ∧ s.card = k ∧ allowed (anchor ∪ s) := by
  rw [repairs,Finset.mem_filter,Finset.mem_powersetCard,and_assoc]

theorem mem_hitters {k : ℕ} {s : Finset I} : s ∈ hitters k ↔ s ⊆ exterior ∧ s.card = k ∧
    ∀ q ∈ gons 7, ¬ q ⊆ Finset.univ \ (anchor ∪ s) := by
  rw [hitters,Finset.mem_filter,Finset.mem_powersetCard,and_assoc]

private theorem repair_lists : ((grow (fun _ _ => true) exteriorList).filter fun l =>
    capFree (joined l) && meetsGons (joined l)) = repairLists := by decide +kernel
private theorem pair_lists : ((grow (fun _ _ => true) exteriorList).filter fun l =>
    Nat.beq l.length 2 && meetsGons (joined l)) = pairHits := by decide +kernel

private theorem accepted_true : ∀ l : List ℕ, Accepted (fun _ _ => true) l
  | [] => trivial
  | _ :: l => ⟨rfl,accepted_true l⟩

private theorem exterior_sublist : exteriorList.Sublist (List.range 17) := by decide +kernel

theorem sub_exterior (s : Finset I) : s ⊆ exterior ↔ (labelsOf s).Sublist exteriorList := by
  rw [← exterior_labels]
  constructor
  · intro h
    apply List.monotone_filter_right
    intro i hp
    exact decide_eq_true (Finset.image_subset_image h (of_decide_eq_true hp))
  · intro h
    rw [subset_iff]
    exact fun x hx => h.subset hx

theorem repair_list_iff {k : ℕ} {s : Finset I} : s ∈ repairs k ↔ labelsOf s ∈ repairLists ∧ s.card = k := by
  rw [mem_repairs,allowed_iff,sub_exterior,← repair_lists,List.mem_filter,mem_grow]
  exact ⟨fun h => ⟨⟨⟨h.1,accepted_true _⟩,h.2.2⟩,h.2.1⟩,fun h => ⟨h.1.1.1,h.2,h.1.2⟩⟩

theorem hitter_list_iff {s : Finset I} : s ∈ hitters 2 ↔ labelsOf s ∈ pairHits := by
  rw [mem_hitters,gons_met,sub_exterior,← pair_lists,List.mem_filter,mem_grow,Bool.and_eq_true,Nat.beq_eq,length_labels]
  exact ⟨fun h => ⟨⟨h.1,accepted_true _⟩,h.2⟩,fun h => ⟨h.1.1,h.2⟩⟩

private theorem repair_low : ∀ l ∈ repairLists, l.Sublist (List.range 17) := by
  intro l hl
  rw [← repair_lists,List.mem_filter,mem_grow] at hl
  exact hl.1.1.trans exterior_sublist
private theorem pair_low : ∀ l ∈ pairHits, l.Sublist (List.range 17) := by
  intro l hl
  rw [← pair_lists,List.mem_filter,mem_grow] at hl
  exact hl.1.1.trans exterior_sublist

private theorem repairs_card (k : ℕ) : (repairs k).card = (repairLists.filter fun l => Nat.beq l.length k).length := by
  apply card_of_lists
  · intro s
    rw [repair_list_iff,List.mem_filter,Nat.beq_eq,length_labels]
  · exact List.Nodup.filter _ (by decide +kernel)
  · exact fun l hl => repair_low l (List.mem_filter.mp hl).1

private theorem counts : pairHits.length = 25 ∧ (repairLists.filter fun l => Nat.beq l.length 2).length = 17 ∧
    (repairLists.filter fun l => Nat.beq l.length 3).length = 34 ∧
    (repairLists.filter fun l => Nat.beq l.length 4).length = 16 ∧
    (repairLists.filter fun l => Nat.beq l.length 5).length = 3 ∧
    (repairLists.all fun l => Nat.ble 2 l.length && Nat.ble l.length 5) = true ∧ [13,14] ∈ repairLists := by decide +kernel

theorem shape_counts : gons 8 = ∅ ∧ chains false 5 = ∅ ∧ (gons 7).card = 55 ∧
    ((gons 7).filter (· ⊆ exterior)).card = 10 ∧
    ((chains true 7).filter (fun s => (16 : I) ∈ s)) = {anchor} ∧
    (∃ q ∈ chains false 4, (16 : I) ∈ q) := by
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  · ext s
    rw [mem_gon7 (by decide)]
    simp
  · ext s
    rw [mem_cap4 (by decide)]
    simp
  · rw [card_of_lists (fun s => by rw [mem_gon7 (le_refl 7)]; simp) gon_nodup gon_low]
    decide +kernel
  · rw [card_of_lists (L := gon7.filter fun l => l.all fun x => exteriorList.contains x) ?_ (List.Nodup.filter _ gon_nodup)
      (fun l hl => gon_low l (List.mem_filter.mp hl).1)]
    · decide +kernel
    · intro s
      rw [Finset.mem_filter,mem_gon7 (le_refl 7),List.mem_filter,subset_iff,exterior_labels]
      simp [List.all_eq_true]
  · ext s
    rw [Finset.mem_filter,mem_cup7,Finset.mem_singleton]
    constructor
    · rintro ⟨mem,last⟩
      have l16 : (16 : ℕ) ∈ labelsOf s := val_mem.mpr last
      have check : ∀ l ∈ cup7, (16 : ℕ) ∈ l → l = [0,1,2,3,8,15,16] := by decide +kernel
      exact labels_injective ((check _ mem l16).trans anchor_labels.symm)
    · rintro rfl
      rw [anchor_labels]
      exact ⟨by decide +kernel,by decide⟩
  · have check : ∃ l ∈ cap4, (16 : ℕ) ∈ l := by decide +kernel
    obtain ⟨l,hl,last⟩ := check
    have low : l.Sublist (List.range 17) := by
      rw [← cap_lists,List.mem_filter,mem_grow] at hl
      exact hl.1.1
    refine ⟨ofLabels l,(mem_cap4 (le_refl 4)).mpr ⟨rfl,by rw [labels_of low]; exact hl⟩,?_⟩
    simpa [ofLabels] using last

theorem repair_counts : (hitters 2).card = 25 ∧ (repairs 2).card = 17 ∧
    (repairs 3).card = 34 ∧ (repairs 4).card = 16 ∧ (repairs 5).card = 3 ∧
    (∀ s ∈ exterior.powerset, s.card ≤ 1 → ¬ allowed (anchor ∪ s)) ∧
    (∀ s ∈ exterior.powerset, 6 ≤ s.card → ¬ allowed (anchor ∪ s)) ∧
    allowed (anchor ∪ repair) := by
  obtain ⟨two,r2,r3,r4,r5,bounds,one⟩ := counts
  have size {s : Finset I} (hs : s ∈ exterior.powerset) (yes : allowed (anchor ∪ s)) : 2 ≤ s.card ∧ s.card ≤ 5 := by
    have mem := (repair_list_iff (k := s.card)).mp (mem_repairs.mpr ⟨Finset.mem_powerset.mp hs,rfl,yes⟩)
    have b := List.all_eq_true.mp bounds _ mem.1
    rw [Bool.and_eq_true,Nat.ble_eq,Nat.ble_eq,length_labels] at b
    exact b
  refine ⟨?_,by rw [repairs_card,r2],by rw [repairs_card,r3],by rw [repairs_card,r4],by rw [repairs_card,r5],?_,?_,?_⟩
  · rw [card_of_lists (fun s => hitter_list_iff) (by decide +kernel) pair_low,two]
  · intro s hs small yes
    have := (size hs yes).1
    omega
  · intro s hs large yes
    have := (size hs yes).2
    omega
  · have lab : labelsOf repair = [13,14] := by decide +kernel
    have mem : repair ∈ repairs repair.card := repair_list_iff.mpr ⟨by rw [lab]; exact one,rfl⟩
    exact (mem_repairs.mp mem).2.2

/-! ### Statements about the point set -/

def HasChain (up : Bool) (k : ℕ) (P : Finset Point) : Prop :=
  ∃ Q ⊆ P, Q.card = k ∧ Turns up Q

theorem gon_in_image {k : ℕ} {R : Finset I} (hk : 4 ≤ k) :
    HasConvexNGon k (R.image point) ↔ ∃ s ∈ gons k, s ⊆ R := by
  classical
  constructor
  · rintro ⟨Q,sub,card,cvx⟩
    obtain ⟨s,sR,eq⟩ := Finset.subset_image_iff.mp sub
    rw [← eq,Finset.card_image_of_injective _ injective] at card
    exact ⟨s,(mem_gons hk).2 ⟨card,eq ▸ cvx⟩,sR⟩
  · rintro ⟨s,mem,sub⟩
    obtain ⟨card,cvx⟩ := (mem_gons hk).1 mem
    exact ⟨s.image point,Finset.image_subset_image sub,(Finset.card_image_of_injective _ injective).trans card,cvx⟩

theorem chain_in_image {u : Bool} {k : ℕ} {R : Finset I} :
    HasChain u k (R.image point) ↔ ∃ s ∈ chains u k, s ⊆ R := by
  classical
  constructor
  · rintro ⟨Q,sub,card,turn⟩
    obtain ⟨s,sR,eq⟩ := Finset.subset_image_iff.mp sub
    rw [← eq,Finset.card_image_of_injective _ injective] at card
    exact ⟨s,mem_chains.2 ⟨card,eq ▸ turn⟩,sR⟩
  · rintro ⟨s,mem,sub⟩
    obtain ⟨card,turn⟩ := mem_chains.1 mem
    exact ⟨s.image point,Finset.image_subset_image sub,(Finset.card_image_of_injective _ injective).trans card,turn⟩

/-- A weak octagon extension has no four-cap and its complement has no convex heptagon. -/
def Weak (D : Finset Point) : Prop := D ⊆ W ∧ ¬ HasChain false 4 D ∧ ¬ HasConvexNGon 7 (W \ D)

theorem difference_image (s : Finset I) : W \ (s.image point) = (Finset.univ \ s).image point := by
  classical
  ext x
  constructor
  · intro hx
    obtain ⟨hx,out⟩ := Finset.mem_sdiff.mp hx
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hx
    apply Finset.mem_image_of_mem
    exact Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,fun v => out (Finset.mem_image_of_mem _ v)⟩
  · intro hx
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hx
    apply Finset.mem_sdiff.mpr
    refine ⟨Finset.mem_image_of_mem _ (Finset.mem_univ _),?_⟩
    rintro hm
    obtain ⟨j,hj,eq⟩ := Finset.mem_image.mp hm
    exact (Finset.mem_sdiff.mp hi).2 (injective eq ▸ hj)

theorem weak_iff (s : Finset I) : Weak (s.image point) ↔ allowed s := by
  classical
  have all : s.image point ⊆ W := Finset.image_subset_image (Finset.subset_univ _)
  simp only [Weak,all,true_and,difference_image,chain_in_image,gon_in_image (by decide : 4 ≤ 7),allowed]
  push_neg
  rfl

theorem avoids : (¬ HasConvexNGon 8 W) ∧ ¬ HasChain false 5 W := by
  constructor
  · rintro h
    obtain ⟨_,mem,_⟩ := (gon_in_image (by decide : 4 ≤ 8)).1 h
    simp [shape_counts.1] at mem
  · rintro h
    obtain ⟨_,mem,_⟩ := chain_in_image.1 h
    simp [shape_counts.2.1] at mem

theorem right_ending_cup {Q : Finset Point} (sub : Q ⊆ W) (sz : Q.card = 7)
    (cup : Turns true Q) (last : point 16 ∈ Q) : Q = anchor.image point := by
  classical
  obtain ⟨s,_,eq⟩ := Finset.subset_image_iff.mp sub
  rw [← eq,Finset.card_image_of_injective _ injective] at sz
  rw [← eq] at last
  obtain ⟨j,hj,e⟩ := Finset.mem_image.mp last
  have mem := mem_chains.2 ⟨sz,eq ▸ cup⟩
  have hit : s ∈ (chains true 7).filter (fun z => (16 : I) ∈ z) :=
    Finset.mem_filter.mpr ⟨mem,injective e ▸ hj⟩
  rw [shape_counts.2.2.2.2.1,Finset.mem_singleton] at hit
  simp [← eq,hit]

theorem anchor_cup : (anchor.image point).card = 7 ∧ Turns true (anchor.image point) := by
  classical
  have hit : anchor ∈ (chains true 7).filter (fun z => (16 : I) ∈ z) := by
    rw [shape_counts.2.2.2.2.1]; simp
  obtain ⟨sz,up⟩ := mem_chains.1 (Finset.mem_filter.mp hit).1
  exact ⟨(Finset.card_image_of_injective _ injective).trans sz,up⟩

theorem right_ending_cap : ∃ Q ⊆ W, Q.card = 4 ∧ Turns false Q ∧ point 16 ∈ Q := by
  classical
  obtain ⟨q,hq,last⟩ := shape_counts.2.2.2.2.2
  obtain ⟨sz,turn⟩ := mem_chains.1 hq
  exact ⟨q.image point,Finset.image_subset_image (Finset.subset_univ _),
    (Finset.card_image_of_injective _ injective).trans sz,turn,Finset.mem_image_of_mem _ last⟩

theorem weak_repair : Weak ((anchor ∪ repair).image point) :=
  (weak_iff _).2 repair_counts.2.2.2.2.2.2.2

theorem no_single_repair {D : Finset Point} (within : D ⊆ W) (extendsCup : anchor.image point ⊆ D)
    (size : (D \ anchor.image point).card ≤ 1) : ¬ Weak D := by
  classical
  obtain ⟨s,_,eq⟩ := Finset.subset_image_iff.mp within
  subst D
  have sub : anchor ⊆ s := by
    intro i hi
    obtain ⟨j,hj,e⟩ := Finset.mem_image.mp (extendsCup (Finset.mem_image_of_mem _ hi))
    exact injective e ▸ hj
  let added := s \ anchor
  have out : added ⊆ exterior := fun _ h => Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,(Finset.mem_sdiff.mp h).2⟩
  have count : added.card ≤ 1 := by
    rw [← Finset.card_image_of_injective added injective]
    have diff : added.image point = s.image point \ anchor.image point := by
      ext x
      constructor
      · rintro hx
        obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hx
        obtain ⟨ins,away⟩ := Finset.mem_sdiff.mp hi
        refine Finset.mem_sdiff.mpr ⟨Finset.mem_image_of_mem _ ins,?_⟩
        rintro hx
        obtain ⟨j,hj,e⟩ := Finset.mem_image.mp hx
        exact away (injective e ▸ hj)
      · intro hx
        obtain ⟨ins,away⟩ := Finset.mem_sdiff.mp hx
        obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp ins
        exact Finset.mem_image_of_mem _ (Finset.mem_sdiff.mpr ⟨hi,fun h => away (Finset.mem_image_of_mem _ h)⟩)
    rwa [diff]
  have eq : anchor ∪ added = s := by
    ext x
    simp only [added,Finset.mem_union,Finset.mem_sdiff]
    constructor
    · exact fun h => h.elim (fun ha => sub ha) And.left
    · intro hs
      by_cases ha : x ∈ anchor
      · exact Or.inl ha
      · exact Or.inr ⟨hs,ha⟩
  intro yes
  exact (repair_counts.2.2.2.2.2.1 added (Finset.mem_powerset.mpr out) count) (eq ▸ (weak_iff s).1 yes)

theorem heptagon_counts : (gons 7).card = 55 ∧ ((gons 7).filter (· ⊆ exterior)).card = 10 :=
  ⟨shape_counts.2.2.1,shape_counts.2.2.2.1⟩

theorem extension_counts : (hitters 2).card = 25 ∧ (repairs 2).card = 17 ∧ (repairs 3).card = 34 ∧
    (repairs 4).card = 16 ∧ (repairs 5).card = 3 ∧ ∀ s ∈ exterior.powerset,
    6 ≤ s.card → ¬ allowed (anchor ∪ s) :=
  ⟨repair_counts.1,repair_counts.2.1,repair_counts.2.2.1,repair_counts.2.2.2.1,
   repair_counts.2.2.2.2.1,repair_counts.2.2.2.2.2.2.1⟩

end OctagonAnchor

assert_no_sorry OctagonAnchor.no_single_repair
assert_no_sorry OctagonAnchor.extension_counts
#print axioms OctagonAnchor.general_position
#print axioms OctagonAnchor.mem_gons
#print axioms OctagonAnchor.mem_chains
#print axioms OctagonAnchor.shape_counts
#print axioms OctagonAnchor.repair_counts
#print axioms OctagonAnchor.mem_repairs
#print axioms OctagonAnchor.mem_hitters
#print axioms OctagonAnchor.avoids
#print axioms OctagonAnchor.right_ending_cup
#print axioms OctagonAnchor.anchor_cup
#print axioms OctagonAnchor.right_ending_cap
#print axioms OctagonAnchor.weak_repair
#print axioms OctagonAnchor.no_single_repair
#print axioms OctagonAnchor.heptagon_counts
#print axioms OctagonAnchor.extension_counts
