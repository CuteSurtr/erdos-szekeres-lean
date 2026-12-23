import L13.MaskBucket

namespace L13.MaskBuckets

set_option maxRecDepth 65536

theorem b52 : (bucket 52).Nodup := by decide +kernel
theorem b53 : (bucket 53).Nodup := by decide +kernel
theorem b54 : (bucket 54).Nodup := by decide +kernel
theorem b55 : (bucket 55).Nodup := by decide +kernel

end L13.MaskBuckets
