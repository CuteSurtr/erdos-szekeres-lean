import OneLetter.Check1
import OneLetter.Check2
import OneLetter.Order

/-!
# Window systems

`Sys V` is the abstract form of the points of a one-letter window: flags, arrows with types, and an alternating
orientation `chi` that obeys the local tables of `Finite.lean`.  If the arrows are transitive, `Order.lean` applies.
Otherwise some point is the base of a closed walk with three arrows; the word of that point may be replaced by the
word `rho` (both flags `true`), and a system that contains `rho` has transitive arrows.
-/

namespace OneLetter

structure Sys (V : Type*) [LinearOrder V] where
  /-- the set `Z` of the word is empty -/
  e : V → Bool
  /-- the set `T` of the word is empty -/
  g : V → Bool
  /-- the arrow of `x < y` is reversed -/
  r : V → V → Bool
  /-- the arrow of `x < y` has type 2 -/
  t : V → V → Bool
  chi : V → V → V → Bool
  swap12 : ∀ {x y z : V}, x ≠ y → y ≠ z → x ≠ z → chi y x z = !chi x y z
  swap23 : ∀ {x y z : V}, x ≠ y → y ≠ z → x ≠ z → chi x z y = !chi x y z
  pair : ∀ {x y : V}, x < y → pairOk (r x y) (t x y) (e x) (g x) (e y) (g y) = true
  col : ∀ {x y z : V}, x < y → y < z → colOk (r x y) (t x y) (r y z) (t y z) (chi x y z) = true
  sig : ∀ {w x y z : V}, w < x → x < y → y < z →
    sigOk (chi w x y) (chi w x z) (chi w y z) (chi x y z) = true

namespace Sys

variable {V : Type*} [LinearOrder V] (s : Sys V)

/-- `x => y`. -/
def arrow (x y : V) : Bool := if x < y then !s.r x y else s.r y x

/-- the arrow between `x` and `y` has type 2. -/
def ty (x y : V) : Bool := if x < y then s.t x y else s.t y x

theorem ty_comm {x y : V} (h : x ≠ y) : s.ty x y = s.ty y x := by
  unfold ty; rcases lt_or_gt_of_ne h with h | h <;> simp [h, h.not_gt]

theorem arrow_swap {x y : V} (h : x ≠ y) : s.arrow y x = !s.arrow x y := by
  unfold arrow; rcases lt_or_gt_of_ne h with h | h <;> simp [h, h.not_gt]

/-! ### Transfer to `Fin 4` -/

section transfer

variable {p : Fin 4 → V} (hp : StrictMono p)
include hp

theorem valid4 : Valid4 (fun i => s.e (p i)) (fun i => s.g (p i)) (fun i j => s.r (p i) (p j))
    (fun i j => s.t (p i) (p j)) (fun i j k => s.chi (p i) (p j) (p k)) :=
  ⟨fun _ _ h => s.pair (hp h), fun _ _ _ h h' => s.col (hp h) (hp h'),
    s.sig (hp (by decide)) (hp (by decide)) (hp (by decide))⟩

theorem arrow_eq (i j : Fin 4) (h : i ≠ j) : s.arrow (p i) (p j) =
    arr (tab (s.r (p 0) (p 1)) (s.r (p 0) (p 2)) (s.r (p 0) (p 3)) (s.r (p 1) (p 2)) (s.r (p 1) (p 3))
      (s.r (p 2) (p 3))) i j := by
  unfold arrow arr
  fin_cases i <;> fin_cases j <;> first
    | exact absurd rfl h
    | simp [hp.lt_iff_lt, tab]

theorem ty_eq (i j : Fin 4) (h : i ≠ j) : s.ty (p i) (p j) =
    typ (tab (s.t (p 0) (p 1)) (s.t (p 0) (p 2)) (s.t (p 0) (p 3)) (s.t (p 1) (p 2)) (s.t (p 1) (p 3))
      (s.t (p 2) (p 3))) i j := by
  unfold ty typ
  fin_cases i <;> fin_cases j <;> first
    | exact absurd rfl h
    | simp [hp.lt_iff_lt, tab]

theorem chi_eq (i j k : Fin 4) (hij : i ≠ j) (hjk : j ≠ k) (hik : i ≠ k) : s.chi (p i) (p j) (p k) =
    OneLetter.chi (ctab (s.chi (p 0) (p 1) (p 2)) (s.chi (p 0) (p 1) (p 3)) (s.chi (p 0) (p 2) (p 3))
      (s.chi (p 1) (p 2) (p 3))) i j k := by
  have a12 (x y z : Fin 4) (h1 : x ≠ y) (h2 : y ≠ z) (h3 : x ≠ z) := s.swap12 (hp.injective.ne h1) (hp.injective.ne h2)
    (hp.injective.ne h3)
  have a23 (x y z : Fin 4) (h1 : x ≠ y) (h2 : y ≠ z) (h3 : x ≠ z) := s.swap23 (hp.injective.ne h1) (hp.injective.ne h2)
    (hp.injective.ne h3)
  have cyc (x y z : Fin 4) (h1 : x ≠ y) (h2 : y ≠ z) (h3 : x ≠ z) :
      s.chi (p y) (p z) (p x) = s.chi (p x) (p y) (p z) := by
    rw [a23 y x z h1.symm h3 h2, a12 x y z h1 h2 h3, Bool.not_not]
  have cyc' (x y z : Fin 4) (h1 : x ≠ y) (h2 : y ≠ z) (h3 : x ≠ z) :
      s.chi (p z) (p x) (p y) = s.chi (p x) (p y) (p z) := by
    rw [cyc z x y h3.symm h1 h2.symm]
  have rev (x y z : Fin 4) (h1 : x ≠ y) (h2 : y ≠ z) (h3 : x ≠ z) :
      s.chi (p z) (p y) (p x) = !s.chi (p x) (p y) (p z) := by
    rw [a12 y z x h2 h3.symm h1.symm, cyc x y z h1 h2 h3]
  have base (x y z : Fin 4) (h1 : x < y) (h2 : y < z) :
      ctab (s.chi (p 0) (p 1) (p 2)) (s.chi (p 0) (p 1) (p 3)) (s.chi (p 0) (p 2) (p 3))
        (s.chi (p 1) (p 2) (p 3)) x y z = s.chi (p x) (p y) (p z) := by
    fin_cases x <;> fin_cases y <;> fin_cases z <;> first
      | rfl
      | exact absurd h1 (by decide)
      | exact absurd h2 (by decide)
  unfold OneLetter.chi
  rcases lt_or_gt_of_ne hij with h1 | h1 <;> rcases lt_or_gt_of_ne hjk with h2 | h2 <;>
    rcases lt_or_gt_of_ne hik with h3 | h3 <;>
    simp only [Fin.val_fin_lt, h1, h2, h3, h1.not_gt, h2.not_gt, h3.not_gt, if_true, if_false]
  · rw [base i j k h1 h2]
  · exact absurd (h1.trans h2) h3.not_gt
  · rw [base i k j h3 h2, a23 i k j hik hjk.symm hij]
  · rw [base k i j h3 h1, cyc k i j hik.symm hij hjk.symm]
  · rw [base j i k h1 h3, a12 j i k hij.symm hik hjk]
  · rw [base j k i h2 h3, cyc' j k i hjk hik.symm hij.symm]
  · exact absurd (h2.trans h1) h3.not_gt
  · rw [base k j i h2 h1, rev k j i hjk.symm hij.symm hik.symm]

end transfer

/-- Any four distinct points can be listed increasingly. -/
theorem list4 {a b c d : V} (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) :
    ∃ (p : Fin 4 → V) (_ : StrictMono p) (i j k l : Fin 4), p i = a ∧ p j = b ∧ p k = c ∧ p l = d ∧
      i ≠ j ∧ i ≠ k ∧ i ≠ l ∧ j ≠ k ∧ j ≠ l ∧ k ≠ l := by
  classical
  let S : Finset V := {a, b, c, d}
  have card : S.card = 4 := by simp [S, *]
  have mem (x : V) (hx : x ∈ S) : ∃ i, S.orderEmbOfFin card i = x := by
    have : x ∈ Set.range (S.orderEmbOfFin card) := by rw [Finset.range_orderEmbOfFin]; exact hx
    exact this
  obtain ⟨i, hi⟩ := mem a (by simp [S])
  obtain ⟨j, hj⟩ := mem b (by simp [S])
  obtain ⟨k, hk⟩ := mem c (by simp [S])
  obtain ⟨l, hl⟩ := mem d (by simp [S])
  refine ⟨_, (S.orderEmbOfFin card).strictMono, i, j, k, l, hi, hj, hk, hl,
    fun h => hab (by rw [← hi, ← hj, h]), fun h => hac (by rw [← hi, ← hk, h]), fun h => had (by rw [← hi, ← hl, h]),
    fun h => hbc (by rw [← hj, ← hk, h]), fun h => hbd (by rw [← hj, ← hl, h]), fun h => hcd (by rw [← hk, ← hl, h])⟩

/-- The four-point rule in the arrow order, and no two consecutive caps. -/
theorem four {x y z w : V} (hxy : x ≠ y) (hxz : x ≠ z) (hxw : x ≠ w) (hyz : y ≠ z) (hyw : y ≠ w) (hzw : z ≠ w)
    (xy : s.arrow x y = true) (yz : s.arrow y z = true) (zw : s.arrow z w = true) (xz : s.arrow x z = true)
    (yw : s.arrow y w = true) (xw : s.arrow x w = true) :
    sigOk (s.chi x y z) (s.chi x y w) (s.chi x z w) (s.chi y z w) = true ∧
      (s.chi x y z || s.chi y z w) = true := by
  obtain ⟨p, hp, i, j, k, l, rfl, rfl, rfl, rfl, ij, ik, il, jk, jl, kl⟩ := list4 hxy hxz hxw hyz hyw hzw
  have h := models4_spec check1 (s.valid4 hp)
  rw [s.arrow_eq hp _ _ (by assumption)] at xy yz zw xz yw xw
  rw [s.chi_eq hp i j k ij jk ik, s.chi_eq hp i j l ij jl il, s.chi_eq hp i k l ik kl il, s.chi_eq hp j k l jk kl jl]
  have h1 := imp_spec (imp_spec (all4_spec (imp_spec (all4_spec (all4_spec h i) j) xy) k) yz) xz
  have h2 := imp_spec (imp_spec (imp_spec (all4_spec h1 l) zw) yw) xw
  simpa only [Bool.and_eq_true] using h2

/-- The base of a closed walk receives only type 2 and sends only type 1. -/
theorem base {o a b p : V} (hoa : o ≠ a) (hob : o ≠ b) (hab : a ≠ b) (hpo : p ≠ o) (hpa : p ≠ a) (hpb : p ≠ b)
    (oa : s.arrow o a = true) (ab : s.arrow a b = true) (bo : s.arrow b o = true)
    (t1 : s.ty o a = false) (t2 : s.ty b o = true) :
    (s.arrow p o = true → s.ty p o = true) ∧ (s.arrow o p = true → s.ty o p = false) := by
  obtain ⟨q, hq, i, j, k, l, rfl, rfl, rfl, rfl, ij, ik, il, jk, jl, kl⟩ :=
    list4 hoa hob hpo.symm hab hpa.symm hpb.symm
  have h := models4_spec check2 (s.valid4 hq)
  rw [s.arrow_eq hq _ _ (by assumption)] at oa ab
  rw [s.arrow_eq hq _ _ ik.symm] at bo
  rw [s.ty_eq hq _ _ ij] at t1
  rw [s.ty_eq hq _ _ ik.symm] at t2
  rw [s.arrow_eq hq _ _ il.symm, s.ty_eq hq _ _ il.symm, s.arrow_eq hq _ _ il, s.ty_eq hq _ _ il]
  have h1 := imp_spec (imp_spec (all4_spec (all4_spec h i) j) oa) (by rw [t1]; rfl)
  have h2 := imp_spec (imp_spec (imp_spec (all4_spec h1 k) ab) bo) t2
  have h3 := imp_spec (imp_spec (imp_spec (all4_spec h2 l) (by simpa using il.symm)) (by simpa using jl.symm))
    (by simpa using kl.symm)
  simp only [Bool.and_eq_true] at h3
  refine ⟨fun h => imp_spec h3.1 h, fun h => ?_⟩
  simpa using imp_spec h3.2 h

/-! ### Triangles -/

set_option synthInstance.maxSize 10000 in
set_option synthInstance.maxHeartbeats 0 in
theorem tri_check (ex gx ey gy ez gz a b c : Bool) (h1 : pairOk false a ex gx ey gy = true)
    (h2 : pairOk false b ey gy ez gz = true) (h3 : pairOk true c ex gx ez gz = true) :
    ¬ (a = b ∧ b = c) ∧ ¬ (a = false ∧ c = true ∧ ex = true ∧ gx = true) ∧
      ¬ (b = false ∧ a = true ∧ ey = true ∧ gy = true) ∧ ¬ (c = false ∧ b = true ∧ ez = true ∧ gz = true) := by
  revert ex gx ey gy ez gz a b c; decide

set_option synthInstance.maxSize 10000 in
set_option synthInstance.maxHeartbeats 0 in
theorem tri_check' (ex gx ey gy ez gz a b c : Bool) (h1 : pairOk true a ex gx ey gy = true)
    (h2 : pairOk true b ey gy ez gz = true) (h3 : pairOk false c ex gx ez gz = true) :
    ¬ (a = b ∧ b = c) ∧ ¬ (c = false ∧ a = true ∧ ex = true ∧ gx = true) ∧
      ¬ (a = false ∧ b = true ∧ ey = true ∧ gy = true) ∧ ¬ (b = false ∧ c = true ∧ ez = true ∧ gz = true) := by
  revert ex gx ey gy ez gz a b c; decide

/-- A directed triangle does not have three equal types, and `rho` (both flags) is not the base of one. -/
theorem triangle {x y z : V} (hxy : x ≠ y) (hyz : y ≠ z) (hxz : x ≠ z) (xy : s.arrow x y = true)
    (yz : s.arrow y z = true) (zx : s.arrow z x = true) :
    ¬ (s.ty x y = s.ty y z ∧ s.ty y z = s.ty z x) ∧
      ¬ (s.ty x y = false ∧ s.ty z x = true ∧ s.e x = true ∧ s.g x = true) := by
  have aux {u v : V} (uv : u < v) : s.arrow u v = !s.r u v ∧ s.arrow v u = s.r u v ∧ s.ty u v = s.t u v ∧
      s.ty v u = s.t u v := by simp [arrow, ty, uv, uv.not_gt]
  have up {a b c : V} (ab : a < b) (bc : b < c) (h1 : s.arrow a b = true) (h2 : s.arrow b c = true)
      (h3 : s.arrow c a = true) := by
    have ac := ab.trans bc
    rw [(aux ab).1, Bool.not_eq_true'] at h1; rw [(aux bc).1, Bool.not_eq_true'] at h2; rw [(aux ac).2.1] at h3
    have p1 := s.pair ab; have p2 := s.pair bc; have p3 := s.pair ac
    rw [h1] at p1; rw [h2] at p2; rw [h3] at p3
    exact tri_check _ _ _ _ _ _ _ _ _ p1 p2 p3
  have down {a b c : V} (ab : a < b) (bc : b < c) (h1 : s.arrow b a = true) (h2 : s.arrow c b = true)
      (h3 : s.arrow a c = true) := by
    have ac := ab.trans bc
    rw [(aux ab).2.1] at h1; rw [(aux bc).2.1] at h2; rw [(aux ac).1, Bool.not_eq_true'] at h3
    have p1 := s.pair ab; have p2 := s.pair bc; have p3 := s.pair ac
    rw [h1] at p1; rw [h2] at p2; rw [h3] at p3
    exact tri_check' _ _ _ _ _ _ _ _ _ p1 p2 p3
  rcases lt_or_gt_of_ne hxy with h1 | h1 <;> rcases lt_or_gt_of_ne hyz with h2 | h2 <;>
    rcases lt_or_gt_of_ne hxz with h3 | h3
  · have := up h1 h2 xy yz zx
    rw [(aux h1).2.2.1, (aux h2).2.2.1, (aux h3).2.2.2]; grind
  · exact absurd (h1.trans h2) h3.not_gt
  · have := down h3 h2 zx yz xy
    rw [(aux h1).2.2.1, (aux h2).2.2.2, (aux h3).2.2.2]; grind
  · have := up h3 h1 zx xy yz
    rw [(aux h1).2.2.1, (aux h2).2.2.2, (aux h3).2.2.1]; grind
  · have := down h1 h3 xy zx yz
    rw [(aux h1).2.2.2, (aux h2).2.2.1, (aux h3).2.2.2]; grind
  · have := up h2 h3 yz zx xy
    rw [(aux h1).2.2.2, (aux h2).2.2.1, (aux h3).2.2.1]; grind
  · exact absurd (h2.trans h1) h3.not_gt
  · have := down h2 h1 yz xy zx
    rw [(aux h1).2.2.2, (aux h2).2.2.2, (aux h3).2.2.1]; grind

/-- A directed triangle. -/
def Tri (x y z : V) : Prop :=
  x ≠ y ∧ y ≠ z ∧ x ≠ z ∧ s.arrow x y = true ∧ s.arrow y z = true ∧ s.arrow z x = true

theorem Tri.rot {x y z : V} (h : s.Tri x y z) : s.Tri y z x :=
  ⟨h.2.1, h.2.2.1.symm, h.1.symm, h.2.2.2.2.1, h.2.2.2.2.2, h.2.2.2.1⟩

/-- Every directed triangle can be read as a closed walk from a base. -/
theorem Tri.exists_base {x y z : V} (h : s.Tri x y z) :
    ∃ o a b, s.Tri o a b ∧ s.ty o a = false ∧ s.ty b o = true := by
  have h1 := (s.triangle h.1 h.2.1 h.2.2.1 h.2.2.2.1 h.2.2.2.2.1 h.2.2.2.2.2).1
  cases a : s.ty x y <;> cases b : s.ty y z <;> cases c : s.ty z x <;> simp only [a, b, c] at h1
  · simp at h1
  · exact ⟨x, y, z, h, a, c⟩
  · exact ⟨z, x, y, h.rot.rot, c, b⟩
  · exact ⟨x, y, z, h, a, c⟩
  · exact ⟨y, z, x, h.rot, b, a⟩
  · exact ⟨y, z, x, h.rot, b, a⟩
  · exact ⟨z, x, y, h.rot.rot, c, b⟩
  · simp at h1

/-- `o` receives only arrows of type 2 and sends only arrows of type 1. -/
def IsBase (o : V) : Prop :=
  ∀ p, p ≠ o → (s.arrow p o = true → s.ty p o = true) ∧ (s.arrow o p = true → s.ty o p = false)

theorem Tri.isBase {o a b : V} (h : s.Tri o a b) (t1 : s.ty o a = false) (t2 : s.ty b o = true) : s.IsBase o := by
  intro p hp
  have oa := h.2.2.2.1
  have bo := h.2.2.2.2.2
  by_cases pa : p = a
  · subst pa
    exact ⟨fun h' => by rw [s.arrow_swap h.1, oa] at h'; exact Bool.noConfusion h', fun _ => t1⟩
  by_cases pb : p = b
  · subst pb
    exact ⟨fun _ => t2, fun h' => by rw [s.arrow_swap h.2.2.1.symm, bo] at h'; exact Bool.noConfusion h'⟩
  exact s.base h.1 h.2.2.1 h.2.1 hp pa pb oa h.2.2.2.2.1 bo t1 t2

/-- A point whose word is `rho` is like a base. -/
theorem isBase_of_rho {o : V} (he : s.e o = true) (hg : s.g o = true) : s.IsBase o := by
  intro p hp
  rcases lt_or_gt_of_ne hp with h | h
  · have := s.pair h
    rw [he, hg] at this
    simp only [arrow, ty, h, h.not_gt, if_true, if_false]
    revert this; cases s.r p o <;> cases s.t p o <;> cases s.e p <;> cases s.g p <;> decide
  · have := s.pair h
    rw [he, hg] at this
    simp only [arrow, ty, h, h.not_gt, if_true, if_false]
    revert this; cases s.r o p <;> cases s.t o p <;> cases s.e p <;> cases s.g p <;> decide

/-- Two different points cannot both be bases. -/
theorem IsBase.unique {o q : V} (ho : s.IsBase o) (hq : s.IsBase q) : o = q := by
  by_contra h
  have h1 := ho q (Ne.symm h)
  have h2 := hq o h
  have sw := s.arrow_swap h
  have c := s.ty_comm h
  cases a : s.arrow o q
  · rw [a] at sw; have e1 := h1.1 sw; have e2 := h2.2 sw; rw [e1] at e2; exact Bool.noConfusion e2
  · have e1 := h1.2 a; have e2 := h2.1 a; rw [e1] at e2; exact Bool.noConfusion e2

/-- If `rho` occurs, the arrows are transitive. -/
theorem no_tri_of_rho {o : V} (he : s.e o = true) (hg : s.g o = true) {x y z : V} : ¬ s.Tri x y z := by
  intro h
  obtain ⟨q, a, b, h', t1, t2⟩ := h.exists_base
  obtain rfl := (s.isBase_of_rho he hg).unique s (h'.isBase s t1 t2)
  exact (s.triangle h'.1 h'.2.1 h'.2.2.1 h'.2.2.2.1 h'.2.2.2.2.1 h'.2.2.2.2.2).2 ⟨t1, t2, he, hg⟩

/-- Replace the word of a base by `rho`; nothing else changes. -/
def rep (o : V) (ho : s.IsBase o) : Sys V where
  e x := if x = o then true else s.e x
  g x := if x = o then true else s.g x
  r x y := if x = o ∨ y = o then false else s.r x y
  t x y := if y = o then true else if x = o then false else s.t x y
  chi := s.chi
  swap12 := s.swap12
  swap23 := s.swap23
  sig := s.sig
  pair := by
    intro x y xy
    have h := s.pair xy
    by_cases yo : y = o
    · subst yo
      have b := ho x xy.ne
      simp only [arrow, ty, xy, xy.not_gt, if_true, if_false] at b
      simp only [xy.ne, if_true, if_false, or_true]
      revert b h
      cases s.r x y <;> cases s.t x y <;> cases s.e x <;> cases s.g x <;> cases s.e y <;> cases s.g y <;> decide
    · by_cases xo : x = o
      · subst xo
        have b := ho y xy.ne'
        simp only [arrow, ty, xy, xy.not_gt, if_true, if_false] at b
        simp only [yo, if_true, if_false, true_or]
        revert b h
        cases s.r x y <;> cases s.t x y <;> cases s.e x <;> cases s.g x <;> cases s.e y <;> cases s.g y <;> decide
      · simpa only [xo, yo, if_false, or_self] using h
  col := by
    intro x y z xy yz
    have h := s.col xy yz
    by_cases zo : z = o
    · subst zo
      have b := ho y yz.ne
      simp only [arrow, ty, yz, yz.not_gt, if_true, if_false] at b
      simp only [yz.ne, (xy.trans yz).ne, if_true, if_false, or_true, or_self]
      revert b h
      cases s.r x y <;> cases s.t x y <;> cases s.r y z <;> cases s.t y z <;> cases s.chi x y z <;> decide
    · by_cases yo : y = o
      · subst yo
        simp only [zo, xy.ne, if_true, if_false, or_true, true_or]
        cases s.chi x y z <;> decide
      · by_cases xo : x = o
        · subst xo
          have b := ho y xy.ne'
          simp only [arrow, ty, xy, xy.not_gt, if_true, if_false] at b
          simp only [yo, zo, if_true, if_false, true_or, or_self]
          revert b h
          cases s.r x y <;> cases s.t x y <;> cases s.r y z <;> cases s.t y z <;> cases s.chi x y z <;> decide
        · simpa only [xo, yo, zo, if_false, or_self] using h

/-- Eight points in convex position (all ordered triples of some cyclic order are positive). -/
def HasOct {V : Type*} (chi : V → V → V → Bool) : Prop :=
  ∃ e : Fin 8 → V, Function.Injective e ∧ ∀ i j k, i < j → j < k → chi (e i) (e j) (e k) = true

theorem card_of_order {V : Type*} [Fintype V] (lt : V → V → Prop) [IsStrictTotalOrder V lt] (chi : V → V → V → Bool)
    (h12 : ∀ {x y z : V}, x ≠ y → y ≠ z → x ≠ z → chi y x z = !chi x y z)
    (h23 : ∀ {x y z : V}, x ≠ y → y ≠ z → x ≠ z → chi x z y = !chi x y z)
    (h4 : ∀ {x y z w : V}, lt x y → lt y z → lt z w →
      sigOk (chi x y z) (chi x y w) (chi x z w) (chi y z w) = true ∧ (chi x y z || chi y z w) = true)
    (noOct : ¬ HasOct chi) : Fintype.card V ≤ 22 := by
  classical
  letI := linearOrderOfSTO lt
  exact Signs.card_le (chi := chi) ⟨h12, h23, h4⟩ noOct

theorem card_of_no_tri [Fintype V] (noOct : ¬ HasOct s.chi) (h : ∀ x y z, ¬ s.Tri x y z) :
    Fintype.card V ≤ 22 := by
  let lt (x y : V) : Prop := x ≠ y ∧ s.arrow x y = true
  have tr {x y z : V} (xy : lt x y) (yz : lt y z) : lt x z := by
    have hxz : x ≠ z := by
      rintro rfl
      have := s.arrow_swap xy.1
      rw [xy.2, yz.2] at this; exact Bool.noConfusion this
    refine ⟨hxz, ?_⟩
    by_contra hn
    have zx : s.arrow z x = true := by rw [s.arrow_swap hxz]; simpa using hn
    exact h x y z ⟨xy.1, yz.1, hxz, xy.2, yz.2, zx⟩
  haveI : IsStrictTotalOrder V lt :=
    { trichotomous := by
        intro x y
        by_cases hxy : x = y
        · exact Or.inr (Or.inl hxy)
        · cases a : s.arrow x y
          · refine Or.inr (Or.inr ⟨Ne.symm hxy, ?_⟩); rw [s.arrow_swap hxy, a]; rfl
          · exact Or.inl ⟨hxy, a⟩
      irrefl := fun x hx => hx.1 rfl
      trans := fun x y z => tr }
  apply card_of_order lt s.chi s.swap12 s.swap23 _ noOct
  intro x y z w xy yz zw
  have xz := tr xy yz
  have yw := tr yz zw
  have xw := tr xz zw
  exact s.four xy.1 xz.1 xw.1 yz.1 yw.1 zw.1 xy.2 yz.2 zw.2 xz.2 yw.2 xw.2

/-- **Abstract form of Theorem K6.**  A window system without eight points in convex position has at most 22 points. -/
theorem card_le [Fintype V] (noOct : ¬ HasOct s.chi) : Fintype.card V ≤ 22 := by
  by_cases h : ∃ x y z, s.Tri x y z
  · obtain ⟨x, y, z, h⟩ := h
    obtain ⟨o, a, b, h', t1, t2⟩ := h.exists_base
    have ho := h'.isBase s t1 t2
    refine (s.rep o ho).card_of_no_tri noOct fun x y z => ?_
    exact (s.rep o ho).no_tri_of_rho (o := o) (by simp [rep]) (by simp [rep])
  · push_neg at h
    exact s.card_of_no_tri noOct h

end Sys

end OneLetter
