import Ang.Sound

/-!
# The encoder with a smaller family of chains around the centre (Std-only)

A closed chain of `K` points around the centre has a rotated image with at least `h` vertices in the first sector `[0, t)` if
`K > m (h - 1)`. `cycCl2 h` lists only the chains whose first `h` vertices lie in the first sector; every clause of
`cycCl2 h` is a clause of `cycCl` (`cyc2_sub`), so nothing has to be proved about the choice of `h`.
-/

namespace Ang
open EncB HT

variable (p : Par)

/-- The `i`-th vertex `v` of a chain is allowed: one of the first `h` vertices must be below `t`. -/
def Par.lo (h i v : Nat) : Bool := decide (h < i) || decide (v < p.t)

/-- As `cycCl`, with the first `h` vertices below `t`. -/
def Par.cycCl2 (h : Nat) : List (List Int) :=
  (rng 0 p.t).flatMap fun a => ((rng (a + 1) p.n).filter fun b => p.pos a b && p.lo h 2 b).flatMap fun b =>
    (((rng (b + 1) p.n).filter fun y => p.pos b y && p.lo h 3 y).flatMap fun y =>
      ((rng (y + 1) p.n).filter fun z => p.pos y z && p.lo h 4 z).map fun z =>
        [-(p.triLit a b y), -(p.triLit b y z), p.wLit 4 a b y z]) ++
    ((rng 4 (p.K - 1)).flatMap fun k => ((rng (b + k - 3) p.n).filter (p.lo h (k - 1) ·)).flatMap fun x =>
      ((rng (x + 1) p.n).filter fun y => p.pos x y && p.lo h k y).flatMap fun y =>
        ((rng (y + 1) p.n).filter fun z => p.pos y z && p.lo h (k + 1) z).map fun z =>
          [-(p.wLit k a b x y), -(p.triLit x y z), p.wLit (k + 1) a b y z]) ++
    (((rng (b + p.K - 4) p.n).filter (p.lo h (p.K - 2) ·)).flatMap fun x =>
      ((rng (x + 1) p.n).filter fun y => p.pos x y && p.lo h (p.K - 1) y).flatMap fun y =>
        ((rng (y + 1) p.n).filter fun z => p.pos y z && p.pos z a && p.lo h p.K z).map fun z =>
          [-(p.wLit (p.K - 1) a b x y), -(p.triLit x y z), -(p.triLit y z a), -(p.triLit z a b)])

/-- The base formula with the smaller family. -/
def Par.baseCl2 (s h : Nat) : List (List Int) :=
  trueCl ++ p.gpCl ++ p.acycCl ++ p.winCl ++ p.endCl ++ p.combCl ++ p.symCl s ++ p.cycCl2 h

variable {p} {s : Nat}

theorem cyc2_sub (h : Nat) : ∀ cl ∈ p.cycCl2 h, cl ∈ p.cycCl := by
  intro cl hcl
  simp only [Par.cycCl2, List.mem_flatMap, List.mem_append, List.mem_map, List.mem_filter, mem_rng,
    Bool.and_eq_true] at hcl
  simp only [Par.cycCl, List.mem_flatMap, List.mem_append, List.mem_map, List.mem_filter, mem_rng, Bool.and_eq_true]
  obtain ⟨a, ha, b, ⟨hb, pab, -⟩, (hcl | hcl) | hcl⟩ := hcl
  · obtain ⟨y, ⟨hy, pby, -⟩, z, ⟨hz, pyz, -⟩, rfl⟩ := hcl
    exact ⟨a, ha, b, ⟨hb, pab⟩, Or.inl (Or.inl ⟨y, ⟨hy, pby⟩, z, ⟨hz, pyz⟩, rfl⟩)⟩
  · obtain ⟨k, hk, x, ⟨hx, -⟩, y, ⟨hy, pxy, -⟩, z, ⟨hz, pyz, -⟩, rfl⟩ := hcl
    exact ⟨a, ha, b, ⟨hb, pab⟩, Or.inl (Or.inr ⟨k, hk, x, hx, y, ⟨hy, pxy⟩, z, ⟨hz, pyz⟩, rfl⟩)⟩
  · obtain ⟨x, ⟨hx, -⟩, y, ⟨hy, pxy, -⟩, z, ⟨hz, ⟨pyz, pza⟩, -⟩, rfl⟩ := hcl
    exact ⟨a, ha, b, ⟨hb, pab⟩, Or.inr ⟨x, hx, y, ⟨hy, pxy⟩, z, ⟨hz, pyz, pza⟩, rfl⟩⟩

theorem base2_sub (s h : Nat) : ∀ cl ∈ p.baseCl2 s h, cl ∈ p.baseCl s := by
  intro cl hcl
  simp only [Par.baseCl2, List.mem_append] at hcl
  simp only [Par.baseCl, List.mem_append]
  rcases hcl with hcl | hcl
  · exact Or.inl hcl
  · exact Or.inr (cyc2_sub h cl hcl)

theorem base2_holds (hp : ParOk p) (hm : 2 ≤ p.m) (hs : 2 ≤ s) (hK : 4 < p.K) (S : Sem p s) (U : List Nat) (h : Nat) :
    ∀ cl ∈ p.baseCl2 s h, ∃ x ∈ cl, CodeLitHolds (S.tau U) x :=
  fun cl hcl => base_holds hp hm hs hK S U cl (base2_sub s h cl hcl)

end Ang
