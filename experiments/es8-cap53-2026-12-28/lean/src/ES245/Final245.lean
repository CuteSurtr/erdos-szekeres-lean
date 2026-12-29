import Split.Final246
import N66L16.Statement
import ES245.Cap53

/-! `esNumber 8 ≤ 245` under hypotheses: a CONDITIONAL theorem. Written by tools/gen245.py from the text of `Split.Final246`.

`cubes`: the 609 formulas of `N66L16` are unsatisfiable; this was not established when the file was written. All other hypotheses are those of
`TwoCase.Split.esNumber_eight_le_246_of_texts`, word for word (compared in `ES245.Audit`); its hypothesis `c` is not needed. -/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3 N857Enc TwoCase.Typed TwoCase TwoCase.Split TwoCase.Split.A244

namespace ES245

theorem forces_245_of_verdicts (V : OneLetter.LabelVerdicts) {accept} (sound : ∀ t, accept t → TextUnsat t)
    (cubes : ∀ c ∈ N66L16.tree609.leaves, ¬ EncB.DimacsSatisfiable (N66L16.fullCnf16 N66L16.R16 c)) (r : N66R15Geo.RowCertsUnsat)
    (hc : L13.CubeVerdicts accept) (hr : L13.RowVerdicts accept)
    (b5 : B5Text.B5Verdicts)
    (l5 : TextUnsat LockPts.lockText) (ll : TextUnsat SixPts.ll.text) (ml : TextUnsat SixPts.ml.text)
    (l4m2 : TextUnsat Five.l4m2) (l3m3 : TextUnsat Five.l3m3)
    (vG1p1 : ∀ t ∈ Ends.TableL1.G1p1.ts, TextUnsat (Ends.TableL1.G1p1.text t))
    (vL10 : ∀ t ∈ Ends.TableL1.L10.ts, TextUnsat (Ends.TableL1.L10.text t))
    (vL2 : ∀ t ∈ Ends.TableL1.L2.ts, TextUnsat (Ends.TableL1.L2.text t))
    (vL3 : ∀ t ∈ Ends.TableL1.L3.ts, TextUnsat (Ends.TableL1.L3.text t))
    (vL4 : ∀ t ∈ Ends.TableL1.L4.ts, TextUnsat (Ends.TableL1.L4.text t))
    (vL5 : ∀ t ∈ Ends.TableL1.L5.ts, TextUnsat (Ends.TableL1.L5.text t))
    (vL6 : ∀ t ∈ Ends.TableL1.L6.ts, TextUnsat (Ends.TableL1.L6.text t))
    (vL7 : ∀ t ∈ Ends.TableL1.L7.ts, TextUnsat (Ends.TableL1.L7.text t))
    (vL9 : ∀ t ∈ Ends.TableL1.L9.ts, TextUnsat (Ends.TableL1.L9.text t))
    (vL12 : ∀ t ∈ Ends.TableL2.L12.ts, TextUnsat (Ends.TableL2.L12.text t))
    (vL13 : ∀ t ∈ Ends.TableL2.L13.ts, TextUnsat (Ends.TableL2.L13.text t))
    (vL14 : ∀ t ∈ Ends.TableL2.L14.ts, TextUnsat (Ends.TableL2.L14.text t))
    (vL15 : ∀ t ∈ Ends.TableL2.L15.ts, TextUnsat (Ends.TableL2.L15.text t))
    (vL16 : ∀ t ∈ Ends.TableL2.L16.ts, TextUnsat (Ends.TableL2.L16.text t))
    (vL17 : ∀ t ∈ Ends.TableL2.L17.ts, TextUnsat (Ends.TableL2.L17.text t))
    (vL18 : ∀ t ∈ Ends.TableL2.L18.ts, TextUnsat (Ends.TableL2.L18.text t))
    (vL19 : ∀ t ∈ Ends.TableL2.L19.ts, TextUnsat (Ends.TableL2.L19.text t))
    (vL20 : ∀ t ∈ Ends.TableL2.L20.ts, TextUnsat (Ends.TableL2.L20.text t))
    (vL21 : ∀ t ∈ Ends.TableL2.L21.ts, TextUnsat (Ends.TableL2.L21.text t))
    (vL24 : ∀ t ∈ Ends.TableL4.L24.ts, TextUnsat (Ends.TableL4.L24.text t))
    (vL25 : ∀ t ∈ Ends.TableL4.L25.ts, TextUnsat (Ends.TableL4.L25.text t))
    (vL26 : ∀ t ∈ Ends.TableL4.L26.ts, TextUnsat (Ends.TableL4.L26.text t))
    (vL27 : ∀ t ∈ Ends.TableL4.L27.ts, TextUnsat (Ends.TableL4.L27.text t))
    (vL28 : ∀ t ∈ Ends.TableL4.L28.ts, TextUnsat (Ends.TableL4.L28.text t))
    (vU02 : ∀ t ∈ Ends.TableU.U02.ts, TextUnsat (Ends.TableU.U02.text t))
    (vU03 : ∀ t ∈ Ends.TableU.U03.ts, TextUnsat (Ends.TableU.U03.text t))
    (vU05 : ∀ t ∈ Ends.TableU.U05.ts, TextUnsat (Ends.TableU.U05.text t))
    (vU06 : ∀ t ∈ Ends.TableU.U06.ts, TextUnsat (Ends.TableU.U06.text t))
    (vU07 : ∀ t ∈ Ends.TableU.U07.ts, TextUnsat (Ends.TableU.U07.text t))
    (vU08 : ∀ t ∈ Ends.TableU.U08.ts, TextUnsat (Ends.TableU.U08.text t))
    (vU09 : ∀ t ∈ Ends.TableU.U09.ts, TextUnsat (Ends.TableU.U09.text t))
    (vU10 : ∀ t ∈ Ends.TableU.U10.ts, TextUnsat (Ends.TableU.U10.text t))
    (vU11 : ∀ t ∈ Ends.TableU.U11.ts, TextUnsat (Ends.TableU.U11.text t))
    (vU12 : ∀ t ∈ Ends.TableU.U12.ts, TextUnsat (Ends.TableU.U12.text t))
    (vU13 : ∀ t ∈ Ends.TableU.U13.ts, TextUnsat (Ends.TableU.U13.text t))
    (vU14 : ∀ t ∈ Ends.TableU.U14.ts, TextUnsat (Ends.TableU.U14.text t))
    (vU15 : ∀ t ∈ Ends.TableU.U15.ts, TextUnsat (Ends.TableU.U15.text t))
    (vU16 : ∀ t ∈ Ends.TableU.U16.ts, TextUnsat (Ends.TableU.U16.text t))
    (vU17 : ∀ t ∈ Ends.TableU.U17.ts, TextUnsat (Ends.TableU.U17.text t))
    (vU18 : ∀ t ∈ Ends.TableU.U18.ts, TextUnsat (Ends.TableU.U18.text t))
    (vU23 : ∀ t ∈ Ends.TableU.U23.ts, TextUnsat (Ends.TableU.U23.text t))
    (vU26 : ∀ t ∈ Ends.TableU.U26.ts, TextUnsat (Ends.TableU.U26.text t))
    (vU28 : ∀ t ∈ Ends.TableU.U28.ts, TextUnsat (Ends.TableU.U28.text t))
    (d27 : Mid.RunH ⟨2, 1, 2, 0⟩ B5Text.R6 B5Text.caps0 27 Mid.cubes212H) : ForcesConvexNGon 245 8 :=
  forces_of_asymmetric_bound (asymmetric53 ⟨fun k a b => by
    obtain rfl | rfl | rfl | rfl | rfl : k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 := by omega
    exacts [windowCap_cap V (k := 2) (by omega), windowCap_cap V (k := 3) (by omega), windowCap_cap V (k := 4) (by omega), windowCap_cap V (k := 5) (by omega), windowCap_22 (by omega)],
    N66Bound.mono (N66L16.n66_bound_53 cubes r) (by decide), N857Geo.n857_bound_of_verdicts 13 (by decide) L13.rows L13.leaves L13.rows_nodup L13.covers
      (L13.cubes_of_verdicts sound hc) (L13.rows_of_verdicts sound hr)⟩
    (N66L16.n66_bound_53 cubes r)
    (B5Text.b5Cap_of_verdicts (windowCap_cap V (k := 2) (by omega)) (windowCap_cap V (k := 3) (by omega)) b5)
    (Five.lockSum_five l5 ll ml l4m2 l3m3)
    (high212_of_run (windowCap_cap V (k := 2) (by omega)) (windowCap_cap V (k := 3) (by omega)) d27)
    (List.forall_mem_cons.mpr ⟨G1L_holds, List.forall_mem_cons.mpr ⟨G1R_holds, List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL2 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL2 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL3 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL3 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL4 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL4 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vG1p1 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vG1p1 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL5 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL5 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL6 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL6 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL7 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL7 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL9 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL9 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL10 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL10 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL12 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL12 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL13 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL13 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL14 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL14 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL15 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL15 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL16 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL16 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL17 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL17 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL18 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL18 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL19 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL19 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL20 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL20 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL21 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL21 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL26 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL26 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL24 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL24 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL27 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL27 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL25 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL25 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL28 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vL28 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU02 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU02 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU03 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU03 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU05 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU05 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU06 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU06 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU07 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU07 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU08 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU08 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU09 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU09 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU10 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU10 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU11 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU11 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU12 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU12 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU13 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU13 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU14 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU14 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU15 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU15 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU16 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU16 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU17 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU17 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU18 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU18 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU23 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU23 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU26 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU26 (by decide) true), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU28 (by decide) false), List.forall_mem_cons.mpr 
      ⟨(Ends.Group.holds vU28 (by decide) true), fun _ h => absurd h List.not_mem_nil⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩))

/-- **CONDITIONAL**: 245 points, if the listed formulas and texts are unsatisfiable. -/
theorem forces_245_of_texts (k2 : TextUnsat (OneLetter.Enc.cnf 2 13).dimacs) (k3 : TextUnsat (OneLetter.Enc.cnf 3 17).dimacs)
    (k4 : TextUnsat (OneLetter.Enc.cnf 4 20).dimacs) (k5 : TextUnsat (OneLetter.Enc.cnf 5 22).dimacs)
    (cubes : ∀ c ∈ N66L16.tree609.leaves, ¬ EncB.DimacsSatisfiable (N66L16.fullCnf16 N66L16.R16 c))
    (r : ∀ t ∈ N66R15Enc.templates, t = N66R15Enc.tmpl208 ∨ TextUnsat (N66R15Enc.certText t))
    (r208 : ∃ i F, N66R15Enc.subCnfChecked N66R15Enc.tmpl208 i = some F ∧ TextUnsat (EncB.render (N66R15Enc.nvOf N66R15Enc.tmpl208.n) F))
    (rc : ∀ k ∈ N66R15Enc.cores, TextUnsat (N66R15Enc.certText k))
    (hc : L13.CubeVerdicts TextUnsat) (hr : L13.RowVerdicts TextUnsat)
    (h4 : ∀ P ∈ B5Text.patterns B5Text.cores4, TextUnsat (B5Text.cube4 P).dimacs)
    (h5 : ∀ P ∈ B5Text.patterns B5Text.cores5, TextUnsat (B5Text.cube5 P).dimacs)
    (l5 : TextUnsat LockPts.lockText) (ll : TextUnsat SixPts.ll.text) (ml : TextUnsat SixPts.ml.text)
    (l4m2 : TextUnsat Five.l4m2) (l3m3 : TextUnsat Five.l3m3)
    (vG1p1 : ∀ t ∈ Ends.TableL1.G1p1.ts, TextUnsat (Ends.TableL1.G1p1.text t))
    (vL10 : ∀ t ∈ Ends.TableL1.L10.ts, TextUnsat (Ends.TableL1.L10.text t))
    (vL2 : ∀ t ∈ Ends.TableL1.L2.ts, TextUnsat (Ends.TableL1.L2.text t))
    (vL3 : ∀ t ∈ Ends.TableL1.L3.ts, TextUnsat (Ends.TableL1.L3.text t))
    (vL4 : ∀ t ∈ Ends.TableL1.L4.ts, TextUnsat (Ends.TableL1.L4.text t))
    (vL5 : ∀ t ∈ Ends.TableL1.L5.ts, TextUnsat (Ends.TableL1.L5.text t))
    (vL6 : ∀ t ∈ Ends.TableL1.L6.ts, TextUnsat (Ends.TableL1.L6.text t))
    (vL7 : ∀ t ∈ Ends.TableL1.L7.ts, TextUnsat (Ends.TableL1.L7.text t))
    (vL9 : ∀ t ∈ Ends.TableL1.L9.ts, TextUnsat (Ends.TableL1.L9.text t))
    (vL12 : ∀ t ∈ Ends.TableL2.L12.ts, TextUnsat (Ends.TableL2.L12.text t))
    (vL13 : ∀ t ∈ Ends.TableL2.L13.ts, TextUnsat (Ends.TableL2.L13.text t))
    (vL14 : ∀ t ∈ Ends.TableL2.L14.ts, TextUnsat (Ends.TableL2.L14.text t))
    (vL15 : ∀ t ∈ Ends.TableL2.L15.ts, TextUnsat (Ends.TableL2.L15.text t))
    (vL16 : ∀ t ∈ Ends.TableL2.L16.ts, TextUnsat (Ends.TableL2.L16.text t))
    (vL17 : ∀ t ∈ Ends.TableL2.L17.ts, TextUnsat (Ends.TableL2.L17.text t))
    (vL18 : ∀ t ∈ Ends.TableL2.L18.ts, TextUnsat (Ends.TableL2.L18.text t))
    (vL19 : ∀ t ∈ Ends.TableL2.L19.ts, TextUnsat (Ends.TableL2.L19.text t))
    (vL20 : ∀ t ∈ Ends.TableL2.L20.ts, TextUnsat (Ends.TableL2.L20.text t))
    (vL21 : ∀ t ∈ Ends.TableL2.L21.ts, TextUnsat (Ends.TableL2.L21.text t))
    (vL24 : ∀ t ∈ Ends.TableL4.L24.ts, TextUnsat (Ends.TableL4.L24.text t))
    (vL25 : ∀ t ∈ Ends.TableL4.L25.ts, TextUnsat (Ends.TableL4.L25.text t))
    (vL26 : ∀ t ∈ Ends.TableL4.L26.ts, TextUnsat (Ends.TableL4.L26.text t))
    (vL27 : ∀ t ∈ Ends.TableL4.L27.ts, TextUnsat (Ends.TableL4.L27.text t))
    (vL28 : ∀ t ∈ Ends.TableL4.L28.ts, TextUnsat (Ends.TableL4.L28.text t))
    (vU02 : ∀ t ∈ Ends.TableU.U02.ts, TextUnsat (Ends.TableU.U02.text t))
    (vU03 : ∀ t ∈ Ends.TableU.U03.ts, TextUnsat (Ends.TableU.U03.text t))
    (vU05 : ∀ t ∈ Ends.TableU.U05.ts, TextUnsat (Ends.TableU.U05.text t))
    (vU06 : ∀ t ∈ Ends.TableU.U06.ts, TextUnsat (Ends.TableU.U06.text t))
    (vU07 : ∀ t ∈ Ends.TableU.U07.ts, TextUnsat (Ends.TableU.U07.text t))
    (vU08 : ∀ t ∈ Ends.TableU.U08.ts, TextUnsat (Ends.TableU.U08.text t))
    (vU09 : ∀ t ∈ Ends.TableU.U09.ts, TextUnsat (Ends.TableU.U09.text t))
    (vU10 : ∀ t ∈ Ends.TableU.U10.ts, TextUnsat (Ends.TableU.U10.text t))
    (vU11 : ∀ t ∈ Ends.TableU.U11.ts, TextUnsat (Ends.TableU.U11.text t))
    (vU12 : ∀ t ∈ Ends.TableU.U12.ts, TextUnsat (Ends.TableU.U12.text t))
    (vU13 : ∀ t ∈ Ends.TableU.U13.ts, TextUnsat (Ends.TableU.U13.text t))
    (vU14 : ∀ t ∈ Ends.TableU.U14.ts, TextUnsat (Ends.TableU.U14.text t))
    (vU15 : ∀ t ∈ Ends.TableU.U15.ts, TextUnsat (Ends.TableU.U15.text t))
    (vU16 : ∀ t ∈ Ends.TableU.U16.ts, TextUnsat (Ends.TableU.U16.text t))
    (vU17 : ∀ t ∈ Ends.TableU.U17.ts, TextUnsat (Ends.TableU.U17.text t))
    (vU18 : ∀ t ∈ Ends.TableU.U18.ts, TextUnsat (Ends.TableU.U18.text t))
    (vU23 : ∀ t ∈ Ends.TableU.U23.ts, TextUnsat (Ends.TableU.U23.text t))
    (vU26 : ∀ t ∈ Ends.TableU.U26.ts, TextUnsat (Ends.TableU.U26.text t))
    (vU28 : ∀ t ∈ Ends.TableU.U28.ts, TextUnsat (Ends.TableU.U28.text t))
    (d27 : ∀ P ∈ Mid.cubesX Mid.split5, TextUnsat (Mid.cubeH ⟨2, 1, 2, 0⟩ B5Text.R6 B5Text.caps0 28 P).dimacs) : ForcesConvexNGon 245 8 :=
  forces_245_of_verdicts (ES248.labelVerdicts_of_texts k2 k3 k4 k5) (fun _ h => h) cubes
    (N66R15.rowCertsUnsat_of_texts r r208 rc) hc hr (ES248.b5Verdicts_of_texts h4 h5) l5 ll ml l4m2 l3m3 vG1p1 vL10 vL2 vL3 vL4 vL5 vL6 vL7 vL9 vL12 vL13 vL14 vL15 vL16 vL17 vL18 vL19 vL20 vL21 vL24 vL25 vL26 vL27 vL28 vU02 vU03 vU05 vU06 vU07 vU08 vU09 vU10 vU11 vU12 vU13 vU14 vU15 vU16 vU17 vU18 vU23 vU26 vU28 (Mid.runH_of_splits Mid.split5 fun P hP => ES248.unsat_of_text _ (d27 P hP))

/-- **CONDITIONAL**: see `forces_245_of_texts`. -/
theorem esNumber_eight_le_245_of_texts (k2 : TextUnsat (OneLetter.Enc.cnf 2 13).dimacs) (k3 : TextUnsat (OneLetter.Enc.cnf 3 17).dimacs)
    (k4 : TextUnsat (OneLetter.Enc.cnf 4 20).dimacs) (k5 : TextUnsat (OneLetter.Enc.cnf 5 22).dimacs)
    (cubes : ∀ c ∈ N66L16.tree609.leaves, ¬ EncB.DimacsSatisfiable (N66L16.fullCnf16 N66L16.R16 c))
    (r : ∀ t ∈ N66R15Enc.templates, t = N66R15Enc.tmpl208 ∨ TextUnsat (N66R15Enc.certText t))
    (r208 : ∃ i F, N66R15Enc.subCnfChecked N66R15Enc.tmpl208 i = some F ∧ TextUnsat (EncB.render (N66R15Enc.nvOf N66R15Enc.tmpl208.n) F))
    (rc : ∀ k ∈ N66R15Enc.cores, TextUnsat (N66R15Enc.certText k))
    (hc : L13.CubeVerdicts TextUnsat) (hr : L13.RowVerdicts TextUnsat)
    (h4 : ∀ P ∈ B5Text.patterns B5Text.cores4, TextUnsat (B5Text.cube4 P).dimacs)
    (h5 : ∀ P ∈ B5Text.patterns B5Text.cores5, TextUnsat (B5Text.cube5 P).dimacs)
    (l5 : TextUnsat LockPts.lockText) (ll : TextUnsat SixPts.ll.text) (ml : TextUnsat SixPts.ml.text)
    (l4m2 : TextUnsat Five.l4m2) (l3m3 : TextUnsat Five.l3m3)
    (vG1p1 : ∀ t ∈ Ends.TableL1.G1p1.ts, TextUnsat (Ends.TableL1.G1p1.text t))
    (vL10 : ∀ t ∈ Ends.TableL1.L10.ts, TextUnsat (Ends.TableL1.L10.text t))
    (vL2 : ∀ t ∈ Ends.TableL1.L2.ts, TextUnsat (Ends.TableL1.L2.text t))
    (vL3 : ∀ t ∈ Ends.TableL1.L3.ts, TextUnsat (Ends.TableL1.L3.text t))
    (vL4 : ∀ t ∈ Ends.TableL1.L4.ts, TextUnsat (Ends.TableL1.L4.text t))
    (vL5 : ∀ t ∈ Ends.TableL1.L5.ts, TextUnsat (Ends.TableL1.L5.text t))
    (vL6 : ∀ t ∈ Ends.TableL1.L6.ts, TextUnsat (Ends.TableL1.L6.text t))
    (vL7 : ∀ t ∈ Ends.TableL1.L7.ts, TextUnsat (Ends.TableL1.L7.text t))
    (vL9 : ∀ t ∈ Ends.TableL1.L9.ts, TextUnsat (Ends.TableL1.L9.text t))
    (vL12 : ∀ t ∈ Ends.TableL2.L12.ts, TextUnsat (Ends.TableL2.L12.text t))
    (vL13 : ∀ t ∈ Ends.TableL2.L13.ts, TextUnsat (Ends.TableL2.L13.text t))
    (vL14 : ∀ t ∈ Ends.TableL2.L14.ts, TextUnsat (Ends.TableL2.L14.text t))
    (vL15 : ∀ t ∈ Ends.TableL2.L15.ts, TextUnsat (Ends.TableL2.L15.text t))
    (vL16 : ∀ t ∈ Ends.TableL2.L16.ts, TextUnsat (Ends.TableL2.L16.text t))
    (vL17 : ∀ t ∈ Ends.TableL2.L17.ts, TextUnsat (Ends.TableL2.L17.text t))
    (vL18 : ∀ t ∈ Ends.TableL2.L18.ts, TextUnsat (Ends.TableL2.L18.text t))
    (vL19 : ∀ t ∈ Ends.TableL2.L19.ts, TextUnsat (Ends.TableL2.L19.text t))
    (vL20 : ∀ t ∈ Ends.TableL2.L20.ts, TextUnsat (Ends.TableL2.L20.text t))
    (vL21 : ∀ t ∈ Ends.TableL2.L21.ts, TextUnsat (Ends.TableL2.L21.text t))
    (vL24 : ∀ t ∈ Ends.TableL4.L24.ts, TextUnsat (Ends.TableL4.L24.text t))
    (vL25 : ∀ t ∈ Ends.TableL4.L25.ts, TextUnsat (Ends.TableL4.L25.text t))
    (vL26 : ∀ t ∈ Ends.TableL4.L26.ts, TextUnsat (Ends.TableL4.L26.text t))
    (vL27 : ∀ t ∈ Ends.TableL4.L27.ts, TextUnsat (Ends.TableL4.L27.text t))
    (vL28 : ∀ t ∈ Ends.TableL4.L28.ts, TextUnsat (Ends.TableL4.L28.text t))
    (vU02 : ∀ t ∈ Ends.TableU.U02.ts, TextUnsat (Ends.TableU.U02.text t))
    (vU03 : ∀ t ∈ Ends.TableU.U03.ts, TextUnsat (Ends.TableU.U03.text t))
    (vU05 : ∀ t ∈ Ends.TableU.U05.ts, TextUnsat (Ends.TableU.U05.text t))
    (vU06 : ∀ t ∈ Ends.TableU.U06.ts, TextUnsat (Ends.TableU.U06.text t))
    (vU07 : ∀ t ∈ Ends.TableU.U07.ts, TextUnsat (Ends.TableU.U07.text t))
    (vU08 : ∀ t ∈ Ends.TableU.U08.ts, TextUnsat (Ends.TableU.U08.text t))
    (vU09 : ∀ t ∈ Ends.TableU.U09.ts, TextUnsat (Ends.TableU.U09.text t))
    (vU10 : ∀ t ∈ Ends.TableU.U10.ts, TextUnsat (Ends.TableU.U10.text t))
    (vU11 : ∀ t ∈ Ends.TableU.U11.ts, TextUnsat (Ends.TableU.U11.text t))
    (vU12 : ∀ t ∈ Ends.TableU.U12.ts, TextUnsat (Ends.TableU.U12.text t))
    (vU13 : ∀ t ∈ Ends.TableU.U13.ts, TextUnsat (Ends.TableU.U13.text t))
    (vU14 : ∀ t ∈ Ends.TableU.U14.ts, TextUnsat (Ends.TableU.U14.text t))
    (vU15 : ∀ t ∈ Ends.TableU.U15.ts, TextUnsat (Ends.TableU.U15.text t))
    (vU16 : ∀ t ∈ Ends.TableU.U16.ts, TextUnsat (Ends.TableU.U16.text t))
    (vU17 : ∀ t ∈ Ends.TableU.U17.ts, TextUnsat (Ends.TableU.U17.text t))
    (vU18 : ∀ t ∈ Ends.TableU.U18.ts, TextUnsat (Ends.TableU.U18.text t))
    (vU23 : ∀ t ∈ Ends.TableU.U23.ts, TextUnsat (Ends.TableU.U23.text t))
    (vU26 : ∀ t ∈ Ends.TableU.U26.ts, TextUnsat (Ends.TableU.U26.text t))
    (vU28 : ∀ t ∈ Ends.TableU.U28.ts, TextUnsat (Ends.TableU.U28.text t))
    (d27 : ∀ P ∈ Mid.cubesX Mid.split5, TextUnsat (Mid.cubeH ⟨2, 1, 2, 0⟩ B5Text.R6 B5Text.caps0 28 P).dimacs) : esNumber 8 ≤ 245 :=
  esNumber_le_of_forces (forces_245_of_texts k2 k3 k4 k5 cubes r r208 rc hc hr h4 h5 l5 ll ml l4m2 l3m3 vG1p1 vL10 vL2 vL3 vL4 vL5 vL6 vL7 vL9 vL12 vL13 vL14 vL15 vL16 vL17 vL18 vL19 vL20 vL21 vL24 vL25 vL26 vL27 vL28 vU02 vU03 vU05 vU06 vU07 vU08 vU09 vU10 vU11 vU12 vU13 vU14 vU15 vU16 vU17 vU18 vU23 vU26 vU28 d27)

end ES245
