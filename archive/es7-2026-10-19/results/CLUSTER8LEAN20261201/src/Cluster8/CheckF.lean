import Cluster8.Rup

/-!
# The formula clauses (kernel evaluation)
-/

namespace Cluster8

theorem forms_0 : formsOk 0 256 = true := by decide +kernel
theorem forms_1 : formsOk 256 256 = true := by decide +kernel
theorem forms_2 : formsOk 512 256 = true := by decide +kernel
theorem forms_3 : formsOk 768 256 = true := by decide +kernel
theorem forms_4 : formsOk 1024 256 = true := by decide +kernel
theorem forms_5 : formsOk 1280 256 = true := by decide +kernel
theorem forms_6 : formsOk 1536 256 = true := by decide +kernel
theorem forms_7 : formsOk 1792 256 = true := by decide +kernel
theorem forms_8 : formsOk 2048 256 = true := by decide +kernel
theorem forms_9 : formsOk 2304 256 = true := by decide +kernel
theorem forms_10 : formsOk 2560 256 = true := by decide +kernel
theorem forms_11 : formsOk 2816 256 = true := by decide +kernel
theorem forms_12 : formsOk 3072 256 = true := by decide +kernel
theorem forms_13 : formsOk 3328 256 = true := by decide +kernel
theorem forms_14 : formsOk 3584 42 = true := by decide +kernel

end Cluster8
