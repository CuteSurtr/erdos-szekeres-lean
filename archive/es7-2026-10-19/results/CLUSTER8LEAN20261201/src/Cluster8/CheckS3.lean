import Cluster8.Rup

/-!
# The proof steps (kernel evaluation)
-/

namespace Cluster8

theorem steps_45 : stepsOk 5760 128 = true := by decide +kernel
theorem steps_46 : stepsOk 5888 128 = true := by decide +kernel
theorem steps_47 : stepsOk 6016 128 = true := by decide +kernel
theorem steps_48 : stepsOk 6144 128 = true := by decide +kernel
theorem steps_49 : stepsOk 6272 128 = true := by decide +kernel
theorem steps_50 : stepsOk 6400 128 = true := by decide +kernel
theorem steps_51 : stepsOk 6528 128 = true := by decide +kernel
theorem steps_52 : stepsOk 6656 128 = true := by decide +kernel
theorem steps_53 : stepsOk 6784 128 = true := by decide +kernel
theorem steps_54 : stepsOk 6912 128 = true := by decide +kernel
theorem steps_55 : stepsOk 7040 128 = true := by decide +kernel
theorem steps_56 : stepsOk 7168 128 = true := by decide +kernel
theorem steps_57 : stepsOk 7296 128 = true := by decide +kernel
theorem steps_58 : stepsOk 7424 128 = true := by decide +kernel
theorem steps_59 : stepsOk 7552 74 = true := by decide +kernel

end Cluster8
