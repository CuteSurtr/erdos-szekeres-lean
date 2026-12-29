import N66L16.Cover
namespace N66L16
theorem t0 : (minChunks.take 1).all minOk = true := by decide +kernel
theorem t1 : coverOk (rowMasks.take 2000) (rowWit.take 2000) = true := by decide +kernel
end N66L16
