#!/usr/bin/env python3
"""Generate a self-contained kernel-checked finite 14-point witness."""
from pathlib import Path
from itertools import product
import json,hashlib
HERE=Path(__file__).resolve().parent

def main():
    source=HERE/'small-area-patterns/central14_0.chirotope.json'
    raw=json.loads(source.read_text());signs={tuple(t[:3]):t[3] for t in raw['chi']}
    def chi(a,b,c):
        t=(a,b,c)
        if len(set(t))<3:return 0
        parity=sum(t[i]>t[j] for i in range(3) for j in range(i+1,3))
        return signs[tuple(sorted(t))]*(-1 if parity%2 else 1)
    values=[sum((1 << (b*14+c)) for b,c in product(range(14),repeat=2) if chi(a,b,c)>0) for a in range(14)]
    r=json.loads((HERE/'small-area-patterns/central14_0.json').read_text())
    out=['import Mathlib.Data.Real.Basic','import Mathlib.Data.Fin.VecNotation',
         'import Mathlib.Analysis.SpecialFunctions.Log.Basic',
         'import Mathlib.Tactic.Ring','import Mathlib.Tactic.Linarith','',
         'set_option maxRecDepth 100000','set_option maxHeartbeats 0','',
         '/- Finite uniform rank-three sign tests and central nonrealizability.',
         '   Every finite check below uses kernel reduction via `decide`.',
         '   No native_decide or external SAT verdict is used.',
         '   Source SHA256: '+hashlib.sha256(source.read_bytes()).hexdigest()+' -/','',
         'namespace Central14Witness','',
         'def positiveMasks : Array Nat := #[']
    for i in range(0,len(values),56):out.append('  '+', '.join(str(v) for v in values[i:i+56])+(',' if i+56<len(values) else ''))
    out+= [']','',
      'def chi (a b c : Nat) : Int :=',
      '  if a == b || a == c || b == c then 0',
      '  else if (positiveMasks[a]!).testBit (b * 14 + c) then 1 else -1',
      'def points : List Nat := List.range 14','',
      'def choose (k : Nat) (xs : List Nat) : List (List Nat) :=',
      '  match k, xs with',
      '  | 0, _ => [[]]',
      '  | _ + 1, [] => []',
      '  | k + 1, x :: xs => (choose k xs).map (x :: ·) ++ choose (k + 1) xs',
      'termination_by structural xs','',
      'def uniformCheck : Bool := (choose 3 points).all fun q => chi q[0]! q[1]! q[2]! != 0','',
      'def alternatingCheck : Bool := points.all fun a => points.all fun b => points.all fun c =>',
      '  if a == b || a == c || b == c then chi a b c == 0',
      '  else chi a b c == -chi b a c && chi a b c == chi b c a','',
      'def acyclicCheck : Bool := (choose 4 points).all fun q =>',
      '  let a := q[0]!; let b := q[1]!; let c := q[2]!; let d := q[3]!',
      '  let circuit := [chi b c d, -chi a c d, chi a b d, -chi a b c]',
      '  circuit.any (· > 0) && circuit.any (· < 0)','',
      'def gpCheck : Bool := points.all fun a =>',
      '  (choose 4 (points.filter (· != a))).all fun q =>',
      '    let b := q[0]!; let c := q[1]!; let d := q[2]!; let e := q[3]!',
      '    let products := [chi a b c * chi a d e, -(chi a b d * chi a c e), chi a b e * chi a c d]',
      '    products.any (· > 0) && products.any (· < 0)','',
      'def centralCheck : Bool := (choose 3 points).all fun q =>',
      '  chi q[0]! q[1]! q[2]! == chi (13-q[0]!) (13-q[1]!) (13-q[2]!)','',
      'def convexFour (q : List Nat) : Bool :=',
      '  let a := q[0]!; let b := q[1]!; let c := q[2]!; let d := q[3]!',
      '  chi a b c * chi a b d * chi a c d * chi b c d == 1','',
      'def noSevenCheck : Bool := (choose 7 points).all fun q =>',
      '  (choose 4 q).any fun r => !(convexFour r)','',
      'theorem triples_count : (choose 3 points).length = 364 := by decide',
      'theorem seven_sets_count : (choose 7 points).length = 3432 := by decide',
      'theorem uniform_checked : uniformCheck = true := by decide',
      'theorem alternating_checked : alternatingCheck = true := by decide',
      'theorem acyclic_checked : acyclicCheck = true := by decide',
      'theorem gp_checked : gpCheck = true := by decide',
      'theorem central_checked : centralCheck = true := by decide',
      'theorem no_seven_checked : noSevenCheck = true := by decide','',
      'def area (a b c : ℝ × ℝ) : ℝ :=',
      '  (b.1-a.1)*(c.2-a.2) - (b.2-a.2)*(c.1-a.1)','',
      'def Realizes (p : Fin 14 → ℝ × ℝ) : Prop :=',
      '  ∀ i j k : Fin 14, i < j → j < k →',
      '    if chi i j k > 0 then 0 < area (p i) (p j) (p k)',
      '    else area (p i) (p j) (p k) < 0','']
    args=' '.join(f'u{i}' for i in range(7))
    point=lambda i:f'u{i}' if i<7 else f'(-u{13-i})'
    areas=['area '+' '.join(point(i) for i in t['triple']) for t in r['terms']]
    terms=[('' if t['sign']>0 else '-')+'('+ar+')' for t,ar in zip(r['terms'],areas)]
    out += [f'theorem area_identity ({args} : ℝ × ℝ) :',
            '    '+' +\n    '.join(terms)+' = 0 := by','  dsimp [area]','  ring','',
            f'theorem no_central_realization ({args} : ℝ × ℝ) :',
            '    ¬ Realizes ![u0,u1,u2,u3,u4,u5,u6,-u6,-u5,-u4,-u3,-u2,-u1,-u0] := by',
            '  intro h']
    for i,(t,ar) in enumerate(zip(r['terms'],areas)):
        a,b,c=t['triple'];condition=('0 < '+ar) if t['sign']>0 else ar+' < 0'
        out += [f'  have h{i} : {condition} :=',f'    h {a} {b} {c} (by decide) (by decide)']
    out += [f'  have hsum := area_identity {args}','  linarith [hsum]','']
    out += [
      'theorem area_translate (z a b c : ℝ × ℝ) :',
      '    area (z+a) (z+b) (z+c) = area a b c := by',
      '  dsimp [area]',
      '  ring','',
      f'theorem no_translated_central_realization (z {args} : ℝ × ℝ) :',
      '    ¬ Realizes (fun i => z + ![u0,u1,u2,u3,u4,u5,u6,-u6,-u5,-u4,-u3,-u2,-u1,-u0] i) := by',
      '  intro h',
      f'  apply no_central_realization {args}',
      '  intro i j k hij hjk',
      '  simpa only [area_translate] using h i j k hij hjk','',
      'theorem finite_checks : uniformCheck = true ∧ alternatingCheck = true ∧',
      '    acyclicCheck = true ∧ gpCheck = true ∧ centralCheck = true ∧ noSevenCheck = true :=',
      '  ⟨uniform_checked, alternating_checked, acyclic_checked, gp_checked, central_checked, no_seven_checked⟩','',
      '#print axioms no_translated_central_realization',
      '#print axioms finite_checks','']
    for name in ('uniform_checked','alternating_checked','acyclic_checked','gp_checked','central_checked','no_seven_checked','no_central_realization'):
        out += ['#print axioms '+name]
    fragment=HERE/'central14-biquadratic-fragment.lean'
    if fragment.exists():out.append(fragment.read_text())
    out += ['','end Central14Witness','']
    out2=[]
    for line in out:
        out2.append(line)
        if line.startswith('theorem ') and line.endswith('by decide'):
            out2.append('#print axioms '+line.split()[1])
    (HERE/'Central14Witness.lean').write_text('\n'.join(out2))

if __name__=='__main__':main()
