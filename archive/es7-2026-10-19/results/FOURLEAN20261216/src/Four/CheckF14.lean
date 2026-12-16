import Four.Form

/-!
# Kernel evaluations (formOk)
-/

namespace Four

theorem f_126 : KRup4.allOk formOk 32256 256 = true := by decide +kernel
theorem f_127 : KRup4.allOk formOk 32512 256 = true := by decide +kernel
theorem f_128 : KRup4.allOk formOk 32768 204 = true := by decide +kernel

end Four
