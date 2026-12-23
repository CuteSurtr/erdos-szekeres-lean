import L13.MaskBucket

namespace L13.MaskBuckets

set_option maxRecDepth 65536

theorem b40 : (bucket 40).Nodup := by decide +kernel
theorem b41 : (bucket 41).Nodup := by decide +kernel
theorem b42 : (bucket 42).Nodup := by decide +kernel
theorem b43 : (bucket 43).Nodup := by decide +kernel

end L13.MaskBuckets
