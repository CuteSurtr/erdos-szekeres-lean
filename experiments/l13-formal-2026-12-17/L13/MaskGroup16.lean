import L13.MaskBucket

namespace L13.MaskBuckets

set_option maxRecDepth 65536

theorem b16 : (bucket 16).Nodup := by decide +kernel
theorem b17 : (bucket 17).Nodup := by decide +kernel
theorem b18 : (bucket 18).Nodup := by decide +kernel
theorem b19 : (bucket 19).Nodup := by decide +kernel

end L13.MaskBuckets
