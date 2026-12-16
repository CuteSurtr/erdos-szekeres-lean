import Four.Form

/-!
# Kernel evaluations (formOk)
-/

namespace Four

theorem f_72 : KRup4.allOk formOk 18432 256 = true := by decide +kernel
theorem f_73 : KRup4.allOk formOk 18688 256 = true := by decide +kernel
theorem f_74 : KRup4.allOk formOk 18944 256 = true := by decide +kernel
theorem f_75 : KRup4.allOk formOk 19200 256 = true := by decide +kernel
theorem f_76 : KRup4.allOk formOk 19456 256 = true := by decide +kernel
theorem f_77 : KRup4.allOk formOk 19712 256 = true := by decide +kernel
theorem f_78 : KRup4.allOk formOk 19968 256 = true := by decide +kernel
theorem f_79 : KRup4.allOk formOk 20224 256 = true := by decide +kernel
theorem f_80 : KRup4.allOk formOk 20480 256 = true := by decide +kernel

end Four
