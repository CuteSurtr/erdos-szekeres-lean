import OneLetter.Finite

/-! Kernel check of the three-point statement: in the arrow order every triple is positive unless its types are 2, 1;
a triple with types 2, 1 is negative unless the arrow order is the old order. -/

namespace OneLetter

/-- `u => v => w` with types `p`, `q`; `c` is the orientation of `u v w`, `o` says that `u < v < w` in the old order. -/
def rule3 (p q c o : Bool) : Bool := if p && !q then (o || !c) else c

def concl3 (r1 t1 r2 t2 r3 t3 c : Bool) : Bool :=
  imp (!r1 && !r2 && !r3) (rule3 t1 t2 c true) &&      -- x => y => z
  imp (!r3 && r2 && !r1) (rule3 t3 t2 (!c) false) &&   -- x => z => y
  imp (r1 && !r3 && !r2) (rule3 t1 t3 (!c) false) &&   -- y => x => z
  imp (!r2 && r3 && r1) (rule3 t2 t3 c false) &&       -- y => z => x
  imp (r3 && !r1 && r2) (rule3 t3 t1 c false) &&       -- z => x => y
  imp (r2 && r1 && r3) (rule3 t2 t1 (!c) false)        -- z => y => x

def models3 : Bool :=
  all2 fun e0 => all2 fun g0 => all2 fun e1 => all2 fun g1 => all2 fun r1 => all2 fun t1 =>
  imp (pairOk r1 t1 e0 g0 e1 g1) <| all2 fun e2 => all2 fun g2 => all2 fun r2 => all2 fun t2 =>
  imp (pairOk r2 t2 e1 g1 e2 g2) <| all2 fun r3 => all2 fun t3 => imp (pairOk r3 t3 e0 g0 e2 g2) <|
  all2 fun c => imp (colOk r1 t1 r2 t2 c) <| concl3 r1 t1 r2 t2 r3 t3 c

theorem check3 : models3 = true := by decide +kernel

theorem models3_spec {e0 g0 e1 g1 e2 g2 r1 t1 r2 t2 r3 t3 c : Bool} (h1 : pairOk r1 t1 e0 g0 e1 g1 = true)
    (h2 : pairOk r2 t2 e1 g1 e2 g2 = true) (h3 : pairOk r3 t3 e0 g0 e2 g2 = true)
    (h4 : colOk r1 t1 r2 t2 c = true) : concl3 r1 t1 r2 t2 r3 t3 c = true := by
  have h := check3
  exact imp_spec (all2_spec (imp_spec (all2_spec (all2_spec (imp_spec (all2_spec (all2_spec (all2_spec (all2_spec
    (imp_spec (all2_spec (all2_spec (all2_spec (all2_spec (all2_spec (all2_spec h e0) g0) e1) g1) r1) t1) h1)
    e2) g2) r2) t2) h2) r3) t3) h3) c) h4

end OneLetter
