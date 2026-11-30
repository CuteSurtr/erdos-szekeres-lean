"""Stage 9. Print the statements of the end theorems and every definition they use, as Lean sees them."""
import common
import cores
import shared_modules

THEOREMS = ["HistoricalSixfoldAngles.greatest_sixfold_size", "HistoricalSixfoldAngles.sixfold_set_upper_bound",
            "HistoricalSixfoldAngles.sixty_one_forces_octagon", "HistoricalSixfoldAngles.greatest_order_six_size",
            "HistoricalSixfoldAngles.order_six_octagon", "SixfoldPublicBridge.sixfold_es8", "SixfoldPublicBridge.sixfold_es8_order6",
            "HistoricalSixfoldFiniteConclusions.B_unsat", "HistoricalSixfoldBothEncoders.A_unsat",
            "HistoricalSixfoldInverseModels.unsat_iff", "HistoricalSixfoldAngles.geometric_model", "SixfoldPublicBridge.same_formula",
            "SixfoldPublicBridge.greatest_sixfold_size"]
DEFINITIONS = ["HistoricalSixfoldAngles.sixfoldAvoidingSizes", "HistoricalSixfoldAngles.orderSixAvoidingSizes",
               "HistoricalSixfoldAngles.ClosedOfOrderSix", "HistoricalSixfoldAngles.sixtyDegreeTurn", "HistoricalSixfoldAngles.rotAbout",
               "ErdosSzekeres.LayerLemma.rotAbout", "ErdosSzekeres.LayerLemma.Invariant", "ErdosSzekeres.Point",
               "ErdosSzekeres.GeneralPosition", "ErdosSzekeres.ConvexPosition", "ErdosSzekeres.HasConvexNGon", "IsGreatest",
               "ArchivedResearchCNF.formula", "Erdos810.SixteenCertificate.readDimacs", "Erdos810.SixteenCertificate.decodeLit",
               "HistoricalSixfoldPhaseA.base", "HistoricalSixfoldPhaseB.base", "SixfoldPublicBridge.toCNF", "SixfoldPublicBridge.literal",
               "SixfoldPublicBridge.sixfoldSizes"]


def main():
    parser = common.parser(__doc__)
    args = parser.parse_args()
    lean = common.Lean(args)
    shared_modules.paths(lean)
    lean.add(lean.work / "witness", lean.work / "geometry", lean.work / "bridge", lean.work / "public", lean.work / "conclusions",
             *(lean.work / "leaves" / ("SixfoldLeaf" + c.replace("/", "")) for c in cores.order()))
    folder = lean.work / "audit"
    folder.mkdir(exist_ok=True)
    path = folder / "Statements.lean"
    path.write_text("import ArchivedOrderSix\nimport HistoricalSixfoldBothEncoders\nimport PublicSixfoldTheorem\nimport PublicSixfoldMaximum\n"
                    "set_option pp.fieldNotation false\n" +
                    "".join("#check @" + n + "\n" for n in THEOREMS) + "".join("#print " + n + "\n" for n in DEFINITIONS))
    _, text = lean.run(path, log=lean.logs / "statements.txt")
    print(len(text.splitlines()), "lines written to logs/statements.txt")


if __name__ == "__main__":
    main()
