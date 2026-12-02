import Model56.Theorem
open Model56
-- must fail: the certificate without its first comparison does not cancel
def keysOf (r : Fin 56 × Fin 56 × Fin 56 × Fin 56 × Fin 56 × Fin 3 × Fin 3) (w : Fin 3) : List ℕ := keys r.1 r.2.1 r.2.2.1 r.2.2.2.1 r.2.2.2.2.1 w
example : ((certRows.drop 1).flatMap fun r => (List.replicate r.2 r.1).flatMap fun x => keysOf x x.2.2.2.2.2.1).Perm
    ((certRows.drop 1).flatMap fun r => (List.replicate r.2 r.1).flatMap fun x => keysOf x x.2.2.2.2.2.2) := by decide +kernel
