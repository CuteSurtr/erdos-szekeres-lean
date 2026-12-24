import Ends.Frame
import Split.Edges

/-!
# Facts as data for the split classes

A `Group` is a two-ended fact with several texts: conditions on the edge `v y` and on one word of the one end (`pos` present, `abs` absent), and for every text two
lists of cells of one word of the other end. It says: if the conditions hold, then for every text some cell of its first list is absent or some cell of its second
list is present. `Group.split` is the
`TwoCase.Split.Fact` with this meaning (`m = true`: the mirror image), `Group.holds` proves `Fact.Holds` from the solver verdicts on the texts.
-/

open ErdosSzekeres ErdosSzekeres.Omission ES8H3 TwoCase TwoCase.Typed
open ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows

namespace Ends

/-- `pos`, `abs`: conditions on the edge and on the one end; `ts`: for every text the cells of the other end (one of the first list is absent or one of the second
list is present) and the rows (untrusted data). -/
structure Group where
  name : String
  pos : List Atom
  abs : List Atom
  ts : List (List Atom × List Atom × String)

namespace Group

def text (g : Group) (t : List Atom × List Atom × String) : String := Ends.text (g.pos ++ t.1) (g.abs ++ t.2.1) (Five.parseRows t.2.2)

/-- the atom, or its mirror image -/
def im (m : Bool) (a : Atom) : Atom := bif m then a.mir else a

/-- the word of the one end (`q = false`) or of the other end -/
def lead (g : Group) (q : Bool) : Atom := bif q then ((g.ts.flatMap fun t => t.1 ++ t.2.1).head?).getD (.iy 1 1) else ((g.pos ++ g.abs).find? (·.free)).getD (.iv 1 1)

/-- All atoms are in range; cells of `pos` and `abs` belong to one word of the one end, cells of the texts to one word of the other end. -/
def ok (g : Group) : Bool :=
  (g.pos.all fun a => a.ok && (!a.free || (a.y == (g.lead false).y && a.out == (g.lead false).out))) &&
  ((g.abs.all fun a => a.ok && (!a.free || (a.y == (g.lead false).y && a.out == (g.lead false).out))) &&
    (g.ts.all fun t => (t.1 ++ t.2.1).all fun a => a.ok && (a.free && (a.y == !(g.lead false).y && a.out == (g.lead true).out))))

/-- the cell is in the set of the word `w` -/
def inW (w : List ℕ) (a : Atom) : Bool := Nat.blt (hgt w (5 - a.r)) (7 - a.j)
/-- the bound on the label holds in the class -/
def inC (e : TwoCase.Wide.Cls) (a : Atom) : Bool :=
  bif a.out then Nat.ble a.r e.p && Nat.ble a.j e.q else Nat.ble a.r e.ps && Nat.ble a.j e.qs

/-- **The fact in the form of the split classes.** `m`: the mirror image. -/
def split (g : Group) (m : Bool) : TwoCase.Split.Fact where
  M e := (g.pos.all fun a => a.free || inC e (im m a)) && g.abs.all fun a => a.free || !inC e (im m a)
  fst := !(im m (g.lead false)).y
  pin := !(im m (g.lead false)).out
  P w _ := (g.pos.all fun a => !a.free || inW w a) && g.abs.all fun a => !a.free || !inW w a
  qin := !(im m (g.lead true)).out
  Q w _ := g.ts.all fun t => (t.1.any fun a => !inW w a) || t.2.1.any (inW w)

variable {n : ℕ} {c : Configuration n} {kd kd' : Fin n → Kind} {v y : Fin n}

theorem im_free {m : Bool} {a : Atom} : (im m a).free = a.free := by cases m <;> rfl
theorem im_r {m : Bool} {a : Atom} : (im m a).r = a.r := by cases m <;> rfl
theorem im_j {m : Bool} {a : Atom} : (im m a).j = a.j := by cases m <;> rfl

/-- an atom about the edge is a condition on its class -/
theorem inC_iff {m : Bool} {a : Atom} (ha : a.ok = true) (hf : a.free = false) : inC (TwoCase.Wide.cls c kd kd' v y) (im m a) = true ↔ (im m a).At c v y := by
  obtain ⟨r1, -, j1, -, -⟩ := of_decide_eq_true ha
  have hf' : (im m a).free = false := im_free.trans hf
  unfold Atom.At inC
  rw [hf']
  cases (im m a).out <;> simp only [cond_true, cond_false, Bool.and_eq_true, Nat.ble_eq, Bool.false_eq_true, if_false, if_true, im_r, im_j, TwoCase.Wide.cls] <;>
    omega

/-- a cell is a condition on the word at its end; `e`: the end is `v`, `p`: the word is the incoming one -/
theorem inW_iff {m : Bool} {a : Atom} {e p : Bool} (hf : a.free = true) (hy : (im m a).y = !e) (ho : (im m a).out = !p) :
    TwoCase.Split.side (bif e then ptype c kd kd' v else ptype c kd kd' y) p (fun w _ => inW w a) = true ↔ (im m a).At c v y := by
  have hf' : (im m a).free = true := im_free.trans hf
  unfold Atom.At InO InI
  rw [hf', hy, ho, im_r, im_j]
  cases e <;> cases p <;> simp [TwoCase.Split.side, inW, ptype]

theorem im_y {m : Bool} {a b : Atom} (h : a.y = b.y) : (im m a).y = (im m b).y := by cases m <;> simp [im, Atom.mir, h]
theorem im_out {m : Bool} {a b : Atom} (h : a.out = b.out) : (im m a).out = (im m b).out := by cases m <;> simp [im, Atom.mir, h]
theorem im_ny {m : Bool} {a b : Atom} (h : a.y = !b.y) : (im m a).y = !(im m b).y := by cases m <;> simp [im, Atom.mir, h]

/-- the general theorem and its mirror image in one line -/
theorem fact_im {pos neg : List Atom} {rows : List Five.Row} (V : N857Enc.TextUnsat (Ends.text pos neg rows)) (hp : pos.all Atom.ok = true) (hn : neg.all Atom.ok = true)
    (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (nc' : ¬ (horizReflect c).HasCap 7)
    (oct' : ¬ HasConvexNGon 8 (Finset.univ.image (horizReflect c).point)) (vy : v < y) (m : Bool) (H : ∀ a ∈ pos, (im m a).At c v y) :
    ∃ a ∈ neg, (im m a).At c v y := by
  cases m
  · exact fact_at V hp hn nc oct vy H
  · exact fact_mir V hp hn nc' oct' vy H

/-- **Every group whose texts are unsatisfiable holds in all point sets, and so does its mirror image.** -/
theorem holds {g : Group} (V : ∀ t ∈ g.ts, N857Enc.TextUnsat (g.text t)) (hok : g.ok = true) (m : Bool) : (g.split m).Holds := by
  intro n c nc oct nc' oct' kd kd' _ _ v y vy hM hP
  simp only [Group.ok, Bool.and_eq_true, List.all_eq_true, Bool.or_eq_true, Bool.not_eq_true', beq_iff_eq] at hok
  obtain ⟨o1, o2, o3⟩ := hok
  have hM : ((g.pos.all fun a => a.free || inC (TwoCase.Wide.cls c kd kd' v y) (im m a)) &&
      g.abs.all fun a => a.free || !inC (TwoCase.Wide.cls c kd kd' v y) (im m a)) = true := hM
  simp only [Bool.and_eq_true, List.all_eq_true, Bool.or_eq_true, Bool.not_eq_true'] at hM
  obtain ⟨m1, m2⟩ := hM
  -- the word of the one end
  obtain ⟨w, hw⟩ : ∃ w, ∀ f : List ℕ → Bool, TwoCase.Split.side (bif !(im m (g.lead false)).y then ptype c kd kd' v else ptype c kd kd' y)
      (!(im m (g.lead false)).out) (fun w _ => f w) = f w := by
    cases (im m (g.lead false)).out
    · exact ⟨_, fun f => rfl⟩
    · exact ⟨_, fun f => rfl⟩
  obtain ⟨w', hw'⟩ : ∃ w, ∀ f : List ℕ → Bool, TwoCase.Split.side (bif !(im m (g.lead false)).y then ptype c kd kd' y else ptype c kd kd' v)
      (!(im m (g.lead true)).out) (fun w _ => f w) = f w := by
    cases (im m (g.lead true)).out
    · exact ⟨_, fun f => rfl⟩
    · exact ⟨_, fun f => rfl⟩
  have hP := (hw fun w => (g.pos.all fun a => !a.free || inW w a) && g.abs.all fun a => !a.free || !inW w a).symm.trans hP
  simp only [Bool.and_eq_true, List.all_eq_true, Bool.or_eq_true, Bool.not_eq_true'] at hP
  obtain ⟨p1, p2⟩ := hP
  have one {a : Atom} (hf : a.free = true) (h : a.y = (g.lead false).y ∧ a.out = (g.lead false).out) : inW w a = true ↔ (im m a).At c v y := by
    rw [← hw fun w => inW w a]
    exact inW_iff hf (by rw [Bool.not_not]; exact im_y h.1) (by rw [Bool.not_not]; exact im_out h.2)
  have e : (bif !(im m (g.lead false)).y then ptype c kd kd' y else ptype c kd kd' v) =
      bif (im m (g.lead false)).y then ptype c kd kd' v else ptype c kd kd' y := by cases (im m (g.lead false)).y <;> rfl
  have two {t} (ht : t ∈ g.ts) {a : Atom} (h : a ∈ t.1 ++ t.2.1) : inW w' a = true ↔ (im m a).At c v y := by
    obtain ⟨-, hf, h1, h2⟩ := o3 t ht a h
    rw [← hw' fun w => inW w a, e]
    exact inW_iff hf (im_ny h1) (by rw [Bool.not_not]; exact im_out h2)
  refine (hw' fun w => g.ts.all fun t => (t.1.any fun a => !inW w a) || t.2.1.any (inW w)).trans ?_
  refine List.all_eq_true.mpr fun t ht => Bool.or_eq_true_iff.mpr (or_iff_not_imp_left.mpr fun no => ?_)
  -- all cells of the first list are present
  have q1 (a) (h : a ∈ t.1) : (im m a).At c v y := (two ht (List.mem_append_left _ h)).mp (by
    by_contra h'
    exact no (List.any_eq_true.mpr ⟨a, h, by simpa using h'⟩))
  obtain ⟨a, ha, At⟩ := fact_im (V t ht)
    (List.all_eq_true.mpr fun a h => (List.mem_append.mp h).elim (fun h => (o1 a h).1) fun h => (o3 t ht a (List.mem_append_left _ h)).1)
    (List.all_eq_true.mpr fun a h => (List.mem_append.mp h).elim (fun h => (o2 a h).1) fun h => (o3 t ht a (List.mem_append_right _ h)).1)
    nc oct nc' oct' vy m fun a h => by
      rcases List.mem_append.mp h with h | h
      · obtain ⟨k, hk⟩ := o1 a h
        cases hf : a.free with
        | true => exact (one hf (hk.resolve_left (by simp [hf]))).mp ((p1 a h).resolve_left (by simp [hf]))
        | false => exact (inC_iff k hf).mp ((m1 a h).resolve_left (by simp [hf]))
      · exact q1 a h
  rcases List.mem_append.mp ha with h | h
  · obtain ⟨k, hk⟩ := o2 a h
    exfalso
    cases hf : a.free with
    | true =>
      have h1 := (one hf (hk.resolve_left (by simp [hf]))).mpr At
      simp [(p2 a h).resolve_left (by simp [hf])] at h1
    | false =>
      have h1 := (inC_iff (kd := kd) (kd' := kd') k hf).mpr At
      simp [(m2 a h).resolve_left (by simp [hf])] at h1
  · exact List.any_eq_true.mpr ⟨a, h, (two ht (List.mem_append_right _ h)).mpr At⟩

/-- the facts of a list of groups: side L and side R of every group -/
def facts (l : List Group) : List TwoCase.Split.Fact := l.flatMap fun g => [g.split false, g.split true]

/-- **All facts of a list of groups hold.** -/
theorem facts_hold {l : List Group} (V : ∀ g ∈ l, ∀ t ∈ g.ts, N857Enc.TextUnsat (g.text t)) (hok : l.all ok = true) : ∀ F ∈ facts l, F.Holds := by
  intro F hF
  obtain ⟨g, m, h⟩ := List.mem_flatMap.mp hF
  have o := List.all_eq_true.mp hok g m
  simp only [List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl
  · intro n; exact holds (V g m) o false
  · intro n; exact holds (V g m) o true

end Group

end Ends

#print axioms Ends.Group.facts_hold
