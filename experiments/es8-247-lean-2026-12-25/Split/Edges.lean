import Split.Facts
import Typed.TwoEnds

/-!
# Split classes

A `Fact` binds both ends of an edge: if the class of the edge is in `M` and one end satisfies `P`, the other end satisfies `Q`.
`P` and `Q` speak of one word of a point and its kind (`pin`, `qin`: of the incoming word and the mirror kind). `fst`: the end with `P` is
the first point. `Fact.Holds` is the statement for all point sets; it is the only thing that has to be proved for a new fact.

An entry is a parent class with a list of tags `(g, bit)`, `g` the number of the fact. Bit 1: the one end has `P` and the other end
has `Q`; bit 0: the one end does not have `P`. The entries of one parent are the leaves of a tree (`Sp`); `Sp.ok`: every inner node uses a
fact whose set `M` contains the parent. `real_split`: every edge of a real point set has an entry with the label of its parent such that both ends
fulfil the conditions of the parent (with the facts F1 and F2, `Split.Facts`) and of all tags.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ResidualRanks L13.WordDeletion ES301Rows ES8H3 TwoCase.Typed

namespace TwoCase.Split

variable {n : ℕ}

/-! ### Abstract part -/

/-- Only this is needed of a list of classes: every edge has an entry with the right label that both ends allow. -/
theorem refine {τ ε ε' : Type*} {c : Configuration n} {ty : Fin n → τ} {cl : Fin n → Fin n → ε} {V Y : ε → τ → Prop} {lb : ε → ℕ × ℕ}
    (H : Classes c ty cl V Y lb) {V' Y' : ε' → τ → Prop} {lb' : ε' → ℕ × ℕ} [Nonempty ε']
    (h : ∀ u v, u < v → ∃ e, lb' e = lb (cl u v) ∧ V' e (ty u) ∧ Y' e (ty v)) :
    ∃ cl', Classes c ty cl' V' Y' lb' ∧ ∀ u v, u < v → lb' (cl' u v) = lb (cl u v) := by
  classical
  choose! f hf using h
  refine ⟨f, ⟨fun uv => (hf _ _ uv).2.1, fun uv => (hf _ _ uv).2.2, fun uv vz h => ?_, fun uv vz h => ?_⟩, fun u v uv => (hf u v uv).1⟩
  · rw [(hf _ _ uv).1, (hf _ _ vz).1]; exact H.cap uv vz h
  · rw [(hf _ _ uv).1, (hf _ _ vz).1]; exact H.cup uv vz h

/-! ### Facts -/

structure Fact where
  M : Wide.Cls → Bool
  fst : Bool
  pin : Bool
  P : List ℕ → Kind → Bool
  qin : Bool
  Q : List ℕ → Kind → Bool

/-- A condition on the incoming (`b`) or the outgoing side of a type. -/
def side (t : PType) (b : Bool) (f : List ℕ → Kind → Bool) : Bool := bif b then f t.i t.ks else f t.o t.k

/-- What a fact says of the types `t`, `t'` of the two ends of an edge of class `e`. -/
def Fact.At (F : Fact) (e : Wide.Cls) (t t' : PType) : Prop := F.M e = true →
  side (bif F.fst then t else t') F.pin F.P = true → side (bif F.fst then t' else t) F.qin F.Q = true

/-- The fact holds in all point sets without a 7-cap and without a convex octagon. -/
def Fact.Holds (F : Fact) : Prop := ∀ {n : ℕ} (c : Configuration n) {nc oct nc' oct'} {kd kd' : Fin n → Kind}, Wide.Sets c nc oct kd →
  Wide.Sets (horizReflect c) nc' oct' kd' → ∀ u v : Fin n, u < v →
    F.At (Wide.cls c kd kd' u v) (ptype c kd kd' u) (ptype c kd kd' v)

/-- The empty fact, for numbers outside the list. -/
def triv : Fact := ⟨fun _ => false, true, true, fun _ _ => false, true, fun _ _ => true⟩

theorem triv_holds : triv.Holds := fun _ _ _ _ _ _ _ _ _ _ _ _ h => by simp [triv] at h

/-! ### Entries -/

abbrev Tags := List (ℕ × Bool)
abbrev Ent := Wide.Cls × Tags

/-- What the bit `b` for the fact `F` says of the type `t` of the first (`s`) or of the second end. -/
def Fact.bit (F : Fact) (s : Bool) (t : PType) (b : Bool) : Bool := bif F.fst == s then side t F.pin F.P == b else !b || side t F.qin F.Q

/-- What a tag says; tags carry the number of the fact in a list. -/
def tag (Fs : List Fact) (s : Bool) (t : PType) (x : ℕ × Bool) : Bool := (Fs.getD x.1 triv).bit s t x.2

theorem Fact.At.one {F : Fact} {e : Wide.Cls} {t t' : PType} (H : F.At e t t') (hM : F.M e = true) :
    ∃ b, F.bit true t b = true ∧ F.bit false t' b = true := by
  have G := H hM
  refine ⟨side (bif F.fst then t else t') F.pin F.P, ?_⟩
  cases hf : F.fst <;> simp only [hf, cond_true, cond_false] at G ⊢
  · cases p : side t' F.pin F.P <;> simp [Fact.bit, hf, p, G]
  · cases p : side t F.pin F.P <;> simp [Fact.bit, hf, p, G]

inductive Sp where
  | leaf
  | split (g : ℕ) (a b : Sp)

def Sp.tags : Sp → List Tags
  | .leaf => [[]]
  | .split g a b => a.tags.map ((g, false) :: ·) ++ b.tags.map ((g, true) :: ·)

def Sp.ok (Fs : List Fact) (e : Wide.Cls) : Sp → Bool
  | .leaf => true
  | .split g a b => (Fs.getD g triv).M e && (a.ok Fs e && b.ok Fs e)

/-- One leaf fits. -/
theorem Sp.pick {Fs : List Fact} {e : Wide.Cls} {t t' : PType} (H : ∀ g, (Fs.getD g triv).At e t t') {s : Sp} (h : s.ok Fs e = true) :
    ∃ l ∈ s.tags, (∀ x ∈ l, tag Fs true t x = true) ∧ ∀ x ∈ l, tag Fs false t' x = true := by
  induction s with
  | leaf => exact ⟨[], by simp [Sp.tags], by simp, by simp⟩
  | split g a b iha ihb =>
    simp only [Sp.ok, Bool.and_eq_true] at h
    obtain ⟨b, h1, h2⟩ := (H g).one h.1
    cases b with
    | false =>
      obtain ⟨l, hl, l1, l2⟩ := iha h.2.1
      exact ⟨(g, false) :: l, by simp [Sp.tags, hl], List.forall_mem_cons.mpr ⟨h1, l1⟩, List.forall_mem_cons.mpr ⟨h2, l2⟩⟩
    | true =>
      obtain ⟨l, hl, l1, l2⟩ := ihb h.2.2
      exact ⟨(g, true) :: l, by simp [Sp.tags, hl], List.forall_mem_cons.mpr ⟨h1, l1⟩, List.forall_mem_cons.mpr ⟨h2, l2⟩⟩

/-- All entries: the leaves of the trees `T`, which belong to the parents in the list `P`. -/
def ents (P : List Wide.Cls) (T : List Sp) : List Ent := (P.zip T).flatMap fun x => x.2.tags.map (x.1, ·)

def condV (Fs : List Fact) (EL : List Ent) (e : Ent) (t : PType) : Prop := e ∈ EL ∧ Wide.Facts.condV e.1 t ∧ ∀ x ∈ e.2, tag Fs true t x = true
def condY (Fs : List Fact) (EL : List Ent) (e : Ent) (t : PType) : Prop := e ∈ EL ∧ Wide.Facts.condY e.1 t ∧ ∀ x ∈ e.2, tag Fs false t x = true

/-- **The entries of a complete list are classes of real point sets.** `P` contains all parents that satisfy `Cls.Ok`. -/
theorem real_split {Fs : List Fact} (hF : ∀ F ∈ Fs, F.Holds) {P : List Wide.Cls} (hP : ∀ e : Wide.Cls, e.Ok → ∃ m : ℕ, P[m]? = some e)
    {T : List Sp} (hl : P.length ≤ T.length) (hT : ((P.zip T).all fun x => x.2.ok Fs x.1) = true) {c : Configuration n} {nc oct nc' oct'}
    {kd kd' : Fin n → Kind} (S : Wide.Sets c nc oct kd) (S' : Wide.Sets (horizReflect c) nc' oct' kd') :
    ∃ cl, Classes c (ptype c kd kd') cl (condV Fs (ents P T)) (condY Fs (ents P T)) (fun e => e.1.lb) ∧
      ∀ u v, u < v → (cl u v).1.lb = (Wide.cls c kd kd' u v).lb := by
  have R := Wide.Facts.real_classes S S'
  haveI : Nonempty Ent := ⟨⟨⟨0, 0, 0, 0, 0, 0⟩, []⟩⟩
  refine refine (ε' := Ent) (lb' := fun e => e.1.lb) R fun u v uv => ?_
  have V := R.fst uv
  have Y := R.snd uv
  obtain ⟨m, hm⟩ := hP _ V.1
  obtain ⟨hm', em⟩ := List.getElem?_eq_some_iff.mp hm
  have hz : (Wide.cls c kd kd' u v, T[m]) ∈ P.zip T := by
    refine List.mem_of_getElem? (i := m) ?_
    rw [List.getElem?_zip_eq_some]
    exact ⟨hm, List.getElem?_eq_getElem _⟩
  have ok := List.all_eq_true.mp hT _ hz
  have H (g : ℕ) : (Fs.getD g triv).Holds := by
    rw [List.getD_eq_getElem?_getD]
    cases h : Fs[g]? with
    | none => exact triv_holds
    | some F => exact hF F (List.mem_of_getElem? h)
  obtain ⟨l, hl, l1, l2⟩ := Sp.pick (fun g => H g c S S' u v uv) ok
  have mem : (Wide.cls c kd kd' u v, l) ∈ ents P T := List.mem_flatMap.mpr ⟨_, hz, List.mem_map_of_mem hl⟩
  exact ⟨(_, l), rfl, ⟨mem, V, l1⟩, ⟨mem, Y, l2⟩⟩

/-! ### Two facts: G1 (proved in `Typed.TwoEnds`) and T1 (a definition only: not proved here and not used) -/

/-- G1: `(5,1)` in the set, `(5,2)` not; then `(2,5)` is in the set of the other end. -/
def gP (w : List ℕ) (_ : Kind) : Bool := Nat.beq (hgt w 0) 5
def gQ (w : List ℕ) (_ : Kind) : Bool := Nat.blt (hgt w 3) 2
def G1L : Fact := ⟨fun e => Nat.beq e.q 6, true, false, gP, false, gQ⟩
def G1R : Fact := ⟨fun e => Nat.beq e.qs 6, false, true, gP, true, gQ⟩

/-- T1, not proved here and not used: `(1,6)` and `(5,1)` in the set; then the set of the other end contains one of
`{(2,3),(5,2)}`, `{(2,4),(4,3)}`, `{(3,4),(4,2)}`, `{(2,5),(3,2)}`, `{(1,6),(2,2)}`. -/
def tP (w : List ℕ) (_ : Kind) : Bool := Nat.blt (hgt w 4) 1 && Nat.blt (hgt w 0) 6
def tQ (w : List ℕ) (_ : Kind) : Bool :=
  (Nat.blt (hgt w 3) 4 && Nat.blt (hgt w 0) 5) || ((Nat.blt (hgt w 3) 3 && Nat.blt (hgt w 1) 4) ||
    ((Nat.blt (hgt w 2) 3 && Nat.blt (hgt w 1) 5) || ((Nat.blt (hgt w 3) 2 && Nat.blt (hgt w 2) 5) ||
      (Nat.blt (hgt w 4) 1 && Nat.blt (hgt w 3) 5))))
def T1L : Fact := ⟨fun _ => true, true, true, tP, true, tQ⟩
def T1R : Fact := ⟨fun _ => true, false, false, tP, false, tQ⟩

theorem gP_iff {w : List ℕ} {k : Kind} : gP w k = true ↔ hgt w 0 = 5 := iff_of_eq Nat.beq_eq
theorem gQ_iff {w : List ℕ} {k : Kind} : gQ w k = true ↔ hgt w 3 < 2 := iff_of_eq Nat.blt_eq

theorem G1L_holds : G1L.Holds := by
  intro n c nc oct nc' oct' kd kd' _ _ u v uv hM hP
  have hM : Nat.beq (rank n c.cup true u v - 1) 6 = true := hM
  have hP : gP (rootWord c u) (kd u) = true := hP
  change gQ (rootWord c v) (kd v) = true
  rw [Nat.beq_eq] at hM
  rw [gP_iff] at hP
  rw [gQ_iff]
  exact (fact_G1 c oct uv (by omega) (by omega)).resolve_left (by omega)

theorem G1R_holds : G1R.Holds := by
  intro n c nc oct nc' oct' kd kd' _ _ u v uv hM hP
  have hM : Nat.beq (rank n (horizReflect c).cup true v.rev u.rev - 1) 6 = true := hM
  have hP : gP (inWord c v) (kd' v.rev) = true := hP
  change gQ (inWord c u) (kd' u.rev) = true
  rw [Nat.beq_eq] at hM
  rw [gP_iff] at hP
  rw [gQ_iff]
  exact (fact_G1' c oct' uv (by omega) (by omega)).resolve_left (by omega)

end TwoCase.Split

#print axioms TwoCase.Split.real_split
#print axioms TwoCase.Split.G1L_holds
#print axioms TwoCase.Split.G1R_holds
