import L13.MaskBucket

namespace L13.MaskBuckets

set_option maxRecDepth 65536

theorem b60 : (bucket 60).Nodup := by decide +kernel

end L13.MaskBuckets
