import Res116.Cat
import CompactChecker.Path
open CompactChecker
set_option maxRecDepth 100000
namespace Res116.C000
-- chunk 0 (node 0): 1 leaves in 1 blocks, base=128
noncomputable def b0 : PTree := (.leaf 3 (natlits% [124452225917235823412797295971858851203507065726477172138968363206981690091272551792642, 132344318292026527057943716664948864968378839627808159608695661384826773096464528703489, 321754535300687645058234945480947193720586152111978849800951197984369837226013390536705]))
theorem chk0 : checkF2 fcatRes116 2656 154 37 128 16777216 68719476736 8 b0 (pmask (zerosF 154) [(111, 2), (101, 2), (119, 2), (91, 2), (127, 2), (150, 2), (133, 2), (29, 2), (139, 2), (0, 2)]) = true := by decide +kernel
theorem ex0 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes116 2656 154 37 (pmask (zerosF 154) [(111, 2), (101, 2), (119, 2), (91, 2), (127, 2), (150, 2), (133, 2), (29, 2), (139, 2), (0, 2)]) holes :=
  checkF2_feas fcatRes116 2656 154 37 131072 128 16777216 68719476736 8 fcatRes116_wf b0 (pmask (zerosF 154) [(111, 2), (101, 2), (119, 2), (91, 2), (127, 2), (150, 2), (133, 2), (29, 2), (139, 2), (0, 2)]) chk0
theorem root : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes116 2656 154 37 (pmask (zerosF 154) [(111, 2), (101, 2), (119, 2), (91, 2), (127, 2), (150, 2), (133, 2), (29, 2), (139, 2), (0, 2)]) holes := ex0
end Res116.C000
