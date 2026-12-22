import L13.MaskBucket

namespace L13.MaskBuckets

set_option maxRecDepth 65536

theorem b4 : (bucket 4).Nodup := by decide +kernel
theorem b5 : (bucket 5).Nodup := by decide +kernel
theorem b6 : (bucket 6).Nodup := by decide +kernel
theorem b7 : (bucket 7).Nodup := by decide +kernel

end L13.MaskBuckets
