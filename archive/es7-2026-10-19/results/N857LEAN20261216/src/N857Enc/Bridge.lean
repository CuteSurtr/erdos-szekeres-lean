import EncB.Render
import N857Enc.SubDiag
import N857Enc.RowsData

/-!
# N857Enc.Bridge: from printed DIMACS texts to `CubesUnsat`, `RowsUnsat`, and cube-cover refutation (Std-only)

Connects:
- Printed DIMACS texts (`EncB.render`) via `EncB.parseDimacs_render` to `¬ EncB.DimacsSatisfiable (fullCnf L R c)`
  and `¬ EncB.DimacsSatisfiable (subCnf T)`.
- Any covering list of leaf cubes (`∀ σ, ∃ c ∈ leaves, CubeSat σ c`) + `CubesUnsat L R leaves` to
  `¬ EncB.DimacsSatisfiable (baseCnf L R)`.
-/

namespace N857Enc

/-- Well-formedness check for `EncB.parseDimacs_render`: every literal is nonzero with `|l| ≤ nv`. -/
def cnfWf (nv : Nat) (F : List (List Int)) : Bool :=
  F.all fun cl => cl.all fun l => decide (l ≠ 0 ∧ l.natAbs ≤ nv)

theorem cnfWf_spec {nv : Nat} {F : List (List Int)} (h : cnfWf nv F = true) :
    ∀ cl ∈ F, ∀ l ∈ cl, l ≠ 0 ∧ l.natAbs ≤ nv := by
  intro cl hcl l hl
  have h1 := List.all_eq_true.1 h cl hcl
  exact of_decide_eq_true (List.all_eq_true.1 h1 l hl)

/-- The meaning of a `cake_lpr` UNSAT verdict on a DIMACS text (trust item E3):
every formula that `EncB.parseDimacs` reads from `text` is unsatisfiable. -/
def TextUnsat (text : String) : Prop :=
  ∀ nv F, EncB.parseDimacs text = some (nv, F) → ¬ EncB.DimacsSatisfiable F

theorem unsat_of_subset {F G : List (List Int)} (hsub : ∀ cl ∈ F, cl ∈ G)
    (hF : ¬ EncB.DimacsSatisfiable F) : ¬ EncB.DimacsSatisfiable G := by
  intro ⟨ν, hν⟩
  exact hF ⟨ν, fun cl hcl => hν cl (hsub cl hcl)⟩

/-- From a verdict on the exact text printed by `EncB.render (numVars Lstop) (renderCubeCnf Lstop (R.take k) c lazy)`
for ANY row prefix `k` and ANY validated lazy activation list `lazy`, deduce `¬ EncB.DimacsSatisfiable (fullCnf Lstop R c)`. -/
theorem fullUnsat_of_text_take (Lstop k : Nat) (R : List (List (Fin 56))) (c : Cube) (lazy : List LazyDesc)
    (hwf : cnfWf (numVars Lstop) (renderCubeCnf Lstop (R.take k) c lazy) = true)
    (htext : TextUnsat (EncB.render (numVars Lstop) (renderCubeCnf Lstop (R.take k) c lazy))) :
    ¬ EncB.DimacsSatisfiable (fullCnf Lstop R c) := by
  have hp := EncB.parseDimacs_render (numVars Lstop) (renderCubeCnf Lstop (R.take k) c lazy) (cnfWf_spec hwf)
  have hu : ¬ EncB.DimacsSatisfiable (renderCubeCnf Lstop (R.take k) c lazy) := htext _ _ hp
  exact unsat_of_subset (renderCubeCnf_take_subset_fullCnf Lstop k R c lazy) hu

/-- Special case `k = R.length`: full row list `R`. -/
theorem fullUnsat_of_text (Lstop : Nat) (R : List (List (Fin 56))) (c : Cube) (lazy : List LazyDesc)
    (hwf : cnfWf (numVars Lstop) (renderCubeCnf Lstop R c lazy) = true)
    (htext : TextUnsat (EncB.render (numVars Lstop) (renderCubeCnf Lstop R c lazy))) :
    ¬ EncB.DimacsSatisfiable (fullCnf Lstop R c) := by
  have hp := EncB.parseDimacs_render (numVars Lstop) (renderCubeCnf Lstop R c lazy) (cnfWf_spec hwf)
  have hu : ¬ EncB.DimacsSatisfiable (renderCubeCnf Lstop R c lazy) := htext _ _ hp
  exact unsat_of_subset (renderCubeCnf_subset_fullCnf Lstop R c lazy) hu

/-- From a verdict on the exact text printed by `EncB.render (subNumVars S) (subCnf S)`,
deduce `¬ EncB.DimacsSatisfiable (subCnf S)`. -/
theorem subUnsat_of_text (S : List (Fin 56))
    (hwf : cnfWf (subNumVars S) (subCnf S) = true)
    (htext : TextUnsat (EncB.render (subNumVars S) (subCnf S))) :
    ¬ EncB.DimacsSatisfiable (subCnf S) := by
  have hp := EncB.parseDimacs_render (subNumVars S) (subCnf S) (cnfWf_spec hwf)
  exact htext _ _ hp

/-- Cube-verdict hypothesis for arbitrary hole budget `Lstop`, row list `R`, and leaf cover `leaves`. -/
def CubesUnsat (Lstop : Nat) (R : List (List (Fin 56))) (leaves : List Cube) : Prop :=
  ∀ c ∈ leaves, ¬ EncB.DimacsSatisfiable (fullCnf Lstop R c)

/-- Coupled-row verdict hypothesis for an arbitrary row list `R`. -/
def RowsUnsat (R : List (List (Fin 56))) : Prop :=
  ∀ T ∈ R, ¬ EncB.DimacsSatisfiable (subCnf T)

/-- Concrete 96-cube verdict hypothesis for `ES301N20261216` (`L = 12`, `N(8,5,7) ≤ 43`). -/
def CubesUnsat96 : Prop := CubesUnsat 12 rows2364 leaves96

/-- Concrete 2,364-row verdict hypothesis for `ES301N20261216`. -/
def RowsUnsat2364 : Prop := RowsUnsat rows2364

/-- Any exact selector cube cover lifts `CubesUnsat` to refutation of the cube-free formula `baseCnf`. -/
theorem base_unsat_of_cubes (Lstop : Nat) (R : List (List (Fin 56))) (leaves : List Cube)
    (hcov : ∀ σ : Fin 56 → Bool, ∃ c ∈ leaves, CubeSat σ c)
    (hcubes : CubesUnsat Lstop R leaves) :
    ¬ EncB.DimacsSatisfiable (baseCnf Lstop R) := by
  intro ⟨ν, hν⟩
  let σ : Fin 56 → Bool := fun s => ν (num Lstop (.sel s))
  obtain ⟨c, hc, hsat⟩ := hcov σ
  apply hcubes c hc
  refine ⟨ν, fun cl hcl => ?_⟩
  obtain ⟨s, hs, rfl⟩ := List.mem_map.1 hcl
  simp only [fullS, List.mem_append] at hs
  have memBase : ∀ cl' ∈ baseS Lstop R, ∃ l ∈ toDimacs Lstop cl', EncB.LitSat ν l :=
    fun cl' hcl' => hν (toDimacs Lstop cl') (List.mem_map_of_mem hcl')
  rcases hs with ((((((((((((h | h) | h) | h) | h) | h) | h) | h) | h) | h) | h) | h) | h)
  · exact memBase s (by simp [baseS, h])
  · -- cube clause `[selLit p.1 p.2]`
    obtain ⟨p, hp, rfl⟩ := List.mem_map.1 h
    have hsp : ν (num Lstop (.sel p.1)) = p.2 := hsat p hp
    have hpos := num_pos Lstop (.sel p.1)
    refine ⟨toDimacsLit Lstop (selLit p.1 p.2), by simp [toDimacs], ?_⟩
    unfold toDimacsLit selLit
    dsimp only
    cases hb : p.2
    · simp only [Bool.false_eq_true, if_false]
      right
      refine ⟨?_, ?_⟩
      · have : (0 : Int) < (num Lstop (.sel p.1) : Int) := Int.natCast_pos.2 hpos
        omega
      · have hna : (-(num Lstop (.sel p.1) : Int)).natAbs = num Lstop (.sel p.1) := by
          rw [Int.natAbs_neg]; exact Int.natAbs_natCast _
        rw [hna, hsp, hb]
    · simp only [if_true]
      left
      refine ⟨Int.natCast_pos.2 hpos, ?_⟩
      have hna : ((num Lstop (.sel p.1) : Int)).natAbs = num Lstop (.sel p.1) := Int.natAbs_natCast _
      rw [hna, hsp, hb]
  · exact memBase s (by simp [baseS, h])
  · exact memBase s (by simp [baseS, h])
  · exact memBase s (by simp [baseS, h])
  · exact memBase s (by simp [baseS, h])
  · exact memBase s (by simp [baseS, h])
  · exact memBase s (by simp [baseS, h])
  · exact memBase s (by simp [baseS, h])
  · exact memBase s (by simp [baseS, h])
  · exact memBase s (by simp [baseS, h])
  · exact memBase s (by simp [baseS, h])
  · exact memBase s (by simp [baseS, h])

end N857Enc
