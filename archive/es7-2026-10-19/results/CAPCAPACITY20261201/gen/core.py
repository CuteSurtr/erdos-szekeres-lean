#!/usr/bin/env python3
"""Common-core steps. Writes CapCoreA..D.lean and CapCoreCalls.lean."""
import sys, os, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from emit import Lem
from rup import Rup

def setup(name, order, inner, nested):
    """order: 'cd' or 'dc' (hull order of the two cap orbits); inner: inner orbits; nested: list of (outer, inner) pairs"""
    orbs = ['a', 'b', 'c', 'd'] + list(inner)
    l = Lem(name, orbs)
    for o in orbs: l.nc(o)
    l.hx('a', 'b', 'hab', 'K.hab')
    l.ccap('c', 'cc', 'hc.2'); l.dcap('d', 'cd', 'hd.2')
    if order == 'cd':
        l.sup('a', 'd', 'c', 'lcd', '(K.sup_l (Or.inl hc) (Or.inr hd) p)'); l.sup('c', 'b', 'd', 'rcd', '(K.sup_rC hc (Or.inr hd) p)')
        l.hx('c', 'd', 'qcd', '(K.hxp (Or.inl hc) (Or.inr hd) p (K.angCD hc hd))')
    else:
        l.sup('a', 'c', 'd', 'ldc', '(K.sup_l (Or.inr hd) (Or.inl hc) p)'); l.sup('b', 'd', 'c', 'rdc', '(K.sup_rD hd (Or.inl hc) p)')
        l.hx('c', 'd', 'qdc', "(K.hxp' (Or.inr hd) (Or.inl hc) p (K.angCD hc hd))")
    for o in 'abcd':
        for z in inner: l.tri(o, z, f't{o}{z}', f't{o}{z}')
    for o, z in nested: l.tri(o, z, f't{o}{z}', f't{o}{z}')
    if not nested:
        for x, z in itertools.combinations(inner, 2): l.hx(x, z, f'q{x}{z}', f'q{x}{z}')
    return l

def main(out, tmp):
    res = {}
    for fn, nm, order, inner, nested, doc in (
        ('CapCoreA', 'core2_cd', 'cd', 'ef', [('e', 'f')], 'A nested pair of orbits inside all of `a, b, c, d` forces a convex heptagon (hull order c before d).'),
        ('CapCoreB', 'core2_dc', 'dc', 'ef', [('e', 'f')], 'A nested pair of orbits inside all of `a, b, c, d` forces a convex heptagon (hull order d before c).'),
        ('CapCoreC', 'core3_cd', 'cd', 'efg', [], 'Three pairwise incomparable orbits inside all of `a, b, c, d` force a convex heptagon (hull order c before d).'),
        ('CapCoreD', 'core3_dc', 'dc', 'efg', [], 'Three pairwise incomparable orbits inside all of `a, b, c, d` force a convex heptagon (hull order d before c).')):
        t = Rup(setup(nm, order, inner, nested), nm, doc)
        t.refute(tmp + '/' + nm)
        s = t.lean_rup()
        with open(f'{out}/{fn}.lean', 'w') as f:
            f.write('import CapTreeBase\n\n/-!\n# Clause proofs (generated)\n\nEvery step is an explicit term checked by the kernel; the solver that found the steps is not trusted.\n-/\n\nset_option maxRecDepth 4000\nset_option linter.unusedVariables false\n\nnamespace ErdosSzekeres.CapOrbit\n\nvariable {Pt : Type}\n\n' + s + '\nend ErdosSzekeres.CapOrbit\n')
        res[nm] = t
        print(nm, len(s.split('\n')), t.hs, t.memso, t.disl, flush=True)
    def call(t, names):
        """argument list of the generated theorem; names: orbit variable -> Lean name"""
        out = [f'm{o}' for o in t.memso] + [f'dis{o}{p}' for o, p in t.disl]
        for h in t.hs:
            if h[0] == 'n' and len(h) == 2: out.append(h)
            else: out.append({'hab': 'K.hab', 'cc': 'hc.2', 'cd': 'hd.2'}.get(h, t.l.hn[h][1]))
        return ' '.join(out)
    pre = """  have ma := K.ha
  have mb := K.hb
  have mc := hc.1
  have md := hd.1
  have na := K.na
  have nb := K.nb
  have nc := K.next (Or.inl hc)
  have nd := K.next (Or.inr hd)
  have disab := K.dis_ab
  have disac := (K.dis_a (Or.inl hc)).symm
  have disad := (K.dis_a (Or.inr hd)).symm
  have disbc := (K.dis_b (Or.inl hc)).symm
  have disbd := (K.dis_b (Or.inr hd)).symm
  have discd := K.dis (Or.inl hc) (Or.inr hd) (K.neCD hc hd)
"""
    def inner(z):
        q = ''
        for o, ho in (('a', 'Or.inl rfl'), ('b', 'Or.inr (Or.inl rfl)'), ('c', 'Or.inr (Or.inr (Or.inl hc))'), ('d', 'Or.inr (Or.inr (Or.inr hd))')):
            q += f'  have dz{o}{z} : Dis G.toGeo {z} {o} := K.dis_core ({ho}) ia{z} ib{z}\n  have dis{o}{z} := dz{o}{z}.symm\n  have t{o}{z} := tri_of_in1 G m{o} m{z} n{o} dz{o}{z} i{o}{z}\n'
        return q
    txt = 'import CapParent\n' + ''.join(f'import {x}\n' for x in ('CapCoreA', 'CapCoreB', 'CapCoreC', 'CapCoreD')) + """
/-!
# Common core of a mixed four-antichain, without named hypotheses

`CoreChainTwo` and `CoreAntichainThree` are proved by the clause proofs; at most two orbits lie in all four triangles.
-/

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type} {G : HullGeo Pt} {a b : Pt}

theorem in1_trans' {x y z : Pt} (h1 : G.In1 x y) (h2 : G.In1 y z) : G.In1 x z :=
  G.in2_self (G.in2_mono (G.in1_in2 h1) (G.in1_in2 h1) (G.in1_in2 (y := y) h2))

/-- An orbit inside both hull triangles is different from the hull orbits and from the external orbits. -/
theorem Config.dis_core (K : Config G a b) {o c d z : Pt}
    (ho : o = a ∨ o = b ∨ (o = c ∧ InC G a b c) ∨ (o = d ∧ InD G a b d)) (ia : G.In1 a z)
    (ib : G.In1 b z) : Dis G.toGeo z o := by
  apply dis_of_not_rot
  intro r
  have oa : G.In1 a o := r.in1_z ia
  have ob : G.In1 b o := r.in1_z ib
  rcases ho with rfl | rfl | ⟨rfl, ho⟩ | ⟨rfl, ho⟩
  · exact K.incompar.2 ob
  · exact K.incompar.1 oa
  · exact (external_of_ext K (Or.inl ho)).1 oa
  · exact (external_of_ext K (Or.inr ho)).1 oa

"""
    txt = txt.replace('{o c d z : Pt}\n    (ho : o = a ∨ o = b ∨ (o = c ∧ InC G a b c) ∨ (o = d ∧ InD G a b d))', '{o z : Pt}\n    (ho : o = a ∨ o = b ∨ InC G a b o ∨ InD G a b o)')
    txt = txt.replace('rcases ho with rfl | rfl | ⟨rfl, ho⟩ | ⟨rfl, ho⟩', 'rcases ho with rfl | rfl | ho | ho')
    A, B, C3, D3 = res['core2_cd'], res['core2_dc'], res['core3_cd'], res['core3_dc']
    txt += """/-- No nested pair of orbits lies in all four triangles. -/
theorem coreChainTwo (G : HullGeo Pt) : CoreChainTwo G := by
  intro a b c d e f K hc hd me mf ne nf hrot ief iae ibe ice ide
  have iaf := in1_trans' iae ief
  have ibf := in1_trans' ibe ief
  have icf := in1_trans' ice ief
  have idf := in1_trans' ide ief
""" + pre + inner('e') + inner('f') + """  have dfe : Dis G.toGeo f e := dis_of_not_rot hrot
  have disef := dfe.symm
  have tef := tri_of_in1 G me mf ne dfe ief
  rcases K.cmpCD hc hd with p | p
  · exact core2_cd G """ + call(A, {}) + """
  · exact core2_dc G """ + call(B, {}) + """

theorem core3_main {c d e f g : Pt} (K : Config G a b) (hc : InC G a b c) (hd : InD G a b d)
    (me : G.mem e) (mf : G.mem f) (mg : G.mem g) (ne : G.Pos G.O e (G.R e)) (nf : G.Pos G.O f (G.R f))
    (ng : G.Pos G.O g (G.R g)) (qef : Hx G.toGeo e f) (qeg : Hx G.toGeo e g) (qfg : Hx G.toGeo f g)
    (disef : Dis G.toGeo e f) (diseg : Dis G.toGeo e g) (disfg : Dis G.toGeo f g)
    (iae : G.In1 a e) (ibe : G.In1 b e) (ice : G.In1 c e) (ide : G.In1 d e)
    (iaf : G.In1 a f) (ibf : G.In1 b f) (icf : G.In1 c f) (idf : G.In1 d f)
    (iag : G.In1 a g) (ibg : G.In1 b g) (icg : G.In1 c g) (idg : G.In1 d g) : False := by
""" + pre + inner('e') + inner('f') + inner('g') + """  rcases K.cmpCD hc hd with p | p
  · exact core3_cd G """ + call(C3, {}) + """
  · exact core3_dc G """ + call(D3, {}) + """

/-- No three pairwise incomparable orbits lie in all four triangles. -/
theorem coreAntichainThree (G : HullGeo Pt) : CoreAntichainThree G := by
  intro a b c d e f g K hc hd me mf mg ne nf ng hef heg hfg hin
  obtain ⟨iae, ibe, ice, ide⟩ := hin e (Or.inl rfl)
  obtain ⟨f', rf, f1, f2⟩ := sector_rep ne nf hef
  obtain ⟨g', rg, g1, g2⟩ := sector_rep ne ng heg
  have F := hin f (Or.inr (Or.inl rfl))
  have Gg := hin g (Or.inr (Or.inr rfl))
  have hfg' := hfg.rot rf rg
  have hef' := hef.rot (Rot.refl _ e) rf
  have heg' := heg.rot (Rot.refl _ e) rg
  have mf' := rf.mem mf
  have mg' := rg.mem mg
  have nf' := rf.npos nf
  have ng' := rg.npos ng
  have tz : ∀ {x z z' : Pt}, Rot G.toGeo z z' → G.In1 x z → G.In1 x z' := fun r k => r.symm.in1_z k
  have qef := hx_of_incomp' me mf' ne nf' f1 f2 hef'
  have qeg := hx_of_incomp' me mg' ne ng' g1 g2 heg'
  have dEF : Dis G.toGeo e f' := (dis_of_not_in1 ne hef'.1).symm
  have dEG : Dis G.toGeo e g' := (dis_of_not_in1 ne heg'.1).symm
  have dFG : Dis G.toGeo f' g' := (dis_of_not_in1 nf' hfg'.1).symm
  by_cases o : G.Pos G.O f' g'
  · have qfg := hx_of_incomp' mf' mg' nf' ng' o (G.next ne f1 f2 g1 g2 o) hfg'
    exact core3_main K hc hd me mf' mg' ne nf' ng' qef qeg qfg dEF dEG dFG iae ibe ice ide
      (tz rf F.1) (tz rf F.2.1) (tz rf F.2.2.1) (tz rf F.2.2.2)
      (tz rg Gg.1) (tz rg Gg.2.1) (tz rg Gg.2.2.1) (tz rg Gg.2.2.2)
  · by_cases o' : G.Pos G.O g' f'
    · have qgf := hx_of_incomp' mg' mf' ng' nf' o' (G.next ne g1 g2 f1 f2 o') hfg'.symm
      exact core3_main K hc hd me mg' mf' ne ng' nf' qeg qef qgf dEG dEF dFG.symm iae ibe ice ide
        (tz rg Gg.1) (tz rg Gg.2.1) (tz rg Gg.2.2.1) (tz rg Gg.2.2.2)
        (tz rf F.1) (tz rf F.2.1) (tz rf F.2.2.1) (tz rf F.2.2.2)
    · rcases G.ray f2 g2 o o' with k | k
      · exact hfg'.2 k
      · exact hfg'.1 k

/-- **Common core.** At most two orbits lie in all four triangles of a mixed four-antichain, and two such orbits are
incomparable. -/
theorem common_core (K : Config G a b) {c d : Pt} (hc : InC G a b c) (hd : InD G a b d) (E : List Pt)
    (hm : ∀ x ∈ E, G.mem x ∧ G.Pos G.O x (G.R x)) (ho : E.Pairwise (fun x y => ¬ Rot G.toGeo x y))
    (hin : ∀ x ∈ E, G.In1 a x ∧ G.In1 b x ∧ G.In1 c x ∧ G.In1 d x) :
    E.Pairwise (Incomp G) ∧ E.length ≤ 2 :=
  common_core_le_two (coreChainTwo G) (coreAntichainThree G) K hc hd E hm ho hin

#print axioms coreChainTwo
#print axioms coreAntichainThree
#print axioms common_core

end ErdosSzekeres.CapOrbit
"""
    txt = txt.replace("(Or.inr (Or.inr (Or.inl hc)))", "(Or.inr (Or.inr (Or.inl hc)))")
    open(f'{out}/CapCore.lean', 'w').write(txt)
    return res

if __name__ == '__main__': main(sys.argv[1], sys.argv[2])
