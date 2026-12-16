import Four.Form

/-!
# Kernel evaluations (formOk)
-/

namespace Four

theorem f_45 : KRup4.allOk formOk 11520 256 = true := by decide +kernel
theorem f_46 : KRup4.allOk formOk 11776 256 = true := by decide +kernel
theorem f_47 : KRup4.allOk formOk 12032 256 = true := by decide +kernel
theorem f_48 : KRup4.allOk formOk 12288 256 = true := by decide +kernel
theorem f_49 : KRup4.allOk formOk 12544 256 = true := by decide +kernel
theorem f_50 : KRup4.allOk formOk 12800 256 = true := by decide +kernel
theorem f_51 : KRup4.allOk formOk 13056 256 = true := by decide +kernel
theorem f_52 : KRup4.allOk formOk 13312 256 = true := by decide +kernel
theorem f_53 : KRup4.allOk formOk 13568 256 = true := by decide +kernel

end Four
