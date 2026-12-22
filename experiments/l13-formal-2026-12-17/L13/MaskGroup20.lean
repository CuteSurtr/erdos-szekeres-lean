import L13.MaskBucket

namespace L13.MaskBuckets

set_option maxRecDepth 65536

theorem b20 : (bucket 20).Nodup := by decide +kernel
theorem b21 : (bucket 21).Nodup := by decide +kernel
theorem b22 : (bucket 22).Nodup := by decide +kernel
theorem b23 : (bucket 23).Nodup := by decide +kernel

end L13.MaskBuckets
