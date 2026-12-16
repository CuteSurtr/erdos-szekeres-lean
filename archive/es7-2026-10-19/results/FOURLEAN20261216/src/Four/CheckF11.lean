import Four.Form

/-!
# Kernel evaluations (formOk)
-/

namespace Four

theorem f_99 : KRup4.allOk formOk 25344 256 = true := by decide +kernel
theorem f_100 : KRup4.allOk formOk 25600 256 = true := by decide +kernel
theorem f_101 : KRup4.allOk formOk 25856 256 = true := by decide +kernel
theorem f_102 : KRup4.allOk formOk 26112 256 = true := by decide +kernel
theorem f_103 : KRup4.allOk formOk 26368 256 = true := by decide +kernel
theorem f_104 : KRup4.allOk formOk 26624 256 = true := by decide +kernel
theorem f_105 : KRup4.allOk formOk 26880 256 = true := by decide +kernel
theorem f_106 : KRup4.allOk formOk 27136 256 = true := by decide +kernel
theorem f_107 : KRup4.allOk formOk 27392 256 = true := by decide +kernel

end Four
