import CapExtra
import CapTreeA
import CapTreeB
import CapTreeC
import CapTreeD
import CapTreeE
import CapTreeF
import CapTreeG
import CapTreeH
import CapTreeI
import CapTreeJ
import CapTreeK
import CapTreeL
import CapTreeM

/-!
# Orbits containing large antichains (generated calls of the case trees)
-/

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type} {G : HullGeo Pt} {a b : Pt}

theorem Config.incompar (K : Config G a b) : Incomp G a b := by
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

theorem no_parent4 (K : Config G a b) {u v w x y : Pt}
    (hu : InC G a b u)
    (hv : InC G a b v)
    (hw : InC G a b w)
    (hx : InC G a b x)
    (puv : Prec G a b u v)
    (pvw : Prec G a b v w)
    (pwx : Prec G a b w x)
    (my : G.mem y) (ny : G.Pos G.O y (G.R y))
    (ka : G.In1 y a)
    (kb : G.In1 y b)
    (ku : G.In1 y u)
    (kv : G.In1 y v)
    (kw : G.In1 y w)
    (kx : G.In1 y x) : False := by
  have puw := K.prec_trans (K.extC hu) (K.extC hv) (K.extC hw) puv pvw
  have pvx := K.prec_trans (K.extC hv) (K.extC hw) (K.extC hx) pvw pwx
  have pux := K.prec_trans (K.extC hu) (K.extC hv) (K.extC hx) puv pvx
  have ma := K.ha
  have mb := K.hb
  have na := K.na
  have nb := K.nb
  have mu := hu.1
  have nu := K.next (K.extC hu)
  have mv := hv.1
  have nv := K.next (K.extC hv)
  have mw := hw.1
  have nw := K.next (K.extC hw)
  have mx := hx.1
  have nx := K.next (K.extC hx)
  have disay : Dis G.toGeo a y := K.dis_parent (Or.inl rfl) ka kb
  have disby : Dis G.toGeo b y := K.dis_parent (Or.inr (Or.inl rfl)) ka kb
  have disuy : Dis G.toGeo u y := K.dis_parent (Or.inr (Or.inr (K.extC hu))) ka kb
  have disvy : Dis G.toGeo v y := K.dis_parent (Or.inr (Or.inr (K.extC hv))) ka kb
  have diswy : Dis G.toGeo w y := K.dis_parent (Or.inr (Or.inr (K.extC hw))) ka kb
  have disxy : Dis G.toGeo x y := K.dis_parent (Or.inr (Or.inr (K.extC hx))) ka kb
  have disab := K.dis_ab
  have disau := (K.dis_a (K.extC hu)).symm
  have disbu := (K.dis_b (K.extC hu)).symm
  have disav := (K.dis_a (K.extC hv)).symm
  have disbv := (K.dis_b (K.extC hv)).symm
  have disaw := (K.dis_a (K.extC hw)).symm
  have disbw := (K.dis_b (K.extC hw)).symm
  have disax := (K.dis_a (K.extC hx)).symm
  have disbx := (K.dis_b (K.extC hx)).symm
  have disuv := K.dis (K.extC hu) (K.extC hv) puv.1
  have disuw := K.dis (K.extC hu) (K.extC hw) puw.1
  have disux := K.dis (K.extC hu) (K.extC hx) pux.1
  have disvw := K.dis (K.extC hv) (K.extC hw) pvw.1
  have disvx := K.dis (K.extC hv) (K.extC hx) pvx.1
  have diswx := K.dis (K.extC hw) (K.extC hx) pwx.1
  exact par4 G ma mb mu mv mw mx my
    disab disau disav disaw disax disay disbu disbv disbw disbx disby disuy disvy diswy disxy
    na nb nu nv nw nx K.hab hu.2 hv.2 hw.2 hx.2 (K.sup_l (K.extC hu) (K.extC hv) puv) (K.sup_rC hu (K.extC hv) puv) (K.hxp (K.extC hu) (K.extC hv) puv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extC hv) (K.extC hw) puv pvw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extC hv) (K.extC hx) puv pvx (K.angCC hu hx pux)) (K.sup_l (K.extC hu) (K.extC hw) puw) (K.sup_rC hu (K.extC hw) puw) (K.hxp (K.extC hu) (K.extC hw) puw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extC hw) (K.extC hx) puw pwx (K.angCC hu hx pux)) (K.sup_l (K.extC hu) (K.extC hx) pux) (K.sup_rC hu (K.extC hx) pux) (K.hxp (K.extC hu) (K.extC hx) pux (K.angCC hu hx pux)) (K.sup_l (K.extC hv) (K.extC hw) pvw) (K.sup_rC hv (K.extC hw) pvw) (K.hxp (K.extC hv) (K.extC hw) pvw (K.angCC hv hw pvw)) (K.btw (K.extC hv) (K.extC hw) (K.extC hx) pvw pwx (K.angCC hv hx pvx)) (K.sup_l (K.extC hv) (K.extC hx) pvx) (K.sup_rC hv (K.extC hx) pvx) (K.hxp (K.extC hv) (K.extC hx) pvx (K.angCC hv hx pvx)) (K.sup_l (K.extC hw) (K.extC hx) pwx) (K.sup_rC hw (K.extC hx) pwx) (K.hxp (K.extC hw) (K.extC hx) pwx (K.angCC hw hx pwx)) (tri_of_in1 G my ma ny disay ka) (tri_of_in1 G my mb ny disby kb) (tri_of_in1 G my mu ny disuy ku) (tri_of_in1 G my mv ny disvy kv) (tri_of_in1 G my mw ny diswy kw) (tri_of_in1 G my mx ny disxy kx)

theorem no_parent33_CCCDDD (K : Config G a b) {u v w d e f y : Pt}
    (hu : InC G a b u)
    (hv : InC G a b v)
    (hw : InC G a b w)
    (hd : InD G a b d)
    (he : InD G a b e)
    (hf : InD G a b f)
    (puv : Prec G a b u v)
    (pvw : Prec G a b v w)
    (pwd : Prec G a b w d)
    (pde : Prec G a b d e)
    (pef : Prec G a b e f)
    (my : G.mem y) (ny : G.Pos G.O y (G.R y))
    (ka : G.In1 y a)
    (kb : G.In1 y b)
    (ku : G.In1 y u)
    (kv : G.In1 y v)
    (kw : G.In1 y w)
    (kd : G.In1 y d)
    (ke : G.In1 y e)
    (kf : G.In1 y f) : False := by
  have puw := K.prec_trans (K.extC hu) (K.extC hv) (K.extC hw) puv pvw
  have pvd := K.prec_trans (K.extC hv) (K.extC hw) (K.extD hd) pvw pwd
  have pwe := K.prec_trans (K.extC hw) (K.extD hd) (K.extD he) pwd pde
  have pdf := K.prec_trans (K.extD hd) (K.extD he) (K.extD hf) pde pef
  have pud := K.prec_trans (K.extC hu) (K.extC hv) (K.extD hd) puv pvd
  have pve := K.prec_trans (K.extC hv) (K.extC hw) (K.extD he) pvw pwe
  have pwf := K.prec_trans (K.extC hw) (K.extD hd) (K.extD hf) pwd pdf
  have pue := K.prec_trans (K.extC hu) (K.extC hv) (K.extD he) puv pve
  have pvf := K.prec_trans (K.extC hv) (K.extC hw) (K.extD hf) pvw pwf
  have puf := K.prec_trans (K.extC hu) (K.extC hv) (K.extD hf) puv pvf
  have ma := K.ha
  have mb := K.hb
  have na := K.na
  have nb := K.nb
  have mu := hu.1
  have nu := K.next (K.extC hu)
  have mv := hv.1
  have nv := K.next (K.extC hv)
  have mw := hw.1
  have nw := K.next (K.extC hw)
  have md := hd.1
  have nd := K.next (K.extD hd)
  have me := he.1
  have ne := K.next (K.extD he)
  have mf := hf.1
  have nf := K.next (K.extD hf)
  have disay : Dis G.toGeo a y := K.dis_parent (Or.inl rfl) ka kb
  have disby : Dis G.toGeo b y := K.dis_parent (Or.inr (Or.inl rfl)) ka kb
  have disuy : Dis G.toGeo u y := K.dis_parent (Or.inr (Or.inr (K.extC hu))) ka kb
  have disvy : Dis G.toGeo v y := K.dis_parent (Or.inr (Or.inr (K.extC hv))) ka kb
  have diswy : Dis G.toGeo w y := K.dis_parent (Or.inr (Or.inr (K.extC hw))) ka kb
  have disdy : Dis G.toGeo d y := K.dis_parent (Or.inr (Or.inr (K.extD hd))) ka kb
  have disey : Dis G.toGeo e y := K.dis_parent (Or.inr (Or.inr (K.extD he))) ka kb
  have disfy : Dis G.toGeo f y := K.dis_parent (Or.inr (Or.inr (K.extD hf))) ka kb
  have disab := K.dis_ab
  have disau := (K.dis_a (K.extC hu)).symm
  have disbu := (K.dis_b (K.extC hu)).symm
  have disav := (K.dis_a (K.extC hv)).symm
  have disbv := (K.dis_b (K.extC hv)).symm
  have disaw := (K.dis_a (K.extC hw)).symm
  have disbw := (K.dis_b (K.extC hw)).symm
  have disad := (K.dis_a (K.extD hd)).symm
  have disbd := (K.dis_b (K.extD hd)).symm
  have disae := (K.dis_a (K.extD he)).symm
  have disbe := (K.dis_b (K.extD he)).symm
  have disaf := (K.dis_a (K.extD hf)).symm
  have disbf := (K.dis_b (K.extD hf)).symm
  have disuv := K.dis (K.extC hu) (K.extC hv) puv.1
  have disuw := K.dis (K.extC hu) (K.extC hw) puw.1
  have disud := K.dis (K.extC hu) (K.extD hd) pud.1
  have disue := K.dis (K.extC hu) (K.extD he) pue.1
  have disuf := K.dis (K.extC hu) (K.extD hf) puf.1
  have disvw := K.dis (K.extC hv) (K.extC hw) pvw.1
  have disvd := K.dis (K.extC hv) (K.extD hd) pvd.1
  have disve := K.dis (K.extC hv) (K.extD he) pve.1
  have disvf := K.dis (K.extC hv) (K.extD hf) pvf.1
  have diswd := K.dis (K.extC hw) (K.extD hd) pwd.1
  have diswe := K.dis (K.extC hw) (K.extD he) pwe.1
  have diswf := K.dis (K.extC hw) (K.extD hf) pwf.1
  have disde := K.dis (K.extD hd) (K.extD he) pde.1
  have disdf := K.dis (K.extD hd) (K.extD hf) pdf.1
  have disef := K.dis (K.extD he) (K.extD hf) pef.1
  exact par33_CCCDDD G ma mb mu mv mw md me mf my
    disab disau disav disaw disad disae disaf disay disbu disbv disbw disbd disbe disbf disby disuv disud disuy disvy diswy disdy disey disfy
    na nb nu nv nw nd ne nf K.hab hu.2 hv.2 hw.2 hd.2 he.2 hf.2 (K.sup_l (K.extC hu) (K.extC hv) puv) (K.sup_rC hu (K.extC hv) puv) (K.hxp (K.extC hu) (K.extC hv) puv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extC hv) (K.extC hw) puv pvw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extC hv) (K.extD hd) puv pvd (K.angCD hu hd)) (K.btw (K.extC hu) (K.extC hv) (K.extD he) puv pve (K.angCD hu he)) (K.btw (K.extC hu) (K.extC hv) (K.extD hf) puv pvf (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extC hw) puw) (K.sup_rC hu (K.extC hw) puw) (K.hxp (K.extC hu) (K.extC hw) puw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extC hw) (K.extD hd) puw pwd (K.angCD hu hd)) (K.btw (K.extC hu) (K.extC hw) (K.extD he) puw pwe (K.angCD hu he)) (K.btw (K.extC hu) (K.extC hw) (K.extD hf) puw pwf (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extD hd) pud) (K.sup_rC hu (K.extD hd) pud) (K.hxp (K.extC hu) (K.extD hd) pud (K.angCD hu hd)) (K.btw (K.extC hu) (K.extD hd) (K.extD he) pud pde (K.angCD hu he)) (K.btw (K.extC hu) (K.extD hd) (K.extD hf) pud pdf (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extD he) pue) (K.sup_rC hu (K.extD he) pue) (K.hxp (K.extC hu) (K.extD he) pue (K.angCD hu he)) (K.btw (K.extC hu) (K.extD he) (K.extD hf) pue pef (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extD hf) puf) (K.sup_rC hu (K.extD hf) puf) (K.hxp (K.extC hu) (K.extD hf) puf (K.angCD hu hf)) (K.sup_l (K.extC hv) (K.extC hw) pvw) (K.sup_rC hv (K.extC hw) pvw) (K.hxp (K.extC hv) (K.extC hw) pvw (K.angCC hv hw pvw)) (K.btw (K.extC hv) (K.extC hw) (K.extD hd) pvw pwd (K.angCD hv hd)) (K.btw (K.extC hv) (K.extC hw) (K.extD he) pvw pwe (K.angCD hv he)) (K.btw (K.extC hv) (K.extC hw) (K.extD hf) pvw pwf (K.angCD hv hf)) (K.sup_l (K.extC hv) (K.extD hd) pvd) (K.sup_rC hv (K.extD hd) pvd) (K.hxp (K.extC hv) (K.extD hd) pvd (K.angCD hv hd)) (K.sup_l (K.extC hv) (K.extD he) pve) (K.sup_rC hv (K.extD he) pve) (K.hxp (K.extC hv) (K.extD he) pve (K.angCD hv he)) (K.btw (K.extC hv) (K.extD he) (K.extD hf) pve pef (K.angCD hv hf)) (K.sup_l (K.extC hv) (K.extD hf) pvf) (K.sup_rC hv (K.extD hf) pvf) (K.hxp (K.extC hv) (K.extD hf) pvf (K.angCD hv hf)) (K.sup_l (K.extC hw) (K.extD hd) pwd) (K.sup_rC hw (K.extD hd) pwd) (K.btw (K.extC hw) (K.extD hd) (K.extD hf) pwd pdf (K.angCD hw hf)) (K.sup_l (K.extC hw) (K.extD he) pwe) (K.sup_rC hw (K.extD he) pwe) (K.hxp (K.extC hw) (K.extD he) pwe (K.angCD hw he)) (K.btw (K.extC hw) (K.extD he) (K.extD hf) pwe pef (K.angCD hw hf)) (K.sup_l (K.extC hw) (K.extD hf) pwf) (K.sup_rC hw (K.extD hf) pwf) (K.hxp (K.extC hw) (K.extD hf) pwf (K.angCD hw hf)) (K.sup_l (K.extD hd) (K.extD he) pde) (K.sup_rD hd (K.extD he) pde) (K.hxp' (K.extD hd) (K.extD he) pde (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extD he) (K.extD hf) pde pef (K.angDD hd hf pdf)) (K.sup_l (K.extD hd) (K.extD hf) pdf) (K.sup_rD hd (K.extD hf) pdf) (K.hxp' (K.extD hd) (K.extD hf) pdf (K.angDD hd hf pdf)) (K.sup_l (K.extD he) (K.extD hf) pef) (K.sup_rD he (K.extD hf) pef) (K.hxp' (K.extD he) (K.extD hf) pef (K.angDD he hf pef)) (tri_of_in1 G my ma ny disay ka) (tri_of_in1 G my mb ny disby kb) (tri_of_in1 G my mu ny disuy ku) (tri_of_in1 G my mv ny disvy kv) (tri_of_in1 G my mw ny diswy kw) (tri_of_in1 G my md ny disdy kd) (tri_of_in1 G my me ny disey ke) (tri_of_in1 G my mf ny disfy kf)

theorem no_parent33_CCDCDD (K : Config G a b) {u v w d e f y : Pt}
    (hu : InC G a b u)
    (hv : InC G a b v)
    (hw : InC G a b w)
    (hd : InD G a b d)
    (he : InD G a b e)
    (hf : InD G a b f)
    (puv : Prec G a b u v)
    (pvd : Prec G a b v d)
    (pdw : Prec G a b d w)
    (pwe : Prec G a b w e)
    (pef : Prec G a b e f)
    (my : G.mem y) (ny : G.Pos G.O y (G.R y))
    (ka : G.In1 y a)
    (kb : G.In1 y b)
    (ku : G.In1 y u)
    (kv : G.In1 y v)
    (kw : G.In1 y w)
    (kd : G.In1 y d)
    (ke : G.In1 y e)
    (kf : G.In1 y f) : False := by
  have pud := K.prec_trans (K.extC hu) (K.extC hv) (K.extD hd) puv pvd
  have pvw := K.prec_trans (K.extC hv) (K.extD hd) (K.extC hw) pvd pdw
  have pde := K.prec_trans (K.extD hd) (K.extC hw) (K.extD he) pdw pwe
  have pwf := K.prec_trans (K.extC hw) (K.extD he) (K.extD hf) pwe pef
  have puw := K.prec_trans (K.extC hu) (K.extC hv) (K.extC hw) puv pvw
  have pve := K.prec_trans (K.extC hv) (K.extD hd) (K.extD he) pvd pde
  have pdf := K.prec_trans (K.extD hd) (K.extC hw) (K.extD hf) pdw pwf
  have pue := K.prec_trans (K.extC hu) (K.extC hv) (K.extD he) puv pve
  have pvf := K.prec_trans (K.extC hv) (K.extD hd) (K.extD hf) pvd pdf
  have puf := K.prec_trans (K.extC hu) (K.extC hv) (K.extD hf) puv pvf
  have ma := K.ha
  have mb := K.hb
  have na := K.na
  have nb := K.nb
  have mu := hu.1
  have nu := K.next (K.extC hu)
  have mv := hv.1
  have nv := K.next (K.extC hv)
  have mw := hw.1
  have nw := K.next (K.extC hw)
  have md := hd.1
  have nd := K.next (K.extD hd)
  have me := he.1
  have ne := K.next (K.extD he)
  have mf := hf.1
  have nf := K.next (K.extD hf)
  have disay : Dis G.toGeo a y := K.dis_parent (Or.inl rfl) ka kb
  have disby : Dis G.toGeo b y := K.dis_parent (Or.inr (Or.inl rfl)) ka kb
  have disuy : Dis G.toGeo u y := K.dis_parent (Or.inr (Or.inr (K.extC hu))) ka kb
  have disvy : Dis G.toGeo v y := K.dis_parent (Or.inr (Or.inr (K.extC hv))) ka kb
  have diswy : Dis G.toGeo w y := K.dis_parent (Or.inr (Or.inr (K.extC hw))) ka kb
  have disdy : Dis G.toGeo d y := K.dis_parent (Or.inr (Or.inr (K.extD hd))) ka kb
  have disey : Dis G.toGeo e y := K.dis_parent (Or.inr (Or.inr (K.extD he))) ka kb
  have disfy : Dis G.toGeo f y := K.dis_parent (Or.inr (Or.inr (K.extD hf))) ka kb
  have disab := K.dis_ab
  have disau := (K.dis_a (K.extC hu)).symm
  have disbu := (K.dis_b (K.extC hu)).symm
  have disav := (K.dis_a (K.extC hv)).symm
  have disbv := (K.dis_b (K.extC hv)).symm
  have disaw := (K.dis_a (K.extC hw)).symm
  have disbw := (K.dis_b (K.extC hw)).symm
  have disad := (K.dis_a (K.extD hd)).symm
  have disbd := (K.dis_b (K.extD hd)).symm
  have disae := (K.dis_a (K.extD he)).symm
  have disbe := (K.dis_b (K.extD he)).symm
  have disaf := (K.dis_a (K.extD hf)).symm
  have disbf := (K.dis_b (K.extD hf)).symm
  have disuv := K.dis (K.extC hu) (K.extC hv) puv.1
  have disuw := K.dis (K.extC hu) (K.extC hw) puw.1
  have disud := K.dis (K.extC hu) (K.extD hd) pud.1
  have disue := K.dis (K.extC hu) (K.extD he) pue.1
  have disuf := K.dis (K.extC hu) (K.extD hf) puf.1
  have disvw := K.dis (K.extC hv) (K.extC hw) pvw.1
  have disvd := K.dis (K.extC hv) (K.extD hd) pvd.1
  have disve := K.dis (K.extC hv) (K.extD he) pve.1
  have disvf := K.dis (K.extC hv) (K.extD hf) pvf.1
  have diswd := K.dis (K.extC hw) (K.extD hd) pdw.1.symm
  have diswe := K.dis (K.extC hw) (K.extD he) pwe.1
  have diswf := K.dis (K.extC hw) (K.extD hf) pwf.1
  have disde := K.dis (K.extD hd) (K.extD he) pde.1
  have disdf := K.dis (K.extD hd) (K.extD hf) pdf.1
  have disef := K.dis (K.extD he) (K.extD hf) pef.1
  exact par33_CCDCDD G ma mb mu mv mw md me mf my
    disab disau disav disaw disad disae disaf disay disbu disbv disbw disbd disbe disbf disby disuv disud disuy disvy diswy disdy disey disfy
    na nb nu nv nw nd ne nf K.hab hu.2 hv.2 hw.2 hd.2 he.2 hf.2 (K.sup_l (K.extC hu) (K.extC hv) puv) (K.sup_rC hu (K.extC hv) puv) (K.hxp (K.extC hu) (K.extC hv) puv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extC hv) (K.extD hd) puv pvd (K.angCD hu hd)) (K.btw (K.extC hu) (K.extC hv) (K.extC hw) puv pvw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extC hv) (K.extD he) puv pve (K.angCD hu he)) (K.btw (K.extC hu) (K.extC hv) (K.extD hf) puv pvf (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extD hd) pud) (K.sup_rC hu (K.extD hd) pud) (K.hxp (K.extC hu) (K.extD hd) pud (K.angCD hu hd)) (K.btw (K.extC hu) (K.extD hd) (K.extC hw) pud pdw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extD hd) (K.extD he) pud pde (K.angCD hu he)) (K.btw (K.extC hu) (K.extD hd) (K.extD hf) pud pdf (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extC hw) puw) (K.sup_rC hu (K.extC hw) puw) (K.hxp (K.extC hu) (K.extC hw) puw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extC hw) (K.extD he) puw pwe (K.angCD hu he)) (K.btw (K.extC hu) (K.extC hw) (K.extD hf) puw pwf (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extD he) pue) (K.sup_rC hu (K.extD he) pue) (K.hxp (K.extC hu) (K.extD he) pue (K.angCD hu he)) (K.btw (K.extC hu) (K.extD he) (K.extD hf) pue pef (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extD hf) puf) (K.sup_rC hu (K.extD hf) puf) (K.hxp (K.extC hu) (K.extD hf) puf (K.angCD hu hf)) (K.sup_l (K.extC hv) (K.extD hd) pvd) (K.sup_rC hv (K.extD hd) pvd) (K.hxp (K.extC hv) (K.extD hd) pvd (K.angCD hv hd)) (K.btw (K.extC hv) (K.extD hd) (K.extC hw) pvd pdw (K.angCC hv hw pvw)) (K.sup_l (K.extC hv) (K.extC hw) pvw) (K.sup_rC hv (K.extC hw) pvw) (K.hxp (K.extC hv) (K.extC hw) pvw (K.angCC hv hw pvw)) (K.btw (K.extC hv) (K.extC hw) (K.extD he) pvw pwe (K.angCD hv he)) (K.btw (K.extC hv) (K.extC hw) (K.extD hf) pvw pwf (K.angCD hv hf)) (K.sup_l (K.extC hv) (K.extD he) pve) (K.sup_rC hv (K.extD he) pve) (K.hxp (K.extC hv) (K.extD he) pve (K.angCD hv he)) (K.sup_l (K.extC hv) (K.extD hf) pvf) (K.sup_rC hv (K.extD hf) pvf) (K.hxp (K.extC hv) (K.extD hf) pvf (K.angCD hv hf)) (K.sup_l (K.extD hd) (K.extC hw) pdw) (K.sup_rD hd (K.extC hw) pdw) (K.hxp' (K.extD hd) (K.extC hw) pdw (K.angCD hw hd)) (K.btw' (K.extD hd) (K.extC hw) (K.extD he) pdw pwe (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extC hw) (K.extD hf) pdw pwf (K.angDD hd hf pdf)) (K.sup_l (K.extD hd) (K.extD he) pde) (K.sup_rD hd (K.extD he) pde) (K.hxp' (K.extD hd) (K.extD he) pde (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extD he) (K.extD hf) pde pef (K.angDD hd hf pdf)) (K.sup_l (K.extD hd) (K.extD hf) pdf) (K.sup_rD hd (K.extD hf) pdf) (K.hxp' (K.extD hd) (K.extD hf) pdf (K.angDD hd hf pdf)) (K.sup_l (K.extC hw) (K.extD he) pwe) (K.sup_rC hw (K.extD he) pwe) (K.hxp (K.extC hw) (K.extD he) pwe (K.angCD hw he)) (K.btw (K.extC hw) (K.extD he) (K.extD hf) pwe pef (K.angCD hw hf)) (K.sup_l (K.extC hw) (K.extD hf) pwf) (K.sup_rC hw (K.extD hf) pwf) (K.hxp (K.extC hw) (K.extD hf) pwf (K.angCD hw hf)) (K.sup_l (K.extD he) (K.extD hf) pef) (K.sup_rD he (K.extD hf) pef) (K.hxp' (K.extD he) (K.extD hf) pef (K.angDD he hf pef)) (tri_of_in1 G my ma ny disay ka) (tri_of_in1 G my mb ny disby kb) (tri_of_in1 G my mu ny disuy ku) (tri_of_in1 G my mv ny disvy kv) (tri_of_in1 G my mw ny diswy kw) (tri_of_in1 G my md ny disdy kd) (tri_of_in1 G my me ny disey ke) (tri_of_in1 G my mf ny disfy kf)

theorem no_parent33_CCDDCD (K : Config G a b) {u v w d e f y : Pt}
    (hu : InC G a b u)
    (hv : InC G a b v)
    (hw : InC G a b w)
    (hd : InD G a b d)
    (he : InD G a b e)
    (hf : InD G a b f)
    (puv : Prec G a b u v)
    (pvd : Prec G a b v d)
    (pde : Prec G a b d e)
    (pew : Prec G a b e w)
    (pwf : Prec G a b w f)
    (my : G.mem y) (ny : G.Pos G.O y (G.R y))
    (ka : G.In1 y a)
    (kb : G.In1 y b)
    (ku : G.In1 y u)
    (kv : G.In1 y v)
    (kw : G.In1 y w)
    (kd : G.In1 y d)
    (ke : G.In1 y e)
    (kf : G.In1 y f) : False := by
  have pud := K.prec_trans (K.extC hu) (K.extC hv) (K.extD hd) puv pvd
  have pve := K.prec_trans (K.extC hv) (K.extD hd) (K.extD he) pvd pde
  have pdw := K.prec_trans (K.extD hd) (K.extD he) (K.extC hw) pde pew
  have pef := K.prec_trans (K.extD he) (K.extC hw) (K.extD hf) pew pwf
  have pue := K.prec_trans (K.extC hu) (K.extC hv) (K.extD he) puv pve
  have pvw := K.prec_trans (K.extC hv) (K.extD hd) (K.extC hw) pvd pdw
  have pdf := K.prec_trans (K.extD hd) (K.extD he) (K.extD hf) pde pef
  have puw := K.prec_trans (K.extC hu) (K.extC hv) (K.extC hw) puv pvw
  have pvf := K.prec_trans (K.extC hv) (K.extD hd) (K.extD hf) pvd pdf
  have puf := K.prec_trans (K.extC hu) (K.extC hv) (K.extD hf) puv pvf
  have ma := K.ha
  have mb := K.hb
  have na := K.na
  have nb := K.nb
  have mu := hu.1
  have nu := K.next (K.extC hu)
  have mv := hv.1
  have nv := K.next (K.extC hv)
  have mw := hw.1
  have nw := K.next (K.extC hw)
  have md := hd.1
  have nd := K.next (K.extD hd)
  have me := he.1
  have ne := K.next (K.extD he)
  have mf := hf.1
  have nf := K.next (K.extD hf)
  have disay : Dis G.toGeo a y := K.dis_parent (Or.inl rfl) ka kb
  have disby : Dis G.toGeo b y := K.dis_parent (Or.inr (Or.inl rfl)) ka kb
  have disuy : Dis G.toGeo u y := K.dis_parent (Or.inr (Or.inr (K.extC hu))) ka kb
  have disvy : Dis G.toGeo v y := K.dis_parent (Or.inr (Or.inr (K.extC hv))) ka kb
  have diswy : Dis G.toGeo w y := K.dis_parent (Or.inr (Or.inr (K.extC hw))) ka kb
  have disdy : Dis G.toGeo d y := K.dis_parent (Or.inr (Or.inr (K.extD hd))) ka kb
  have disey : Dis G.toGeo e y := K.dis_parent (Or.inr (Or.inr (K.extD he))) ka kb
  have disfy : Dis G.toGeo f y := K.dis_parent (Or.inr (Or.inr (K.extD hf))) ka kb
  have disab := K.dis_ab
  have disau := (K.dis_a (K.extC hu)).symm
  have disbu := (K.dis_b (K.extC hu)).symm
  have disav := (K.dis_a (K.extC hv)).symm
  have disbv := (K.dis_b (K.extC hv)).symm
  have disaw := (K.dis_a (K.extC hw)).symm
  have disbw := (K.dis_b (K.extC hw)).symm
  have disad := (K.dis_a (K.extD hd)).symm
  have disbd := (K.dis_b (K.extD hd)).symm
  have disae := (K.dis_a (K.extD he)).symm
  have disbe := (K.dis_b (K.extD he)).symm
  have disaf := (K.dis_a (K.extD hf)).symm
  have disbf := (K.dis_b (K.extD hf)).symm
  have disuv := K.dis (K.extC hu) (K.extC hv) puv.1
  have disuw := K.dis (K.extC hu) (K.extC hw) puw.1
  have disud := K.dis (K.extC hu) (K.extD hd) pud.1
  have disue := K.dis (K.extC hu) (K.extD he) pue.1
  have disuf := K.dis (K.extC hu) (K.extD hf) puf.1
  have disvw := K.dis (K.extC hv) (K.extC hw) pvw.1
  have disvd := K.dis (K.extC hv) (K.extD hd) pvd.1
  have disve := K.dis (K.extC hv) (K.extD he) pve.1
  have disvf := K.dis (K.extC hv) (K.extD hf) pvf.1
  have diswd := K.dis (K.extC hw) (K.extD hd) pdw.1.symm
  have diswe := K.dis (K.extC hw) (K.extD he) pew.1.symm
  have diswf := K.dis (K.extC hw) (K.extD hf) pwf.1
  have disde := K.dis (K.extD hd) (K.extD he) pde.1
  have disdf := K.dis (K.extD hd) (K.extD hf) pdf.1
  have disef := K.dis (K.extD he) (K.extD hf) pef.1
  exact par33_CCDDCD G ma mb mu mv mw md me mf my
    disab disau disav disaw disad disae disaf disay disbu disbv disbw disbd disbf disby disuv disud disuy disvy diswy disdy disey disfy
    na nb nu nv nw nd ne nf K.hab hu.2 hv.2 hw.2 hd.2 he.2 hf.2 (K.sup_l (K.extC hu) (K.extC hv) puv) (K.sup_rC hu (K.extC hv) puv) (K.hxp (K.extC hu) (K.extC hv) puv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extC hv) (K.extD hd) puv pvd (K.angCD hu hd)) (K.btw (K.extC hu) (K.extC hv) (K.extD he) puv pve (K.angCD hu he)) (K.btw (K.extC hu) (K.extC hv) (K.extC hw) puv pvw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extC hv) (K.extD hf) puv pvf (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extD hd) pud) (K.sup_rC hu (K.extD hd) pud) (K.hxp (K.extC hu) (K.extD hd) pud (K.angCD hu hd)) (K.btw (K.extC hu) (K.extD hd) (K.extD he) pud pde (K.angCD hu he)) (K.btw (K.extC hu) (K.extD hd) (K.extC hw) pud pdw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extD hd) (K.extD hf) pud pdf (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extD he) pue) (K.sup_rC hu (K.extD he) pue) (K.hxp (K.extC hu) (K.extD he) pue (K.angCD hu he)) (K.btw (K.extC hu) (K.extD he) (K.extC hw) pue pew (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extD he) (K.extD hf) pue pef (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extC hw) puw) (K.sup_rC hu (K.extC hw) puw) (K.hxp (K.extC hu) (K.extC hw) puw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extC hw) (K.extD hf) puw pwf (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extD hf) puf) (K.sup_rC hu (K.extD hf) puf) (K.hxp (K.extC hu) (K.extD hf) puf (K.angCD hu hf)) (K.sup_l (K.extC hv) (K.extD hd) pvd) (K.sup_rC hv (K.extD hd) pvd) (K.hxp (K.extC hv) (K.extD hd) pvd (K.angCD hv hd)) (K.btw (K.extC hv) (K.extD hd) (K.extD he) pvd pde (K.angCD hv he)) (K.btw (K.extC hv) (K.extD hd) (K.extC hw) pvd pdw (K.angCC hv hw pvw)) (K.sup_l (K.extC hv) (K.extD he) pve) (K.sup_rC hv (K.extD he) pve) (K.hxp (K.extC hv) (K.extD he) pve (K.angCD hv he)) (K.btw (K.extC hv) (K.extD he) (K.extC hw) pve pew (K.angCC hv hw pvw)) (K.btw (K.extC hv) (K.extD he) (K.extD hf) pve pef (K.angCD hv hf)) (K.sup_l (K.extC hv) (K.extC hw) pvw) (K.sup_rC hv (K.extC hw) pvw) (K.hxp (K.extC hv) (K.extC hw) pvw (K.angCC hv hw pvw)) (K.btw (K.extC hv) (K.extC hw) (K.extD hf) pvw pwf (K.angCD hv hf)) (K.sup_l (K.extC hv) (K.extD hf) pvf) (K.sup_rC hv (K.extD hf) pvf) (K.hxp (K.extC hv) (K.extD hf) pvf (K.angCD hv hf)) (K.sup_l (K.extD hd) (K.extD he) pde) (K.sup_rD hd (K.extD he) pde) (K.hxp' (K.extD hd) (K.extD he) pde (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extD he) (K.extC hw) pde pew (K.angCD hw hd)) (K.btw' (K.extD hd) (K.extD he) (K.extD hf) pde pef (K.angDD hd hf pdf)) (K.sup_l (K.extD hd) (K.extC hw) pdw) (K.sup_rD hd (K.extC hw) pdw) (K.hxp' (K.extD hd) (K.extC hw) pdw (K.angCD hw hd)) (K.btw' (K.extD hd) (K.extC hw) (K.extD hf) pdw pwf (K.angDD hd hf pdf)) (K.sup_l (K.extD hd) (K.extD hf) pdf) (K.sup_rD hd (K.extD hf) pdf) (K.hxp' (K.extD hd) (K.extD hf) pdf (K.angDD hd hf pdf)) (K.sup_l (K.extD he) (K.extC hw) pew) (K.sup_rD he (K.extC hw) pew) (K.hxp' (K.extD he) (K.extC hw) pew (K.angCD hw he)) (K.btw' (K.extD he) (K.extC hw) (K.extD hf) pew pwf (K.angDD he hf pef)) (K.sup_l (K.extD he) (K.extD hf) pef) (K.sup_rD he (K.extD hf) pef) (K.hxp' (K.extD he) (K.extD hf) pef (K.angDD he hf pef)) (K.sup_l (K.extC hw) (K.extD hf) pwf) (K.sup_rC hw (K.extD hf) pwf) (K.hxp (K.extC hw) (K.extD hf) pwf (K.angCD hw hf)) (tri_of_in1 G my ma ny disay ka) (tri_of_in1 G my mb ny disby kb) (tri_of_in1 G my mu ny disuy ku) (tri_of_in1 G my mv ny disvy kv) (tri_of_in1 G my mw ny diswy kw) (tri_of_in1 G my md ny disdy kd) (tri_of_in1 G my me ny disey ke) (tri_of_in1 G my mf ny disfy kf)

theorem no_parent33_CDCCDD (K : Config G a b) {u v w d e f y : Pt}
    (hu : InC G a b u)
    (hv : InC G a b v)
    (hw : InC G a b w)
    (hd : InD G a b d)
    (he : InD G a b e)
    (hf : InD G a b f)
    (pud : Prec G a b u d)
    (pdv : Prec G a b d v)
    (pvw : Prec G a b v w)
    (pwe : Prec G a b w e)
    (pef : Prec G a b e f)
    (my : G.mem y) (ny : G.Pos G.O y (G.R y))
    (ka : G.In1 y a)
    (kb : G.In1 y b)
    (ku : G.In1 y u)
    (kv : G.In1 y v)
    (kw : G.In1 y w)
    (kd : G.In1 y d)
    (ke : G.In1 y e)
    (kf : G.In1 y f) : False := by
  have puv := K.prec_trans (K.extC hu) (K.extD hd) (K.extC hv) pud pdv
  have pdw := K.prec_trans (K.extD hd) (K.extC hv) (K.extC hw) pdv pvw
  have pve := K.prec_trans (K.extC hv) (K.extC hw) (K.extD he) pvw pwe
  have pwf := K.prec_trans (K.extC hw) (K.extD he) (K.extD hf) pwe pef
  have puw := K.prec_trans (K.extC hu) (K.extD hd) (K.extC hw) pud pdw
  have pde := K.prec_trans (K.extD hd) (K.extC hv) (K.extD he) pdv pve
  have pvf := K.prec_trans (K.extC hv) (K.extC hw) (K.extD hf) pvw pwf
  have pue := K.prec_trans (K.extC hu) (K.extD hd) (K.extD he) pud pde
  have pdf := K.prec_trans (K.extD hd) (K.extC hv) (K.extD hf) pdv pvf
  have puf := K.prec_trans (K.extC hu) (K.extD hd) (K.extD hf) pud pdf
  have ma := K.ha
  have mb := K.hb
  have na := K.na
  have nb := K.nb
  have mu := hu.1
  have nu := K.next (K.extC hu)
  have mv := hv.1
  have nv := K.next (K.extC hv)
  have mw := hw.1
  have nw := K.next (K.extC hw)
  have md := hd.1
  have nd := K.next (K.extD hd)
  have me := he.1
  have ne := K.next (K.extD he)
  have mf := hf.1
  have nf := K.next (K.extD hf)
  have disay : Dis G.toGeo a y := K.dis_parent (Or.inl rfl) ka kb
  have disby : Dis G.toGeo b y := K.dis_parent (Or.inr (Or.inl rfl)) ka kb
  have disuy : Dis G.toGeo u y := K.dis_parent (Or.inr (Or.inr (K.extC hu))) ka kb
  have disvy : Dis G.toGeo v y := K.dis_parent (Or.inr (Or.inr (K.extC hv))) ka kb
  have diswy : Dis G.toGeo w y := K.dis_parent (Or.inr (Or.inr (K.extC hw))) ka kb
  have disdy : Dis G.toGeo d y := K.dis_parent (Or.inr (Or.inr (K.extD hd))) ka kb
  have disey : Dis G.toGeo e y := K.dis_parent (Or.inr (Or.inr (K.extD he))) ka kb
  have disfy : Dis G.toGeo f y := K.dis_parent (Or.inr (Or.inr (K.extD hf))) ka kb
  have disab := K.dis_ab
  have disau := (K.dis_a (K.extC hu)).symm
  have disbu := (K.dis_b (K.extC hu)).symm
  have disav := (K.dis_a (K.extC hv)).symm
  have disbv := (K.dis_b (K.extC hv)).symm
  have disaw := (K.dis_a (K.extC hw)).symm
  have disbw := (K.dis_b (K.extC hw)).symm
  have disad := (K.dis_a (K.extD hd)).symm
  have disbd := (K.dis_b (K.extD hd)).symm
  have disae := (K.dis_a (K.extD he)).symm
  have disbe := (K.dis_b (K.extD he)).symm
  have disaf := (K.dis_a (K.extD hf)).symm
  have disbf := (K.dis_b (K.extD hf)).symm
  have disuv := K.dis (K.extC hu) (K.extC hv) puv.1
  have disuw := K.dis (K.extC hu) (K.extC hw) puw.1
  have disud := K.dis (K.extC hu) (K.extD hd) pud.1
  have disue := K.dis (K.extC hu) (K.extD he) pue.1
  have disuf := K.dis (K.extC hu) (K.extD hf) puf.1
  have disvw := K.dis (K.extC hv) (K.extC hw) pvw.1
  have disvd := K.dis (K.extC hv) (K.extD hd) pdv.1.symm
  have disve := K.dis (K.extC hv) (K.extD he) pve.1
  have disvf := K.dis (K.extC hv) (K.extD hf) pvf.1
  have diswd := K.dis (K.extC hw) (K.extD hd) pdw.1.symm
  have diswe := K.dis (K.extC hw) (K.extD he) pwe.1
  have diswf := K.dis (K.extC hw) (K.extD hf) pwf.1
  have disde := K.dis (K.extD hd) (K.extD he) pde.1
  have disdf := K.dis (K.extD hd) (K.extD hf) pdf.1
  have disef := K.dis (K.extD he) (K.extD hf) pef.1
  exact par33_CDCCDD G ma mb mu mv mw md me mf my
    disab disau disav disaw disad disae disaf disay disbu disbv disbw disbd disbe disbf disby disuv disud disuy disvy diswy disdy disey disfy
    na nb nu nv nw nd ne nf K.hab hu.2 hv.2 hw.2 hd.2 he.2 hf.2 (K.sup_l (K.extC hu) (K.extD hd) pud) (K.sup_rC hu (K.extD hd) pud) (K.hxp (K.extC hu) (K.extD hd) pud (K.angCD hu hd)) (K.btw (K.extC hu) (K.extD hd) (K.extC hv) pud pdv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extD hd) (K.extC hw) pud pdw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extD hd) (K.extD he) pud pde (K.angCD hu he)) (K.btw (K.extC hu) (K.extD hd) (K.extD hf) pud pdf (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extC hv) puv) (K.sup_rC hu (K.extC hv) puv) (K.hxp (K.extC hu) (K.extC hv) puv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extC hv) (K.extC hw) puv pvw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extC hv) (K.extD he) puv pve (K.angCD hu he)) (K.btw (K.extC hu) (K.extC hv) (K.extD hf) puv pvf (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extC hw) puw) (K.sup_rC hu (K.extC hw) puw) (K.hxp (K.extC hu) (K.extC hw) puw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extC hw) (K.extD he) puw pwe (K.angCD hu he)) (K.btw (K.extC hu) (K.extC hw) (K.extD hf) puw pwf (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extD he) pue) (K.sup_rC hu (K.extD he) pue) (K.hxp (K.extC hu) (K.extD he) pue (K.angCD hu he)) (K.btw (K.extC hu) (K.extD he) (K.extD hf) pue pef (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extD hf) puf) (K.sup_rC hu (K.extD hf) puf) (K.hxp (K.extC hu) (K.extD hf) puf (K.angCD hu hf)) (K.sup_l (K.extD hd) (K.extC hv) pdv) (K.sup_rD hd (K.extC hv) pdv) (K.hxp' (K.extD hd) (K.extC hv) pdv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extC hv) (K.extC hw) pdv pvw (K.angCD hw hd)) (K.btw' (K.extD hd) (K.extC hv) (K.extD he) pdv pve (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extC hv) (K.extD hf) pdv pvf (K.angDD hd hf pdf)) (K.sup_l (K.extD hd) (K.extC hw) pdw) (K.sup_rD hd (K.extC hw) pdw) (K.hxp' (K.extD hd) (K.extC hw) pdw (K.angCD hw hd)) (K.btw' (K.extD hd) (K.extC hw) (K.extD he) pdw pwe (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extC hw) (K.extD hf) pdw pwf (K.angDD hd hf pdf)) (K.sup_l (K.extD hd) (K.extD he) pde) (K.sup_rD hd (K.extD he) pde) (K.hxp' (K.extD hd) (K.extD he) pde (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extD he) (K.extD hf) pde pef (K.angDD hd hf pdf)) (K.sup_l (K.extD hd) (K.extD hf) pdf) (K.sup_rD hd (K.extD hf) pdf) (K.hxp' (K.extD hd) (K.extD hf) pdf (K.angDD hd hf pdf)) (K.sup_l (K.extC hv) (K.extC hw) pvw) (K.sup_rC hv (K.extC hw) pvw) (K.hxp (K.extC hv) (K.extC hw) pvw (K.angCC hv hw pvw)) (K.btw (K.extC hv) (K.extC hw) (K.extD he) pvw pwe (K.angCD hv he)) (K.btw (K.extC hv) (K.extC hw) (K.extD hf) pvw pwf (K.angCD hv hf)) (K.sup_l (K.extC hv) (K.extD he) pve) (K.sup_rC hv (K.extD he) pve) (K.hxp (K.extC hv) (K.extD he) pve (K.angCD hv he)) (K.btw (K.extC hv) (K.extD he) (K.extD hf) pve pef (K.angCD hv hf)) (K.sup_l (K.extC hv) (K.extD hf) pvf) (K.sup_rC hv (K.extD hf) pvf) (K.hxp (K.extC hv) (K.extD hf) pvf (K.angCD hv hf)) (K.sup_l (K.extC hw) (K.extD he) pwe) (K.sup_rC hw (K.extD he) pwe) (K.hxp (K.extC hw) (K.extD he) pwe (K.angCD hw he)) (K.sup_l (K.extC hw) (K.extD hf) pwf) (K.sup_rC hw (K.extD hf) pwf) (K.hxp (K.extC hw) (K.extD hf) pwf (K.angCD hw hf)) (K.sup_l (K.extD he) (K.extD hf) pef) (K.sup_rD he (K.extD hf) pef) (K.hxp' (K.extD he) (K.extD hf) pef (K.angDD he hf pef)) (tri_of_in1 G my ma ny disay ka) (tri_of_in1 G my mb ny disby kb) (tri_of_in1 G my mu ny disuy ku) (tri_of_in1 G my mv ny disvy kv) (tri_of_in1 G my mw ny diswy kw) (tri_of_in1 G my md ny disdy kd) (tri_of_in1 G my me ny disey ke) (tri_of_in1 G my mf ny disfy kf)

theorem no_parent33_CDCDCD (K : Config G a b) {u v w d e f y : Pt}
    (hu : InC G a b u)
    (hv : InC G a b v)
    (hw : InC G a b w)
    (hd : InD G a b d)
    (he : InD G a b e)
    (hf : InD G a b f)
    (pud : Prec G a b u d)
    (pdv : Prec G a b d v)
    (pve : Prec G a b v e)
    (pew : Prec G a b e w)
    (pwf : Prec G a b w f)
    (my : G.mem y) (ny : G.Pos G.O y (G.R y))
    (ka : G.In1 y a)
    (kb : G.In1 y b)
    (ku : G.In1 y u)
    (kv : G.In1 y v)
    (kw : G.In1 y w)
    (kd : G.In1 y d)
    (ke : G.In1 y e)
    (kf : G.In1 y f) : False := by
  have puv := K.prec_trans (K.extC hu) (K.extD hd) (K.extC hv) pud pdv
  have pde := K.prec_trans (K.extD hd) (K.extC hv) (K.extD he) pdv pve
  have pvw := K.prec_trans (K.extC hv) (K.extD he) (K.extC hw) pve pew
  have pef := K.prec_trans (K.extD he) (K.extC hw) (K.extD hf) pew pwf
  have pue := K.prec_trans (K.extC hu) (K.extD hd) (K.extD he) pud pde
  have pdw := K.prec_trans (K.extD hd) (K.extC hv) (K.extC hw) pdv pvw
  have pvf := K.prec_trans (K.extC hv) (K.extD he) (K.extD hf) pve pef
  have puw := K.prec_trans (K.extC hu) (K.extD hd) (K.extC hw) pud pdw
  have pdf := K.prec_trans (K.extD hd) (K.extC hv) (K.extD hf) pdv pvf
  have puf := K.prec_trans (K.extC hu) (K.extD hd) (K.extD hf) pud pdf
  have ma := K.ha
  have mb := K.hb
  have na := K.na
  have nb := K.nb
  have mu := hu.1
  have nu := K.next (K.extC hu)
  have mv := hv.1
  have nv := K.next (K.extC hv)
  have mw := hw.1
  have nw := K.next (K.extC hw)
  have md := hd.1
  have nd := K.next (K.extD hd)
  have me := he.1
  have ne := K.next (K.extD he)
  have mf := hf.1
  have nf := K.next (K.extD hf)
  have disay : Dis G.toGeo a y := K.dis_parent (Or.inl rfl) ka kb
  have disby : Dis G.toGeo b y := K.dis_parent (Or.inr (Or.inl rfl)) ka kb
  have disuy : Dis G.toGeo u y := K.dis_parent (Or.inr (Or.inr (K.extC hu))) ka kb
  have disvy : Dis G.toGeo v y := K.dis_parent (Or.inr (Or.inr (K.extC hv))) ka kb
  have diswy : Dis G.toGeo w y := K.dis_parent (Or.inr (Or.inr (K.extC hw))) ka kb
  have disdy : Dis G.toGeo d y := K.dis_parent (Or.inr (Or.inr (K.extD hd))) ka kb
  have disey : Dis G.toGeo e y := K.dis_parent (Or.inr (Or.inr (K.extD he))) ka kb
  have disfy : Dis G.toGeo f y := K.dis_parent (Or.inr (Or.inr (K.extD hf))) ka kb
  have disab := K.dis_ab
  have disau := (K.dis_a (K.extC hu)).symm
  have disbu := (K.dis_b (K.extC hu)).symm
  have disav := (K.dis_a (K.extC hv)).symm
  have disbv := (K.dis_b (K.extC hv)).symm
  have disaw := (K.dis_a (K.extC hw)).symm
  have disbw := (K.dis_b (K.extC hw)).symm
  have disad := (K.dis_a (K.extD hd)).symm
  have disbd := (K.dis_b (K.extD hd)).symm
  have disae := (K.dis_a (K.extD he)).symm
  have disbe := (K.dis_b (K.extD he)).symm
  have disaf := (K.dis_a (K.extD hf)).symm
  have disbf := (K.dis_b (K.extD hf)).symm
  have disuv := K.dis (K.extC hu) (K.extC hv) puv.1
  have disuw := K.dis (K.extC hu) (K.extC hw) puw.1
  have disud := K.dis (K.extC hu) (K.extD hd) pud.1
  have disue := K.dis (K.extC hu) (K.extD he) pue.1
  have disuf := K.dis (K.extC hu) (K.extD hf) puf.1
  have disvw := K.dis (K.extC hv) (K.extC hw) pvw.1
  have disvd := K.dis (K.extC hv) (K.extD hd) pdv.1.symm
  have disve := K.dis (K.extC hv) (K.extD he) pve.1
  have disvf := K.dis (K.extC hv) (K.extD hf) pvf.1
  have diswd := K.dis (K.extC hw) (K.extD hd) pdw.1.symm
  have diswe := K.dis (K.extC hw) (K.extD he) pew.1.symm
  have diswf := K.dis (K.extC hw) (K.extD hf) pwf.1
  have disde := K.dis (K.extD hd) (K.extD he) pde.1
  have disdf := K.dis (K.extD hd) (K.extD hf) pdf.1
  have disef := K.dis (K.extD he) (K.extD hf) pef.1
  exact par33_CDCDCD G ma mb mu mv mw md me mf my
    disab disau disav disaw disad disae disaf disay disbu disbv disbw disbd disbf disby disuv disud disuy disvy diswy disdy disey disfy
    na nb nu nv nw nd ne nf K.hab hu.2 hv.2 hw.2 hd.2 he.2 hf.2 (K.sup_l (K.extC hu) (K.extD hd) pud) (K.sup_rC hu (K.extD hd) pud) (K.hxp (K.extC hu) (K.extD hd) pud (K.angCD hu hd)) (K.btw (K.extC hu) (K.extD hd) (K.extC hv) pud pdv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extD hd) (K.extD he) pud pde (K.angCD hu he)) (K.btw (K.extC hu) (K.extD hd) (K.extC hw) pud pdw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extD hd) (K.extD hf) pud pdf (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extC hv) puv) (K.sup_rC hu (K.extC hv) puv) (K.hxp (K.extC hu) (K.extC hv) puv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extC hv) (K.extD he) puv pve (K.angCD hu he)) (K.btw (K.extC hu) (K.extC hv) (K.extC hw) puv pvw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extC hv) (K.extD hf) puv pvf (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extD he) pue) (K.sup_rC hu (K.extD he) pue) (K.hxp (K.extC hu) (K.extD he) pue (K.angCD hu he)) (K.btw (K.extC hu) (K.extD he) (K.extC hw) pue pew (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extD he) (K.extD hf) pue pef (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extC hw) puw) (K.sup_rC hu (K.extC hw) puw) (K.hxp (K.extC hu) (K.extC hw) puw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extC hw) (K.extD hf) puw pwf (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extD hf) puf) (K.sup_rC hu (K.extD hf) puf) (K.hxp (K.extC hu) (K.extD hf) puf (K.angCD hu hf)) (K.sup_l (K.extD hd) (K.extC hv) pdv) (K.sup_rD hd (K.extC hv) pdv) (K.hxp' (K.extD hd) (K.extC hv) pdv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extC hv) (K.extD he) pdv pve (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extC hv) (K.extC hw) pdv pvw (K.angCD hw hd)) (K.btw' (K.extD hd) (K.extC hv) (K.extD hf) pdv pvf (K.angDD hd hf pdf)) (K.sup_l (K.extD hd) (K.extD he) pde) (K.sup_rD hd (K.extD he) pde) (K.hxp' (K.extD hd) (K.extD he) pde (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extD he) (K.extC hw) pde pew (K.angCD hw hd)) (K.btw' (K.extD hd) (K.extD he) (K.extD hf) pde pef (K.angDD hd hf pdf)) (K.sup_l (K.extD hd) (K.extC hw) pdw) (K.sup_rD hd (K.extC hw) pdw) (K.hxp' (K.extD hd) (K.extC hw) pdw (K.angCD hw hd)) (K.btw' (K.extD hd) (K.extC hw) (K.extD hf) pdw pwf (K.angDD hd hf pdf)) (K.sup_l (K.extD hd) (K.extD hf) pdf) (K.sup_rD hd (K.extD hf) pdf) (K.hxp' (K.extD hd) (K.extD hf) pdf (K.angDD hd hf pdf)) (K.sup_l (K.extC hv) (K.extD he) pve) (K.sup_rC hv (K.extD he) pve) (K.hxp (K.extC hv) (K.extD he) pve (K.angCD hv he)) (K.btw (K.extC hv) (K.extD he) (K.extC hw) pve pew (K.angCC hv hw pvw)) (K.btw (K.extC hv) (K.extD he) (K.extD hf) pve pef (K.angCD hv hf)) (K.sup_l (K.extC hv) (K.extC hw) pvw) (K.sup_rC hv (K.extC hw) pvw) (K.hxp (K.extC hv) (K.extC hw) pvw (K.angCC hv hw pvw)) (K.btw (K.extC hv) (K.extC hw) (K.extD hf) pvw pwf (K.angCD hv hf)) (K.sup_l (K.extC hv) (K.extD hf) pvf) (K.sup_rC hv (K.extD hf) pvf) (K.hxp (K.extC hv) (K.extD hf) pvf (K.angCD hv hf)) (K.sup_l (K.extD he) (K.extC hw) pew) (K.sup_rD he (K.extC hw) pew) (K.hxp' (K.extD he) (K.extC hw) pew (K.angCD hw he)) (K.btw' (K.extD he) (K.extC hw) (K.extD hf) pew pwf (K.angDD he hf pef)) (K.sup_l (K.extD he) (K.extD hf) pef) (K.sup_rD he (K.extD hf) pef) (K.hxp' (K.extD he) (K.extD hf) pef (K.angDD he hf pef)) (K.sup_l (K.extC hw) (K.extD hf) pwf) (K.sup_rC hw (K.extD hf) pwf) (K.hxp (K.extC hw) (K.extD hf) pwf (K.angCD hw hf)) (tri_of_in1 G my ma ny disay ka) (tri_of_in1 G my mb ny disby kb) (tri_of_in1 G my mu ny disuy ku) (tri_of_in1 G my mv ny disvy kv) (tri_of_in1 G my mw ny diswy kw) (tri_of_in1 G my md ny disdy kd) (tri_of_in1 G my me ny disey ke) (tri_of_in1 G my mf ny disfy kf)

theorem no_parent33_CDDCCD (K : Config G a b) {u v w d e f y : Pt}
    (hu : InC G a b u)
    (hv : InC G a b v)
    (hw : InC G a b w)
    (hd : InD G a b d)
    (he : InD G a b e)
    (hf : InD G a b f)
    (pud : Prec G a b u d)
    (pde : Prec G a b d e)
    (pev : Prec G a b e v)
    (pvw : Prec G a b v w)
    (pwf : Prec G a b w f)
    (my : G.mem y) (ny : G.Pos G.O y (G.R y))
    (ka : G.In1 y a)
    (kb : G.In1 y b)
    (ku : G.In1 y u)
    (kv : G.In1 y v)
    (kw : G.In1 y w)
    (kd : G.In1 y d)
    (ke : G.In1 y e)
    (kf : G.In1 y f) : False := by
  have pue := K.prec_trans (K.extC hu) (K.extD hd) (K.extD he) pud pde
  have pdv := K.prec_trans (K.extD hd) (K.extD he) (K.extC hv) pde pev
  have pew := K.prec_trans (K.extD he) (K.extC hv) (K.extC hw) pev pvw
  have pvf := K.prec_trans (K.extC hv) (K.extC hw) (K.extD hf) pvw pwf
  have puv := K.prec_trans (K.extC hu) (K.extD hd) (K.extC hv) pud pdv
  have pdw := K.prec_trans (K.extD hd) (K.extD he) (K.extC hw) pde pew
  have pef := K.prec_trans (K.extD he) (K.extC hv) (K.extD hf) pev pvf
  have puw := K.prec_trans (K.extC hu) (K.extD hd) (K.extC hw) pud pdw
  have pdf := K.prec_trans (K.extD hd) (K.extD he) (K.extD hf) pde pef
  have puf := K.prec_trans (K.extC hu) (K.extD hd) (K.extD hf) pud pdf
  have ma := K.ha
  have mb := K.hb
  have na := K.na
  have nb := K.nb
  have mu := hu.1
  have nu := K.next (K.extC hu)
  have mv := hv.1
  have nv := K.next (K.extC hv)
  have mw := hw.1
  have nw := K.next (K.extC hw)
  have md := hd.1
  have nd := K.next (K.extD hd)
  have me := he.1
  have ne := K.next (K.extD he)
  have mf := hf.1
  have nf := K.next (K.extD hf)
  have disay : Dis G.toGeo a y := K.dis_parent (Or.inl rfl) ka kb
  have disby : Dis G.toGeo b y := K.dis_parent (Or.inr (Or.inl rfl)) ka kb
  have disuy : Dis G.toGeo u y := K.dis_parent (Or.inr (Or.inr (K.extC hu))) ka kb
  have disvy : Dis G.toGeo v y := K.dis_parent (Or.inr (Or.inr (K.extC hv))) ka kb
  have diswy : Dis G.toGeo w y := K.dis_parent (Or.inr (Or.inr (K.extC hw))) ka kb
  have disdy : Dis G.toGeo d y := K.dis_parent (Or.inr (Or.inr (K.extD hd))) ka kb
  have disey : Dis G.toGeo e y := K.dis_parent (Or.inr (Or.inr (K.extD he))) ka kb
  have disfy : Dis G.toGeo f y := K.dis_parent (Or.inr (Or.inr (K.extD hf))) ka kb
  have disab := K.dis_ab
  have disau := (K.dis_a (K.extC hu)).symm
  have disbu := (K.dis_b (K.extC hu)).symm
  have disav := (K.dis_a (K.extC hv)).symm
  have disbv := (K.dis_b (K.extC hv)).symm
  have disaw := (K.dis_a (K.extC hw)).symm
  have disbw := (K.dis_b (K.extC hw)).symm
  have disad := (K.dis_a (K.extD hd)).symm
  have disbd := (K.dis_b (K.extD hd)).symm
  have disae := (K.dis_a (K.extD he)).symm
  have disbe := (K.dis_b (K.extD he)).symm
  have disaf := (K.dis_a (K.extD hf)).symm
  have disbf := (K.dis_b (K.extD hf)).symm
  have disuv := K.dis (K.extC hu) (K.extC hv) puv.1
  have disuw := K.dis (K.extC hu) (K.extC hw) puw.1
  have disud := K.dis (K.extC hu) (K.extD hd) pud.1
  have disue := K.dis (K.extC hu) (K.extD he) pue.1
  have disuf := K.dis (K.extC hu) (K.extD hf) puf.1
  have disvw := K.dis (K.extC hv) (K.extC hw) pvw.1
  have disvd := K.dis (K.extC hv) (K.extD hd) pdv.1.symm
  have disve := K.dis (K.extC hv) (K.extD he) pev.1.symm
  have disvf := K.dis (K.extC hv) (K.extD hf) pvf.1
  have diswd := K.dis (K.extC hw) (K.extD hd) pdw.1.symm
  have diswe := K.dis (K.extC hw) (K.extD he) pew.1.symm
  have diswf := K.dis (K.extC hw) (K.extD hf) pwf.1
  have disde := K.dis (K.extD hd) (K.extD he) pde.1
  have disdf := K.dis (K.extD hd) (K.extD hf) pdf.1
  have disef := K.dis (K.extD he) (K.extD hf) pef.1
  exact par33_CDDCCD G ma mb mu mv mw md me mf my
    disab disau disav disaw disad disae disaf disay disbu disbv disbw disbd disbf disby disuv disud disuy disvy diswy disdy disey disfy
    na nb nu nv nw nd ne nf K.hab hu.2 hv.2 hw.2 hd.2 he.2 hf.2 (K.sup_l (K.extC hu) (K.extD hd) pud) (K.sup_rC hu (K.extD hd) pud) (K.hxp (K.extC hu) (K.extD hd) pud (K.angCD hu hd)) (K.btw (K.extC hu) (K.extD hd) (K.extD he) pud pde (K.angCD hu he)) (K.btw (K.extC hu) (K.extD hd) (K.extC hv) pud pdv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extD hd) (K.extC hw) pud pdw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extD hd) (K.extD hf) pud pdf (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extD he) pue) (K.sup_rC hu (K.extD he) pue) (K.hxp (K.extC hu) (K.extD he) pue (K.angCD hu he)) (K.btw (K.extC hu) (K.extD he) (K.extC hv) pue pev (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extD he) (K.extC hw) pue pew (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extD he) (K.extD hf) pue pef (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extC hv) puv) (K.sup_rC hu (K.extC hv) puv) (K.hxp (K.extC hu) (K.extC hv) puv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extC hv) (K.extC hw) puv pvw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extC hv) (K.extD hf) puv pvf (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extC hw) puw) (K.sup_rC hu (K.extC hw) puw) (K.hxp (K.extC hu) (K.extC hw) puw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extC hw) (K.extD hf) puw pwf (K.angCD hu hf)) (K.sup_l (K.extC hu) (K.extD hf) puf) (K.sup_rC hu (K.extD hf) puf) (K.hxp (K.extC hu) (K.extD hf) puf (K.angCD hu hf)) (K.sup_l (K.extD hd) (K.extD he) pde) (K.sup_rD hd (K.extD he) pde) (K.hxp' (K.extD hd) (K.extD he) pde (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extD he) (K.extC hv) pde pev (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extD he) (K.extC hw) pde pew (K.angCD hw hd)) (K.btw' (K.extD hd) (K.extD he) (K.extD hf) pde pef (K.angDD hd hf pdf)) (K.sup_l (K.extD hd) (K.extC hv) pdv) (K.sup_rD hd (K.extC hv) pdv) (K.hxp' (K.extD hd) (K.extC hv) pdv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extC hv) (K.extC hw) pdv pvw (K.angCD hw hd)) (K.btw' (K.extD hd) (K.extC hv) (K.extD hf) pdv pvf (K.angDD hd hf pdf)) (K.sup_l (K.extD hd) (K.extC hw) pdw) (K.sup_rD hd (K.extC hw) pdw) (K.hxp' (K.extD hd) (K.extC hw) pdw (K.angCD hw hd)) (K.btw' (K.extD hd) (K.extC hw) (K.extD hf) pdw pwf (K.angDD hd hf pdf)) (K.sup_l (K.extD hd) (K.extD hf) pdf) (K.sup_rD hd (K.extD hf) pdf) (K.hxp' (K.extD hd) (K.extD hf) pdf (K.angDD hd hf pdf)) (K.sup_l (K.extD he) (K.extC hv) pev) (K.sup_rD he (K.extC hv) pev) (K.hxp' (K.extD he) (K.extC hv) pev (K.angCD hv he)) (K.btw' (K.extD he) (K.extC hv) (K.extD hf) pev pvf (K.angDD he hf pef)) (K.sup_l (K.extD he) (K.extC hw) pew) (K.sup_rD he (K.extC hw) pew) (K.hxp' (K.extD he) (K.extC hw) pew (K.angCD hw he)) (K.sup_l (K.extD he) (K.extD hf) pef) (K.sup_rD he (K.extD hf) pef) (K.hxp' (K.extD he) (K.extD hf) pef (K.angDD he hf pef)) (K.sup_l (K.extC hv) (K.extC hw) pvw) (K.sup_rC hv (K.extC hw) pvw) (K.hxp (K.extC hv) (K.extC hw) pvw (K.angCC hv hw pvw)) (K.btw (K.extC hv) (K.extC hw) (K.extD hf) pvw pwf (K.angCD hv hf)) (K.sup_l (K.extC hv) (K.extD hf) pvf) (K.sup_rC hv (K.extD hf) pvf) (K.hxp (K.extC hv) (K.extD hf) pvf (K.angCD hv hf)) (K.sup_l (K.extC hw) (K.extD hf) pwf) (K.sup_rC hw (K.extD hf) pwf) (K.hxp (K.extC hw) (K.extD hf) pwf (K.angCD hw hf)) (tri_of_in1 G my ma ny disay ka) (tri_of_in1 G my mb ny disby kb) (tri_of_in1 G my mu ny disuy ku) (tri_of_in1 G my mv ny disvy kv) (tri_of_in1 G my mw ny diswy kw) (tri_of_in1 G my md ny disdy kd) (tri_of_in1 G my me ny disey ke) (tri_of_in1 G my mf ny disfy kf)

theorem no_parent33_DCCDDC (K : Config G a b) {u v w d e f y : Pt}
    (hu : InC G a b u)
    (hv : InC G a b v)
    (hw : InC G a b w)
    (hd : InD G a b d)
    (he : InD G a b e)
    (hf : InD G a b f)
    (pdu : Prec G a b d u)
    (puv : Prec G a b u v)
    (pve : Prec G a b v e)
    (pef : Prec G a b e f)
    (pfw : Prec G a b f w)
    (my : G.mem y) (ny : G.Pos G.O y (G.R y))
    (ka : G.In1 y a)
    (kb : G.In1 y b)
    (ku : G.In1 y u)
    (kv : G.In1 y v)
    (kw : G.In1 y w)
    (kd : G.In1 y d)
    (ke : G.In1 y e)
    (kf : G.In1 y f) : False := by
  have pdv := K.prec_trans (K.extD hd) (K.extC hu) (K.extC hv) pdu puv
  have pue := K.prec_trans (K.extC hu) (K.extC hv) (K.extD he) puv pve
  have pvf := K.prec_trans (K.extC hv) (K.extD he) (K.extD hf) pve pef
  have pew := K.prec_trans (K.extD he) (K.extD hf) (K.extC hw) pef pfw
  have pde := K.prec_trans (K.extD hd) (K.extC hu) (K.extD he) pdu pue
  have puf := K.prec_trans (K.extC hu) (K.extC hv) (K.extD hf) puv pvf
  have pvw := K.prec_trans (K.extC hv) (K.extD he) (K.extC hw) pve pew
  have pdf := K.prec_trans (K.extD hd) (K.extC hu) (K.extD hf) pdu puf
  have puw := K.prec_trans (K.extC hu) (K.extC hv) (K.extC hw) puv pvw
  have pdw := K.prec_trans (K.extD hd) (K.extC hu) (K.extC hw) pdu puw
  have ma := K.ha
  have mb := K.hb
  have na := K.na
  have nb := K.nb
  have mu := hu.1
  have nu := K.next (K.extC hu)
  have mv := hv.1
  have nv := K.next (K.extC hv)
  have mw := hw.1
  have nw := K.next (K.extC hw)
  have md := hd.1
  have nd := K.next (K.extD hd)
  have me := he.1
  have ne := K.next (K.extD he)
  have mf := hf.1
  have nf := K.next (K.extD hf)
  have disay : Dis G.toGeo a y := K.dis_parent (Or.inl rfl) ka kb
  have disby : Dis G.toGeo b y := K.dis_parent (Or.inr (Or.inl rfl)) ka kb
  have disuy : Dis G.toGeo u y := K.dis_parent (Or.inr (Or.inr (K.extC hu))) ka kb
  have disvy : Dis G.toGeo v y := K.dis_parent (Or.inr (Or.inr (K.extC hv))) ka kb
  have diswy : Dis G.toGeo w y := K.dis_parent (Or.inr (Or.inr (K.extC hw))) ka kb
  have disdy : Dis G.toGeo d y := K.dis_parent (Or.inr (Or.inr (K.extD hd))) ka kb
  have disey : Dis G.toGeo e y := K.dis_parent (Or.inr (Or.inr (K.extD he))) ka kb
  have disfy : Dis G.toGeo f y := K.dis_parent (Or.inr (Or.inr (K.extD hf))) ka kb
  have disab := K.dis_ab
  have disau := (K.dis_a (K.extC hu)).symm
  have disbu := (K.dis_b (K.extC hu)).symm
  have disav := (K.dis_a (K.extC hv)).symm
  have disbv := (K.dis_b (K.extC hv)).symm
  have disaw := (K.dis_a (K.extC hw)).symm
  have disbw := (K.dis_b (K.extC hw)).symm
  have disad := (K.dis_a (K.extD hd)).symm
  have disbd := (K.dis_b (K.extD hd)).symm
  have disae := (K.dis_a (K.extD he)).symm
  have disbe := (K.dis_b (K.extD he)).symm
  have disaf := (K.dis_a (K.extD hf)).symm
  have disbf := (K.dis_b (K.extD hf)).symm
  have disuv := K.dis (K.extC hu) (K.extC hv) puv.1
  have disuw := K.dis (K.extC hu) (K.extC hw) puw.1
  have disud := K.dis (K.extC hu) (K.extD hd) pdu.1.symm
  have disue := K.dis (K.extC hu) (K.extD he) pue.1
  have disuf := K.dis (K.extC hu) (K.extD hf) puf.1
  have disvw := K.dis (K.extC hv) (K.extC hw) pvw.1
  have disvd := K.dis (K.extC hv) (K.extD hd) pdv.1.symm
  have disve := K.dis (K.extC hv) (K.extD he) pve.1
  have disvf := K.dis (K.extC hv) (K.extD hf) pvf.1
  have diswd := K.dis (K.extC hw) (K.extD hd) pdw.1.symm
  have diswe := K.dis (K.extC hw) (K.extD he) pew.1.symm
  have diswf := K.dis (K.extC hw) (K.extD hf) pfw.1.symm
  have disde := K.dis (K.extD hd) (K.extD he) pde.1
  have disdf := K.dis (K.extD hd) (K.extD hf) pdf.1
  have disef := K.dis (K.extD he) (K.extD hf) pef.1
  exact par33_DCCDDC G ma mb mu mv mw md me mf my
    disab disau disad disae disaf disay disbu disbv disbw disbd disbe disby disuv disud disuy disvy diswy disdy disey disfy
    na nb nu nv nw nd ne nf K.hab hu.2 hv.2 hw.2 hd.2 he.2 hf.2 (K.sup_l (K.extD hd) (K.extC hu) pdu) (K.sup_rD hd (K.extC hu) pdu) (K.hxp' (K.extD hd) (K.extC hu) pdu (K.angCD hu hd)) (K.btw' (K.extD hd) (K.extC hu) (K.extC hv) pdu puv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extC hu) (K.extD he) pdu pue (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extC hu) (K.extD hf) pdu puf (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extC hu) (K.extC hw) pdu puw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extC hv) pdv) (K.sup_rD hd (K.extC hv) pdv) (K.hxp' (K.extD hd) (K.extC hv) pdv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extC hv) (K.extD he) pdv pve (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extC hv) (K.extD hf) pdv pvf (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extC hv) (K.extC hw) pdv pvw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extD he) pde) (K.sup_rD hd (K.extD he) pde) (K.hxp' (K.extD hd) (K.extD he) pde (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extD he) (K.extD hf) pde pef (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extD he) (K.extC hw) pde pew (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extD hf) pdf) (K.sup_rD hd (K.extD hf) pdf) (K.hxp' (K.extD hd) (K.extD hf) pdf (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extD hf) (K.extC hw) pdf pfw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extC hw) pdw) (K.sup_rD hd (K.extC hw) pdw) (K.hxp' (K.extD hd) (K.extC hw) pdw (K.angCD hw hd)) (K.sup_l (K.extC hu) (K.extC hv) puv) (K.sup_rC hu (K.extC hv) puv) (K.hxp (K.extC hu) (K.extC hv) puv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extC hv) (K.extD he) puv pve (K.angCD hu he)) (K.btw (K.extC hu) (K.extC hv) (K.extD hf) puv pvf (K.angCD hu hf)) (K.btw (K.extC hu) (K.extC hv) (K.extC hw) puv pvw (K.angCC hu hw puw)) (K.sup_l (K.extC hu) (K.extD he) pue) (K.sup_rC hu (K.extD he) pue) (K.hxp (K.extC hu) (K.extD he) pue (K.angCD hu he)) (K.btw (K.extC hu) (K.extD he) (K.extD hf) pue pef (K.angCD hu hf)) (K.btw (K.extC hu) (K.extD he) (K.extC hw) pue pew (K.angCC hu hw puw)) (K.sup_l (K.extC hu) (K.extD hf) puf) (K.sup_rC hu (K.extD hf) puf) (K.hxp (K.extC hu) (K.extD hf) puf (K.angCD hu hf)) (K.btw (K.extC hu) (K.extD hf) (K.extC hw) puf pfw (K.angCC hu hw puw)) (K.sup_l (K.extC hu) (K.extC hw) puw) (K.sup_rC hu (K.extC hw) puw) (K.hxp (K.extC hu) (K.extC hw) puw (K.angCC hu hw puw)) (K.sup_l (K.extC hv) (K.extD he) pve) (K.sup_rC hv (K.extD he) pve) (K.hxp (K.extC hv) (K.extD he) pve (K.angCD hv he)) (K.btw (K.extC hv) (K.extD he) (K.extD hf) pve pef (K.angCD hv hf)) (K.btw (K.extC hv) (K.extD he) (K.extC hw) pve pew (K.angCC hv hw pvw)) (K.sup_l (K.extC hv) (K.extD hf) pvf) (K.sup_rC hv (K.extD hf) pvf) (K.hxp (K.extC hv) (K.extD hf) pvf (K.angCD hv hf)) (K.btw (K.extC hv) (K.extD hf) (K.extC hw) pvf pfw (K.angCC hv hw pvw)) (K.sup_l (K.extC hv) (K.extC hw) pvw) (K.sup_rC hv (K.extC hw) pvw) (K.hxp (K.extC hv) (K.extC hw) pvw (K.angCC hv hw pvw)) (K.sup_l (K.extD he) (K.extD hf) pef) (K.sup_rD he (K.extD hf) pef) (K.hxp' (K.extD he) (K.extD hf) pef (K.angDD he hf pef)) (K.btw' (K.extD he) (K.extD hf) (K.extC hw) pef pfw (K.angCD hw he)) (K.sup_l (K.extD he) (K.extC hw) pew) (K.sup_rD he (K.extC hw) pew) (K.hxp' (K.extD he) (K.extC hw) pew (K.angCD hw he)) (K.sup_l (K.extD hf) (K.extC hw) pfw) (K.sup_rD hf (K.extC hw) pfw) (K.hxp' (K.extD hf) (K.extC hw) pfw (K.angCD hw hf)) (tri_of_in1 G my ma ny disay ka) (tri_of_in1 G my mb ny disby kb) (tri_of_in1 G my mu ny disuy ku) (tri_of_in1 G my mv ny disvy kv) (tri_of_in1 G my mw ny diswy kw) (tri_of_in1 G my md ny disdy kd) (tri_of_in1 G my me ny disey ke) (tri_of_in1 G my mf ny disfy kf)

theorem no_parent33_DCDCDC (K : Config G a b) {u v w d e f y : Pt}
    (hu : InC G a b u)
    (hv : InC G a b v)
    (hw : InC G a b w)
    (hd : InD G a b d)
    (he : InD G a b e)
    (hf : InD G a b f)
    (pdu : Prec G a b d u)
    (pue : Prec G a b u e)
    (pev : Prec G a b e v)
    (pvf : Prec G a b v f)
    (pfw : Prec G a b f w)
    (my : G.mem y) (ny : G.Pos G.O y (G.R y))
    (ka : G.In1 y a)
    (kb : G.In1 y b)
    (ku : G.In1 y u)
    (kv : G.In1 y v)
    (kw : G.In1 y w)
    (kd : G.In1 y d)
    (ke : G.In1 y e)
    (kf : G.In1 y f) : False := by
  have pde := K.prec_trans (K.extD hd) (K.extC hu) (K.extD he) pdu pue
  have puv := K.prec_trans (K.extC hu) (K.extD he) (K.extC hv) pue pev
  have pef := K.prec_trans (K.extD he) (K.extC hv) (K.extD hf) pev pvf
  have pvw := K.prec_trans (K.extC hv) (K.extD hf) (K.extC hw) pvf pfw
  have pdv := K.prec_trans (K.extD hd) (K.extC hu) (K.extC hv) pdu puv
  have puf := K.prec_trans (K.extC hu) (K.extD he) (K.extD hf) pue pef
  have pew := K.prec_trans (K.extD he) (K.extC hv) (K.extC hw) pev pvw
  have pdf := K.prec_trans (K.extD hd) (K.extC hu) (K.extD hf) pdu puf
  have puw := K.prec_trans (K.extC hu) (K.extD he) (K.extC hw) pue pew
  have pdw := K.prec_trans (K.extD hd) (K.extC hu) (K.extC hw) pdu puw
  have ma := K.ha
  have mb := K.hb
  have na := K.na
  have nb := K.nb
  have mu := hu.1
  have nu := K.next (K.extC hu)
  have mv := hv.1
  have nv := K.next (K.extC hv)
  have mw := hw.1
  have nw := K.next (K.extC hw)
  have md := hd.1
  have nd := K.next (K.extD hd)
  have me := he.1
  have ne := K.next (K.extD he)
  have mf := hf.1
  have nf := K.next (K.extD hf)
  have disay : Dis G.toGeo a y := K.dis_parent (Or.inl rfl) ka kb
  have disby : Dis G.toGeo b y := K.dis_parent (Or.inr (Or.inl rfl)) ka kb
  have disuy : Dis G.toGeo u y := K.dis_parent (Or.inr (Or.inr (K.extC hu))) ka kb
  have disvy : Dis G.toGeo v y := K.dis_parent (Or.inr (Or.inr (K.extC hv))) ka kb
  have diswy : Dis G.toGeo w y := K.dis_parent (Or.inr (Or.inr (K.extC hw))) ka kb
  have disdy : Dis G.toGeo d y := K.dis_parent (Or.inr (Or.inr (K.extD hd))) ka kb
  have disey : Dis G.toGeo e y := K.dis_parent (Or.inr (Or.inr (K.extD he))) ka kb
  have disfy : Dis G.toGeo f y := K.dis_parent (Or.inr (Or.inr (K.extD hf))) ka kb
  have disab := K.dis_ab
  have disau := (K.dis_a (K.extC hu)).symm
  have disbu := (K.dis_b (K.extC hu)).symm
  have disav := (K.dis_a (K.extC hv)).symm
  have disbv := (K.dis_b (K.extC hv)).symm
  have disaw := (K.dis_a (K.extC hw)).symm
  have disbw := (K.dis_b (K.extC hw)).symm
  have disad := (K.dis_a (K.extD hd)).symm
  have disbd := (K.dis_b (K.extD hd)).symm
  have disae := (K.dis_a (K.extD he)).symm
  have disbe := (K.dis_b (K.extD he)).symm
  have disaf := (K.dis_a (K.extD hf)).symm
  have disbf := (K.dis_b (K.extD hf)).symm
  have disuv := K.dis (K.extC hu) (K.extC hv) puv.1
  have disuw := K.dis (K.extC hu) (K.extC hw) puw.1
  have disud := K.dis (K.extC hu) (K.extD hd) pdu.1.symm
  have disue := K.dis (K.extC hu) (K.extD he) pue.1
  have disuf := K.dis (K.extC hu) (K.extD hf) puf.1
  have disvw := K.dis (K.extC hv) (K.extC hw) pvw.1
  have disvd := K.dis (K.extC hv) (K.extD hd) pdv.1.symm
  have disve := K.dis (K.extC hv) (K.extD he) pev.1.symm
  have disvf := K.dis (K.extC hv) (K.extD hf) pvf.1
  have diswd := K.dis (K.extC hw) (K.extD hd) pdw.1.symm
  have diswe := K.dis (K.extC hw) (K.extD he) pew.1.symm
  have diswf := K.dis (K.extC hw) (K.extD hf) pfw.1.symm
  have disde := K.dis (K.extD hd) (K.extD he) pde.1
  have disdf := K.dis (K.extD hd) (K.extD hf) pdf.1
  have disef := K.dis (K.extD he) (K.extD hf) pef.1
  exact par33_DCDCDC G ma mb mu mv mw md me mf my
    disab disau disad disae disaf disay disbu disbv disbw disbd disbe disbf disby disuv disud disuy disvy diswy disdy disey disfy
    na nb nu nv nw nd ne nf K.hab hu.2 hv.2 hw.2 hd.2 he.2 hf.2 (K.sup_l (K.extD hd) (K.extC hu) pdu) (K.sup_rD hd (K.extC hu) pdu) (K.hxp' (K.extD hd) (K.extC hu) pdu (K.angCD hu hd)) (K.btw' (K.extD hd) (K.extC hu) (K.extD he) pdu pue (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extC hu) (K.extC hv) pdu puv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extC hu) (K.extD hf) pdu puf (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extC hu) (K.extC hw) pdu puw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extD he) pde) (K.sup_rD hd (K.extD he) pde) (K.hxp' (K.extD hd) (K.extD he) pde (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extD he) (K.extC hv) pde pev (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extD he) (K.extD hf) pde pef (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extD he) (K.extC hw) pde pew (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extC hv) pdv) (K.sup_rD hd (K.extC hv) pdv) (K.hxp' (K.extD hd) (K.extC hv) pdv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extC hv) (K.extD hf) pdv pvf (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extC hv) (K.extC hw) pdv pvw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extD hf) pdf) (K.sup_rD hd (K.extD hf) pdf) (K.hxp' (K.extD hd) (K.extD hf) pdf (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extD hf) (K.extC hw) pdf pfw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extC hw) pdw) (K.sup_rD hd (K.extC hw) pdw) (K.hxp' (K.extD hd) (K.extC hw) pdw (K.angCD hw hd)) (K.sup_l (K.extC hu) (K.extD he) pue) (K.sup_rC hu (K.extD he) pue) (K.hxp (K.extC hu) (K.extD he) pue (K.angCD hu he)) (K.btw (K.extC hu) (K.extD he) (K.extC hv) pue pev (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extD he) (K.extD hf) pue pef (K.angCD hu hf)) (K.btw (K.extC hu) (K.extD he) (K.extC hw) pue pew (K.angCC hu hw puw)) (K.sup_l (K.extC hu) (K.extC hv) puv) (K.sup_rC hu (K.extC hv) puv) (K.hxp (K.extC hu) (K.extC hv) puv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extC hv) (K.extD hf) puv pvf (K.angCD hu hf)) (K.btw (K.extC hu) (K.extC hv) (K.extC hw) puv pvw (K.angCC hu hw puw)) (K.sup_l (K.extC hu) (K.extD hf) puf) (K.sup_rC hu (K.extD hf) puf) (K.hxp (K.extC hu) (K.extD hf) puf (K.angCD hu hf)) (K.btw (K.extC hu) (K.extD hf) (K.extC hw) puf pfw (K.angCC hu hw puw)) (K.sup_l (K.extC hu) (K.extC hw) puw) (K.sup_rC hu (K.extC hw) puw) (K.hxp (K.extC hu) (K.extC hw) puw (K.angCC hu hw puw)) (K.sup_l (K.extD he) (K.extC hv) pev) (K.sup_rD he (K.extC hv) pev) (K.hxp' (K.extD he) (K.extC hv) pev (K.angCD hv he)) (K.btw' (K.extD he) (K.extC hv) (K.extD hf) pev pvf (K.angDD he hf pef)) (K.btw' (K.extD he) (K.extC hv) (K.extC hw) pev pvw (K.angCD hw he)) (K.sup_l (K.extD he) (K.extD hf) pef) (K.sup_rD he (K.extD hf) pef) (K.hxp' (K.extD he) (K.extD hf) pef (K.angDD he hf pef)) (K.btw' (K.extD he) (K.extD hf) (K.extC hw) pef pfw (K.angCD hw he)) (K.sup_l (K.extD he) (K.extC hw) pew) (K.sup_rD he (K.extC hw) pew) (K.hxp' (K.extD he) (K.extC hw) pew (K.angCD hw he)) (K.sup_l (K.extC hv) (K.extD hf) pvf) (K.sup_rC hv (K.extD hf) pvf) (K.hxp (K.extC hv) (K.extD hf) pvf (K.angCD hv hf)) (K.btw (K.extC hv) (K.extD hf) (K.extC hw) pvf pfw (K.angCC hv hw pvw)) (K.sup_l (K.extC hv) (K.extC hw) pvw) (K.sup_rC hv (K.extC hw) pvw) (K.hxp (K.extC hv) (K.extC hw) pvw (K.angCC hv hw pvw)) (K.sup_l (K.extD hf) (K.extC hw) pfw) (K.sup_rD hf (K.extC hw) pfw) (K.hxp' (K.extD hf) (K.extC hw) pfw (K.angCD hw hf)) (tri_of_in1 G my ma ny disay ka) (tri_of_in1 G my mb ny disby kb) (tri_of_in1 G my mu ny disuy ku) (tri_of_in1 G my mv ny disvy kv) (tri_of_in1 G my mw ny diswy kw) (tri_of_in1 G my md ny disdy kd) (tri_of_in1 G my me ny disey ke) (tri_of_in1 G my mf ny disfy kf)

theorem no_parent33_DCDDCC (K : Config G a b) {u v w d e f y : Pt}
    (hu : InC G a b u)
    (hv : InC G a b v)
    (hw : InC G a b w)
    (hd : InD G a b d)
    (he : InD G a b e)
    (hf : InD G a b f)
    (pdu : Prec G a b d u)
    (pue : Prec G a b u e)
    (pef : Prec G a b e f)
    (pfv : Prec G a b f v)
    (pvw : Prec G a b v w)
    (my : G.mem y) (ny : G.Pos G.O y (G.R y))
    (ka : G.In1 y a)
    (kb : G.In1 y b)
    (ku : G.In1 y u)
    (kv : G.In1 y v)
    (kw : G.In1 y w)
    (kd : G.In1 y d)
    (ke : G.In1 y e)
    (kf : G.In1 y f) : False := by
  have pde := K.prec_trans (K.extD hd) (K.extC hu) (K.extD he) pdu pue
  have puf := K.prec_trans (K.extC hu) (K.extD he) (K.extD hf) pue pef
  have pev := K.prec_trans (K.extD he) (K.extD hf) (K.extC hv) pef pfv
  have pfw := K.prec_trans (K.extD hf) (K.extC hv) (K.extC hw) pfv pvw
  have pdf := K.prec_trans (K.extD hd) (K.extC hu) (K.extD hf) pdu puf
  have puv := K.prec_trans (K.extC hu) (K.extD he) (K.extC hv) pue pev
  have pew := K.prec_trans (K.extD he) (K.extD hf) (K.extC hw) pef pfw
  have pdv := K.prec_trans (K.extD hd) (K.extC hu) (K.extC hv) pdu puv
  have puw := K.prec_trans (K.extC hu) (K.extD he) (K.extC hw) pue pew
  have pdw := K.prec_trans (K.extD hd) (K.extC hu) (K.extC hw) pdu puw
  have ma := K.ha
  have mb := K.hb
  have na := K.na
  have nb := K.nb
  have mu := hu.1
  have nu := K.next (K.extC hu)
  have mv := hv.1
  have nv := K.next (K.extC hv)
  have mw := hw.1
  have nw := K.next (K.extC hw)
  have md := hd.1
  have nd := K.next (K.extD hd)
  have me := he.1
  have ne := K.next (K.extD he)
  have mf := hf.1
  have nf := K.next (K.extD hf)
  have disay : Dis G.toGeo a y := K.dis_parent (Or.inl rfl) ka kb
  have disby : Dis G.toGeo b y := K.dis_parent (Or.inr (Or.inl rfl)) ka kb
  have disuy : Dis G.toGeo u y := K.dis_parent (Or.inr (Or.inr (K.extC hu))) ka kb
  have disvy : Dis G.toGeo v y := K.dis_parent (Or.inr (Or.inr (K.extC hv))) ka kb
  have diswy : Dis G.toGeo w y := K.dis_parent (Or.inr (Or.inr (K.extC hw))) ka kb
  have disdy : Dis G.toGeo d y := K.dis_parent (Or.inr (Or.inr (K.extD hd))) ka kb
  have disey : Dis G.toGeo e y := K.dis_parent (Or.inr (Or.inr (K.extD he))) ka kb
  have disfy : Dis G.toGeo f y := K.dis_parent (Or.inr (Or.inr (K.extD hf))) ka kb
  have disab := K.dis_ab
  have disau := (K.dis_a (K.extC hu)).symm
  have disbu := (K.dis_b (K.extC hu)).symm
  have disav := (K.dis_a (K.extC hv)).symm
  have disbv := (K.dis_b (K.extC hv)).symm
  have disaw := (K.dis_a (K.extC hw)).symm
  have disbw := (K.dis_b (K.extC hw)).symm
  have disad := (K.dis_a (K.extD hd)).symm
  have disbd := (K.dis_b (K.extD hd)).symm
  have disae := (K.dis_a (K.extD he)).symm
  have disbe := (K.dis_b (K.extD he)).symm
  have disaf := (K.dis_a (K.extD hf)).symm
  have disbf := (K.dis_b (K.extD hf)).symm
  have disuv := K.dis (K.extC hu) (K.extC hv) puv.1
  have disuw := K.dis (K.extC hu) (K.extC hw) puw.1
  have disud := K.dis (K.extC hu) (K.extD hd) pdu.1.symm
  have disue := K.dis (K.extC hu) (K.extD he) pue.1
  have disuf := K.dis (K.extC hu) (K.extD hf) puf.1
  have disvw := K.dis (K.extC hv) (K.extC hw) pvw.1
  have disvd := K.dis (K.extC hv) (K.extD hd) pdv.1.symm
  have disve := K.dis (K.extC hv) (K.extD he) pev.1.symm
  have disvf := K.dis (K.extC hv) (K.extD hf) pfv.1.symm
  have diswd := K.dis (K.extC hw) (K.extD hd) pdw.1.symm
  have diswe := K.dis (K.extC hw) (K.extD he) pew.1.symm
  have diswf := K.dis (K.extC hw) (K.extD hf) pfw.1.symm
  have disde := K.dis (K.extD hd) (K.extD he) pde.1
  have disdf := K.dis (K.extD hd) (K.extD hf) pdf.1
  have disef := K.dis (K.extD he) (K.extD hf) pef.1
  exact par33_DCDDCC G ma mb mu mv mw md me mf my
    disab disau disad disae disaf disay disbu disbv disbw disbd disbe disby disuv disud disuy disvw disvy diswy disdy disey disfy
    na nb nu nv nw nd ne nf K.hab hu.2 hv.2 hw.2 hd.2 he.2 hf.2 (K.sup_l (K.extD hd) (K.extC hu) pdu) (K.sup_rD hd (K.extC hu) pdu) (K.hxp' (K.extD hd) (K.extC hu) pdu (K.angCD hu hd)) (K.btw' (K.extD hd) (K.extC hu) (K.extD he) pdu pue (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extC hu) (K.extD hf) pdu puf (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extC hu) (K.extC hv) pdu puv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extC hu) (K.extC hw) pdu puw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extD he) pde) (K.sup_rD hd (K.extD he) pde) (K.hxp' (K.extD hd) (K.extD he) pde (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extD he) (K.extD hf) pde pef (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extD he) (K.extC hv) pde pev (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extD he) (K.extC hw) pde pew (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extD hf) pdf) (K.sup_rD hd (K.extD hf) pdf) (K.hxp' (K.extD hd) (K.extD hf) pdf (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extD hf) (K.extC hv) pdf pfv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extD hf) (K.extC hw) pdf pfw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extC hv) pdv) (K.sup_rD hd (K.extC hv) pdv) (K.hxp' (K.extD hd) (K.extC hv) pdv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extC hv) (K.extC hw) pdv pvw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extC hw) pdw) (K.sup_rD hd (K.extC hw) pdw) (K.hxp' (K.extD hd) (K.extC hw) pdw (K.angCD hw hd)) (K.sup_l (K.extC hu) (K.extD he) pue) (K.sup_rC hu (K.extD he) pue) (K.hxp (K.extC hu) (K.extD he) pue (K.angCD hu he)) (K.btw (K.extC hu) (K.extD he) (K.extD hf) pue pef (K.angCD hu hf)) (K.btw (K.extC hu) (K.extD he) (K.extC hv) pue pev (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extD he) (K.extC hw) pue pew (K.angCC hu hw puw)) (K.sup_l (K.extC hu) (K.extD hf) puf) (K.sup_rC hu (K.extD hf) puf) (K.hxp (K.extC hu) (K.extD hf) puf (K.angCD hu hf)) (K.btw (K.extC hu) (K.extD hf) (K.extC hv) puf pfv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extD hf) (K.extC hw) puf pfw (K.angCC hu hw puw)) (K.sup_l (K.extC hu) (K.extC hv) puv) (K.sup_rC hu (K.extC hv) puv) (K.hxp (K.extC hu) (K.extC hv) puv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extC hv) (K.extC hw) puv pvw (K.angCC hu hw puw)) (K.sup_l (K.extC hu) (K.extC hw) puw) (K.sup_rC hu (K.extC hw) puw) (K.hxp (K.extC hu) (K.extC hw) puw (K.angCC hu hw puw)) (K.sup_l (K.extD he) (K.extD hf) pef) (K.sup_rD he (K.extD hf) pef) (K.hxp' (K.extD he) (K.extD hf) pef (K.angDD he hf pef)) (K.btw' (K.extD he) (K.extD hf) (K.extC hv) pef pfv (K.angCD hv he)) (K.btw' (K.extD he) (K.extD hf) (K.extC hw) pef pfw (K.angCD hw he)) (K.sup_l (K.extD he) (K.extC hv) pev) (K.sup_rD he (K.extC hv) pev) (K.hxp' (K.extD he) (K.extC hv) pev (K.angCD hv he)) (K.btw' (K.extD he) (K.extC hv) (K.extC hw) pev pvw (K.angCD hw he)) (K.sup_l (K.extD he) (K.extC hw) pew) (K.sup_rD he (K.extC hw) pew) (K.hxp' (K.extD he) (K.extC hw) pew (K.angCD hw he)) (K.sup_l (K.extD hf) (K.extC hv) pfv) (K.sup_rD hf (K.extC hv) pfv) (K.hxp' (K.extD hf) (K.extC hv) pfv (K.angCD hv hf)) (K.sup_l (K.extD hf) (K.extC hw) pfw) (K.sup_rD hf (K.extC hw) pfw) (K.hxp' (K.extD hf) (K.extC hw) pfw (K.angCD hw hf)) (K.sup_l (K.extC hv) (K.extC hw) pvw) (K.sup_rC hv (K.extC hw) pvw) (K.hxp (K.extC hv) (K.extC hw) pvw (K.angCC hv hw pvw)) (tri_of_in1 G my ma ny disay ka) (tri_of_in1 G my mb ny disby kb) (tri_of_in1 G my mu ny disuy ku) (tri_of_in1 G my mv ny disvy kv) (tri_of_in1 G my mw ny diswy kw) (tri_of_in1 G my md ny disdy kd) (tri_of_in1 G my me ny disey ke) (tri_of_in1 G my mf ny disfy kf)

theorem no_parent33_DDCCDC (K : Config G a b) {u v w d e f y : Pt}
    (hu : InC G a b u)
    (hv : InC G a b v)
    (hw : InC G a b w)
    (hd : InD G a b d)
    (he : InD G a b e)
    (hf : InD G a b f)
    (pde : Prec G a b d e)
    (peu : Prec G a b e u)
    (puv : Prec G a b u v)
    (pvf : Prec G a b v f)
    (pfw : Prec G a b f w)
    (my : G.mem y) (ny : G.Pos G.O y (G.R y))
    (ka : G.In1 y a)
    (kb : G.In1 y b)
    (ku : G.In1 y u)
    (kv : G.In1 y v)
    (kw : G.In1 y w)
    (kd : G.In1 y d)
    (ke : G.In1 y e)
    (kf : G.In1 y f) : False := by
  have pdu := K.prec_trans (K.extD hd) (K.extD he) (K.extC hu) pde peu
  have pev := K.prec_trans (K.extD he) (K.extC hu) (K.extC hv) peu puv
  have puf := K.prec_trans (K.extC hu) (K.extC hv) (K.extD hf) puv pvf
  have pvw := K.prec_trans (K.extC hv) (K.extD hf) (K.extC hw) pvf pfw
  have pdv := K.prec_trans (K.extD hd) (K.extD he) (K.extC hv) pde pev
  have pef := K.prec_trans (K.extD he) (K.extC hu) (K.extD hf) peu puf
  have puw := K.prec_trans (K.extC hu) (K.extC hv) (K.extC hw) puv pvw
  have pdf := K.prec_trans (K.extD hd) (K.extD he) (K.extD hf) pde pef
  have pew := K.prec_trans (K.extD he) (K.extC hu) (K.extC hw) peu puw
  have pdw := K.prec_trans (K.extD hd) (K.extD he) (K.extC hw) pde pew
  have ma := K.ha
  have mb := K.hb
  have na := K.na
  have nb := K.nb
  have mu := hu.1
  have nu := K.next (K.extC hu)
  have mv := hv.1
  have nv := K.next (K.extC hv)
  have mw := hw.1
  have nw := K.next (K.extC hw)
  have md := hd.1
  have nd := K.next (K.extD hd)
  have me := he.1
  have ne := K.next (K.extD he)
  have mf := hf.1
  have nf := K.next (K.extD hf)
  have disay : Dis G.toGeo a y := K.dis_parent (Or.inl rfl) ka kb
  have disby : Dis G.toGeo b y := K.dis_parent (Or.inr (Or.inl rfl)) ka kb
  have disuy : Dis G.toGeo u y := K.dis_parent (Or.inr (Or.inr (K.extC hu))) ka kb
  have disvy : Dis G.toGeo v y := K.dis_parent (Or.inr (Or.inr (K.extC hv))) ka kb
  have diswy : Dis G.toGeo w y := K.dis_parent (Or.inr (Or.inr (K.extC hw))) ka kb
  have disdy : Dis G.toGeo d y := K.dis_parent (Or.inr (Or.inr (K.extD hd))) ka kb
  have disey : Dis G.toGeo e y := K.dis_parent (Or.inr (Or.inr (K.extD he))) ka kb
  have disfy : Dis G.toGeo f y := K.dis_parent (Or.inr (Or.inr (K.extD hf))) ka kb
  have disab := K.dis_ab
  have disau := (K.dis_a (K.extC hu)).symm
  have disbu := (K.dis_b (K.extC hu)).symm
  have disav := (K.dis_a (K.extC hv)).symm
  have disbv := (K.dis_b (K.extC hv)).symm
  have disaw := (K.dis_a (K.extC hw)).symm
  have disbw := (K.dis_b (K.extC hw)).symm
  have disad := (K.dis_a (K.extD hd)).symm
  have disbd := (K.dis_b (K.extD hd)).symm
  have disae := (K.dis_a (K.extD he)).symm
  have disbe := (K.dis_b (K.extD he)).symm
  have disaf := (K.dis_a (K.extD hf)).symm
  have disbf := (K.dis_b (K.extD hf)).symm
  have disuv := K.dis (K.extC hu) (K.extC hv) puv.1
  have disuw := K.dis (K.extC hu) (K.extC hw) puw.1
  have disud := K.dis (K.extC hu) (K.extD hd) pdu.1.symm
  have disue := K.dis (K.extC hu) (K.extD he) peu.1.symm
  have disuf := K.dis (K.extC hu) (K.extD hf) puf.1
  have disvw := K.dis (K.extC hv) (K.extC hw) pvw.1
  have disvd := K.dis (K.extC hv) (K.extD hd) pdv.1.symm
  have disve := K.dis (K.extC hv) (K.extD he) pev.1.symm
  have disvf := K.dis (K.extC hv) (K.extD hf) pvf.1
  have diswd := K.dis (K.extC hw) (K.extD hd) pdw.1.symm
  have diswe := K.dis (K.extC hw) (K.extD he) pew.1.symm
  have diswf := K.dis (K.extC hw) (K.extD hf) pfw.1.symm
  have disde := K.dis (K.extD hd) (K.extD he) pde.1
  have disdf := K.dis (K.extD hd) (K.extD hf) pdf.1
  have disef := K.dis (K.extD he) (K.extD hf) pef.1
  exact par33_DDCCDC G ma mb mu mv mw md me mf my
    disab disau disad disae disaf disay disbu disbv disbw disbd disbe disbf disby disuv disud disuy disvy diswy disde disdy disey disfy
    na nb nu nv nw nd ne nf K.hab hu.2 hv.2 hw.2 hd.2 he.2 hf.2 (K.sup_l (K.extD hd) (K.extD he) pde) (K.sup_rD hd (K.extD he) pde) (K.hxp' (K.extD hd) (K.extD he) pde (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extD he) (K.extC hu) pde peu (K.angCD hu hd)) (K.btw' (K.extD hd) (K.extD he) (K.extC hv) pde pev (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extD he) (K.extD hf) pde pef (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extD he) (K.extC hw) pde pew (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extC hu) pdu) (K.sup_rD hd (K.extC hu) pdu) (K.hxp' (K.extD hd) (K.extC hu) pdu (K.angCD hu hd)) (K.btw' (K.extD hd) (K.extC hu) (K.extC hv) pdu puv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extC hu) (K.extD hf) pdu puf (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extC hu) (K.extC hw) pdu puw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extC hv) pdv) (K.sup_rD hd (K.extC hv) pdv) (K.hxp' (K.extD hd) (K.extC hv) pdv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extC hv) (K.extD hf) pdv pvf (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extC hv) (K.extC hw) pdv pvw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extD hf) pdf) (K.sup_rD hd (K.extD hf) pdf) (K.hxp' (K.extD hd) (K.extD hf) pdf (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extD hf) (K.extC hw) pdf pfw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extC hw) pdw) (K.sup_rD hd (K.extC hw) pdw) (K.hxp' (K.extD hd) (K.extC hw) pdw (K.angCD hw hd)) (K.sup_l (K.extD he) (K.extC hu) peu) (K.sup_rD he (K.extC hu) peu) (K.hxp' (K.extD he) (K.extC hu) peu (K.angCD hu he)) (K.btw' (K.extD he) (K.extC hu) (K.extC hv) peu puv (K.angCD hv he)) (K.btw' (K.extD he) (K.extC hu) (K.extD hf) peu puf (K.angDD he hf pef)) (K.btw' (K.extD he) (K.extC hu) (K.extC hw) peu puw (K.angCD hw he)) (K.sup_l (K.extD he) (K.extC hv) pev) (K.sup_rD he (K.extC hv) pev) (K.hxp' (K.extD he) (K.extC hv) pev (K.angCD hv he)) (K.sup_l (K.extD he) (K.extD hf) pef) (K.sup_rD he (K.extD hf) pef) (K.hxp' (K.extD he) (K.extD hf) pef (K.angDD he hf pef)) (K.btw' (K.extD he) (K.extD hf) (K.extC hw) pef pfw (K.angCD hw he)) (K.sup_l (K.extD he) (K.extC hw) pew) (K.sup_rD he (K.extC hw) pew) (K.hxp' (K.extD he) (K.extC hw) pew (K.angCD hw he)) (K.sup_l (K.extC hu) (K.extC hv) puv) (K.sup_rC hu (K.extC hv) puv) (K.hxp (K.extC hu) (K.extC hv) puv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extC hv) (K.extD hf) puv pvf (K.angCD hu hf)) (K.btw (K.extC hu) (K.extC hv) (K.extC hw) puv pvw (K.angCC hu hw puw)) (K.sup_l (K.extC hu) (K.extD hf) puf) (K.sup_rC hu (K.extD hf) puf) (K.hxp (K.extC hu) (K.extD hf) puf (K.angCD hu hf)) (K.btw (K.extC hu) (K.extD hf) (K.extC hw) puf pfw (K.angCC hu hw puw)) (K.sup_l (K.extC hu) (K.extC hw) puw) (K.sup_rC hu (K.extC hw) puw) (K.hxp (K.extC hu) (K.extC hw) puw (K.angCC hu hw puw)) (K.sup_l (K.extC hv) (K.extD hf) pvf) (K.sup_rC hv (K.extD hf) pvf) (K.hxp (K.extC hv) (K.extD hf) pvf (K.angCD hv hf)) (K.btw (K.extC hv) (K.extD hf) (K.extC hw) pvf pfw (K.angCC hv hw pvw)) (K.sup_l (K.extC hv) (K.extC hw) pvw) (K.sup_rC hv (K.extC hw) pvw) (K.hxp (K.extC hv) (K.extC hw) pvw (K.angCC hv hw pvw)) (K.sup_l (K.extD hf) (K.extC hw) pfw) (K.sup_rD hf (K.extC hw) pfw) (K.hxp' (K.extD hf) (K.extC hw) pfw (K.angCD hw hf)) (tri_of_in1 G my ma ny disay ka) (tri_of_in1 G my mb ny disby kb) (tri_of_in1 G my mu ny disuy ku) (tri_of_in1 G my mv ny disvy kv) (tri_of_in1 G my mw ny diswy kw) (tri_of_in1 G my md ny disdy kd) (tri_of_in1 G my me ny disey ke) (tri_of_in1 G my mf ny disfy kf)

theorem no_parent33_DDCDCC (K : Config G a b) {u v w d e f y : Pt}
    (hu : InC G a b u)
    (hv : InC G a b v)
    (hw : InC G a b w)
    (hd : InD G a b d)
    (he : InD G a b e)
    (hf : InD G a b f)
    (pde : Prec G a b d e)
    (peu : Prec G a b e u)
    (puf : Prec G a b u f)
    (pfv : Prec G a b f v)
    (pvw : Prec G a b v w)
    (my : G.mem y) (ny : G.Pos G.O y (G.R y))
    (ka : G.In1 y a)
    (kb : G.In1 y b)
    (ku : G.In1 y u)
    (kv : G.In1 y v)
    (kw : G.In1 y w)
    (kd : G.In1 y d)
    (ke : G.In1 y e)
    (kf : G.In1 y f) : False := by
  have pdu := K.prec_trans (K.extD hd) (K.extD he) (K.extC hu) pde peu
  have pef := K.prec_trans (K.extD he) (K.extC hu) (K.extD hf) peu puf
  have puv := K.prec_trans (K.extC hu) (K.extD hf) (K.extC hv) puf pfv
  have pfw := K.prec_trans (K.extD hf) (K.extC hv) (K.extC hw) pfv pvw
  have pdf := K.prec_trans (K.extD hd) (K.extD he) (K.extD hf) pde pef
  have pev := K.prec_trans (K.extD he) (K.extC hu) (K.extC hv) peu puv
  have puw := K.prec_trans (K.extC hu) (K.extD hf) (K.extC hw) puf pfw
  have pdv := K.prec_trans (K.extD hd) (K.extD he) (K.extC hv) pde pev
  have pew := K.prec_trans (K.extD he) (K.extC hu) (K.extC hw) peu puw
  have pdw := K.prec_trans (K.extD hd) (K.extD he) (K.extC hw) pde pew
  have ma := K.ha
  have mb := K.hb
  have na := K.na
  have nb := K.nb
  have mu := hu.1
  have nu := K.next (K.extC hu)
  have mv := hv.1
  have nv := K.next (K.extC hv)
  have mw := hw.1
  have nw := K.next (K.extC hw)
  have md := hd.1
  have nd := K.next (K.extD hd)
  have me := he.1
  have ne := K.next (K.extD he)
  have mf := hf.1
  have nf := K.next (K.extD hf)
  have disay : Dis G.toGeo a y := K.dis_parent (Or.inl rfl) ka kb
  have disby : Dis G.toGeo b y := K.dis_parent (Or.inr (Or.inl rfl)) ka kb
  have disuy : Dis G.toGeo u y := K.dis_parent (Or.inr (Or.inr (K.extC hu))) ka kb
  have disvy : Dis G.toGeo v y := K.dis_parent (Or.inr (Or.inr (K.extC hv))) ka kb
  have diswy : Dis G.toGeo w y := K.dis_parent (Or.inr (Or.inr (K.extC hw))) ka kb
  have disdy : Dis G.toGeo d y := K.dis_parent (Or.inr (Or.inr (K.extD hd))) ka kb
  have disey : Dis G.toGeo e y := K.dis_parent (Or.inr (Or.inr (K.extD he))) ka kb
  have disfy : Dis G.toGeo f y := K.dis_parent (Or.inr (Or.inr (K.extD hf))) ka kb
  have disab := K.dis_ab
  have disau := (K.dis_a (K.extC hu)).symm
  have disbu := (K.dis_b (K.extC hu)).symm
  have disav := (K.dis_a (K.extC hv)).symm
  have disbv := (K.dis_b (K.extC hv)).symm
  have disaw := (K.dis_a (K.extC hw)).symm
  have disbw := (K.dis_b (K.extC hw)).symm
  have disad := (K.dis_a (K.extD hd)).symm
  have disbd := (K.dis_b (K.extD hd)).symm
  have disae := (K.dis_a (K.extD he)).symm
  have disbe := (K.dis_b (K.extD he)).symm
  have disaf := (K.dis_a (K.extD hf)).symm
  have disbf := (K.dis_b (K.extD hf)).symm
  have disuv := K.dis (K.extC hu) (K.extC hv) puv.1
  have disuw := K.dis (K.extC hu) (K.extC hw) puw.1
  have disud := K.dis (K.extC hu) (K.extD hd) pdu.1.symm
  have disue := K.dis (K.extC hu) (K.extD he) peu.1.symm
  have disuf := K.dis (K.extC hu) (K.extD hf) puf.1
  have disvw := K.dis (K.extC hv) (K.extC hw) pvw.1
  have disvd := K.dis (K.extC hv) (K.extD hd) pdv.1.symm
  have disve := K.dis (K.extC hv) (K.extD he) pev.1.symm
  have disvf := K.dis (K.extC hv) (K.extD hf) pfv.1.symm
  have diswd := K.dis (K.extC hw) (K.extD hd) pdw.1.symm
  have diswe := K.dis (K.extC hw) (K.extD he) pew.1.symm
  have diswf := K.dis (K.extC hw) (K.extD hf) pfw.1.symm
  have disde := K.dis (K.extD hd) (K.extD he) pde.1
  have disdf := K.dis (K.extD hd) (K.extD hf) pdf.1
  have disef := K.dis (K.extD he) (K.extD hf) pef.1
  exact par33_DDCDCC G ma mb mu mv mw md me mf my
    disab disau disad disae disaf disay disbu disbv disbw disbd disbe disbf disby disuv disud disuy disvw disvy diswy disde disdy disey disfy
    na nb nu nv nw nd ne nf K.hab hu.2 hv.2 hw.2 hd.2 he.2 hf.2 (K.sup_l (K.extD hd) (K.extD he) pde) (K.sup_rD hd (K.extD he) pde) (K.hxp' (K.extD hd) (K.extD he) pde (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extD he) (K.extC hu) pde peu (K.angCD hu hd)) (K.btw' (K.extD hd) (K.extD he) (K.extD hf) pde pef (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extD he) (K.extC hv) pde pev (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extD he) (K.extC hw) pde pew (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extC hu) pdu) (K.sup_rD hd (K.extC hu) pdu) (K.hxp' (K.extD hd) (K.extC hu) pdu (K.angCD hu hd)) (K.btw' (K.extD hd) (K.extC hu) (K.extD hf) pdu puf (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extC hu) (K.extC hv) pdu puv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extC hu) (K.extC hw) pdu puw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extD hf) pdf) (K.sup_rD hd (K.extD hf) pdf) (K.hxp' (K.extD hd) (K.extD hf) pdf (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extD hf) (K.extC hv) pdf pfv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extD hf) (K.extC hw) pdf pfw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extC hv) pdv) (K.sup_rD hd (K.extC hv) pdv) (K.hxp' (K.extD hd) (K.extC hv) pdv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extC hv) (K.extC hw) pdv pvw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extC hw) pdw) (K.sup_rD hd (K.extC hw) pdw) (K.hxp' (K.extD hd) (K.extC hw) pdw (K.angCD hw hd)) (K.sup_l (K.extD he) (K.extC hu) peu) (K.sup_rD he (K.extC hu) peu) (K.hxp' (K.extD he) (K.extC hu) peu (K.angCD hu he)) (K.btw' (K.extD he) (K.extC hu) (K.extD hf) peu puf (K.angDD he hf pef)) (K.btw' (K.extD he) (K.extC hu) (K.extC hv) peu puv (K.angCD hv he)) (K.btw' (K.extD he) (K.extC hu) (K.extC hw) peu puw (K.angCD hw he)) (K.sup_l (K.extD he) (K.extD hf) pef) (K.sup_rD he (K.extD hf) pef) (K.hxp' (K.extD he) (K.extD hf) pef (K.angDD he hf pef)) (K.btw' (K.extD he) (K.extD hf) (K.extC hv) pef pfv (K.angCD hv he)) (K.btw' (K.extD he) (K.extD hf) (K.extC hw) pef pfw (K.angCD hw he)) (K.sup_l (K.extD he) (K.extC hv) pev) (K.sup_rD he (K.extC hv) pev) (K.hxp' (K.extD he) (K.extC hv) pev (K.angCD hv he)) (K.sup_l (K.extD he) (K.extC hw) pew) (K.sup_rD he (K.extC hw) pew) (K.hxp' (K.extD he) (K.extC hw) pew (K.angCD hw he)) (K.sup_l (K.extC hu) (K.extD hf) puf) (K.sup_rC hu (K.extD hf) puf) (K.hxp (K.extC hu) (K.extD hf) puf (K.angCD hu hf)) (K.btw (K.extC hu) (K.extD hf) (K.extC hv) puf pfv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extD hf) (K.extC hw) puf pfw (K.angCC hu hw puw)) (K.sup_l (K.extC hu) (K.extC hv) puv) (K.sup_rC hu (K.extC hv) puv) (K.hxp (K.extC hu) (K.extC hv) puv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extC hv) (K.extC hw) puv pvw (K.angCC hu hw puw)) (K.sup_l (K.extC hu) (K.extC hw) puw) (K.sup_rC hu (K.extC hw) puw) (K.hxp (K.extC hu) (K.extC hw) puw (K.angCC hu hw puw)) (K.sup_l (K.extD hf) (K.extC hv) pfv) (K.sup_rD hf (K.extC hv) pfv) (K.hxp' (K.extD hf) (K.extC hv) pfv (K.angCD hv hf)) (K.btw' (K.extD hf) (K.extC hv) (K.extC hw) pfv pvw (K.angCD hw hf)) (K.sup_l (K.extD hf) (K.extC hw) pfw) (K.sup_rD hf (K.extC hw) pfw) (K.hxp' (K.extD hf) (K.extC hw) pfw (K.angCD hw hf)) (K.sup_l (K.extC hv) (K.extC hw) pvw) (K.sup_rC hv (K.extC hw) pvw) (K.hxp (K.extC hv) (K.extC hw) pvw (K.angCC hv hw pvw)) (tri_of_in1 G my ma ny disay ka) (tri_of_in1 G my mb ny disby kb) (tri_of_in1 G my mu ny disuy ku) (tri_of_in1 G my mv ny disvy kv) (tri_of_in1 G my mw ny diswy kw) (tri_of_in1 G my md ny disdy kd) (tri_of_in1 G my me ny disey ke) (tri_of_in1 G my mf ny disfy kf)

theorem no_parent33_DDDCCC (K : Config G a b) {u v w d e f y : Pt}
    (hu : InC G a b u)
    (hv : InC G a b v)
    (hw : InC G a b w)
    (hd : InD G a b d)
    (he : InD G a b e)
    (hf : InD G a b f)
    (pde : Prec G a b d e)
    (pef : Prec G a b e f)
    (pfu : Prec G a b f u)
    (puv : Prec G a b u v)
    (pvw : Prec G a b v w)
    (my : G.mem y) (ny : G.Pos G.O y (G.R y))
    (ka : G.In1 y a)
    (kb : G.In1 y b)
    (ku : G.In1 y u)
    (kv : G.In1 y v)
    (kw : G.In1 y w)
    (kd : G.In1 y d)
    (ke : G.In1 y e)
    (kf : G.In1 y f) : False := by
  have pdf := K.prec_trans (K.extD hd) (K.extD he) (K.extD hf) pde pef
  have peu := K.prec_trans (K.extD he) (K.extD hf) (K.extC hu) pef pfu
  have pfv := K.prec_trans (K.extD hf) (K.extC hu) (K.extC hv) pfu puv
  have puw := K.prec_trans (K.extC hu) (K.extC hv) (K.extC hw) puv pvw
  have pdu := K.prec_trans (K.extD hd) (K.extD he) (K.extC hu) pde peu
  have pev := K.prec_trans (K.extD he) (K.extD hf) (K.extC hv) pef pfv
  have pfw := K.prec_trans (K.extD hf) (K.extC hu) (K.extC hw) pfu puw
  have pdv := K.prec_trans (K.extD hd) (K.extD he) (K.extC hv) pde pev
  have pew := K.prec_trans (K.extD he) (K.extD hf) (K.extC hw) pef pfw
  have pdw := K.prec_trans (K.extD hd) (K.extD he) (K.extC hw) pde pew
  have ma := K.ha
  have mb := K.hb
  have na := K.na
  have nb := K.nb
  have mu := hu.1
  have nu := K.next (K.extC hu)
  have mv := hv.1
  have nv := K.next (K.extC hv)
  have mw := hw.1
  have nw := K.next (K.extC hw)
  have md := hd.1
  have nd := K.next (K.extD hd)
  have me := he.1
  have ne := K.next (K.extD he)
  have mf := hf.1
  have nf := K.next (K.extD hf)
  have disay : Dis G.toGeo a y := K.dis_parent (Or.inl rfl) ka kb
  have disby : Dis G.toGeo b y := K.dis_parent (Or.inr (Or.inl rfl)) ka kb
  have disuy : Dis G.toGeo u y := K.dis_parent (Or.inr (Or.inr (K.extC hu))) ka kb
  have disvy : Dis G.toGeo v y := K.dis_parent (Or.inr (Or.inr (K.extC hv))) ka kb
  have diswy : Dis G.toGeo w y := K.dis_parent (Or.inr (Or.inr (K.extC hw))) ka kb
  have disdy : Dis G.toGeo d y := K.dis_parent (Or.inr (Or.inr (K.extD hd))) ka kb
  have disey : Dis G.toGeo e y := K.dis_parent (Or.inr (Or.inr (K.extD he))) ka kb
  have disfy : Dis G.toGeo f y := K.dis_parent (Or.inr (Or.inr (K.extD hf))) ka kb
  have disab := K.dis_ab
  have disau := (K.dis_a (K.extC hu)).symm
  have disbu := (K.dis_b (K.extC hu)).symm
  have disav := (K.dis_a (K.extC hv)).symm
  have disbv := (K.dis_b (K.extC hv)).symm
  have disaw := (K.dis_a (K.extC hw)).symm
  have disbw := (K.dis_b (K.extC hw)).symm
  have disad := (K.dis_a (K.extD hd)).symm
  have disbd := (K.dis_b (K.extD hd)).symm
  have disae := (K.dis_a (K.extD he)).symm
  have disbe := (K.dis_b (K.extD he)).symm
  have disaf := (K.dis_a (K.extD hf)).symm
  have disbf := (K.dis_b (K.extD hf)).symm
  have disuv := K.dis (K.extC hu) (K.extC hv) puv.1
  have disuw := K.dis (K.extC hu) (K.extC hw) puw.1
  have disud := K.dis (K.extC hu) (K.extD hd) pdu.1.symm
  have disue := K.dis (K.extC hu) (K.extD he) peu.1.symm
  have disuf := K.dis (K.extC hu) (K.extD hf) pfu.1.symm
  have disvw := K.dis (K.extC hv) (K.extC hw) pvw.1
  have disvd := K.dis (K.extC hv) (K.extD hd) pdv.1.symm
  have disve := K.dis (K.extC hv) (K.extD he) pev.1.symm
  have disvf := K.dis (K.extC hv) (K.extD hf) pfv.1.symm
  have diswd := K.dis (K.extC hw) (K.extD hd) pdw.1.symm
  have diswe := K.dis (K.extC hw) (K.extD he) pew.1.symm
  have diswf := K.dis (K.extC hw) (K.extD hf) pfw.1.symm
  have disde := K.dis (K.extD hd) (K.extD he) pde.1
  have disdf := K.dis (K.extD hd) (K.extD hf) pdf.1
  have disef := K.dis (K.extD he) (K.extD hf) pef.1
  exact par33_DDDCCC G ma mb mu mv mw md me mf my
    disab disau disad disae disaf disay disbu disbv disbw disbd disbe disbf disby disuv disuw disud disuy disvw disvy diswy disde disdy disey disfy
    na nb nu nv nw nd ne nf K.hab hu.2 hv.2 hw.2 hd.2 he.2 hf.2 (K.sup_l (K.extD hd) (K.extD he) pde) (K.sup_rD hd (K.extD he) pde) (K.hxp' (K.extD hd) (K.extD he) pde (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extD he) (K.extD hf) pde pef (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extD he) (K.extC hu) pde peu (K.angCD hu hd)) (K.btw' (K.extD hd) (K.extD he) (K.extC hv) pde pev (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extD he) (K.extC hw) pde pew (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extD hf) pdf) (K.sup_rD hd (K.extD hf) pdf) (K.hxp' (K.extD hd) (K.extD hf) pdf (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extD hf) (K.extC hu) pdf pfu (K.angCD hu hd)) (K.btw' (K.extD hd) (K.extD hf) (K.extC hv) pdf pfv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extD hf) (K.extC hw) pdf pfw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extC hu) pdu) (K.sup_rD hd (K.extC hu) pdu) (K.hxp' (K.extD hd) (K.extC hu) pdu (K.angCD hu hd)) (K.btw' (K.extD hd) (K.extC hu) (K.extC hv) pdu puv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extC hu) (K.extC hw) pdu puw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extC hv) pdv) (K.sup_rD hd (K.extC hv) pdv) (K.hxp' (K.extD hd) (K.extC hv) pdv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extC hv) (K.extC hw) pdv pvw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extC hw) pdw) (K.sup_rD hd (K.extC hw) pdw) (K.hxp' (K.extD hd) (K.extC hw) pdw (K.angCD hw hd)) (K.sup_l (K.extD he) (K.extD hf) pef) (K.sup_rD he (K.extD hf) pef) (K.hxp' (K.extD he) (K.extD hf) pef (K.angDD he hf pef)) (K.btw' (K.extD he) (K.extD hf) (K.extC hu) pef pfu (K.angCD hu he)) (K.btw' (K.extD he) (K.extD hf) (K.extC hv) pef pfv (K.angCD hv he)) (K.btw' (K.extD he) (K.extD hf) (K.extC hw) pef pfw (K.angCD hw he)) (K.sup_l (K.extD he) (K.extC hu) peu) (K.sup_rD he (K.extC hu) peu) (K.hxp' (K.extD he) (K.extC hu) peu (K.angCD hu he)) (K.btw' (K.extD he) (K.extC hu) (K.extC hv) peu puv (K.angCD hv he)) (K.btw' (K.extD he) (K.extC hu) (K.extC hw) peu puw (K.angCD hw he)) (K.sup_l (K.extD he) (K.extC hv) pev) (K.sup_rD he (K.extC hv) pev) (K.hxp' (K.extD he) (K.extC hv) pev (K.angCD hv he)) (K.sup_l (K.extD he) (K.extC hw) pew) (K.sup_rD he (K.extC hw) pew) (K.hxp' (K.extD he) (K.extC hw) pew (K.angCD hw he)) (K.sup_l (K.extD hf) (K.extC hu) pfu) (K.sup_rD hf (K.extC hu) pfu) (K.hxp' (K.extD hf) (K.extC hu) pfu (K.angCD hu hf)) (K.btw' (K.extD hf) (K.extC hu) (K.extC hv) pfu puv (K.angCD hv hf)) (K.sup_l (K.extD hf) (K.extC hv) pfv) (K.sup_rD hf (K.extC hv) pfv) (K.btw' (K.extD hf) (K.extC hv) (K.extC hw) pfv pvw (K.angCD hw hf)) (K.sup_l (K.extD hf) (K.extC hw) pfw) (K.sup_rD hf (K.extC hw) pfw) (K.hxp' (K.extD hf) (K.extC hw) pfw (K.angCD hw hf)) (K.sup_l (K.extC hu) (K.extC hv) puv) (K.sup_rC hu (K.extC hv) puv) (K.hxp (K.extC hu) (K.extC hv) puv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extC hv) (K.extC hw) puv pvw (K.angCC hu hw puw)) (K.sup_l (K.extC hu) (K.extC hw) puw) (K.sup_rC hu (K.extC hw) puw) (K.hxp (K.extC hu) (K.extC hw) puw (K.angCC hu hw puw)) (K.sup_l (K.extC hv) (K.extC hw) pvw) (K.sup_rC hv (K.extC hw) pvw) (K.hxp (K.extC hv) (K.extC hw) pvw (K.angCC hv hw pvw)) (tri_of_in1 G my ma ny disay ka) (tri_of_in1 G my mb ny disby kb) (tri_of_in1 G my mu ny disuy ku) (tri_of_in1 G my mv ny disvy kv) (tri_of_in1 G my mw ny diswy kw) (tri_of_in1 G my md ny disdy kd) (tri_of_in1 G my me ny disey ke) (tri_of_in1 G my mf ny disfy kf)

end ErdosSzekeres.CapOrbit
