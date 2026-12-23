import L13.MaskBucket

namespace L13.MaskBuckets

set_option maxRecDepth 65536

theorem b12 : (bucket 12).Nodup := by decide +kernel
theorem b13 : (bucket 13).Nodup := by decide +kernel
theorem b14 : (bucket 14).Nodup := by decide +kernel
theorem b15 : (bucket 15).Nodup := by decide +kernel

end L13.MaskBuckets
