import L13.MaskBucket

namespace L13.MaskBuckets

set_option maxRecDepth 65536

theorem b48 : (bucket 48).Nodup := by decide +kernel
theorem b49 : (bucket 49).Nodup := by decide +kernel
theorem b50 : (bucket 50).Nodup := by decide +kernel
theorem b51 : (bucket 51).Nodup := by decide +kernel

end L13.MaskBuckets
