import Five.Form

/-!
# Kernel evaluations (stOk)
-/

namespace Five

theorem s_250 : KRup.allOk stOk 16000 64 = true := by decide +kernel
theorem s_251 : KRup.allOk stOk 16064 64 = true := by decide +kernel
theorem s_252 : KRup.allOk stOk 16128 64 = true := by decide +kernel
theorem s_253 : KRup.allOk stOk 16192 64 = true := by decide +kernel
theorem s_254 : KRup.allOk stOk 16256 64 = true := by decide +kernel
theorem s_255 : KRup.allOk stOk 16320 64 = true := by decide +kernel
theorem s_256 : KRup.allOk stOk 16384 64 = true := by decide +kernel
theorem s_257 : KRup.allOk stOk 16448 64 = true := by decide +kernel
theorem s_258 : KRup.allOk stOk 16512 64 = true := by decide +kernel

end Five
