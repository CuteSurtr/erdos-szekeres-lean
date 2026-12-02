import Tri.Compose

/-!
# The list of verdict texts of the threefold theorem (Std-only)

`triJobs` lists all texts: `(true, Ls)` is the cover of the next layer inside the layers `Ls`, `(false, Ls)` is the formula of
the layers `Ls`. `TextsOk` (all texts unsatisfiable, and the top cover) implies `TriVerdicts`.
-/

namespace Tri
open EncB HT Ang

/-- The clause list of a job. -/
def jobCl (x : Bool × List (List Nat)) : List (List Int) := if x.1 then nextCover x.2 else node x.2

/-- The jobs behind `Need`. -/
def needJobs (deep : List (List Nat) → Bool) : Nat → List (List Nat) → List (Bool × List (List Nat))
  | 0, Ls => [(false, Ls)]
  | d + 1, Ls =>
    if deep Ls && decide (3 ≤ (tri33.free Ls.flatten).length) then
      (true, Ls) :: (layersOf Ls.flatten).flatMap fun L => needJobs deep d (Ls ++ [L])
    else [(false, Ls)]

theorem need_of_jobs (deep : List (List Nat) → Bool) : ∀ (d : Nat) (Ls : List (List Nat)),
    (∀ x ∈ needJobs deep d Ls, TextUnsat (textT triBound (jobCl x))) → Need deep d Ls
  | 0, Ls, h => h (false, Ls) (by simp [needJobs])
  | d + 1, Ls, h => by
    unfold Need
    split
    · rename_i hd
      have hj : needJobs deep (d + 1) Ls =
          (true, Ls) :: (layersOf Ls.flatten).flatMap fun L => needJobs deep d (Ls ++ [L]) := by
        rw [needJobs, if_pos hd]
      rw [hj] at h
      refine ⟨h (true, Ls) List.mem_cons_self, fun L hL => need_of_jobs deep d (Ls ++ [L]) fun x hx => ?_⟩
      exact h x (List.mem_cons_of_mem _ (List.mem_flatMap.2 ⟨L, hL, hx⟩))
    · rename_i hd
      have hj : needJobs deep (d + 1) Ls = [(false, Ls)] := by rw [needJobs, if_neg hd]
      rw [hj] at h
      exact h (false, Ls) (List.mem_singleton.2 rfl)

/-- Split lists of triangles (the slow nodes). -/
def deepTri (Ls : List (List Nat)) : Bool := Ls.all fun L => L.length == 1

/-- All jobs except the top cover: the covers inside the hull shapes, then the second layers (lists of triangles split up to
`d` further layers). -/
def triJobs (d : Nat) : List (Bool × List (List Nat)) :=
  canonHull.map (fun L => (true, [L])) ++
    canonHull.flatMap fun L => (canonSecond L).flatMap fun L₂ => needJobs deepTri d [L, L₂]

/-- **All verdict texts are unsatisfiable.** -/
structure TextsOk (d : Nat) : Prop where
  top : TextUnsat (textT triBound topCover)
  jobs : ∀ x ∈ triJobs d, TextUnsat (textT triBound (jobCl x))

theorem verdicts_of_texts {d : Nat} (h : TextsOk d) : TriVerdicts deepTri d where
  top := h.top
  cover := fun L hL => h.jobs (true, [L]) (by
    rw [triJobs, List.mem_append]
    exact Or.inl (List.mem_map.2 ⟨L, hL, rfl⟩))
  second := fun L hL L₂ hL₂ => need_of_jobs deepTri d [L, L₂] fun x hx => h.jobs x (by
    rw [triJobs, List.mem_append]
    exact Or.inr (List.mem_flatMap.2 ⟨L, hL, List.mem_flatMap.2 ⟨L₂, hL₂, hx⟩⟩))

end Tri
