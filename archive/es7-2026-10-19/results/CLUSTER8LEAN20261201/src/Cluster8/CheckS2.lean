import Cluster8.Rup

/-!
# The proof steps (kernel evaluation)
-/

namespace Cluster8

theorem steps_30 : stepsOk 3840 128 = true := by decide +kernel
theorem steps_31 : stepsOk 3968 128 = true := by decide +kernel
theorem steps_32 : stepsOk 4096 128 = true := by decide +kernel
theorem steps_33 : stepsOk 4224 128 = true := by decide +kernel
theorem steps_34 : stepsOk 4352 128 = true := by decide +kernel
theorem steps_35 : stepsOk 4480 128 = true := by decide +kernel
theorem steps_36 : stepsOk 4608 128 = true := by decide +kernel
theorem steps_37 : stepsOk 4736 128 = true := by decide +kernel
theorem steps_38 : stepsOk 4864 128 = true := by decide +kernel
theorem steps_39 : stepsOk 4992 128 = true := by decide +kernel
theorem steps_40 : stepsOk 5120 128 = true := by decide +kernel
theorem steps_41 : stepsOk 5248 128 = true := by decide +kernel
theorem steps_42 : stepsOk 5376 128 = true := by decide +kernel
theorem steps_43 : stepsOk 5504 128 = true := by decide +kernel
theorem steps_44 : stepsOk 5632 128 = true := by decide +kernel

end Cluster8
