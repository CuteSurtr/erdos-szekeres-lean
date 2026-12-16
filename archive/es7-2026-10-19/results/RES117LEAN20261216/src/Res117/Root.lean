import Res117.C00
import Res117.C01
import Res117.C02
import Res117.C03
import Res117.C04
import Res117.C05
import Res117.C06
import Res117.C07
import Res117.C08
import Res117.C09
import Res117.C10
import Res117.C11
import Res117.C12
import Res117.C13
import Res117.C14
import Res117.C15
import Res117.C16
import Res117.C17
import Res117.C18
import Res117.C19
import Res117.C20
import Res117.C21
import Res117.C22
import Res117.C23
import Res117.C24
import Res117.C25
import Res117.C26
import Res117.C27
import Res117.C28
import Res117.C29
import Res117.C30
import Res117.C31
import Res117.C32
import Res117.C33
import Res117.C34
import Res117.C35
import Res117.C36
import Res117.C37
import Res117.C38
import Res117.C39
import Res117.C40
import CompactChecker.Path
open CompactChecker
set_option maxRecDepth 100000
namespace Res117
theorem top_405742 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(75, 2), (12, 1), (137, 1), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(75, 2), (12, 1), (137, 1), (0, 2)] 43 Res117.C38.root Res117.C39.root
theorem top_416232 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(12, 1), (137, 1), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(12, 1), (137, 1), (0, 2)] 75 top_405742 Res117.C40.root
theorem top_351332 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(133, 2), (139, 2), (65, 2), (61, 1), (12, 2), (137, 1), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(133, 2), (139, 2), (65, 2), (61, 1), (12, 2), (137, 1), (0, 2)] 123 Res117.C33.root Res117.C34.root
theorem top_365396 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(139, 2), (65, 2), (61, 1), (12, 2), (137, 1), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(139, 2), (65, 2), (61, 1), (12, 2), (137, 1), (0, 2)] 133 top_351332 Res117.C35.root
theorem top_371040 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(65, 2), (61, 1), (12, 2), (137, 1), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(65, 2), (61, 1), (12, 2), (137, 1), (0, 2)] 139 top_365396 Res117.C36.root
theorem top_386546 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(61, 1), (12, 2), (137, 1), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(61, 1), (12, 2), (137, 1), (0, 2)] 65 top_371040 Res117.C37.root
theorem top_289385 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(133, 2), (134, 2), (139, 2), (145, 2), (61, 2), (12, 2), (137, 1), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(133, 2), (134, 2), (139, 2), (145, 2), (61, 2), (12, 2), (137, 1), (0, 2)] 127 Res117.C27.root Res117.C28.root
theorem top_304025 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(134, 2), (139, 2), (145, 2), (61, 2), (12, 2), (137, 1), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(134, 2), (139, 2), (145, 2), (61, 2), (12, 2), (137, 1), (0, 2)] 133 top_289385 Res117.C29.root
theorem top_312823 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(139, 2), (145, 2), (61, 2), (12, 2), (137, 1), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(139, 2), (145, 2), (61, 2), (12, 2), (137, 1), (0, 2)] 134 top_304025 Res117.C30.root
theorem top_318497 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(145, 2), (61, 2), (12, 2), (137, 1), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(145, 2), (61, 2), (12, 2), (137, 1), (0, 2)] 139 top_312823 Res117.C31.root
theorem top_333085 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(61, 2), (12, 2), (137, 1), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(61, 2), (12, 2), (137, 1), (0, 2)] 145 top_318497 Res117.C32.root
theorem top_386547 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(12, 2), (137, 1), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(12, 2), (137, 1), (0, 2)] 61 top_333085 top_386546
theorem top_416233 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(137, 1), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(137, 1), (0, 2)] 12 top_386547 top_416232
theorem top_267690 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(108, 1), (43, 1), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(108, 1), (43, 1), (137, 2), (0, 2)] 62 Res117.C25.root Res117.C26.root
theorem top_226299 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(139, 2), (75, 2), (108, 2), (43, 1), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(139, 2), (75, 2), (108, 2), (43, 1), (137, 2), (0, 2)] 127 Res117.C21.root Res117.C22.root
theorem top_230055 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(75, 2), (108, 2), (43, 1), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(75, 2), (108, 2), (43, 1), (137, 2), (0, 2)] 139 top_226299 Res117.C23.root
theorem top_239323 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(108, 2), (43, 1), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(108, 2), (43, 1), (137, 2), (0, 2)] 75 top_230055 Res117.C24.root
theorem top_267691 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(43, 1), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(43, 1), (137, 2), (0, 2)] 108 top_239323 top_267690
theorem top_203844 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(139, 2), (33, 1), (38, 1), (43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(139, 2), (33, 1), (38, 1), (43, 2), (137, 2), (0, 2)] 127 Res117.C18.root Res117.C19.root
theorem top_207502 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(33, 1), (38, 1), (43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(33, 1), (38, 1), (43, 2), (137, 2), (0, 2)] 139 top_203844 Res117.C20.root
theorem top_176506 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(133, 1), (139, 2), (33, 2), (38, 1), (43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(133, 1), (139, 2), (33, 2), (38, 1), (43, 2), (137, 2), (0, 2)] 127 Res117.C15.root Res117.C16.root
theorem top_143609 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(123, 2), (133, 2), (139, 2), (33, 2), (38, 1), (43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(123, 2), (133, 2), (139, 2), (33, 2), (38, 1), (43, 2), (137, 2), (0, 2)] 127 Res117.C12.root Res117.C13.root
theorem top_154051 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(133, 2), (139, 2), (33, 2), (38, 1), (43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(133, 2), (139, 2), (33, 2), (38, 1), (43, 2), (137, 2), (0, 2)] 123 top_143609 Res117.C14.root
theorem top_176507 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(139, 2), (33, 2), (38, 1), (43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(139, 2), (33, 2), (38, 1), (43, 2), (137, 2), (0, 2)] 133 top_154051 top_176506
theorem top_183479 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(33, 2), (38, 1), (43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(33, 2), (38, 1), (43, 2), (137, 2), (0, 2)] 139 top_176507 Res117.C17.root
theorem top_207503 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(38, 1), (43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(38, 1), (43, 2), (137, 2), (0, 2)] 33 top_183479 top_207502
theorem top_106181 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(133, 2), (139, 2), (60, 1), (38, 2), (43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(133, 2), (139, 2), (60, 1), (38, 2), (43, 2), (137, 2), (0, 2)] 116 Res117.C08.root Res117.C09.root
theorem top_116849 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(139, 2), (60, 1), (38, 2), (43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(139, 2), (60, 1), (38, 2), (43, 2), (137, 2), (0, 2)] 133 top_106181 Res117.C10.root
theorem top_122307 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(60, 1), (38, 2), (43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(60, 1), (38, 2), (43, 2), (137, 2), (0, 2)] 139 top_116849 Res117.C11.root
theorem top_57033 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(133, 1), (129, 2), (139, 2), (60, 2), (38, 2), (43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(133, 1), (129, 2), (139, 2), (60, 2), (38, 2), (43, 2), (137, 2), (0, 2)] 127 Res117.C04.root Res117.C05.root
theorem top_23311 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(127, 1), (123, 2), (133, 2), (129, 2), (139, 2), (60, 2), (38, 2), (43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(127, 1), (123, 2), (133, 2), (129, 2), (139, 2), (60, 2), (38, 2), (43, 2), (137, 2), (0, 2)] 112 Res117.C01.root Res117.C02.root
theorem top_23312 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(123, 2), (133, 2), (129, 2), (139, 2), (60, 2), (38, 2), (43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(123, 2), (133, 2), (129, 2), (139, 2), (60, 2), (38, 2), (43, 2), (137, 2), (0, 2)] 127 Res117.C00.root top_23311
theorem top_38472 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(133, 2), (129, 2), (139, 2), (60, 2), (38, 2), (43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(133, 2), (129, 2), (139, 2), (60, 2), (38, 2), (43, 2), (137, 2), (0, 2)] 123 top_23312 Res117.C03.root
theorem top_57034 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(129, 2), (139, 2), (60, 2), (38, 2), (43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(129, 2), (139, 2), (60, 2), (38, 2), (43, 2), (137, 2), (0, 2)] 133 top_38472 top_57033
theorem top_74802 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(139, 2), (60, 2), (38, 2), (43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(139, 2), (60, 2), (38, 2), (43, 2), (137, 2), (0, 2)] 129 top_57034 Res117.C06.root
theorem top_86150 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(60, 2), (38, 2), (43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(60, 2), (38, 2), (43, 2), (137, 2), (0, 2)] 139 top_74802 Res117.C07.root
theorem top_122308 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(38, 2), (43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(38, 2), (43, 2), (137, 2), (0, 2)] 60 top_86150 top_122307
theorem top_207504 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(43, 2), (137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(43, 2), (137, 2), (0, 2)] 38 top_122308 top_207503
theorem top_267692 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(137, 2), (0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(137, 2), (0, 2)] 43 top_207504 top_267691
theorem top_416234 : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(0, 2)]) holes :=
  split_pm fcatRes117 2656 154 36 (zerosF 154) [(0, 2)] 137 top_267692 top_416233
theorem root : ¬ ∃ holes : Fin 154 → ℕ, FFeas fcatRes117 2656 154 36 (pmask (zerosF 154) [(0, 2)]) holes := top_416234
end Res117
