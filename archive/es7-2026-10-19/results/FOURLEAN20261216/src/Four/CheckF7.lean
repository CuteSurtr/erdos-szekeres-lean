import Four.Form

/-!
# Kernel evaluations (formOk)
-/

namespace Four

theorem f_63 : KRup4.allOk formOk 16128 256 = true := by decide +kernel
theorem f_64 : KRup4.allOk formOk 16384 256 = true := by decide +kernel
theorem f_65 : KRup4.allOk formOk 16640 256 = true := by decide +kernel
theorem f_66 : KRup4.allOk formOk 16896 256 = true := by decide +kernel
theorem f_67 : KRup4.allOk formOk 17152 256 = true := by decide +kernel
theorem f_68 : KRup4.allOk formOk 17408 256 = true := by decide +kernel
theorem f_69 : KRup4.allOk formOk 17664 256 = true := by decide +kernel
theorem f_70 : KRup4.allOk formOk 17920 256 = true := by decide +kernel
theorem f_71 : KRup4.allOk formOk 18176 256 = true := by decide +kernel

end Four
