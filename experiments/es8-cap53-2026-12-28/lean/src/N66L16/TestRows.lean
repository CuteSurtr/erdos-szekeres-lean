import N66L16.Cover
open N66L16
#eval (rowMasks.length, rowWit.length, (minChunks.map (·.1.length)).foldl (·+·) 0)
#eval coverOk rowMasks rowWit
#eval (minChunks.map minOk).all id
