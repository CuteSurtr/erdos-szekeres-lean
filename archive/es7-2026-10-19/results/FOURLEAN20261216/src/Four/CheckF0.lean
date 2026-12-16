import Four.Form

/-!
# Kernel evaluations (formOk)
-/

namespace Four

theorem f_0 : KRup4.allOk formOk 0 256 = true := by decide +kernel
theorem f_1 : KRup4.allOk formOk 256 256 = true := by decide +kernel
theorem f_2 : KRup4.allOk formOk 512 256 = true := by decide +kernel
theorem f_3 : KRup4.allOk formOk 768 256 = true := by decide +kernel
theorem f_4 : KRup4.allOk formOk 1024 256 = true := by decide +kernel
theorem f_5 : KRup4.allOk formOk 1280 256 = true := by decide +kernel
theorem f_6 : KRup4.allOk formOk 1536 256 = true := by decide +kernel
theorem f_7 : KRup4.allOk formOk 1792 256 = true := by decide +kernel
theorem f_8 : KRup4.allOk formOk 2048 256 = true := by decide +kernel

end Four
