#!/usr/bin/env python3
"""Parent-width steps: an orbit containing an antichain of eight. Writes CapTree*.lean and CapParent.lean."""
import sys, os, itertools, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from emit import Lem
from tree import Tree

def setup(name, seq, colors, parent='y', exclude_phase=True):
    orbs = ['a', 'b'] + [o for o in colors] + [parent]
    l = Lem(name, orbs)
    for o in orbs: l.nc(o)
    l.hx('a', 'b', 'hab', 'K.hab')
    for o in colors: (l.ccap if colors[o] == 'C' else l.dcap)(o, 'c' + o, f'h{o}.2')
    def E(o): return f'(K.ext{colors[o]} h{o})'
    def otm(x, z):
        return {'CC': f'(K.angCC h{x} h{z} p{x}{z})', 'CD': f'(K.angCD h{x} h{z})', 'DC': f'(K.angCD h{z} h{x})', 'DD': f'(K.angDD h{x} h{z} p{x}{z})'}[colors[x] + colors[z]]
    for i in range(len(seq)):
        for j in range(i + 1, len(seq)):
            x, z = seq[i], seq[j]
            l.sup('a', z, x, f'l{x}{z}', f'(K.sup_l {E(x)} {E(z)} p{x}{z})')
            if colors[x] == 'C': l.sup(x, 'b', z, f'r{x}{z}', f'(K.sup_rC h{x} {E(z)} p{x}{z})')
            else: l.sup('b', x, z, f'r{x}{z}', f'(K.sup_rD h{x} {E(z)} p{x}{z})')
            if colors[x] == 'C': l.hx(x, z, f'q{x}{z}', f'(K.hxp {E(x)} {E(z)} p{x}{z} {otm(x, z)})')
            else: l.hx(z, x, f'q{x}{z}', f"(K.hxp' {E(x)} {E(z)} p{x}{z} {otm(x, z)})")
            for k in range(j + 1, len(seq)):
                y = seq[k]
                if colors[x] == 'C': l.sup(x, y, z, f'b{x}{z}{y}', f'(K.btw {E(x)} {E(z)} {E(y)} p{x}{z} p{z}{y} {otm(x, y)})')
                else: l.sup(y, x, z, f'b{x}{z}{y}', f"(K.btw' {E(x)} {E(z)} {E(y)} p{x}{z} p{z}{y} {otm(x, y)})")
    for o in ['a', 'b'] + list(colors): l.tri(parent, o, f't{o}', f'(tri_of_in1 G m{parent} m{o} n{parent} dis{o}{parent} k{o})')
    return l

def wrapper(wname, tr, seq, colors, parent='y'):
    l = tr.l
    def E(o): return f'(K.ext{colors[o]} h{o})'
    w = f'theorem {wname} (K : Config G a b) {{{" ".join(list(colors) + [parent])} : Pt}}'
    for o in colors: w += f'\n    (h{o} : In{colors[o]} G a b {o})'
    for i in range(len(seq) - 1): w += f'\n    (p{seq[i]}{seq[i+1]} : Prec G a b {seq[i]} {seq[i+1]})'
    w += f'\n    (m{parent} : G.mem {parent}) (n{parent} : G.Pos G.O {parent} (G.R {parent}))'
    for o in ['a', 'b'] + list(colors): w += f'\n    (k{o} : G.In1 {parent} {o})'
    w += ' : False := by\n'
    for d in range(2, len(seq)):
        for i in range(len(seq) - d):
            x, m, z = seq[i], seq[i + 1], seq[i + d]
            w += f'  have p{x}{z} := K.prec_trans {E(x)} {E(m)} {E(z)} p{x}{m} p{m}{z}\n'
    w += '  have ma := K.ha\n  have mb := K.hb\n  have na := K.na\n  have nb := K.nb\n'
    for o in colors: w += f'  have m{o} := h{o}.1\n  have n{o} := K.next {E(o)}\n'
    w += f'  have disa{parent} : Dis G.toGeo a {parent} := K.dis_parent (Or.inl rfl) ka kb\n  have disb{parent} : Dis G.toGeo b {parent} := K.dis_parent (Or.inr (Or.inl rfl)) ka kb\n'
    for o in colors: w += f'  have dis{o}{parent} : Dis G.toGeo {o} {parent} := K.dis_parent (Or.inr (Or.inr {E(o)})) ka kb\n'
    w += '  have disab := K.dis_ab\n'
    for o in colors: w += f'  have disa{o} := (K.dis_a {E(o)}).symm\n  have disb{o} := (K.dis_b {E(o)}).symm\n'
    cl = list(colors)
    for i in range(len(cl)):
        for j in range(i + 1, len(cl)):
            o, p = cl[i], cl[j]
            ne = f'p{o}{p}.1' if seq.index(o) < seq.index(p) else f'p{p}{o}.1.symm'
            w += f'  have dis{o}{p} := K.dis {E(o)} {E(p)} {ne}\n'
    def mt(h):
        if h[0] == 'n' and len(h) == 2: return h
        return l.hn[h][1]
    w += f'  exact {tr.name} G ' + ' '.join(f'm{o}' for o in tr.memso) + '\n    ' + ' '.join(f'dis{o}{p}' for o, p in tr.disl) + '\n    ' + ' '.join(mt(h) for h in tr.hs) + '\n'
    return w

def main(out, tmp):
    W = []
    files = {}
    def add(fn, txt): files.setdefault(fn, []).append(txt)
    # parent with four in one cap
    cols = dict.fromkeys('uvwx', 'C')
    l = setup('par4', 'uvwx', cols)
    t = Tree(l, 'par4', 'Two hull orbits, four incomparable orbits of one cap and an orbit containing all six force a convex heptagon.')
    add('CapTreeA', t.lean(tmp + '/par4'))
    W.append(wrapper('no_parent4', t, 'uvwx', cols))
    n = 0
    for pos in itertools.combinations(range(6), 3):
        s = ['?'] * 6; c = iter('uvw'); d = iter('def')
        for i in range(6): s[i] = next(c) if i in pos else next(d)
        seq = ''.join(s); col = ''.join('C' if x in 'uvw' else 'D' for x in seq)
        if col[0] == col[-1]: continue
        cols = dict(u='C', v='C', w='C', d='D', e='D', f='D')
        l = setup('par33_' + col, seq, cols)
        t = Tree(l, 'par33_' + col, f'Two hull orbits, three orbits in each cap in hull order {col}, and an orbit containing all eight force a convex heptagon.')
        add('CapTree' + 'BCDEFGHIJKLM'[n], t.lean(tmp + '/par33_' + col)); n += 1
        W.append(wrapper('no_parent33_' + col, t, seq, cols))
    for fn, ts in files.items():
        with open(f'{out}/{fn}.lean', 'w') as f:
            f.write('import CapTreeBase\n\n/-!\n# Case trees (generated)\n\nThe tree was found by a search program; every step below is an explicit term checked by the kernel.\n-/\n\nset_option maxRecDepth 4000\n\nnamespace ErdosSzekeres.CapOrbit\n\nvariable {Pt : Type}\n\n' + '\n'.join(ts) + '\nend ErdosSzekeres.CapOrbit\n')
    with open(f'{out}/CapParentCalls.lean', 'w') as f:
        f.write('import CapExtra\n' + ''.join(f'import {fn}\n' for fn in sorted(files)) + '\n/-!\n# Orbits containing large antichains (generated calls of the case trees)\n-/\n\nnamespace ErdosSzekeres.CapOrbit\n\nvariable {Pt : Type} {G : HullGeo Pt} {a b : Pt}\n\n')
        f.write('''theorem Config.incompar (K : Config G a b) : Incomp G a b := by
  have out : ∀ {u w : Pt}, G.Pos G.O u (G.R u) → G.Pos u w (G.R u) → ¬ G.In1 u w := by
    intro u w nu h hw
    have tp := G.tpos nu
    have := G.half1 (p := u) (q := G.R u) (fun k => G.not23 k) (fun k => G.not13 k) (G.flip tp) hw
    exact this (G.d h)
  exact ⟨out K.na K.hab.t1, fun h => out K.nb K.hab.t2 (G.in1_R h)⟩

/-- An orbit whose triangle contains both hull orbits is different from the hull orbits and from the external orbits. -/
theorem Config.dis_parent (K : Config G a b) {o y : Pt} (ho : o = a ∨ o = b ∨ Ext G a b o) (ia : G.In1 y a)
    (ib : G.In1 y b) : Dis G.toGeo o y := by
  apply dis_of_not_rot
  intro r
  have oa : G.In1 o a := r.symm.in1_l ia
  have ob : G.In1 o b := r.symm.in1_l ib
  rcases ho with rfl | rfl | ho
  · exact K.incompar.1 ob
  · exact K.incompar.2 oa
  · exact K.not_in2_bxa ho (G.in2_swap (G.in1_in2 oa))

''' + '\n'.join(W) + '\nend ErdosSzekeres.CapOrbit\n')
    # ---- combination of the interleavings
    cs, ds = ['c1', 'c2', 'c3'], ['d1', 'd2', 'd3']
    def slotname(j): return f's{j+1}'
    out_l = []
    def prec_c(i, k):   # c_i < c_k (0-based, i<k)
        return 'pc12' if (i, k) == (0, 1) else ('pc23' if (i, k) == (1, 2) else 'pc13')
    for s1 in range(4):
        for s2 in range(4):
            for s3 in range(4):
                sl = [s1, s2, s3]
                # facts: for slot s of d_j : before c_{s+1}: name b{j}; after c_s: name f{j}
                def aft(j): return f'a{j+1}'   # Prec c_s d_j
                def bef(j): return f'b{j+1}'   # Prec d_j c_{s+1}
                pat = []
                for j in range(3):
                    s = sl[j]
                    pat.append({0: bef(j), 1: f'⟨{aft(j)}, {bef(j)}⟩', 2: f'⟨{aft(j)}, {bef(j)}⟩', 3: aft(j)}[s])
                def contra(j):   # s_j > s_{j+1}
                    lo, hi = sl[j + 1], sl[j]
                    # d_{j+1} < c_{lo+1} <= c_{hi} < d_j < d_{j+1}
                    t = bef(j + 1)
                    e1 = f'(E{ds[j+1]})'
                    if lo != hi - 1: t = f'(tr E{ds[j+1]} E{cs[lo]} E{cs[hi-1]} {t} {prec_c(lo, hi-1)})'
                    t = f'(tr E{ds[j+1]} E{cs[hi-1]} E{ds[j]} {t} {aft(j)})'
                    t = f'(tr E{ds[j+1]} E{ds[j]} E{ds[j+1]} {t} {"pd12" if j == 0 else "pd23"})'
                    return f'exact ({t}.1 rfl).elim'
                if s1 > s2: body = contra(0)
                elif s2 > s3: body = contra(1)
                else:
                    seq = []
                    for i in range(4):
                        if i > 0: seq.append(('c', i - 1))
                        for j in range(3):
                            if sl[j] == i: seq.append(('d', j))
                    col = ''.join('C' if x[0] == 'c' else 'D' for x in seq)
                    def step(x, z):
                        if x[0] == 'c' and z[0] == 'c': return 'pc12' if x[1] == 0 else 'pc23'
                        if x[0] == 'd' and z[0] == 'd': return 'pd12' if x[1] == 0 else 'pd23'
                        if x[0] == 'c': return aft(z[1])
                        return bef(x[1])
                    if col[0] == col[-1] == 'C':
                        st = 'a1' if s1 == 1 else f'(tr Ec1 Ec2 Ed1 pc12 a1)'
                        en = 'b3' if s3 == 2 else f'(tr Ed3 Ec2 Ec3 b3 pc23)'
                        body = f'exact no_CDDDC K hc1 hc3 hd1 hd2 hd3 {st} pd12 pd23 {en}'
                    elif col[0] == col[-1] == 'D':
                        st = 'b1'; en = 'a3'
                        body = f'exact no_DCCCD K hd3 hd1 hc3 hc2 hc1 {st} pc12 pc23 {en}'
                    else:
                        body = f'exact no_parent33_{col} K hc1 hc2 hc3 hd1 hd2 hd3 ' + ' '.join(step(seq[i], seq[i+1]) for i in range(5)) + ' my ny ia ib i1 i2 i3 j1 j2 j3'
                out_l.append('  · ' + '-- slots %d %d %d\n    ' % tuple(sl) + body if False else '  · ' + body)
    pats = []
    def one(j): return f'b{j+1} | ⟨a{j+1}, b{j+1}⟩ | ⟨a{j+1}, b{j+1}⟩ | a{j+1}'
    txt = """import CapParentCalls

/-!
# Parent width seven without named hypotheses

`ParentCapFour` and `ParentThreeThree` are proved by the case trees; one orbit triangle contains at most seven pairwise
incomparable orbits.
-/

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type} {G : HullGeo Pt} {a b : Pt}

/-- An orbit whose triangle contains a hull orbit is noncentral. -/
theorem Config.parent_npos (K : Config G a b) {y : Pt} (ia : G.In1 y a) : G.Pos G.O y (G.R y) := by
  apply G.npos
  intro e
  subst e
  have h1 : G.Pos G.O (G.R a) (G.R (G.R a)) := G.rotP G.RO.symm rfl rfl K.na
  have h2 : G.Pos G.O (G.R (G.R a)) a := G.rotP G.RO.symm rfl (G.cube a).symm h1
  have hO : ¬ G.Pos G.O (G.R (G.R a)) G.O := fun k => G.not13 k
  have := G.half1 (p := G.R (G.R a)) (q := G.O) (x := G.O) (z := a) hO (by rw [G.RO]; exact hO)
    (by rw [G.RO, G.RO]; exact hO) ia
  exact this h2

theorem Config.cmpCD (K : Config G a b) {x z : Pt} (hx : InC G a b x) (hz : InD G a b z) :
    Prec G a b x z ∨ Prec G a b z x := by
  rcases K.trich (Or.inl hx) (Or.inr hz) (K.neCD hx hz) with k | k | k | k
  · exact ((K.opposite hx hz).2 k.2).elim
  · exact ((K.opposite hx hz).1 k.2).elim
  · exact Or.inl k
  · exact Or.inr k

/-- Two hull orbits, four incomparable orbits of one cap and an orbit containing all six force a convex heptagon. -/
theorem parentCapFour (G : HullGeo Pt) : ParentCapFour G := by
  intro a b c1 c2 c3 c4 y K h1 h2 h3 h4 p12 p23 p34 my ia ib i1 i2 i3 i4
  exact no_parent4 K h1 h2 h3 h4 p12 p23 p34 my (K.parent_npos ia) ia ib i1 i2 i3 i4

/-- Two hull orbits, three incomparable orbits in each cap and an orbit containing all eight force a convex heptagon. -/
theorem parentThreeThree (G : HullGeo Pt) : ParentThreeThree G := by
  intro a b c1 c2 c3 d1 d2 d3 y K hc1 hc2 hc3 hd1 hd2 hd3 pc12 pc23 pd12 pd23 my ia ib i1 i2 i3 j1 j2 j3
  have ny := K.parent_npos ia
  have Ec1 : Ext G a b c1 := Or.inl hc1
  have Ec2 : Ext G a b c2 := Or.inl hc2
  have Ec3 : Ext G a b c3 := Or.inl hc3
  have Ed1 : Ext G a b d1 := Or.inr hd1
  have Ed2 : Ext G a b d2 := Or.inr hd2
  have Ed3 : Ext G a b d3 := Or.inr hd3
  have tr : ∀ {x m z : Pt}, Ext G a b x → Ext G a b m → Ext G a b z → Prec G a b x m → Prec G a b m z →
      Prec G a b x z := fun hx hm hz p q => K.prec_trans hx hm hz p q
  have pc13 := tr Ec1 Ec2 Ec3 pc12 pc23
  have slot : ∀ {d : Pt}, InD G a b d → Prec G a b d c1 ∨ (Prec G a b c1 d ∧ Prec G a b d c2) ∨
      (Prec G a b c2 d ∧ Prec G a b d c3) ∨ Prec G a b c3 d := by
    intro d hd
    rcases K.cmpCD hc1 hd with k1 | k1
    · rcases K.cmpCD hc2 hd with k2 | k2
      · rcases K.cmpCD hc3 hd with k3 | k3
        · exact Or.inr (Or.inr (Or.inr k3))
        · exact Or.inr (Or.inr (Or.inl ⟨k2, k3⟩))
      · exact Or.inr (Or.inl ⟨k1, k2⟩)
    · exact Or.inl k1
  rcases slot hd1 with """ + one(0) + " <;> rcases slot hd2 with " + one(1) + " <;> rcases slot hd3 with " + one(2) + "\n" + '\n'.join(out_l) + """

/-- **Parent width seven.** One orbit triangle contains at most seven pairwise incomparable orbits. -/
theorem parent_width (F : List Pt) (hm : ∀ x ∈ F, G.mem x ∧ G.Pos G.O x (G.R x)) (hp : F.Pairwise (Incomp G))
    {y : Pt} (my : G.mem y) (hy : ∀ x ∈ F, G.In1 y x) : F.length ≤ 7 :=
  parent_width_le_seven (parentCapFour G) (parentThreeThree G) F hm hp my hy

#print axioms parentCapFour
#print axioms parentThreeThree
#print axioms parent_width

end ErdosSzekeres.CapOrbit
"""
    open(f'{out}/CapParent.lean', 'w').write(txt)
    print('files', sorted(files))

if __name__ == '__main__': main(sys.argv[1], sys.argv[2])
