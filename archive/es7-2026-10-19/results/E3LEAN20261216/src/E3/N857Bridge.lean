import E3.LeanLrat2Bridge
import N857Enc.Bridge

/-!
# E3.N857Bridge: Direct E3 composition with `N857Enc.Bridge` (Std-only)

Connects `Std.Tactic.BVDecide.LRAT.check` + `E3.textUnsat_of_lrat_strict` / `E3.textUnsat_of_leanlrat2`
directly to `N857Enc.fullUnsat_of_text_take` & `N857Enc.subUnsat_of_text` (for any hole budget `Lstop`).
-/

namespace E3

open EncB Std.Sat Std.Tactic.BVDecide N857Enc

/-- Direct E3 bridge for `N857Enc` cube CNFs (strict `LeanLrat` round-trip). -/
theorem n857_fullUnsat_of_lrat_strict (Lstop k : Nat) (R : List (List (Fin 56)))
    (c : Cube) (lazy : List LazyDesc)
    (hwf : cnfWf (numVars Lstop) (renderCubeCnf Lstop (R.take k) c lazy) = true)
    (cnf : CNF Nat) (proof : Array LRAT.IntAction)
    (hrt : CNF.dimacs cnf = EncB.render (numVars Lstop) (renderCubeCnf Lstop (R.take k) c lazy))
    (hchk : LRAT.check proof cnf = true) :
    ¬ DimacsSatisfiable (fullCnf Lstop R c) :=
  fullUnsat_of_text_take Lstop k R c lazy hwf
    (textUnsat_of_lrat_strict cnf proof _ hrt hchk)

/-- Direct E3 bridge for `N857Enc` cube CNFs (header-tolerant `LeanLrat2` round-trip). -/
theorem n857_fullUnsat_of_leanlrat2 (Lstop k : Nat) (R : List (List (Fin 56)))
    (c : Cube) (lazy : List LazyDesc) (nv nc : Nat)
    (hwf : cnfWf (numVars Lstop) (renderCubeCnf Lstop (R.take k) c lazy) = true)
    (cnf : CNF Nat) (proof : Array LRAT.IntAction)
    (hbody : lrBody (CNF.dimacs cnf) = lrBody (EncB.render (numVars Lstop) (renderCubeCnf Lstop (R.take k) c lazy)))
    (hhead : lrHead (EncB.render (numVars Lstop) (renderCubeCnf Lstop (R.take k) c lazy)) = s!"p cnf {nv} {nc}")
    (hchk : LRAT.check proof cnf = true) :
    ¬ DimacsSatisfiable (fullCnf Lstop R c) :=
  fullUnsat_of_text_take Lstop k R c lazy hwf
    (textUnsat_of_leanlrat2 cnf proof nv nc _ hbody hhead hchk)

/-- Direct E3 bridge for `N857Enc` coupled-row sub-CNFs (strict `LeanLrat` round-trip). -/
theorem n857_subUnsat_of_lrat_strict (S : List (Fin 56))
    (hwf : cnfWf (subNumVars S) (subCnf S) = true)
    (cnf : CNF Nat) (proof : Array LRAT.IntAction)
    (hrt : CNF.dimacs cnf = EncB.render (subNumVars S) (subCnf S))
    (hchk : LRAT.check proof cnf = true) :
    ¬ DimacsSatisfiable (subCnf S) :=
  subUnsat_of_text S hwf
    (textUnsat_of_lrat_strict cnf proof _ hrt hchk)

/-- Direct E3 bridge for `N857Enc` coupled-row sub-CNFs (header-tolerant `LeanLrat2` round-trip). -/
theorem n857_subUnsat_of_leanlrat2 (S : List (Fin 56)) (nv nc : Nat)
    (hwf : cnfWf (subNumVars S) (subCnf S) = true)
    (cnf : CNF Nat) (proof : Array LRAT.IntAction)
    (hbody : lrBody (CNF.dimacs cnf) = lrBody (EncB.render (subNumVars S) (subCnf S)))
    (hhead : lrHead (EncB.render (subNumVars S) (subCnf S)) = s!"p cnf {nv} {nc}")
    (hchk : LRAT.check proof cnf = true) :
    ¬ DimacsSatisfiable (subCnf S) :=
  subUnsat_of_text S hwf
    (textUnsat_of_leanlrat2 cnf proof nv nc _ hbody hhead hchk)

end E3
