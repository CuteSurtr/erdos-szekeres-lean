import Mid.Defs

/-! Generated: the finite tables of windows of the box 5 × 6. -/

namespace Mid

theorem label5_3_4_6 : labelB 5 6 [3, 4] 6 (table 5 6 [3, 4] 6) = true := by decide +kernel
theorem colour5_3_4_6 : colourB 5 6 [3, 4] 6 (table 5 6 [3, 4] 6) = true := by decide +kernel
theorem cap5_3_4_6 : capB 5 6 [3, 4] 6 (table 5 6 [3, 4] 6) = true := by decide +kernel
theorem mem5_3_4_6 : memB 5 6 [3, 4] 6 (table 5 6 [3, 4] 6) = true := by decide +kernel
theorem mir5_3_4_6 : mirB 5 6 [3, 4] 6 = true := by decide +kernel
theorem tab5_3_4_6 : Tab 5 6 [3, 4] 6 := ⟨label5_3_4_6, colour5_3_4_6, cap5_3_4_6, mem5_3_4_6, mir5_3_4_6⟩

theorem label5_3_5_6 : labelB 5 6 [3, 5] 6 (table 5 6 [3, 5] 6) = true := by decide +kernel
theorem colour5_3_5_6 : colourB 5 6 [3, 5] 6 (table 5 6 [3, 5] 6) = true := by decide +kernel
theorem cap5_3_5_6 : capB 5 6 [3, 5] 6 (table 5 6 [3, 5] 6) = true := by decide +kernel
theorem mem5_3_5_6 : memB 5 6 [3, 5] 6 (table 5 6 [3, 5] 6) = true := by decide +kernel
theorem mir5_3_5_6 : mirB 5 6 [3, 5] 6 = true := by decide +kernel
theorem tab5_3_5_6 : Tab 5 6 [3, 5] 6 := ⟨label5_3_5_6, colour5_3_5_6, cap5_3_5_6, mem5_3_5_6, mir5_3_5_6⟩

theorem label5_4_5_6 : labelB 5 6 [4, 5] 6 (table 5 6 [4, 5] 6) = true := by decide +kernel
theorem colour5_4_5_6 : colourB 5 6 [4, 5] 6 (table 5 6 [4, 5] 6) = true := by decide +kernel
theorem cap5_4_5_6 : capB 5 6 [4, 5] 6 (table 5 6 [4, 5] 6) = true := by decide +kernel
theorem mem5_4_5_6 : memB 5 6 [4, 5] 6 (table 5 6 [4, 5] 6) = true := by decide +kernel
theorem mir5_4_5_6 : mirB 5 6 [4, 5] 6 = true := by decide +kernel
theorem tab5_4_5_6 : Tab 5 6 [4, 5] 6 := ⟨label5_4_5_6, colour5_4_5_6, cap5_4_5_6, mem5_4_5_6, mir5_4_5_6⟩

end Mid
