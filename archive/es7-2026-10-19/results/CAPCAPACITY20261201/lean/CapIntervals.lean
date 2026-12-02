import CapExtra

/-!
# Hull membership by the members of an antichain

With the order of `antichain_linear_order`: an orbit contained in some member of an antichain and in the hull of two
members `x, z` is contained in `x`, in `z` or in a member between them. Together with `below_interval` and
`above_interval` this describes membership in the hull of two maximal orbits by the members that contain the orbit.
-/

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type} {G : HullGeo Pt}

/-- `m` before `x` before `z`: an orbit inside `m` and inside the hull of `x` and `z` is inside `x`. -/
theorem first_of_hull {m x z w : Pt} (mm : G.mem m) (mx : G.mem x) (mz : G.mem z) (mw : G.mem w)
    (nm : G.Pos G.O m (G.R m)) (nx : G.Pos G.O x (G.R x)) (nz : G.Pos G.O z (G.R z)) (hmx : Incomp G m x)
    (hmz : Incomp G m z) (hxz : Incomp G x z) (hb : G.In2 m z x) (h1 : G.In1 m w) (h2 : G.In2 x z w) :
    G.In1 x w :=
  hull_intersection_general mm mz mx mw nm nz nx hmz hmx hxz.symm hb (G.in1_in2 h1) (G.in2_swap h2)

/-- **Hull membership by an antichain.** `F` is an antichain with a strict order `lt` as in `antichain_linear_order`,
`w` an orbit contained in some member. Then `w` is in the hull of the members `x, z` (with `x` before `z`) exactly when it is
contained in a member `y` with `y = x`, `y = z` or `x` before `y` before `z`. -/
theorem hull_membership (F : List Pt) (hm : ∀ x ∈ F, G.mem x ∧ G.Pos G.O x (G.R x))
    (hp : F.Pairwise (Incomp G)) (lt : Pt → Pt → Prop)
    (htot : ∀ x ∈ F, ∀ y ∈ F, x ≠ y → lt x y ∨ lt y x) (hirr : ∀ x ∈ F, ¬ lt x x)
    (htr : ∀ x ∈ F, ∀ y ∈ F, ∀ z ∈ F, lt x y → lt y z → lt x z)
    (hbt : ∀ x ∈ F, ∀ y ∈ F, ∀ z ∈ F, lt x y → lt y z → G.In2 x z y) {x z w : Pt} (hx : x ∈ F) (hz : z ∈ F)
    (hxz : lt x z) (mw : G.mem w) (hw : ∃ m ∈ F, G.In1 m w) :
    G.In2 x z w ↔ ∃ y ∈ F, (y = x ∨ y = z ∨ (lt x y ∧ lt y z)) ∧ G.In1 y w := by
  have ne : ∀ {u v : Pt}, u ∈ F → lt u v → u ≠ v := fun hu h e => by subst e; exact hirr _ hu h
  have inc : ∀ {u v : Pt}, u ∈ F → v ∈ F → lt u v → Incomp G u v := fun hu hv h =>
    pw_mem (fun k => k.symm) hp hu hv (ne hu h)
  constructor
  · intro h
    obtain ⟨m, hmF, hmw⟩ := hw
    by_cases mx : m = x
    · exact ⟨m, hmF, Or.inl mx, hmw⟩
    · by_cases mz : m = z
      · exact ⟨m, hmF, Or.inr (Or.inl mz), hmw⟩
      · rcases htot m hmF x hx mx with a | a
        · -- m before x
          exact ⟨x, hx, Or.inl rfl, first_of_hull (hm m hmF).1 (hm x hx).1 (hm z hz).1 mw (hm m hmF).2 (hm x hx).2
            (hm z hz).2 (inc hmF hx a) (inc hmF hz (htr m hmF x hx z hz a hxz)) (inc hx hz hxz)
            (hbt m hmF x hx z hz a hxz) hmw h⟩
        · rcases htot m hmF z hz mz with b | b
          · exact ⟨m, hmF, Or.inr (Or.inr ⟨a, b⟩), hmw⟩
          · -- z before m
            exact ⟨z, hz, Or.inr (Or.inl rfl), first_of_hull (hm m hmF).1 (hm z hz).1 (hm x hx).1 mw (hm m hmF).2
              (hm z hz).2 (hm x hx).2 (inc hz hmF b).symm (inc hx hmF (htr x hx z hz m hmF hxz b)).symm
              (inc hx hz hxz).symm (G.in2_swap (hbt x hx z hz m hmF hxz b)) hmw (G.in2_swap h)⟩
  · rintro ⟨y, hy, hc, hyw⟩
    rcases hc with rfl | rfl | ⟨a, b⟩
    · exact G.in1_in2 hyw
    · exact G.in2_swap (G.in1_in2 hyw)
    · have hb := hbt x hx y hy z hz a b
      exact G.in2_mono hb hb (G.in1_in2 (y := y) hyw)

#print axioms first_of_hull
#print axioms hull_membership

end ErdosSzekeres.CapOrbit
