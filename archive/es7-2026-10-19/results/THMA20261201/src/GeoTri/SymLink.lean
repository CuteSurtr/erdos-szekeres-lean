import GeoTri.Main
import Tri.Texts
import SymRed.SymmetricReduction

/-!
# The threefold theorem in the form of the symmetric reduction

`SymRed/SymmetricReduction.lean` is a verbatim copy of `SYMLEAN/SymmetricReduction.lean`.
-/

namespace Tri.Geo
open ErdosSzekeres

/-- The threefold theorem from the list of texts. -/
theorem threefold33_of_texts {d : ℕ} (h : TextsOk d) : Threefold33 := threefold33_of_verdicts (verdicts_of_texts h)

/-- The statement proved here is the statement `SymReduction.Threefold33`. -/
theorem symThreefold33_of_texts {d : ℕ} (h : TextsOk d) : SymReduction.Threefold33 := threefold33_of_texts h

end Tri.Geo
