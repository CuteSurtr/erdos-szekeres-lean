import Cluster8.Rup

/-!
# The proof steps (kernel evaluation)
-/

namespace Cluster8

theorem steps_15 : stepsOk 1920 128 = true := by decide +kernel
theorem steps_16 : stepsOk 2048 128 = true := by decide +kernel
theorem steps_17 : stepsOk 2176 128 = true := by decide +kernel
theorem steps_18 : stepsOk 2304 128 = true := by decide +kernel
theorem steps_19 : stepsOk 2432 128 = true := by decide +kernel
theorem steps_20 : stepsOk 2560 128 = true := by decide +kernel
theorem steps_21 : stepsOk 2688 128 = true := by decide +kernel
theorem steps_22 : stepsOk 2816 128 = true := by decide +kernel
theorem steps_23 : stepsOk 2944 128 = true := by decide +kernel
theorem steps_24 : stepsOk 3072 128 = true := by decide +kernel
theorem steps_25 : stepsOk 3200 128 = true := by decide +kernel
theorem steps_26 : stepsOk 3328 128 = true := by decide +kernel
theorem steps_27 : stepsOk 3456 128 = true := by decide +kernel
theorem steps_28 : stepsOk 3584 128 = true := by decide +kernel
theorem steps_29 : stepsOk 3712 128 = true := by decide +kernel

end Cluster8
