import Four.Form

/-!
# Kernel evaluations (stOk)
-/

namespace Four

theorem s_504 : KRup4.allOk stOk 32256 64 = true := by decide +kernel
theorem s_505 : KRup4.allOk stOk 32320 64 = true := by decide +kernel
theorem s_506 : KRup4.allOk stOk 32384 64 = true := by decide +kernel
theorem s_507 : KRup4.allOk stOk 32448 64 = true := by decide +kernel

end Four
