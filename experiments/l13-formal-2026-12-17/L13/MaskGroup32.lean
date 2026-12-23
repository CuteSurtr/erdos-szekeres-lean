import L13.MaskBucket

namespace L13.MaskBuckets

set_option maxRecDepth 65536

theorem b32 : (bucket 32).Nodup := by decide +kernel
theorem b33 : (bucket 33).Nodup := by decide +kernel
theorem b34 : (bucket 34).Nodup := by decide +kernel
theorem b35 : (bucket 35).Nodup := by decide +kernel

end L13.MaskBuckets
