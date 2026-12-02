import CapSignA
import CapSignB

/-!
# The two hull orders on the external orbits

`HullGeo` is the interface to the plane: membership in the point set, general position, absence of a convex
heptagon, and membership in the convex hull of one or two orbits. Every field is proved for the real plane in
`CapPlane`. Everything in this file is derived from these fields and from the sign derivations.
-/

namespace ErdosSzekeres.CapOrbit

structure HullGeo (Pt : Type) extends Geo Pt where
  /-- membership in the point set -/
  mem : Pt → Prop
  memR : ∀ {x : Pt}, mem x → mem (R x)
  /-- general position -/
  gp : ∀ {x y z : Pt}, mem x → mem y → mem z → x ≠ y → x ≠ z → y ≠ z → Pos x y z ∨ Pos x z y
  /-- no convex heptagon -/
  no7 : ∀ {v0 v1 v2 v3 v4 v5 v6 : Pt}, mem v0 → mem v1 → mem v2 → mem v3 → mem v4 → mem v5 →
    mem v6 → Hept toGeo v0 v1 v2 v3 v4 v5 v6 → False
  npos : ∀ {x : Pt}, x ≠ O → Pos O x (R x)
  tpos : ∀ {x : Pt}, Pos O x (R x) → Pos x (R x) (R (R x))
  /-- `In1 x z`: `z` is in the triangle of the orbit of `x` -/
  In1 : Pt → Pt → Prop
  /-- `In2 x y z`: `z` is in the hull of the orbits of `x` and `y` -/
  In2 : Pt → Pt → Pt → Prop
  in1_R : ∀ {x z : Pt}, In1 x z → In1 x (R z)
  in2_R : ∀ {x y z : Pt}, In2 x y z → In2 x y (R z)
  in2_left : ∀ x y : Pt, In2 x y x
  in2_right : ∀ x y : Pt, In2 x y y
  in2_swap : ∀ {x y z : Pt}, In2 x y z → In2 y x z
  in2_mono : ∀ {x y u v z : Pt}, In2 x y u → In2 x y v → In2 u v z → In2 x y z
  in2_rot : ∀ {x y z : Pt}, In2 (R x) y z → In2 x y z
  in1_rot : ∀ {x z : Pt}, In1 (R x) z → In1 x z
  in2_self : ∀ {x z : Pt}, In2 x x z → In1 x z
  in1_in2 : ∀ {x y z : Pt}, In1 x z → In2 x y z
  tri2 : ∀ {u v x : Pt}, Pos O u v → ¬ Pos O x u → ¬ Pos O v x → ¬ Pos v u x → In2 u v x
  tri1 : ∀ {y x : Pt}, Pos O y (R y) → ¬ Pos O x y → ¬ Pos O (R y) x → ¬ Pos (R y) y x → In1 y x
  tri3 : ∀ {y x : Pt}, Pos O y (R y) → ¬ Pos (R y) y x → ¬ Pos (R y) y (R x) →
    ¬ Pos (R y) y (R (R x)) → In1 y x
  half2 : ∀ {p q x y z : Pt}, ¬ Pos q p x → ¬ Pos q p (R x) → ¬ Pos q p (R (R x)) →
    ¬ Pos q p y → ¬ Pos q p (R y) → ¬ Pos q p (R (R y)) → In2 x y z → ¬ Pos q p z
  half2s : ∀ {p q x y z : Pt}, Pos p q x → Pos p q (R x) → Pos p q (R (R x)) →
    Pos p q y → Pos p q (R y) → Pos p q (R (R y)) → In2 x y z → Pos p q z
  half1 : ∀ {p q x z : Pt}, ¬ Pos q p x → ¬ Pos q p (R x) → ¬ Pos q p (R (R x)) →
    In1 x z → ¬ Pos q p z
  ray : ∀ {c x y : Pt}, Pos O x (R c) → Pos O y (R c) → ¬ Pos O x y → ¬ Pos O y x → In1 y x ∨ In1 x y
  /-- every noncentral orbit has a representative in the half-open sector from `c` to `R c` -/
  sect : ∀ {c x : Pt}, Pos O c (R c) → Pos O x (R x) →
    ∃ x', (x' = x ∨ x' = R x ∨ x' = R (R x)) ∧ ¬ Pos O x' c ∧ Pos O x' (R c)
  next : ∀ {c v w : Pt}, Pos O c (R c) → Pos O c v → Pos O v (R c) → Pos O c w → Pos O w (R c) →
    Pos O v w → Pos O w (R v)
  opp : ∀ {a b x y : Pt}, Pos O a x → Pos O x b → Pos a b x → Pos a y (R a) → Pos b y (R b) →
    Pos x y (R x)

variable {Pt : Type}

theorem Geo.not12 (G : Geo Pt) {x z : Pt} (h : G.Pos x x z) : False := G.absurd h (G.c h)
theorem Geo.not23 (G : Geo Pt) {x y : Pt} (h : G.Pos x y y) : False := G.absurd h h
theorem Geo.not13 (G : Geo Pt) {x y : Pt} (h : G.Pos x y x) : False := G.not23 (G.c h)

/-- `¬ Pos q p s` from `Pos p q s`. -/
theorem Geo.flip (G : Geo Pt) {p q s : Pt} (h : G.Pos p q s) : ¬ G.Pos q p s :=
  fun h' => G.absurd h (G.c h')

theorem Geo.flipO (G : Geo Pt) {x y z : Pt} (h : G.Pos x y z) : ¬ G.Pos x z y :=
  fun h' => G.absurd h h'

theorem Geo.Rinj (G : Geo Pt) {x y : Pt} (h : G.R x = G.R y) : x = y := by
  have := congrArg (fun t => G.R (G.R t)) h
  simpa [G.cube] using this

/-- The orbits of `x` and `y` are disjoint. -/
def Dis (G : Geo Pt) (x y : Pt) : Prop := x ≠ y ∧ G.R x ≠ y ∧ G.R (G.R x) ≠ y

theorem Dis.symm {G : Geo Pt} {x y : Pt} (h : Dis G x y) : Dis G y x := by
  refine ⟨fun e => h.1 e.symm, fun e => h.2.2 ?_, fun e => h.2.1 ?_⟩
  · rw [← e, G.cube]
  · rw [← e, G.cube]

theorem Dis.rotl {G : Geo Pt} {x y : Pt} (h : Dis G x y) : Dis G (G.R x) y :=
  ⟨h.2.1, h.2.2, by rw [G.cube]; exact h.1⟩

theorem Dis.rotr {G : Geo Pt} {x y : Pt} (h : Dis G x y) : Dis G x (G.R y) := h.symm.rotl.symm

theorem Sup.rot {G : Geo Pt} {x z y : Pt} (h : Sup G x z y) : Sup G x z (G.R y) :=
  ⟨h.u1, h.u2, by rw [G.cube]; exact h.u0, h.v1, h.v2, by rw [G.cube]; exact h.v0⟩

theorem sup_of_in2 (G : HullGeo Pt) {x z y : Pt} (mx : G.mem x) (mz : G.mem z) (my : G.mem y)
    (nx : G.Pos G.O x (G.R x)) (nz : G.Pos G.O z (G.R z)) (h : Hx G.toGeo x z)
    (dx : Dis G.toGeo y x) (dz : Dis G.toGeo y z) (hy : G.In2 x z y) : Sup G.toGeo x z y := by
  obtain ⟨s1, s2, s3, s4, s5⟩ := hx_support G.toGeo nx nz h
  have nxz : x ≠ z := fun e => by
    have := h.o1; rw [e] at this; exact G.not23 this
  have nzR : z ≠ G.R x := fun e => by
    have := h.o2; rw [← e] at this; exact G.not23 this
  have e1 : ∀ w, G.In2 x z w → ¬ G.Pos z x w := fun w hw =>
    G.half2 (p := x) (q := z) (fun k => G.not23 k) (G.flip h.t1) (G.flip s2)
      (fun k => G.not13 k) (G.flip s1) (G.flip s3) hw
  have e2 : ∀ w, G.In2 x z w → ¬ G.Pos (G.R x) z w := fun w hw =>
    G.half2 (p := z) (q := G.R x) (G.flip (G.c h.t1)) (fun k => G.not13 k) (G.flip s4)
      (fun k => G.not23 k) (G.flip h.t2) (G.flip s5) hw
  have k1 : ∀ w, G.mem w → G.In2 x z w → w ≠ x → w ≠ z → G.Pos x z w := by
    intro w mw hw n1 n2
    rcases G.gp mx mz mw nxz (Ne.symm n1) (Ne.symm n2) with g | g
    · exact g
    · exact absurd (G.d g) (e1 w hw)
  have k2 : ∀ w, G.mem w → G.In2 x z w → w ≠ z → w ≠ G.R x → G.Pos z (G.R x) w := by
    intro w mw hw n1 n2
    rcases G.gp mz (G.memR mx) mw nzR (Ne.symm n1) (Ne.symm n2) with g | g
    · exact g
    · exact absurd (G.d g) (e2 w hw)
  have d0 : y ≠ G.R x := fun e => dx.2.2 (by rw [e, G.cube])
  have d1 : G.R y ≠ G.R x := fun e => dx.1 (G.Rinj e)
  have d2 : G.R (G.R y) ≠ G.R x := fun e => dx.2.1 (G.Rinj e)
  exact ⟨k1 y my hy dx.1 dz.1, k1 _ (G.memR my) (G.in2_R hy) dx.2.1 dz.2.1,
    k1 _ (G.memR (G.memR my)) (G.in2_R (G.in2_R hy)) dx.2.2 dz.2.2,
    k2 y my hy dz.1 d0, k2 _ (G.memR my) (G.in2_R hy) dz.2.1 d1,
    k2 _ (G.memR (G.memR my)) (G.in2_R (G.in2_R hy)) dz.2.2 d2⟩

theorem tri_of_in1 (G : HullGeo Pt) {x y : Pt} (mx : G.mem x) (my : G.mem y)
    (nx : G.Pos G.O x (G.R x)) (dx : Dis G.toGeo y x) (hy : G.In1 x y) : Tri G.toGeo x y := by
  have tp := G.tpos nx
  have nR : x ≠ G.R x := fun e => by
    rw [← e] at tp; exact G.not12 tp
  have e1 : ∀ w, G.In1 x w → ¬ G.Pos (G.R x) x w := fun w hw =>
    G.half1 (p := x) (q := G.R x) (fun k => G.not23 k) (fun k => G.not13 k) (G.flip tp) hw
  have k1 : ∀ w, G.mem w → G.In1 x w → w ≠ x → w ≠ G.R x → G.Pos x (G.R x) w := by
    intro w mw hw n1 n2
    rcases G.gp mx (G.memR mx) mw nR (Ne.symm n1) (Ne.symm n2) with g | g
    · exact g
    · exact absurd (G.d g) (e1 w hw)
  have d0 : y ≠ G.R x := fun e => dx.2.2 (by rw [e, G.cube])
  have d1 : G.R y ≠ G.R x := fun e => dx.1 (G.Rinj e)
  have d2 : G.R (G.R y) ≠ G.R x := fun e => dx.2.1 (G.Rinj e)
  exact ⟨k1 y my hy dx.1 d0, k1 _ (G.memR my) (G.in1_R hy) dx.2.1 d1,
    k1 _ (G.memR (G.memR my)) (G.in1_R (G.in1_R hy)) dx.2.2 d2⟩

/-- Of three orbits in angular order inside a third of a turn, one lies in the hull of the other two. -/
theorem three_hull (G : HullGeo Pt) {u v w : Pt} (mu : G.mem u) (mv : G.mem v) (mw : G.mem w)
    (nu : G.Pos G.O u (G.R u)) (nv : G.Pos G.O v (G.R v)) (nw : G.Pos G.O w (G.R w))
    (uv : G.Pos G.O u v) (vw : G.Pos G.O v w) (wu : G.Pos G.O w (G.R u)) (uw : G.Pos G.O u w)
    (vu : G.Pos G.O v (G.R u)) (wv : G.Pos G.O w (G.R v)) :
    G.In2 u w v ∨ G.In2 u v w ∨ G.In2 v w u := by
  by_cases p1 : G.Pos u v w
  · by_cases p2 : G.Pos v w (G.R u)
    · by_cases p3 : G.Pos w (G.R u) (G.R v)
      · exact (G.no7 mu mv mw (G.memR mu) (G.memR mv) (G.memR mw) (G.memR (G.memR mu))
          (nine G.toGeo nu nv nw uv vw wu uw vu wv p1 p2 p3)).elim
      · right; right
        have ruv : G.Pos G.O (G.R u) (G.R v) := G.rotP G.RO.symm rfl rfl uv
        have h := G.tri2 (u := w) (v := G.R v) (x := G.R u) wv (G.flipO wu) (G.flipO ruv)
          (fun k => p3 (G.c k))
        have h2 := G.in2_R (G.in2_R h)
        rw [G.cube] at h2
        exact G.in2_rot (G.in2_swap h2)
    · right; left
      have h := G.tri2 (u := v) (v := G.R u) (x := w) vu (G.flipO vw) (G.flipO wu)
        (fun k => p2 (G.c k))
      exact G.in2_rot (G.in2_swap h)
  · left
    exact G.tri2 (u := u) (v := w) (x := v) uw (G.flipO uv) (G.flipO vw) (fun k => p1 (G.c k))

/-- Totality of the order "inside the hull with `c`" for orbits in the sector of `c`,
when `c` is extreme (the line `c q` supports). -/
theorem total_c (G : HullGeo Pt) {c q x y : Pt} (mc : G.mem c) (mx : G.mem x) (my : G.mem y)
    (nc : G.Pos G.O c (G.R c)) (nx : G.Pos G.O x (G.R x)) (ny : G.Pos G.O y (G.R y))
    (cx : G.Pos G.O c x) (xc : G.Pos G.O x (G.R c)) (cy : G.Pos G.O c y) (yc : G.Pos G.O y (G.R c))
    (kx : G.Pos c q x ∧ G.Pos c q (G.R x) ∧ G.Pos c q (G.R (G.R x)))
    (ky : G.Pos c q y ∧ G.Pos c q (G.R y) ∧ G.Pos c q (G.R (G.R y))) :
    G.In2 c y x ∨ G.In2 c x y := by
  by_cases h1 : G.Pos G.O x y
  · rcases three_hull G mc mx my nc nx ny cx h1 yc cy xc (G.next nc cx xc cy yc h1) with h | h | h
    · exact Or.inl h
    · exact Or.inr h
    · exact (G.not13 (G.half2s kx.1 kx.2.1 kx.2.2 ky.1 ky.2.1 ky.2.2 h)).elim
  · by_cases h2 : G.Pos G.O y x
    · rcases three_hull G mc my mx nc ny nx cy h2 xc cx yc (G.next nc cy yc cx xc h2) with h | h | h
      · exact Or.inr h
      · exact Or.inl h
      · exact (G.not13 (G.half2s ky.1 ky.2.1 ky.2.2 kx.1 kx.2.1 kx.2.2 h)).elim
    · rcases G.ray xc yc h1 h2 with h | h
      · exact Or.inl (G.in2_swap (G.in1_in2 h))
      · exact Or.inr (G.in2_swap (G.in1_in2 h))

/-! ### External orbits of a pair of hull orbits -/

/-- `a, b` represent two orbits of the set whose union is the alternating convex hexagon. -/
structure Config (G : HullGeo Pt) (a b : Pt) : Prop where
  ha : G.mem a
  hb : G.mem b
  hab : Hx G.toGeo a b

def InC (G : HullGeo Pt) (a b x : Pt) : Prop := G.mem x ∧ Ccap G.toGeo a b x
def InD (G : HullGeo Pt) (a b x : Pt) : Prop := G.mem x ∧ Dcap G.toGeo a b x
def Ext (G : HullGeo Pt) (a b x : Pt) : Prop := InC G a b x ∨ InD G a b x

/-- The hull order: `x` before `y`. -/
def Prec (G : HullGeo Pt) (a b x y : Pt) : Prop := x ≠ y ∧ G.In2 a y x ∧ G.In2 b x y

/-- Proper containment of orbit triangles. -/
def Sub (G : HullGeo Pt) (x y : Pt) : Prop := x ≠ y ∧ G.In1 y x

namespace Config

variable {G : HullGeo Pt} {a b : Pt}

theorem extC (_ : Config G a b) {x : Pt} (h : InC G a b x) : Ext G a b x := Or.inl h
theorem extD (_ : Config G a b) {x : Pt} (h : InD G a b x) : Ext G a b x := Or.inr h

theorem memE (_ : Config G a b) {x : Pt} (h : Ext G a b x) : G.mem x := by
  rcases h with h | h <;> exact h.1

theorem na (K : Config G a b) : G.Pos G.O a (G.R a) :=
  G.npos fun e => by have := K.hab.o1; rw [e] at this; exact G.not12 this

theorem nb (K : Config G a b) : G.Pos G.O b (G.R b) :=
  G.npos fun e => by have := K.hab.o1; rw [e] at this; exact G.not13 this

theorem hxa (K : Config G a b) {x : Pt} (h : Ext G a b x) : Hx G.toGeo a x := by
  rcases h with h | h
  · exact ccap_hx_a G.toGeo K.na K.nb K.hab h.2
  · exact dcap_hx_a G.toGeo K.na K.nb K.hab h.2

theorem next (K : Config G a b) {x : Pt} (h : Ext G a b x) : G.Pos G.O x (G.R x) :=
  G.npos fun e => by have := (K.hxa h).o1; rw [e] at this; exact G.not13 this

theorem sup (K : Config G a b) {x : Pt} (h : Ext G a b x) : Sup G.toGeo a b x := by
  have nx := K.next h
  rcases h with h | h
  · exact ccap_sup G.toGeo K.na K.nb nx K.hab h.2
  · exact dcap_sup G.toGeo K.na K.nb nx K.hab h.2

theorem dis_a (K : Config G a b) {x : Pt} (h : Ext G a b x) : Dis G.toGeo x a := by
  have s := K.sup h
  refine ⟨fun e => ?_, fun e => ?_, fun e => ?_⟩
  · have := s.u0; rw [e] at this; exact G.not13 this
  · have := s.u1; rw [e] at this; exact G.not13 this
  · have := s.u2; rw [e] at this; exact G.not13 this

theorem dis_b (K : Config G a b) {x : Pt} (h : Ext G a b x) : Dis G.toGeo x b := by
  have s := K.sup h
  refine ⟨fun e => ?_, fun e => ?_, fun e => ?_⟩
  · have := s.u0; rw [e] at this; exact G.not23 this
  · have := s.u1; rw [e] at this; exact G.not23 this
  · have := s.u2; rw [e] at this; exact G.not23 this

theorem dis (K : Config G a b) {x y : Pt} (hx : Ext G a b x) (hy : Ext G a b y) (hne : x ≠ y) :
    Dis G.toGeo x y := by
  refine ⟨hne, fun e => ?_, fun e => ?_⟩
  · have h1 : G.Pos G.O (G.R a) (G.R x) := G.rotP G.RO.symm rfl rfl (K.hxa hx).o1
    rw [e] at h1
    exact G.absurd h1 (K.hxa hy).o2
  · have h1 : G.Pos G.O (G.R x) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl (K.hxa hx).o2
    have h2 : G.Pos G.O (G.R (G.R x)) a := G.rotP G.RO.symm rfl (G.cube a).symm h1
    rw [e] at h2
    exact G.absurd h2 (K.hxa hy).o1

/-- A representative of the orbit of `x` in the sector of `b`. -/
theorem rb (K : Config G a b) {x : Pt} (h : Ext G a b x) :
    ∃ x', (x' = x ∨ x' = G.R x) ∧ Hx G.toGeo b x' := by
  rcases h with h | h
  · exact ⟨G.R x, Or.inr rfl, ccap_hx_b2 G.toGeo K.na K.nb K.hab h.2⟩
  · exact ⟨x, Or.inl rfl, dcap_hx_b G.toGeo K.na K.nb K.hab h.2⟩

theorem in2_rot' {x y z : Pt} : G.In2 (G.R x) y z ↔ G.In2 x y z := by
  constructor
  · exact G.in2_rot
  · intro h
    have h1 : G.In2 (G.R (G.R (G.R x))) y z := by rw [G.cube]; exact h
    exact G.in2_rot (G.in2_rot h1)

theorem in2_rotr {x y z : Pt} : G.In2 x (G.R y) z ↔ G.In2 x y z :=
  ⟨fun h => G.in2_swap (in2_rot'.1 (G.in2_swap h)), fun h => G.in2_swap (in2_rot'.2 (G.in2_swap h))⟩

theorem in2_rotz {x y z : Pt} : G.In2 x y (G.R z) ↔ G.In2 x y z := by
  constructor
  · intro h
    have := G.in2_R (G.in2_R h)
    rwa [G.cube] at this
  · exact G.in2_R

theorem in1_rotz {x z : Pt} (h : G.In1 x (G.R z)) : G.In1 x z := by
  have := G.in1_R (G.in1_R h)
  rwa [G.cube] at this

theorem antisymm_l (K : Config G a b) {x y : Pt} (hx : Ext G a b x) (hy : Ext G a b y)
    (h1 : G.In2 a y x) (h2 : G.In2 a x y) : x = y := by
  by_cases e : x = y
  · exact e
  · have d := K.dis hx hy e
    have s1 := sup_of_in2 G K.ha (K.memE hy) (K.memE hx) K.na (K.next hy) (K.hxa hy) (K.dis_a hx) d h1
    have s2 := sup_of_in2 G K.ha (K.memE hx) (K.memE hy) K.na (K.next hx) (K.hxa hx) (K.dis_a hy)
      d.symm h2
    exact (G.absurd s1.u0 s2.u0).elim

theorem antisymm_r (K : Config G a b) {x y : Pt} (hx : Ext G a b x) (hy : Ext G a b y)
    (h1 : G.In2 b y x) (h2 : G.In2 b x y) : x = y := by
  by_cases e : x = y
  · exact e
  · have d := K.dis hx hy e
    have key : ∀ x' y' : Pt, G.mem x' → G.mem y' → G.Pos G.O x' (G.R x') → G.Pos G.O y' (G.R y') →
        Hx G.toGeo b x' → Hx G.toGeo b y' → Dis G.toGeo x' b → Dis G.toGeo y' b →
        Dis G.toGeo x' y' → G.In2 b y' x' → G.In2 b x' y' → False := by
      intro x' y' mx my nx ny hx hy dx dy d h1 h2
      have s1 := sup_of_in2 G K.hb my mx K.nb ny hy dx d h1
      have s2 := sup_of_in2 G K.hb mx my K.nb nx hx dy d.symm h2
      exact G.absurd s1.u0 s2.u0
    have nR : ∀ {z : Pt}, G.Pos G.O z (G.R z) → G.Pos G.O (G.R z) (G.R (G.R z)) :=
      fun h => G.rotP G.RO.symm rfl rfl h
    obtain ⟨x', ex, hx'⟩ := K.rb hx
    obtain ⟨y', ey, hy'⟩ := K.rb hy
    rcases ex with ex | ex <;> rcases ey with ey | ey <;> subst ex <;> subst ey
    · exact (key _ _ (K.memE hx) (K.memE hy) (K.next hx) (K.next hy) hx' hy' (K.dis_b hx)
        (K.dis_b hy) d h1 h2).elim
    · exact (key _ _ (K.memE hx) (G.memR (K.memE hy)) (K.next hx) (nR (K.next hy)) hx' hy' (K.dis_b hx)
        (K.dis_b hy).rotl d.rotr (in2_rotr.2 h1) (in2_rotz.2 h2)).elim
    · exact (key _ _ (G.memR (K.memE hx)) (K.memE hy) (nR (K.next hx)) (K.next hy) hx' hy'
        (K.dis_b hx).rotl (K.dis_b hy) d.rotl (in2_rotz.2 h1) (in2_rotr.2 h2)).elim
    · exact (key _ _ (G.memR (K.memE hx)) (G.memR (K.memE hy)) (nR (K.next hx)) (nR (K.next hy)) hx' hy'
        (K.dis_b hx).rotl (K.dis_b hy).rotl d.rotl.rotr (in2_rotr.2 (in2_rotz.2 h1))
        (in2_rotr.2 (in2_rotz.2 h2))).elim

theorem total_l (K : Config G a b) {x y : Pt} (hx : Ext G a b x) (hy : Ext G a b y) :
    G.In2 a y x ∨ G.In2 a x y := by
  have sx := K.sup hx
  have sy := K.sup hy
  exact total_c G K.ha (K.memE hx) (K.memE hy) K.na (K.next hx) (K.next hy) (K.hxa hx).o1 (K.hxa hx).o2
    (K.hxa hy).o1 (K.hxa hy).o2 (q := b) ⟨sx.u0, sx.u1, sx.u2⟩ ⟨sy.u0, sy.u1, sy.u2⟩

theorem total_r (K : Config G a b) {x y : Pt} (hx : Ext G a b x) (hy : Ext G a b y) :
    G.In2 b y x ∨ G.In2 b x y := by
  have nR : ∀ {z : Pt}, G.Pos G.O z (G.R z) → G.Pos G.O (G.R z) (G.R (G.R z)) :=
    fun h => G.rotP G.RO.symm rfl rfl h
  have sx := K.sup hx
  have sy := K.sup hy
  have sx' := sx.rot
  have sy' := sy.rot
  obtain ⟨x', ex, hx'⟩ := K.rb hx
  obtain ⟨y', ey, hy'⟩ := K.rb hy
  rcases ex with ex | ex <;> rcases ey with ey | ey <;> subst ex <;> subst ey
  · exact total_c G K.hb (K.memE hx) (K.memE hy) K.nb (K.next hx) (K.next hy) hx'.o1 hx'.o2 hy'.o1 hy'.o2
      (q := G.R a) ⟨sx.v0, sx.v1, sx.v2⟩ ⟨sy.v0, sy.v1, sy.v2⟩
  · rcases total_c G K.hb (K.memE hx) (G.memR (K.memE hy)) K.nb (K.next hx) (nR (K.next hy)) hx'.o1 hx'.o2
      hy'.o1 hy'.o2 (q := G.R a) ⟨sx.v0, sx.v1, sx.v2⟩ ⟨sy'.v0, sy'.v1, sy'.v2⟩ with h | h
    · exact Or.inl (in2_rotr.1 h)
    · exact Or.inr (in2_rotz.1 h)
  · rcases total_c G K.hb (G.memR (K.memE hx)) (K.memE hy) K.nb (nR (K.next hx)) (K.next hy) hx'.o1 hx'.o2
      hy'.o1 hy'.o2 (q := G.R a) ⟨sx'.v0, sx'.v1, sx'.v2⟩ ⟨sy.v0, sy.v1, sy.v2⟩ with h | h
    · exact Or.inl (in2_rotz.1 h)
    · exact Or.inr (in2_rotr.1 h)
  · rcases total_c G K.hb (G.memR (K.memE hx)) (G.memR (K.memE hy)) K.nb (nR (K.next hx)) (nR (K.next hy))
      hx'.o1 hx'.o2 hy'.o1 hy'.o2 (q := G.R a) ⟨sx'.v0, sx'.v1, sx'.v2⟩ ⟨sy'.v0, sy'.v1, sy'.v2⟩
      with h | h
    · exact Or.inl (in2_rotz.1 (in2_rotr.1 h))
    · exact Or.inr (in2_rotz.1 (in2_rotr.1 h))

theorem trans_l {x y z : Pt} (h1 : G.In2 a y x) (h2 : G.In2 a z y) : G.In2 a z x :=
  G.in2_mono (G.in2_left a z) h2 h1

theorem trans_r {x y z : Pt} (h1 : G.In2 b y x) (h2 : G.In2 b z y) : G.In2 b z x :=
  G.in2_mono (G.in2_left b z) h2 h1

/-! ### The hull-intersection lemma -/

theorem sup_la (K : Config G a b) {x y : Pt} (hx : Ext G a b x) (hy : Ext G a b y) (hne : x ≠ y)
    (h : G.In2 a y x) : Sup G.toGeo a y x :=
  sup_of_in2 G K.ha (K.memE hy) (K.memE hx) K.na (K.next hy) (K.hxa hy) (K.dis_a hx) (K.dis hx hy hne) h

theorem sup_rbC (K : Config G a b) {x y : Pt} (hx : InC G a b x) (hy : Ext G a b y) (hne : y ≠ x)
    (h : G.In2 b x y) : Sup G.toGeo x b y :=
  sup_of_in2 G hx.1 K.hb (K.memE hy) (K.next (Or.inl hx)) K.nb
    (ccap_hx_b G.toGeo K.na K.nb K.hab hx.2) (K.dis hy (Or.inl hx) hne) (K.dis_b hy) (G.in2_swap h)

theorem sup_rbD (K : Config G a b) {x y : Pt} (hx : InD G a b x) (hy : Ext G a b y) (hne : y ≠ x)
    (h : G.In2 b x y) : Sup G.toGeo b x y :=
  sup_of_in2 G K.hb hx.1 (K.memE hy) K.nb (K.next (Or.inr hx))
    (dcap_hx_b G.toGeo K.na K.nb K.hab hx.2) (K.dis_b hy) (K.dis hy (Or.inr hx) hne) h

/-- **Hull-intersection lemma.** Every orbit of the set inside both `H(a,y)` and `H(b,y)` is inside the triangle
of the external orbit `y`. The orbit of `w` need not be external. -/
theorem hull_intersection (K : Config G a b) {w y : Pt} (mw : G.mem w) (hy : Ext G a b y)
    (da : Dis G.toGeo w a) (db : Dis G.toGeo w b) (dy : Dis G.toGeo w y)
    (hl : G.In2 a y w) (hr : G.In2 b y w) : G.In1 y w := by
  have sl : Sup G.toGeo a y w :=
    sup_of_in2 G K.ha (K.memE hy) mw K.na (K.next hy) (K.hxa hy) da dy hl
  have ny := K.next hy
  -- a vertex strictly beyond an edge of the triangle of y gives a heptagon
  have key : ∀ w : Pt, G.mem w → Sup G.toGeo a y w →
      (InC G a b y → Sup G.toGeo y b w) → (InD G a b y → Sup G.toGeo b y w) →
      ¬ G.Pos (G.R y) w (G.R (G.R y)) := by
    intro w mw s1 s2 s3 h
    rcases hy with hy | hy
    · exact G.no7 K.ha hy.1 (G.memR K.ha) (G.memR hy.1) mw (G.memR (G.memR hy.1))
        (G.memR (G.memR K.hb)) (bowtieC G.toGeo K.na K.nb ny K.hab hy.2 s1 (s2 hy) h)
    · exact G.no7 K.hb hy.1 (G.memR K.hb) (G.memR hy.1) mw (G.memR (G.memR hy.1)) K.ha
        (bowtieD G.toGeo K.na K.nb ny K.hab hy.2 s1 (s3 hy) h)
  have key2 : ∀ w : Pt, G.mem w → Sup G.toGeo a y w →
      (InC G a b y → Sup G.toGeo y b w) → (InD G a b y → Sup G.toGeo b y w) →
      ¬ G.Pos (G.R y) y w := by
    intro w mw s1 s2 s3 h
    have h1 : G.Pos (G.R (G.R y)) (G.R y) (G.R w) := G.rotP rfl rfl rfl h
    exact key (G.R w) (G.memR mw) s1.rot (fun q => (s2 q).rot) (fun q => (s3 q).rot) (G.c h1)
  have tC : InC G a b y → Sup G.toGeo y b w := fun q =>
    sup_of_in2 G q.1 K.hb mw (K.next (Or.inl q)) K.nb
      (ccap_hx_b G.toGeo K.na K.nb K.hab q.2) dy db (G.in2_swap hr)
  have tD : InD G a b y → Sup G.toGeo b y w := fun q =>
    sup_of_in2 G K.hb q.1 mw K.nb (K.next (Or.inr q))
      (dcap_hx_b G.toGeo K.na K.nb K.hab q.2) db dy hr
  exact G.tri3 ny (key2 w mw sl tC tD)
    (key2 _ (G.memR mw) sl.rot (fun q => (tC q).rot) (fun q => (tD q).rot))
    (key2 _ (G.memR (G.memR mw)) sl.rot.rot (fun q => (tC q).rot.rot) (fun q => (tD q).rot.rot))

theorem bow (K : Config G a b) {x y : Pt} (hx : Ext G a b x) (hy : Ext G a b y) (hne : x ≠ y)
    (hl : G.In2 a y x) (hr : G.In2 b y x) : G.In1 y x :=
  K.hull_intersection (K.memE hx) hy (K.dis_a hx) (K.dis_b hx) (K.dis hx hy hne) hl hr

/-! ### Opposite caps -/

theorem opposite (K : Config G a b) {x y : Pt} (hx : InC G a b x) (hy : InD G a b y) :
    ¬ G.In1 x y ∧ ¬ G.In1 y x := by
  have sx := ccap_sector G.toGeo K.na K.nb K.hab hx.2
  have sy := dcap_sector G.toGeo K.na K.nb K.hab hy.2
  have nx := K.next (Or.inl hx)
  have ny := K.next (Or.inr hy)
  have out : ∀ {u w : Pt}, G.Pos G.O u (G.R u) → G.Pos u w (G.R u) → ¬ G.In1 u w := by
    intro u w nu h hw
    have tp := G.tpos nu
    have := G.half1 (p := u) (q := G.R u) (fun k => G.not23 k) (fun k => G.not13 k) (G.flip tp) hw
    exact this (G.d h)
  constructor
  · exact out nx (G.opp sx.1 sx.2 hx.2.c1 hy.2.d3 hy.2.d2)
  · have h1 : G.Pos b (G.R x) (G.R b) :=
      G.c (G.rotP rfl (G.cube b).symm rfl hx.2.c3 : G.Pos (G.R b) b (G.R x))
    have h2 : G.Pos (G.R a) (G.R x) (G.R (G.R a)) := G.rotP rfl rfl rfl hx.2.c2
    have h3 := G.opp (a := b) (b := G.R a) (x := y) (y := G.R x) sy.1 sy.2 hy.2.d1 h1 h2
    exact fun h => out ny h3 (G.in1_R h)

theorem neCD (K : Config G a b) {x y : Pt} (hx : InC G a b x) (hy : InD G a b y) : x ≠ y := by
  intro e
  have sx := ccap_sector G.toGeo K.na K.nb K.hab hx.2
  have sy := dcap_sector G.toGeo K.na K.nb K.hab hy.2
  rw [e] at sx
  exact G.absurd sx.2 sy.1

/-! ### Trichotomy and transport -/

theorem prec_in1 (K : Config G a b) {x y : Pt} (hx : Ext G a b x) (hy : Ext G a b y)
    (p : Prec G a b x y) : ¬ G.In1 y x ∧ ¬ G.In1 x y :=
  ⟨fun h => p.1 (K.antisymm_r hx hy (G.in2_swap (G.in1_in2 h)) p.2.2),
   fun h => p.1 (K.antisymm_l hx hy p.2.1 (G.in2_swap (G.in1_in2 h)))⟩

theorem trich (K : Config G a b) {x y : Pt} (hx : Ext G a b x) (hy : Ext G a b y) (hne : x ≠ y) :
    Sub G x y ∨ Sub G y x ∨ Prec G a b x y ∨ Prec G a b y x := by
  rcases K.total_l hx hy with l | l <;> rcases K.total_r hx hy with r | r
  · exact Or.inl ⟨hne, K.bow hx hy hne l r⟩
  · exact Or.inr (Or.inr (Or.inl ⟨hne, l, r⟩))
  · exact Or.inr (Or.inr (Or.inr ⟨hne.symm, l, r⟩))
  · exact Or.inr (Or.inl ⟨hne.symm, K.bow hy hx hne.symm l r⟩)

theorem prec_trans (K : Config G a b) {x y z : Pt} (hx : Ext G a b x) (hy : Ext G a b y)
    (_ : Ext G a b z) (p : Prec G a b x y) (q : Prec G a b y z) : Prec G a b x z := by
  refine ⟨?_, trans_l p.2.1 q.2.1, trans_r q.2.2 p.2.2⟩
  intro e
  subst e
  exact p.1 (K.antisymm_l hx hy p.2.1 q.2.1)

theorem inherit_l (K : Config G a b) {c p z : Pt} (hc : Ext G a b c) (hz : Ext G a b z)
    (hne : c ≠ z) (hop : ¬ G.In1 z c) (s : Sub G c p) (h : Prec G a b p z) : Prec G a b c z := by
  have h1 : G.In2 a z c := trans_l (G.in2_swap (G.in1_in2 s.2)) h.2.1
  rcases K.total_r hc hz with r | r
  · exact (hop (K.bow hc hz hne h1 r)).elim
  · exact ⟨hne, h1, r⟩

theorem inherit_r (K : Config G a b) {c p z : Pt} (hc : Ext G a b c) (hz : Ext G a b z)
    (hne : c ≠ z) (hop : ¬ G.In1 z c) (s : Sub G c p) (h : Prec G a b z p) : Prec G a b z c := by
  have h1 : G.In2 b z c := trans_r (G.in2_swap (G.in1_in2 s.2)) h.2.2
  rcases K.total_l hc hz with r | r
  · exact (hop (K.bow hc hz hne r h1)).elim
  · exact ⟨hne.symm, r, h1⟩

theorem inherit_lCD (K : Config G a b) {c p z : Pt} (hc : InC G a b c) (_ : InC G a b p)
    (hz : InD G a b z) (s : Sub G c p) (h : Prec G a b p z) : Prec G a b c z :=
  K.inherit_l (Or.inl hc) (Or.inr hz) (K.neCD hc hz) (K.opposite hc hz).2 s h

theorem inherit_lDC (K : Config G a b) {c p z : Pt} (hc : InD G a b c) (_ : InD G a b p)
    (hz : InC G a b z) (s : Sub G c p) (h : Prec G a b p z) : Prec G a b c z :=
  K.inherit_l (Or.inr hc) (Or.inl hz) (K.neCD hz hc).symm (K.opposite hz hc).1 s h

theorem inherit_rCD (K : Config G a b) {c p z : Pt} (hc : InC G a b c) (_ : InC G a b p)
    (hz : InD G a b z) (s : Sub G c p) (h : Prec G a b z p) : Prec G a b z c :=
  K.inherit_r (Or.inl hc) (Or.inr hz) (K.neCD hc hz) (K.opposite hc hz).2 s h

theorem inherit_rDC (K : Config G a b) {c p z : Pt} (hc : InD G a b c) (_ : InD G a b p)
    (hz : InC G a b z) (s : Sub G c p) (h : Prec G a b z p) : Prec G a b z c :=
  K.inherit_r (Or.inr hc) (Or.inl hz) (K.neCD hz hc).symm (K.opposite hz hc).1 s h

/-! ### Signs available for a pair in hull order -/

theorem sup_l (K : Config G a b) {x y : Pt} (hx : Ext G a b x) (hy : Ext G a b y)
    (p : Prec G a b x y) : Sup G.toGeo a y x := K.sup_la hx hy p.1 p.2.1

theorem sup_rC (K : Config G a b) {x y : Pt} (hx : InC G a b x) (hy : Ext G a b y)
    (p : Prec G a b x y) : Sup G.toGeo x b y := K.sup_rbC hx hy p.1.symm p.2.2

theorem sup_rD (K : Config G a b) {x y : Pt} (hx : InD G a b x) (hy : Ext G a b y)
    (p : Prec G a b x y) : Sup G.toGeo b x y := K.sup_rbD hx hy p.1.symm p.2.2

/-- Two members of an antichain have different phases. -/
theorem apart (K : Config G a b) {x y : Pt} (hx : Ext G a b x) (hy : Ext G a b y)
    (p : Prec G a b x y) : G.Pos G.O x y ∨ G.Pos G.O y x := by
  by_cases h1 : G.Pos G.O x y
  · exact Or.inl h1
  · by_cases h2 : G.Pos G.O y x
    · exact Or.inr h2
    · have q := K.prec_in1 hx hy p
      rcases G.ray (K.hxa hx).o2 (K.hxa hy).o2 h1 h2 with h | h
      · exact (q.1 h).elim
      · exact (q.2 h).elim

theorem angCC (K : Config G a b) {x y : Pt} (hx : InC G a b x) (hy : InC G a b y)
    (p : Prec G a b x y) : G.Pos G.O x y := by
  rcases K.apart (Or.inl hx) (Or.inl hy) p with h | h
  · exact h
  · exact (angC G.toGeo K.na K.nb K.hab hx.2 (K.sup_l (Or.inl hx) (Or.inl hy) p)
      (K.sup_rC hx (Or.inl hy) p) h).elim

theorem angDD (K : Config G a b) {x y : Pt} (hx : InD G a b x) (hy : InD G a b y)
    (p : Prec G a b x y) : G.Pos G.O y x := by
  rcases K.apart (Or.inr hx) (Or.inr hy) p with h | h
  · exact (angD G.toGeo K.na K.nb K.hab hx.2 (K.sup_l (Or.inr hx) (Or.inr hy) p)
      (K.sup_rD hx (Or.inr hy) p) h).elim
  · exact h

theorem angCD (K : Config G a b) {x y : Pt} (hx : InC G a b x) (hy : InD G a b y) :
    G.Pos G.O x y := by
  have sx := ccap_sector G.toGeo K.na K.nb K.hab hx.2
  have sy := dcap_sector G.toGeo K.na K.nb K.hab hy.2
  have hb : G.Pos G.O a b := K.hab.o1
  have hb2 : G.Pos G.O b (G.R a) := K.hab.o2
  exact sector_trans G.toGeo (a := a) (u := x) (v := b) (w := y) (K.hxa (Or.inl hx)).o1 hb
    (K.hxa (Or.inr hy)).o1 sx.2 sy.1

theorem hx_of_incomp (K : Config G a b) {x z : Pt} (hx : Ext G a b x) (hz : Ext G a b z)
    (o : G.Pos G.O x z) (n1 : ¬ G.In1 x z) (n2 : ¬ G.In1 z x) : Hx G.toGeo x z := by
  have hne : x ≠ z := fun e => by rw [e] at o; exact G.not23 o
  have d := K.dis hx hz hne
  have o2 : G.Pos G.O z (G.R x) :=
    G.next K.na (K.hxa hx).o1 (K.hxa hx).o2 (K.hxa hz).o1 (K.hxa hz).o2 o
  have nx := K.next hx
  have nz := K.next hz
  have mx := K.memE hx
  have mz := K.memE hz
  have xR : x ≠ G.R x := fun e => by rw [← e] at nx; exact G.not23 nx
  have zR : z ≠ G.R z := fun e => by rw [← e] at nz; exact G.not23 nz
  have ro : G.Pos G.O (G.R x) (G.R z) := G.rotP G.RO.symm rfl rfl o
  refine ⟨o, o2, ?_, ?_⟩
  · rcases G.gp mx mz (G.memR mx) hne xR (fun e => d.2.1 e.symm) with g | g
    · exact g
    · exact (n1 (G.tri1 nx (G.flipO o) (G.flipO o2) (G.flip g))).elim
  · rcases G.gp mz (G.memR mx) (G.memR mz) (fun e => d.2.1 e.symm) zR
      (fun e => hne (G.Rinj e)) with g | g
    · exact g
    · have h := G.tri1 nz (G.flipO o2) (G.flipO ro) (G.flip g)
      exact (n2 (in1_rotz h)).elim

theorem hxp (K : Config G a b) {x z : Pt} (hx : Ext G a b x) (hz : Ext G a b z)
    (p : Prec G a b x z) (o : G.Pos G.O x z) : Hx G.toGeo x z :=
  K.hx_of_incomp hx hz o (K.prec_in1 hx hz p).2 (K.prec_in1 hx hz p).1

theorem hxp' (K : Config G a b) {x z : Pt} (hx : Ext G a b x) (hz : Ext G a b z)
    (p : Prec G a b x z) (o : G.Pos G.O z x) : Hx G.toGeo z x :=
  K.hx_of_incomp hz hx o (K.prec_in1 hx hz p).1 (K.prec_in1 hx hz p).2

theorem strans (K : Config G a b) {u v w : Pt} (hu : Ext G a b u) (hv : Ext G a b v)
    (hw : Ext G a b w) (uv : G.Pos G.O u v) (vw : G.Pos G.O v w) : G.Pos G.O u w :=
  sector_trans G.toGeo (a := a) (K.hxa hu).o1 (K.hxa hv).o1 (K.hxa hw).o1 uv vw

theorem three_ext (K : Config G a b) {u v w : Pt} (hu : Ext G a b u) (hv : Ext G a b v)
    (hw : Ext G a b w) (uv : G.Pos G.O u v) (vw : G.Pos G.O v w) :
    G.In2 u w v ∨ G.In2 u v w ∨ G.In2 v w u := by
  have uw := K.strans hu hv hw uv vw
  have nx : ∀ {s t : Pt}, Ext G a b s → Ext G a b t → G.Pos G.O s t → G.Pos G.O t (G.R s) :=
    fun hs ht o => G.next K.na (K.hxa hs).o1 (K.hxa hs).o2 (K.hxa ht).o1 (K.hxa ht).o2 o
  exact three_hull G (K.memE hu) (K.memE hv) (K.memE hw) (K.next hu) (K.next hv) (K.next hw) uv vw
    (nx hu hw uw) uw (nx hu hv uv) (nx hv hw vw)

/-- Hull betweenness. -/
theorem btw_in2 (K : Config G a b) {x y z : Pt} (hx : Ext G a b x) (hy : Ext G a b y)
    (hz : Ext G a b z) (p : Prec G a b x y) (q : Prec G a b y z) : G.In2 x z y := by
  have r := K.prec_trans hx hy hz p q
  have h : G.In2 x z y ∨ G.In2 x y z ∨ G.In2 y z x := by
    rcases K.apart hx hy p with o1 | o1 <;> rcases K.apart hy hz q with o2 | o2
    · exact K.three_ext hx hy hz o1 o2
    · rcases K.apart hx hz r with o3 | o3
      · rcases K.three_ext hx hz hy o3 o2 with h | h | h
        · exact Or.inr (Or.inl h)
        · exact Or.inl h
        · exact Or.inr (Or.inr (G.in2_swap h))
      · rcases K.three_ext hz hx hy o3 o1 with h | h | h
        · exact Or.inr (Or.inr (G.in2_swap h))
        · exact Or.inl (G.in2_swap h)
        · exact Or.inr (Or.inl h)
    · rcases K.apart hx hz r with o3 | o3
      · rcases K.three_ext hy hx hz o1 o3 with h | h | h
        · exact Or.inr (Or.inr h)
        · exact Or.inr (Or.inl (G.in2_swap h))
        · exact Or.inl h
      · rcases K.three_ext hy hz hx o2 o3 with h | h | h
        · exact Or.inr (Or.inl (G.in2_swap h))
        · exact Or.inr (Or.inr h)
        · exact Or.inl (G.in2_swap h)
    · rcases K.three_ext hz hy hx o2 o1 with h | h | h
      · exact Or.inl (G.in2_swap h)
      · exact Or.inr (Or.inr (G.in2_swap h))
      · exact Or.inr (Or.inl (G.in2_swap h))
  rcases h with h | h | h
  · exact h
  · -- z inside the hull of x, y, hence inside the hull of a, y
    have h1 : G.In2 a y z := G.in2_mono p.2.1 (G.in2_right a y) h
    exact (q.1 (K.antisymm_l hy hz q.2.1 h1)).elim
  · -- x inside the hull of y, z, hence inside the hull of b, y
    have h1 : G.In2 b y x := G.in2_mono (G.in2_right b y) q.2.2 h
    exact (p.1 (K.antisymm_r hx hy h1 p.2.2)).elim

theorem btw (K : Config G a b) {x y z : Pt} (hx : Ext G a b x) (hy : Ext G a b y)
    (hz : Ext G a b z) (p : Prec G a b x y) (q : Prec G a b y z) (o : G.Pos G.O x z) :
    Sup G.toGeo x z y := by
  have r := K.prec_trans hx hy hz p q
  exact sup_of_in2 G (K.memE hx) (K.memE hz) (K.memE hy) (K.next hx) (K.next hz) (K.hxp hx hz r o)
    (K.dis hy hx p.1.symm) (K.dis hy hz q.1) (K.btw_in2 hx hy hz p q)

theorem btw' (K : Config G a b) {x y z : Pt} (hx : Ext G a b x) (hy : Ext G a b y)
    (hz : Ext G a b z) (p : Prec G a b x y) (q : Prec G a b y z) (o : G.Pos G.O z x) :
    Sup G.toGeo z x y := by
  have r := K.prec_trans hx hy hz p q
  exact sup_of_in2 G (K.memE hz) (K.memE hx) (K.memE hy) (K.next hz) (K.next hx) (K.hxp' hx hz r o)
    (K.dis hy hz q.1) (K.dis hy hx p.1.symm) (G.in2_swap (K.btw_in2 hx hy hz p q))

theorem tri (K : Config G a b) {c p : Pt} (hc : Ext G a b c) (hp : Ext G a b p) (s : Sub G c p) :
    Tri G.toGeo p c :=
  tri_of_in1 G (K.memE hp) (K.memE hc) (K.next hp) (K.dis hc hp s.1) s.2

/-! ### Height two -/

theorem in1_trans (K : Config G a b) {x y z : Pt} (hx : Ext G a b x) (hy : Ext G a b y)
    (hz : Ext G a b z) (h1 : Sub G z y) (h2 : Sub G y x) : Sub G z x := by
  have l : G.In2 a x z := trans_l (G.in2_swap (G.in1_in2 h1.2)) (G.in2_swap (G.in1_in2 h2.2))
  have r : G.In2 b x z := trans_r (G.in2_swap (G.in1_in2 h1.2)) (G.in2_swap (G.in1_in2 h2.2))
  have hne : z ≠ x := by
    intro e
    subst e
    exact h1.1 (K.antisymm_l hz hy (G.in2_swap (G.in1_in2 h1.2)) (G.in2_swap (G.in1_in2 h2.2)))
  exact ⟨hne, K.bow hz hx hne l r⟩

theorem RR_ne (K : Config G a b) {x : Pt} (hx : Ext G a b x) : x ≠ G.R x ∧ x ≠ G.R (G.R x) := by
  have nx := K.next hx
  refine ⟨fun e => by rw [← e] at nx; exact G.not23 nx, fun e => ?_⟩
  have : G.R x = G.R (G.R (G.R x)) := congrArg G.R e
  rw [G.cube] at this
  rw [this] at nx
  exact G.not23 nx

theorem visC (K : Config G a b) {x y : Pt} (hx : InC G a b x) (hy : InC G a b y) (s : Sub G y x) :
    G.Pos x (G.R y) y ∧ G.Pos x y (G.R (G.R y)) := by
  have t := K.tri (Or.inl hy) (Or.inl hx) s
  have d := K.dis (Or.inl hy) (Or.inl hx) s.1
  have ny := K.RR_ne (Or.inl hy)
  have mx := hx.1
  have my := hy.1
  constructor
  · rcases G.gp mx my (G.memR my) (fun e => d.1 e.symm) (fun e => d.2.1 e.symm) ny.1 with g | g
    · exact (G.no7 K.ha K.hb (G.memR K.ha) (G.memR mx) (G.memR my) (G.memR (G.memR my))
        (G.memR (G.memR K.hb)) (visPC G.toGeo K.na K.nb (K.next (Or.inl hy)) K.hab hx.2 hy.2 t g)).elim
    · exact g
  · rcases G.gp mx my (G.memR (G.memR my)) (fun e => d.1 e.symm) (fun e => d.2.2 e.symm) ny.2 with g | g
    · exact g
    · exact (G.no7 K.ha K.hb (G.memR K.ha) (G.memR my) (G.memR (G.memR my)) (G.memR (G.memR mx))
        (G.memR (G.memR K.hb)) (visMC G.toGeo K.na K.nb (K.next (Or.inl hx)) (K.next (Or.inl hy)) K.hab
          hx.2 hy.2 t g)).elim

theorem visD (K : Config G a b) {x y : Pt} (hx : InD G a b x) (hy : InD G a b y) (s : Sub G y x) :
    G.Pos x (G.R y) y ∧ G.Pos x y (G.R (G.R y)) := by
  have t := K.tri (Or.inr hy) (Or.inr hx) s
  have d := K.dis (Or.inr hy) (Or.inr hx) s.1
  have ny := K.RR_ne (Or.inr hy)
  have mx := hx.1
  have my := hy.1
  constructor
  · rcases G.gp mx my (G.memR my) (fun e => d.1 e.symm) (fun e => d.2.1 e.symm) ny.1 with g | g
    · exact (G.no7 K.hb (G.memR K.ha) (G.memR K.hb) (G.memR mx) (G.memR my) (G.memR (G.memR my))
        K.ha (visPD G.toGeo K.na K.nb (K.next (Or.inr hx)) (K.next (Or.inr hy)) K.hab hx.2 hy.2 t g)).elim
    · exact g
  · rcases G.gp mx my (G.memR (G.memR my)) (fun e => d.1 e.symm) (fun e => d.2.2 e.symm) ny.2 with g | g
    · exact g
    · exact (G.no7 K.hb (G.memR K.ha) (G.memR K.hb) (G.memR my) (G.memR (G.memR my)) (G.memR (G.memR mx))
        K.ha (visMD G.toGeo K.na K.nb (K.next (Or.inr hx)) (K.next (Or.inr hy)) K.hab
          hx.2 hy.2 t g)).elim

/-- Three nested orbit triangles cannot occupy the first cap family. -/
theorem heightC (K : Config G a b) {x y z : Pt} (hx : InC G a b x) (hy : InC G a b y)
    (hz : InC G a b z) (s1 : Sub G z y) (s2 : Sub G y x) : False := by
  have s3 := K.in1_trans (Or.inl hx) (Or.inl hy) (Or.inl hz) s1 s2
  have t1 := K.tri (Or.inl hy) (Or.inl hx) s2
  have t2 := K.tri (Or.inl hz) (Or.inl hy) s1
  have t3 := K.tri (Or.inl hz) (Or.inl hx) s3
  obtain ⟨v1, v2⟩ := K.visC hx hy s2
  obtain ⟨w1, w2⟩ := K.visC hx hz s3
  obtain ⟨u1, u2⟩ := K.visC hy hz s1
  have nx := K.next (Or.inl hx)
  have ny := K.next (Or.inl hy)
  have nz := K.next (Or.inl hz)
  rcases G.gp hx.1 hy.1 hz.1 s2.1.symm s3.1.symm s1.1.symm with g | g
  · exact G.no7 K.ha hx.1 hy.1 hz.1 (G.memR (G.memR hz.1)) (G.memR (G.memR hx.1))
      (G.memR (G.memR K.hb)) (heightPC G.toGeo K.na K.nb nx ny nz K.hab hx.2 hy.2 hz.2 t1 t2 t3
        v1 v2 w1 w2 u1 u2 g)
  · exact G.no7 K.ha hx.1 hz.1 (G.memR (G.memR hz.1)) (G.memR (G.memR hy.1)) (G.memR (G.memR hx.1))
      (G.memR (G.memR K.hb)) (heightMC G.toGeo K.na K.nb nx ny nz K.hab hx.2 hy.2 hz.2 t1 t2 t3
        v1 v2 w1 w2 u1 u2 g)

/-- Three nested orbit triangles cannot occupy the second cap family. -/
theorem heightD (K : Config G a b) {x y z : Pt} (hx : InD G a b x) (hy : InD G a b y)
    (hz : InD G a b z) (s1 : Sub G z y) (s2 : Sub G y x) : False := by
  have s3 := K.in1_trans (Or.inr hx) (Or.inr hy) (Or.inr hz) s1 s2
  have t1 := K.tri (Or.inr hy) (Or.inr hx) s2
  have t2 := K.tri (Or.inr hz) (Or.inr hy) s1
  have t3 := K.tri (Or.inr hz) (Or.inr hx) s3
  obtain ⟨v1, v2⟩ := K.visD hx hy s2
  obtain ⟨w1, w2⟩ := K.visD hx hz s3
  obtain ⟨u1, u2⟩ := K.visD hy hz s1
  have nx := K.next (Or.inr hx)
  have ny := K.next (Or.inr hy)
  rcases G.gp hx.1 hy.1 hz.1 s2.1.symm s3.1.symm s1.1.symm with g | g
  · exact G.no7 K.hb hx.1 hy.1 hz.1 (G.memR (G.memR hz.1)) (G.memR (G.memR hx.1))
      K.ha (heightPD G.toGeo K.na K.nb nx ny K.hab hx.2 hy.2 hz.2 t1 t2 t3
        v1 v2 w1 w2 u1 u2 g)
  · exact G.no7 K.hb hx.1 hz.1 (G.memR (G.memR hz.1)) (G.memR (G.memR hy.1)) (G.memR (G.memR hx.1))
      K.ha (heightMD G.toGeo K.na K.nb nx ny K.hab hx.2 hy.2 hz.2 t1 t2 t3
        v1 v2 w1 w2 u1 u2 g)

end Config

end ErdosSzekeres.CapOrbit
