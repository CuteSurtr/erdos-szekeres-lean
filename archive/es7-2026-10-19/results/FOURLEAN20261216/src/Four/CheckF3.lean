import Four.Form

/-!
# Kernel evaluations (formOk)
-/

namespace Four

theorem f_27 : KRup4.allOk formOk 6912 256 = true := by decide +kernel
theorem f_28 : KRup4.allOk formOk 7168 256 = true := by decide +kernel
theorem f_29 : KRup4.allOk formOk 7424 256 = true := by decide +kernel
theorem f_30 : KRup4.allOk formOk 7680 256 = true := by decide +kernel
theorem f_31 : KRup4.allOk formOk 7936 256 = true := by decide +kernel
theorem f_32 : KRup4.allOk formOk 8192 256 = true := by decide +kernel
theorem f_33 : KRup4.allOk formOk 8448 256 = true := by decide +kernel
theorem f_34 : KRup4.allOk formOk 8704 256 = true := by decide +kernel
theorem f_35 : KRup4.allOk formOk 8960 256 = true := by decide +kernel

end Four
