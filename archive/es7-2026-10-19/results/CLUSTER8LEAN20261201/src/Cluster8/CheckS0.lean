import Cluster8.Rup

/-!
# The proof steps (kernel evaluation)
-/

namespace Cluster8

theorem steps_0 : stepsOk 0 128 = true := by decide +kernel
theorem steps_1 : stepsOk 128 128 = true := by decide +kernel
theorem steps_2 : stepsOk 256 128 = true := by decide +kernel
theorem steps_3 : stepsOk 384 128 = true := by decide +kernel
theorem steps_4 : stepsOk 512 128 = true := by decide +kernel
theorem steps_5 : stepsOk 640 128 = true := by decide +kernel
theorem steps_6 : stepsOk 768 128 = true := by decide +kernel
theorem steps_7 : stepsOk 896 128 = true := by decide +kernel
theorem steps_8 : stepsOk 1024 128 = true := by decide +kernel
theorem steps_9 : stepsOk 1152 128 = true := by decide +kernel
theorem steps_10 : stepsOk 1280 128 = true := by decide +kernel
theorem steps_11 : stepsOk 1408 128 = true := by decide +kernel
theorem steps_12 : stepsOk 1536 128 = true := by decide +kernel
theorem steps_13 : stepsOk 1664 128 = true := by decide +kernel
theorem steps_14 : stepsOk 1792 128 = true := by decide +kernel

end Cluster8
