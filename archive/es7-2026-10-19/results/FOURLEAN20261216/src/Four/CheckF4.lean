import Four.Form

/-!
# Kernel evaluations (formOk)
-/

namespace Four

theorem f_36 : KRup4.allOk formOk 9216 256 = true := by decide +kernel
theorem f_37 : KRup4.allOk formOk 9472 256 = true := by decide +kernel
theorem f_38 : KRup4.allOk formOk 9728 256 = true := by decide +kernel
theorem f_39 : KRup4.allOk formOk 9984 256 = true := by decide +kernel
theorem f_40 : KRup4.allOk formOk 10240 256 = true := by decide +kernel
theorem f_41 : KRup4.allOk formOk 10496 256 = true := by decide +kernel
theorem f_42 : KRup4.allOk formOk 10752 256 = true := by decide +kernel
theorem f_43 : KRup4.allOk formOk 11008 256 = true := by decide +kernel
theorem f_44 : KRup4.allOk formOk 11264 256 = true := by decide +kernel

end Four
