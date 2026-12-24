import Split.A245NF0
import Split.A245NF1
import Split.A245NF2
import Split.A245NT0
import Split.A245NT1
import Split.A245NT2
import Split.A245NT3
import Split.A245NT4
import Split.A245NT5
import Split.A245NT6
import Split.A245NT7
import Split.A245NT8
import Split.A245NT9
import Split.A245NT10
import Split.A245NT11
import Split.A245NT12
import Split.A245NRowsOk
import Split.A245NSidesOk0
import Split.A245NSidesOk1
import Split.A245NSidesOk2
import Split.A245NFam
import Split.A245NStatOk

/-! Generated. The multipliers come from linear programs, the trees from a search; the kernel recomputes everything. -/

set_option autoImplicit false
set_option linter.all false
set_option maxRecDepth 100000

noncomputable section

namespace TwoCase.Split.A245N

open TwoCase TwoCase.Typed TwoCase.Tree ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3

theorem fams_ok : Seg (fun q => chkF Tree.cap (FT.get q) = true) 0 414 := fam0.trans (fam1.trans (fam2))
theorem sides_ok : Seg (fun j => chkS E (tyE A 944741372 101107288 101107288 76342390) (dig SK) (ST.get j) = true) 0 714 := sides0.trans (sides1.trans sides2)
theorem trees_ok : Seg (Done E RT ST 4349 2378694426) 0 714 := trees0.trans (trees1.trans (trees2.trans (trees3.trans (trees4.trans (trees5.trans (trees6.trans (trees7.trans (trees8.trans (trees9.trans (trees10.trans (trees11.trans (trees12))))))))))))
theorem need_eq : 2000000000 + 2 * A.M + 2 * 101107288 = 2378694426 := by decide +kernel

/-- exact value 245.998954190 -/
theorem asymmetric (H : Inputs 6) (H5 : B5Cap) (HL : LockSum 5) (HL2L : (Ends.TableL1.L2.split false).Holds) (HL2R : (Ends.TableL1.L2.split true).Holds) (HL3L : (Ends.TableL1.L3.split false).Holds) (HL3R : (Ends.TableL1.L3.split true).Holds) (HL4L : (Ends.TableL1.L4.split false).Holds) (HL4R : (Ends.TableL1.L4.split true).Holds) (HG1p1L : (Ends.TableL1.G1p1.split false).Holds) (HG1p1R : (Ends.TableL1.G1p1.split true).Holds) (HL5L : (Ends.TableL1.L5.split false).Holds) (HL5R : (Ends.TableL1.L5.split true).Holds) (HL6L : (Ends.TableL1.L6.split false).Holds) (HL6R : (Ends.TableL1.L6.split true).Holds) (HL7L : (Ends.TableL1.L7.split false).Holds) (HL7R : (Ends.TableL1.L7.split true).Holds) (HL9L : (Ends.TableL1.L9.split false).Holds) (HL9R : (Ends.TableL1.L9.split true).Holds) (HL10L : (Ends.TableL1.L10.split false).Holds) (HL10R : (Ends.TableL1.L10.split true).Holds) (HL12L : (Ends.TableL2.L12.split false).Holds) (HL12R : (Ends.TableL2.L12.split true).Holds) (HL13L : (Ends.TableL2.L13.split false).Holds) (HL13R : (Ends.TableL2.L13.split true).Holds) (HL14L : (Ends.TableL2.L14.split false).Holds) (HL14R : (Ends.TableL2.L14.split true).Holds) (HL15L : (Ends.TableL2.L15.split false).Holds) (HL15R : (Ends.TableL2.L15.split true).Holds) (HL16L : (Ends.TableL2.L16.split false).Holds) (HL16R : (Ends.TableL2.L16.split true).Holds) (HL17L : (Ends.TableL2.L17.split false).Holds) (HL17R : (Ends.TableL2.L17.split true).Holds) (HL18L : (Ends.TableL2.L18.split false).Holds) (HL18R : (Ends.TableL2.L18.split true).Holds) (HL19L : (Ends.TableL2.L19.split false).Holds) (HL19R : (Ends.TableL2.L19.split true).Holds) (HL20L : (Ends.TableL2.L20.split false).Holds) (HL20R : (Ends.TableL2.L20.split true).Holds) (HL21L : (Ends.TableL2.L21.split false).Holds) (HL21R : (Ends.TableL2.L21.split true).Holds) (HL26L : (Ends.TableL4.L26.split false).Holds) (HL26R : (Ends.TableL4.L26.split true).Holds) (HL24L : (Ends.TableL4.L24.split false).Holds) (HL24R : (Ends.TableL4.L24.split true).Holds) (HL27L : (Ends.TableL4.L27.split false).Holds) (HL27R : (Ends.TableL4.L27.split true).Holds) (HL25L : (Ends.TableL4.L25.split false).Holds) (HL25R : (Ends.TableL4.L25.split true).Holds) (HL28L : (Ends.TableL4.L28.split false).Holds) (HL28R : (Ends.TableL4.L28.split true).Holds) (HU02L : (Ends.TableU.U02.split false).Holds) (HU02R : (Ends.TableU.U02.split true).Holds) (HU03L : (Ends.TableU.U03.split false).Holds) (HU03R : (Ends.TableU.U03.split true).Holds) (HU05L : (Ends.TableU.U05.split false).Holds) (HU05R : (Ends.TableU.U05.split true).Holds) (HU06L : (Ends.TableU.U06.split false).Holds) (HU06R : (Ends.TableU.U06.split true).Holds) (HU07L : (Ends.TableU.U07.split false).Holds) (HU07R : (Ends.TableU.U07.split true).Holds) (HU08L : (Ends.TableU.U08.split false).Holds) (HU08R : (Ends.TableU.U08.split true).Holds) (HU09L : (Ends.TableU.U09.split false).Holds) (HU09R : (Ends.TableU.U09.split true).Holds) (HU10L : (Ends.TableU.U10.split false).Holds) (HU10R : (Ends.TableU.U10.split true).Holds) (HU11L : (Ends.TableU.U11.split false).Holds) (HU11R : (Ends.TableU.U11.split true).Holds) (HU12L : (Ends.TableU.U12.split false).Holds) (HU12R : (Ends.TableU.U12.split true).Holds) (HU13L : (Ends.TableU.U13.split false).Holds) (HU13R : (Ends.TableU.U13.split true).Holds) (HU14L : (Ends.TableU.U14.split false).Holds) (HU14R : (Ends.TableU.U14.split true).Holds) (HU15L : (Ends.TableU.U15.split false).Holds) (HU15R : (Ends.TableU.U15.split true).Holds) (HU16L : (Ends.TableU.U16.split false).Holds) (HU16R : (Ends.TableU.U16.split true).Holds) (HU17L : (Ends.TableU.U17.split false).Holds) (HU17R : (Ends.TableU.U17.split true).Holds) (HU18L : (Ends.TableU.U18.split false).Holds) (HU18R : (Ends.TableU.U18.split true).Holds) (HU23L : (Ends.TableU.U23.split false).Holds) (HU23R : (Ends.TableU.U23.split true).Holds) (HU26L : (Ends.TableU.U26.split false).Holds) (HU26R : (Ends.TableU.U26.split true).Holds) (HU28L : (Ends.TableU.U28.split false).Holds) (HU28R : (Ends.TableU.U28.split true).Holds) : AsymmetricBound 245 :=
  bound_of_walk_ends E_ok (List.forall_mem_cons.mpr ⟨G1L_holds, List.forall_mem_cons.mpr ⟨G1R_holds, List.forall_mem_cons.mpr ⟨HL2L, List.forall_mem_cons.mpr ⟨HL2R, List.forall_mem_cons.mpr ⟨HL3L, List.forall_mem_cons.mpr ⟨HL3R, List.forall_mem_cons.mpr ⟨HL4L, List.forall_mem_cons.mpr ⟨HL4R, List.forall_mem_cons.mpr ⟨HG1p1L, List.forall_mem_cons.mpr ⟨HG1p1R, List.forall_mem_cons.mpr ⟨HL5L, List.forall_mem_cons.mpr ⟨HL5R, List.forall_mem_cons.mpr ⟨HL6L, List.forall_mem_cons.mpr ⟨HL6R, List.forall_mem_cons.mpr ⟨HL7L, List.forall_mem_cons.mpr ⟨HL7R, List.forall_mem_cons.mpr ⟨HL9L, List.forall_mem_cons.mpr ⟨HL9R, List.forall_mem_cons.mpr ⟨HL10L, List.forall_mem_cons.mpr ⟨HL10R, List.forall_mem_cons.mpr ⟨HL12L, List.forall_mem_cons.mpr ⟨HL12R, List.forall_mem_cons.mpr ⟨HL13L, List.forall_mem_cons.mpr ⟨HL13R, List.forall_mem_cons.mpr ⟨HL14L, List.forall_mem_cons.mpr ⟨HL14R, List.forall_mem_cons.mpr ⟨HL15L, List.forall_mem_cons.mpr ⟨HL15R, List.forall_mem_cons.mpr ⟨HL16L, List.forall_mem_cons.mpr ⟨HL16R, List.forall_mem_cons.mpr ⟨HL17L, List.forall_mem_cons.mpr ⟨HL17R, List.forall_mem_cons.mpr ⟨HL18L, List.forall_mem_cons.mpr ⟨HL18R, List.forall_mem_cons.mpr ⟨HL19L, List.forall_mem_cons.mpr ⟨HL19R, List.forall_mem_cons.mpr ⟨HL20L, List.forall_mem_cons.mpr ⟨HL20R, List.forall_mem_cons.mpr ⟨HL21L, List.forall_mem_cons.mpr ⟨HL21R, List.forall_mem_cons.mpr ⟨HL26L, List.forall_mem_cons.mpr ⟨HL26R, List.forall_mem_cons.mpr ⟨HL24L, List.forall_mem_cons.mpr ⟨HL24R, List.forall_mem_cons.mpr ⟨HL27L, List.forall_mem_cons.mpr ⟨HL27R, List.forall_mem_cons.mpr ⟨HL25L, List.forall_mem_cons.mpr ⟨HL25R, List.forall_mem_cons.mpr ⟨HL28L, List.forall_mem_cons.mpr ⟨HL28R, List.forall_mem_cons.mpr ⟨HU02L, List.forall_mem_cons.mpr ⟨HU02R, List.forall_mem_cons.mpr ⟨HU03L, List.forall_mem_cons.mpr ⟨HU03R, List.forall_mem_cons.mpr ⟨HU05L, List.forall_mem_cons.mpr ⟨HU05R, List.forall_mem_cons.mpr ⟨HU06L, List.forall_mem_cons.mpr ⟨HU06R, List.forall_mem_cons.mpr ⟨HU07L, List.forall_mem_cons.mpr ⟨HU07R, List.forall_mem_cons.mpr ⟨HU08L, List.forall_mem_cons.mpr ⟨HU08R, List.forall_mem_cons.mpr ⟨HU09L, List.forall_mem_cons.mpr ⟨HU09R, List.forall_mem_cons.mpr ⟨HU10L, List.forall_mem_cons.mpr ⟨HU10R, List.forall_mem_cons.mpr ⟨HU11L, List.forall_mem_cons.mpr ⟨HU11R, List.forall_mem_cons.mpr ⟨HU12L, List.forall_mem_cons.mpr ⟨HU12R, List.forall_mem_cons.mpr ⟨HU13L, List.forall_mem_cons.mpr ⟨HU13R, List.forall_mem_cons.mpr ⟨HU14L, List.forall_mem_cons.mpr ⟨HU14R, List.forall_mem_cons.mpr ⟨HU15L, List.forall_mem_cons.mpr ⟨HU15R, List.forall_mem_cons.mpr ⟨HU16L, List.forall_mem_cons.mpr ⟨HU16R, List.forall_mem_cons.mpr ⟨HU17L, List.forall_mem_cons.mpr ⟨HU17R, List.forall_mem_cons.mpr ⟨HU18L, List.forall_mem_cons.mpr ⟨HU18R, List.forall_mem_cons.mpr ⟨HU23L, List.forall_mem_cons.mpr ⟨HU23R, List.forall_mem_cons.mpr ⟨HU26L, List.forall_mem_cons.mpr ⟨HU26R, List.forall_mem_cons.mpr ⟨HU28L, List.forall_mem_cons.mpr ⟨HU28R, fun _ h => absurd h List.not_mem_nil⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩) (A := A) (z := 944741372) (q := 5) (.inr HL) (RT := RT) (FT := FT) (ST := ST) (R := 4349) (NF := 414) (k := 13) (C := 243810498522) (D2 := 2000000000)
    (S := 8039895) (T := SK) (Tree.cap_valid H H5) (fun p => rows_ok p (Nat.zero_le _)) (fun q => fams_ok q (Nat.zero_le _)) (by decide)
    cost_eq slack_eq sides_eq (b := 101107288) (b₁ := 101107288) (b₂ := 76342390) (by decide) (by decide) (fun j => sides_ok j (Nat.zero_le _))
    (fun r h => by rw [need_eq]; exact trees_ok r (Nat.zero_le _) h) (by decide +kernel) (by decide) H.n66 (n67_94 H.n857)

end TwoCase.Split.A245N
