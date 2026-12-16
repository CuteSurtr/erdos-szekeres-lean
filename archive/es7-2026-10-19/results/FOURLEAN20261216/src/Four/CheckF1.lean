import Four.Form

/-!
# Kernel evaluations (formOk)
-/

namespace Four

theorem f_9 : KRup4.allOk formOk 2304 256 = true := by decide +kernel
theorem f_10 : KRup4.allOk formOk 2560 256 = true := by decide +kernel
theorem f_11 : KRup4.allOk formOk 2816 256 = true := by decide +kernel
theorem f_12 : KRup4.allOk formOk 3072 256 = true := by decide +kernel
theorem f_13 : KRup4.allOk formOk 3328 256 = true := by decide +kernel
theorem f_14 : KRup4.allOk formOk 3584 256 = true := by decide +kernel
theorem f_15 : KRup4.allOk formOk 3840 256 = true := by decide +kernel
theorem f_16 : KRup4.allOk formOk 4096 256 = true := by decide +kernel
theorem f_17 : KRup4.allOk formOk 4352 256 = true := by decide +kernel

end Four
