import Four.Form

/-!
# Kernel evaluations (formOk)
-/

namespace Four

theorem f_18 : KRup4.allOk formOk 4608 256 = true := by decide +kernel
theorem f_19 : KRup4.allOk formOk 4864 256 = true := by decide +kernel
theorem f_20 : KRup4.allOk formOk 5120 256 = true := by decide +kernel
theorem f_21 : KRup4.allOk formOk 5376 256 = true := by decide +kernel
theorem f_22 : KRup4.allOk formOk 5632 256 = true := by decide +kernel
theorem f_23 : KRup4.allOk formOk 5888 256 = true := by decide +kernel
theorem f_24 : KRup4.allOk formOk 6144 256 = true := by decide +kernel
theorem f_25 : KRup4.allOk formOk 6400 256 = true := by decide +kernel
theorem f_26 : KRup4.allOk formOk 6656 256 = true := by decide +kernel

end Four
