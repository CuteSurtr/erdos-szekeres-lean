import Four.Form

/-!
# Kernel evaluations (stOk)
-/

namespace Four

theorem s_543 : KRup4.allOk stOk 34752 64 = true := by decide +kernel
theorem s_544 : KRup4.allOk stOk 34816 64 = true := by decide +kernel
theorem s_545 : KRup4.allOk stOk 34880 64 = true := by decide +kernel
theorem s_546 : KRup4.allOk stOk 34944 64 = true := by decide +kernel

end Four
