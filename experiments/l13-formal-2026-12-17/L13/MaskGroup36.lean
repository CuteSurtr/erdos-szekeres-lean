import L13.MaskBucket

namespace L13.MaskBuckets

set_option maxRecDepth 65536

theorem b36 : (bucket 36).Nodup := by decide +kernel
theorem b37 : (bucket 37).Nodup := by decide +kernel
theorem b38 : (bucket 38).Nodup := by decide +kernel
theorem b39 : (bucket 39).Nodup := by decide +kernel

end L13.MaskBuckets
