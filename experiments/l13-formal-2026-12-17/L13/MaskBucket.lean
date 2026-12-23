import L13.Masks

namespace L13.MaskBuckets

/-- Equal masks necessarily lie in the same residue class. -/
def bucket (i : Nat) := masks.filter fun x ↦ x % 61 == i

end L13.MaskBuckets
