import L13.MaskBucket

namespace L13.MaskBuckets

set_option maxRecDepth 65536

theorem b24 : (bucket 24).Nodup := by decide +kernel
theorem b25 : (bucket 25).Nodup := by decide +kernel
theorem b26 : (bucket 26).Nodup := by decide +kernel
theorem b27 : (bucket 27).Nodup := by decide +kernel

end L13.MaskBuckets
