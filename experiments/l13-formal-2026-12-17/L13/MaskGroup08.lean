import L13.MaskBucket

namespace L13.MaskBuckets

set_option maxRecDepth 65536

theorem b8 : (bucket 8).Nodup := by decide +kernel
theorem b9 : (bucket 9).Nodup := by decide +kernel
theorem b10 : (bucket 10).Nodup := by decide +kernel
theorem b11 : (bucket 11).Nodup := by decide +kernel

end L13.MaskBuckets
