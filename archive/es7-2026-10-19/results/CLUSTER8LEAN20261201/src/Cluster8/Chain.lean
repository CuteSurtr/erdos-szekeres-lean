import Cluster8.CheckF
import Cluster8.CheckS0
import Cluster8.CheckS1
import Cluster8.CheckS2
import Cluster8.CheckS3

/-!
# All formula clauses and all steps
-/

namespace Cluster8

theorem all_forms : ∀ i < 3626, formOk i = true := by
  intro i hi
  rcases Nat.lt_or_ge i 256 with h | h
  · have := formsOk_sound forms_0 (i - 0) (by omega)
    rwa [show 0 + (i - 0) = i by omega] at this
  rcases Nat.lt_or_ge i 512 with h | h
  · have := formsOk_sound forms_1 (i - 256) (by omega)
    rwa [show 256 + (i - 256) = i by omega] at this
  rcases Nat.lt_or_ge i 768 with h | h
  · have := formsOk_sound forms_2 (i - 512) (by omega)
    rwa [show 512 + (i - 512) = i by omega] at this
  rcases Nat.lt_or_ge i 1024 with h | h
  · have := formsOk_sound forms_3 (i - 768) (by omega)
    rwa [show 768 + (i - 768) = i by omega] at this
  rcases Nat.lt_or_ge i 1280 with h | h
  · have := formsOk_sound forms_4 (i - 1024) (by omega)
    rwa [show 1024 + (i - 1024) = i by omega] at this
  rcases Nat.lt_or_ge i 1536 with h | h
  · have := formsOk_sound forms_5 (i - 1280) (by omega)
    rwa [show 1280 + (i - 1280) = i by omega] at this
  rcases Nat.lt_or_ge i 1792 with h | h
  · have := formsOk_sound forms_6 (i - 1536) (by omega)
    rwa [show 1536 + (i - 1536) = i by omega] at this
  rcases Nat.lt_or_ge i 2048 with h | h
  · have := formsOk_sound forms_7 (i - 1792) (by omega)
    rwa [show 1792 + (i - 1792) = i by omega] at this
  rcases Nat.lt_or_ge i 2304 with h | h
  · have := formsOk_sound forms_8 (i - 2048) (by omega)
    rwa [show 2048 + (i - 2048) = i by omega] at this
  rcases Nat.lt_or_ge i 2560 with h | h
  · have := formsOk_sound forms_9 (i - 2304) (by omega)
    rwa [show 2304 + (i - 2304) = i by omega] at this
  rcases Nat.lt_or_ge i 2816 with h | h
  · have := formsOk_sound forms_10 (i - 2560) (by omega)
    rwa [show 2560 + (i - 2560) = i by omega] at this
  rcases Nat.lt_or_ge i 3072 with h | h
  · have := formsOk_sound forms_11 (i - 2816) (by omega)
    rwa [show 2816 + (i - 2816) = i by omega] at this
  rcases Nat.lt_or_ge i 3328 with h | h
  · have := formsOk_sound forms_12 (i - 3072) (by omega)
    rwa [show 3072 + (i - 3072) = i by omega] at this
  rcases Nat.lt_or_ge i 3584 with h | h
  · have := formsOk_sound forms_13 (i - 3328) (by omega)
    rwa [show 3328 + (i - 3328) = i by omega] at this
  have := formsOk_sound forms_14 (i - 3584) (by omega)
  rwa [show 3584 + (i - 3584) = i by omega] at this

theorem all_steps : ∀ i < 7626, stepOk i = true := by
  intro i hi
  rcases Nat.lt_or_ge i 128 with h | h
  · have := stepsOk_sound steps_0 (i - 0) (by omega)
    rwa [show 0 + (i - 0) = i by omega] at this
  rcases Nat.lt_or_ge i 256 with h | h
  · have := stepsOk_sound steps_1 (i - 128) (by omega)
    rwa [show 128 + (i - 128) = i by omega] at this
  rcases Nat.lt_or_ge i 384 with h | h
  · have := stepsOk_sound steps_2 (i - 256) (by omega)
    rwa [show 256 + (i - 256) = i by omega] at this
  rcases Nat.lt_or_ge i 512 with h | h
  · have := stepsOk_sound steps_3 (i - 384) (by omega)
    rwa [show 384 + (i - 384) = i by omega] at this
  rcases Nat.lt_or_ge i 640 with h | h
  · have := stepsOk_sound steps_4 (i - 512) (by omega)
    rwa [show 512 + (i - 512) = i by omega] at this
  rcases Nat.lt_or_ge i 768 with h | h
  · have := stepsOk_sound steps_5 (i - 640) (by omega)
    rwa [show 640 + (i - 640) = i by omega] at this
  rcases Nat.lt_or_ge i 896 with h | h
  · have := stepsOk_sound steps_6 (i - 768) (by omega)
    rwa [show 768 + (i - 768) = i by omega] at this
  rcases Nat.lt_or_ge i 1024 with h | h
  · have := stepsOk_sound steps_7 (i - 896) (by omega)
    rwa [show 896 + (i - 896) = i by omega] at this
  rcases Nat.lt_or_ge i 1152 with h | h
  · have := stepsOk_sound steps_8 (i - 1024) (by omega)
    rwa [show 1024 + (i - 1024) = i by omega] at this
  rcases Nat.lt_or_ge i 1280 with h | h
  · have := stepsOk_sound steps_9 (i - 1152) (by omega)
    rwa [show 1152 + (i - 1152) = i by omega] at this
  rcases Nat.lt_or_ge i 1408 with h | h
  · have := stepsOk_sound steps_10 (i - 1280) (by omega)
    rwa [show 1280 + (i - 1280) = i by omega] at this
  rcases Nat.lt_or_ge i 1536 with h | h
  · have := stepsOk_sound steps_11 (i - 1408) (by omega)
    rwa [show 1408 + (i - 1408) = i by omega] at this
  rcases Nat.lt_or_ge i 1664 with h | h
  · have := stepsOk_sound steps_12 (i - 1536) (by omega)
    rwa [show 1536 + (i - 1536) = i by omega] at this
  rcases Nat.lt_or_ge i 1792 with h | h
  · have := stepsOk_sound steps_13 (i - 1664) (by omega)
    rwa [show 1664 + (i - 1664) = i by omega] at this
  rcases Nat.lt_or_ge i 1920 with h | h
  · have := stepsOk_sound steps_14 (i - 1792) (by omega)
    rwa [show 1792 + (i - 1792) = i by omega] at this
  rcases Nat.lt_or_ge i 2048 with h | h
  · have := stepsOk_sound steps_15 (i - 1920) (by omega)
    rwa [show 1920 + (i - 1920) = i by omega] at this
  rcases Nat.lt_or_ge i 2176 with h | h
  · have := stepsOk_sound steps_16 (i - 2048) (by omega)
    rwa [show 2048 + (i - 2048) = i by omega] at this
  rcases Nat.lt_or_ge i 2304 with h | h
  · have := stepsOk_sound steps_17 (i - 2176) (by omega)
    rwa [show 2176 + (i - 2176) = i by omega] at this
  rcases Nat.lt_or_ge i 2432 with h | h
  · have := stepsOk_sound steps_18 (i - 2304) (by omega)
    rwa [show 2304 + (i - 2304) = i by omega] at this
  rcases Nat.lt_or_ge i 2560 with h | h
  · have := stepsOk_sound steps_19 (i - 2432) (by omega)
    rwa [show 2432 + (i - 2432) = i by omega] at this
  rcases Nat.lt_or_ge i 2688 with h | h
  · have := stepsOk_sound steps_20 (i - 2560) (by omega)
    rwa [show 2560 + (i - 2560) = i by omega] at this
  rcases Nat.lt_or_ge i 2816 with h | h
  · have := stepsOk_sound steps_21 (i - 2688) (by omega)
    rwa [show 2688 + (i - 2688) = i by omega] at this
  rcases Nat.lt_or_ge i 2944 with h | h
  · have := stepsOk_sound steps_22 (i - 2816) (by omega)
    rwa [show 2816 + (i - 2816) = i by omega] at this
  rcases Nat.lt_or_ge i 3072 with h | h
  · have := stepsOk_sound steps_23 (i - 2944) (by omega)
    rwa [show 2944 + (i - 2944) = i by omega] at this
  rcases Nat.lt_or_ge i 3200 with h | h
  · have := stepsOk_sound steps_24 (i - 3072) (by omega)
    rwa [show 3072 + (i - 3072) = i by omega] at this
  rcases Nat.lt_or_ge i 3328 with h | h
  · have := stepsOk_sound steps_25 (i - 3200) (by omega)
    rwa [show 3200 + (i - 3200) = i by omega] at this
  rcases Nat.lt_or_ge i 3456 with h | h
  · have := stepsOk_sound steps_26 (i - 3328) (by omega)
    rwa [show 3328 + (i - 3328) = i by omega] at this
  rcases Nat.lt_or_ge i 3584 with h | h
  · have := stepsOk_sound steps_27 (i - 3456) (by omega)
    rwa [show 3456 + (i - 3456) = i by omega] at this
  rcases Nat.lt_or_ge i 3712 with h | h
  · have := stepsOk_sound steps_28 (i - 3584) (by omega)
    rwa [show 3584 + (i - 3584) = i by omega] at this
  rcases Nat.lt_or_ge i 3840 with h | h
  · have := stepsOk_sound steps_29 (i - 3712) (by omega)
    rwa [show 3712 + (i - 3712) = i by omega] at this
  rcases Nat.lt_or_ge i 3968 with h | h
  · have := stepsOk_sound steps_30 (i - 3840) (by omega)
    rwa [show 3840 + (i - 3840) = i by omega] at this
  rcases Nat.lt_or_ge i 4096 with h | h
  · have := stepsOk_sound steps_31 (i - 3968) (by omega)
    rwa [show 3968 + (i - 3968) = i by omega] at this
  rcases Nat.lt_or_ge i 4224 with h | h
  · have := stepsOk_sound steps_32 (i - 4096) (by omega)
    rwa [show 4096 + (i - 4096) = i by omega] at this
  rcases Nat.lt_or_ge i 4352 with h | h
  · have := stepsOk_sound steps_33 (i - 4224) (by omega)
    rwa [show 4224 + (i - 4224) = i by omega] at this
  rcases Nat.lt_or_ge i 4480 with h | h
  · have := stepsOk_sound steps_34 (i - 4352) (by omega)
    rwa [show 4352 + (i - 4352) = i by omega] at this
  rcases Nat.lt_or_ge i 4608 with h | h
  · have := stepsOk_sound steps_35 (i - 4480) (by omega)
    rwa [show 4480 + (i - 4480) = i by omega] at this
  rcases Nat.lt_or_ge i 4736 with h | h
  · have := stepsOk_sound steps_36 (i - 4608) (by omega)
    rwa [show 4608 + (i - 4608) = i by omega] at this
  rcases Nat.lt_or_ge i 4864 with h | h
  · have := stepsOk_sound steps_37 (i - 4736) (by omega)
    rwa [show 4736 + (i - 4736) = i by omega] at this
  rcases Nat.lt_or_ge i 4992 with h | h
  · have := stepsOk_sound steps_38 (i - 4864) (by omega)
    rwa [show 4864 + (i - 4864) = i by omega] at this
  rcases Nat.lt_or_ge i 5120 with h | h
  · have := stepsOk_sound steps_39 (i - 4992) (by omega)
    rwa [show 4992 + (i - 4992) = i by omega] at this
  rcases Nat.lt_or_ge i 5248 with h | h
  · have := stepsOk_sound steps_40 (i - 5120) (by omega)
    rwa [show 5120 + (i - 5120) = i by omega] at this
  rcases Nat.lt_or_ge i 5376 with h | h
  · have := stepsOk_sound steps_41 (i - 5248) (by omega)
    rwa [show 5248 + (i - 5248) = i by omega] at this
  rcases Nat.lt_or_ge i 5504 with h | h
  · have := stepsOk_sound steps_42 (i - 5376) (by omega)
    rwa [show 5376 + (i - 5376) = i by omega] at this
  rcases Nat.lt_or_ge i 5632 with h | h
  · have := stepsOk_sound steps_43 (i - 5504) (by omega)
    rwa [show 5504 + (i - 5504) = i by omega] at this
  rcases Nat.lt_or_ge i 5760 with h | h
  · have := stepsOk_sound steps_44 (i - 5632) (by omega)
    rwa [show 5632 + (i - 5632) = i by omega] at this
  rcases Nat.lt_or_ge i 5888 with h | h
  · have := stepsOk_sound steps_45 (i - 5760) (by omega)
    rwa [show 5760 + (i - 5760) = i by omega] at this
  rcases Nat.lt_or_ge i 6016 with h | h
  · have := stepsOk_sound steps_46 (i - 5888) (by omega)
    rwa [show 5888 + (i - 5888) = i by omega] at this
  rcases Nat.lt_or_ge i 6144 with h | h
  · have := stepsOk_sound steps_47 (i - 6016) (by omega)
    rwa [show 6016 + (i - 6016) = i by omega] at this
  rcases Nat.lt_or_ge i 6272 with h | h
  · have := stepsOk_sound steps_48 (i - 6144) (by omega)
    rwa [show 6144 + (i - 6144) = i by omega] at this
  rcases Nat.lt_or_ge i 6400 with h | h
  · have := stepsOk_sound steps_49 (i - 6272) (by omega)
    rwa [show 6272 + (i - 6272) = i by omega] at this
  rcases Nat.lt_or_ge i 6528 with h | h
  · have := stepsOk_sound steps_50 (i - 6400) (by omega)
    rwa [show 6400 + (i - 6400) = i by omega] at this
  rcases Nat.lt_or_ge i 6656 with h | h
  · have := stepsOk_sound steps_51 (i - 6528) (by omega)
    rwa [show 6528 + (i - 6528) = i by omega] at this
  rcases Nat.lt_or_ge i 6784 with h | h
  · have := stepsOk_sound steps_52 (i - 6656) (by omega)
    rwa [show 6656 + (i - 6656) = i by omega] at this
  rcases Nat.lt_or_ge i 6912 with h | h
  · have := stepsOk_sound steps_53 (i - 6784) (by omega)
    rwa [show 6784 + (i - 6784) = i by omega] at this
  rcases Nat.lt_or_ge i 7040 with h | h
  · have := stepsOk_sound steps_54 (i - 6912) (by omega)
    rwa [show 6912 + (i - 6912) = i by omega] at this
  rcases Nat.lt_or_ge i 7168 with h | h
  · have := stepsOk_sound steps_55 (i - 7040) (by omega)
    rwa [show 7040 + (i - 7040) = i by omega] at this
  rcases Nat.lt_or_ge i 7296 with h | h
  · have := stepsOk_sound steps_56 (i - 7168) (by omega)
    rwa [show 7168 + (i - 7168) = i by omega] at this
  rcases Nat.lt_or_ge i 7424 with h | h
  · have := stepsOk_sound steps_57 (i - 7296) (by omega)
    rwa [show 7296 + (i - 7296) = i by omega] at this
  rcases Nat.lt_or_ge i 7552 with h | h
  · have := stepsOk_sound steps_58 (i - 7424) (by omega)
    rwa [show 7424 + (i - 7424) = i by omega] at this
  have := stepsOk_sound steps_59 (i - 7552) (by omega)
  rwa [show 7552 + (i - 7552) = i by omega] at this

theorem last_step : ∃ k < 7626, lcAt k = 0 := ⟨7625, by decide, by decide +kernel⟩

end Cluster8
