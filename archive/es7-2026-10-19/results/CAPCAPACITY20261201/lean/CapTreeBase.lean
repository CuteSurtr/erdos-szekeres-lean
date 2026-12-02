import CapOrder

/-! Distinctness of the points of two orbits. -/

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type} {G : Geo Pt} {x y : Pt}

theorem Dis.n00 (d : Dis G x y) : x ≠ y := d.1
theorem Dis.n10 (d : Dis G x y) : G.R x ≠ y := d.2.1
theorem Dis.n20 (d : Dis G x y) : G.R (G.R x) ≠ y := d.2.2
theorem Dis.n01 (d : Dis G x y) : x ≠ G.R y := fun e => d.2.2 (by rw [e, G.cube])
theorem Dis.n02 (d : Dis G x y) : x ≠ G.R (G.R y) := fun e => d.2.1 (by rw [e, G.cube])
theorem Dis.n11 (d : Dis G x y) : G.R x ≠ G.R y := fun e => d.1 (G.Rinj e)
theorem Dis.n22 (d : Dis G x y) : G.R (G.R x) ≠ G.R (G.R y) := fun e => d.1 (G.Rinj (G.Rinj e))
theorem Dis.n12 (d : Dis G x y) : G.R x ≠ G.R (G.R y) := fun e => d.n01 (G.Rinj e)
theorem Dis.n21 (d : Dis G x y) : G.R (G.R x) ≠ G.R y := fun e => d.n10 (G.Rinj e)

theorem rne01 (n : G.Pos G.O x (G.R x)) : x ≠ G.R x := fun e => by rw [← e] at n; exact G.not23 n
theorem rne12 (n : G.Pos G.O x (G.R x)) : G.R x ≠ G.R (G.R x) := fun e => rne01 n (G.Rinj e)
theorem rne02 (n : G.Pos G.O x (G.R x)) : x ≠ G.R (G.R x) := fun e => by
  have h : G.R x = G.R (G.R (G.R x)) := congrArg G.R e
  rw [G.cube] at h
  exact rne01 n h.symm

end ErdosSzekeres.CapOrbit
