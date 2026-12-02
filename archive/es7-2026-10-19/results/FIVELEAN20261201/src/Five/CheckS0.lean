import Five.Form

/-!
# Kernel evaluations (stOk)
-/

namespace Five

theorem s_0 : KRup.allOk stOk 0 64 = true := by decide +kernel
theorem s_1 : KRup.allOk stOk 64 64 = true := by decide +kernel
theorem s_2 : KRup.allOk stOk 128 64 = true := by decide +kernel
theorem s_3 : KRup.allOk stOk 192 64 = true := by decide +kernel
theorem s_4 : KRup.allOk stOk 256 64 = true := by decide +kernel
theorem s_5 : KRup.allOk stOk 320 64 = true := by decide +kernel
theorem s_6 : KRup.allOk stOk 384 64 = true := by decide +kernel
theorem s_7 : KRup.allOk stOk 448 64 = true := by decide +kernel
theorem s_8 : KRup.allOk stOk 512 64 = true := by decide +kernel
theorem s_9 : KRup.allOk stOk 576 64 = true := by decide +kernel
theorem s_10 : KRup.allOk stOk 640 64 = true := by decide +kernel
theorem s_11 : KRup.allOk stOk 704 64 = true := by decide +kernel
theorem s_12 : KRup.allOk stOk 768 64 = true := by decide +kernel
theorem s_13 : KRup.allOk stOk 832 64 = true := by decide +kernel
theorem s_14 : KRup.allOk stOk 896 64 = true := by decide +kernel
theorem s_15 : KRup.allOk stOk 960 64 = true := by decide +kernel
theorem s_16 : KRup.allOk stOk 1024 64 = true := by decide +kernel
theorem s_17 : KRup.allOk stOk 1088 64 = true := by decide +kernel
theorem s_18 : KRup.allOk stOk 1152 64 = true := by decide +kernel
theorem s_19 : KRup.allOk stOk 1216 64 = true := by decide +kernel
theorem s_20 : KRup.allOk stOk 1280 64 = true := by decide +kernel
theorem s_21 : KRup.allOk stOk 1344 64 = true := by decide +kernel
theorem s_22 : KRup.allOk stOk 1408 64 = true := by decide +kernel
theorem s_23 : KRup.allOk stOk 1472 64 = true := by decide +kernel
theorem s_24 : KRup.allOk stOk 1536 64 = true := by decide +kernel
theorem s_25 : KRup.allOk stOk 1600 64 = true := by decide +kernel
theorem s_26 : KRup.allOk stOk 1664 64 = true := by decide +kernel

end Five
