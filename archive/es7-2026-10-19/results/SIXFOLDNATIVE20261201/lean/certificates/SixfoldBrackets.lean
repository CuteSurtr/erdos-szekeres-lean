import SixfoldArchiveCuts
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-! Rotations and permutations bind signed brackets to the historical 5,710 orbit variables. -/

set_option autoImplicit false
namespace SixfoldBrackets
open SixfoldOrientationCuts CheckedQuadratic ErdosSzekeres

structure Triple where
  a : Nat
  b : Nat
  c : Nat
  deriving DecidableEq,Inhabited

def Triple.turn (t : Triple) (k : Nat) : Triple := ⟨rotated t.a k,rotated t.b k,rotated t.c k⟩
def Triple.cycle (t : Triple) : Triple := ⟨t.b,t.c,t.a⟩
def Triple.flip (t : Triple) : Triple := ⟨t.a,t.c,t.b⟩
def Triple.cycles (t : Triple) : Nat → Triple
  | 0 => t
  | k+1 => (t.cycles k).cycle
noncomputable def Triple.area (t : Triple) (x : Assignment 20) : ℝ :=
  orient (standard x t.a) (standard x t.b) (standard x t.c)

private theorem spin_add (a b : Nat) (p : XY) : spin (a+b) p=spin a (spin b p) := by
  induction a with
  | zero => simp [spin]
  | succ a ih => simp [Nat.succ_add,spin,ih]

private theorem spin_six (p : XY) : spin 6 p=p := by
  ext <;> simp [spin]
private theorem spin_periods (k : Nat) (p : XY) : spin (6*k) p=p := by
  induction k with
  | zero => rfl
  | succ k ih => rw [Nat.mul_succ,spin_add,spin_six,ih]

private theorem spin_mod (k : Nat) (p : XY) : spin (k%6) p=spin k p := by
  calc spin (k%6) p=spin (k%6) (spin (6*(k/6)) p) := by rw [spin_periods]
       _=spin (k%6+6*(k/6)) p := (spin_add ..).symm
       _=spin k p := by rw [Nat.mod_add_div]

theorem rotated_point (x : Assignment 20) (v k : Nat) :
    oblique x (rotated v k)=spin k (oblique x v) := by
  have d : rotated v k/6=v/6 := by unfold rotated;omega
  have m : rotated v k%6=(k+v%6)%6 := by unfold rotated;omega
  have h₁ : ix (rotated v k)=ix v := Fin.ext (by simp [ix,d])
  have h₂ : iy (rotated v k)=iy v := Fin.ext (by simp [iy,d])
  simp [oblique,h₁,h₂,m,spin_mod,spin_add]

private def det (a b c : XY) : ℝ := (b.1-a.1)*(c.2-a.2)-(b.2-a.2)*(c.1-a.1)
private theorem spin_det (k : Nat) (a b c : XY) :
    det (spin k a) (spin k b) (spin k c)=det a b c := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [←ih]
    simp only [spin,det]
    ring

theorem turn_area (t : Triple) (k : Nat) (x : Assignment 20) : (t.turn k).area x=t.area x := by
  simp only [Triple.area,Triple.turn,oriented_standard]
  congr 1
  change det (oblique x (rotated _ k)) (oblique x (rotated _ k)) (oblique x (rotated _ k))=_
  simpa only [rotated_point] using spin_det k (oblique x t.a) (oblique x t.b) (oblique x t.c)

theorem cycle_area (t : Triple) (x : Assignment 20) : t.cycle.area x=t.area x := orient_cycle ..
theorem flip_area (t : Triple) (x : Assignment 20) : t.flip.area x= -t.area x := orient_swap ..
theorem cycles_area (t : Triple) (k : Nat) (x : Assignment 20) : (t.cycles k).area x=t.area x := by
  induction k with
  | zero => rfl
  | succ k ih => rw [Triple.cycles,cycle_area,ih]

def representative (v : Nat) : Triple :=
  let n := (orbitKeys[v-1]?).getD 0
  ⟨n/3600,n/60%60,n%60⟩

private theorem decode_key (a b c : Nat) (hb : b<60) (hc : c<60) :
    (⟨(key a b c)/3600,(key a b c)/60%60,(key a b c)%60⟩:Triple)=⟨a,b,c⟩ := by
  simp only [key,Triple.mk.injEq]
  omega

/-- The choice of the strictly positive canonical sign is total for a general-position input. -/
theorem represented (x : Assignment 20)
    (gp : ∀ a b c : Nat,a<b → b<c → c<60 → orient (standard x a) (standard x b) (standard x c)≠0) :
    ∃ σ,Represents x σ := by
  classical
  use fun v ↦ decide (0<(representative v).area x)
  intro a b c v ab bc c60 _ hv
  have eq : representative v=⟨a,b,c⟩ := by
    unfold representative
    simp only [hv,Option.getD_some]
    exact decode_key _ _ _ (lt_trans bc c60) c60
  simp only [eq,Triple.area,decide_eq_true_eq]
  split_ifs with h
  · exact h
  · exact lt_of_le_of_ne (le_of_not_gt h) (gp _ _ _ ab bc c60)

structure Label where
  var : Nat
  turn : Nat
  cycle : Nat
  flip : Bool
  positive : Bool
  deriving Inhabited,DecidableEq

def normalized (t : Triple) (l : Label) : Triple :=
  let u := (t.turn l.turn).cycles l.cycle
  if l.flip then u.flip else u

def falsifiedLit (l : Label) : ℤ := if l.positive then -(l.var:ℤ) else l.var

def Valid (clause : List ℤ) (t : Triple) (l : Label) : Prop :=
  let r := representative l.var
  0<l.var ∧ r.a<r.b ∧ r.b<r.c ∧ r.c<60 ∧
    orbitKeys[l.var-1]?=some (key r.a r.b r.c) ∧ normalized t l=r ∧ falsifiedLit l∈clause

instance (clause : List ℤ) (t : Triple) (l : Label) : Decidable (Valid clause t l) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _))

def signed {R : Type*} [Neg R] (b : Bool) (y : R) := if b then y else -y

noncomputable def magnitude (x : Assignment 20) (v : Nat) := |(representative v).area x|
def Label.sign (l : Label) := l.positive != l.flip

theorem factor {cl : List ℤ} {t : Triple} {l : Label} (h : Valid cl t l) (x : Assignment 20) (σ : Nat → Bool)
    (model : Represents x σ) (fails : ¬Satisfies cl σ) :
    0<magnitude x l.var ∧ t.area x=signed l.sign (magnitude x l.var) := by
  obtain ⟨positive,ab,bc,c60,key_eq,normalize,member⟩ := h
  have choice : σ l.var=l.positive := by
    by_contra disagree
    apply fails
    refine ⟨falsifiedLit l,member,?_⟩
    cases hp:l.positive <;> cases hs:σ l.var <;> simp [falsifiedLit,positive,hp,hs] at disagree ⊢
  have sign := model _ _ _ _ ab bc c60 positive key_eq
  change (if σ l.var then 0<(representative l.var).area x else (representative l.var).area x<0) at sign
  rw [choice] at sign
  have coord := congrArg (fun s : Triple ↦ s.area x) normalize
  cases hp:l.positive <;> cases hf:l.flip <;>
    simp [normalized,hf,flip_area,cycles_area,turn_area] at coord <;>
    simp [hp] at sign <;>
    simp [magnitude,abs_of_pos,abs_of_neg,sign,Label.sign,signed,hp,hf] <;> linarith

end SixfoldBrackets

assert_no_sorry SixfoldBrackets.factor
assert_no_sorry SixfoldBrackets.represented
