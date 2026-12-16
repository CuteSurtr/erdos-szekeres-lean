import Four.Form

/-!
# Kernel evaluations (formOk)
-/

namespace Four

theorem f_90 : KRup4.allOk formOk 23040 256 = true := by decide +kernel
theorem f_91 : KRup4.allOk formOk 23296 256 = true := by decide +kernel
theorem f_92 : KRup4.allOk formOk 23552 256 = true := by decide +kernel
theorem f_93 : KRup4.allOk formOk 23808 256 = true := by decide +kernel
theorem f_94 : KRup4.allOk formOk 24064 256 = true := by decide +kernel
theorem f_95 : KRup4.allOk formOk 24320 256 = true := by decide +kernel
theorem f_96 : KRup4.allOk formOk 24576 256 = true := by decide +kernel
theorem f_97 : KRup4.allOk formOk 24832 256 = true := by decide +kernel
theorem f_98 : KRup4.allOk formOk 25088 256 = true := by decide +kernel

end Four
