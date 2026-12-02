import Five.Form

/-!
# Kernel evaluations (formOk)
-/

namespace Five

theorem f_0 : KRup.allOk formOk 0 256 = true := by decide +kernel
theorem f_1 : KRup.allOk formOk 256 256 = true := by decide +kernel
theorem f_2 : KRup.allOk formOk 512 256 = true := by decide +kernel
theorem f_3 : KRup.allOk formOk 768 256 = true := by decide +kernel
theorem f_4 : KRup.allOk formOk 1024 256 = true := by decide +kernel
theorem f_5 : KRup.allOk formOk 1280 256 = true := by decide +kernel
theorem f_6 : KRup.allOk formOk 1536 256 = true := by decide +kernel
theorem f_7 : KRup.allOk formOk 1792 256 = true := by decide +kernel
theorem f_8 : KRup.allOk formOk 2048 256 = true := by decide +kernel
theorem f_9 : KRup.allOk formOk 2304 256 = true := by decide +kernel
theorem f_10 : KRup.allOk formOk 2560 256 = true := by decide +kernel
theorem f_11 : KRup.allOk formOk 2816 256 = true := by decide +kernel
theorem f_12 : KRup.allOk formOk 3072 256 = true := by decide +kernel
theorem f_13 : KRup.allOk formOk 3328 256 = true := by decide +kernel
theorem f_14 : KRup.allOk formOk 3584 256 = true := by decide +kernel
theorem f_15 : KRup.allOk formOk 3840 256 = true := by decide +kernel
theorem f_16 : KRup.allOk formOk 4096 256 = true := by decide +kernel
theorem f_17 : KRup.allOk formOk 4352 256 = true := by decide +kernel
theorem f_18 : KRup.allOk formOk 4608 256 = true := by decide +kernel
theorem f_19 : KRup.allOk formOk 4864 256 = true := by decide +kernel
theorem f_20 : KRup.allOk formOk 5120 256 = true := by decide +kernel
theorem f_21 : KRup.allOk formOk 5376 256 = true := by decide +kernel

end Five
