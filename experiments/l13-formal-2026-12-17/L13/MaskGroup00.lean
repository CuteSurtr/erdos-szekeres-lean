import L13.MaskBucket

namespace L13.MaskBuckets

set_option maxRecDepth 65536

theorem b0 : (bucket 0).Nodup := by decide +kernel
theorem b1 : (bucket 1).Nodup := by decide +kernel
theorem b2 : (bucket 2).Nodup := by decide +kernel
theorem b3 : (bucket 3).Nodup := by decide +kernel

end L13.MaskBuckets
