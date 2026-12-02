import CapOrder
import CapSignC
import CapSignD
import CapSignE

/-!
# Polygon exclusions in terms of the hull order (generated calls)

Each theorem says that one pattern of external orbits forces a convex heptagon.
`Prec` is the hull order, `Sub` proper containment of orbit triangles.
-/

namespace ErdosSzekeres.CapOrbit

variable {Pt : Type} {G : HullGeo Pt} {a b : Pt}

theorem no_CCCCC (K : Config G a b) {u v w x y : Pt}
    (hu : InC G a b u)
    (hv : InC G a b v)
    (hw : InC G a b w)
    (hx : InC G a b x)
    (hy : InC G a b y)
    (puv : Prec G a b u v)
    (pvw : Prec G a b v w)
    (pwx : Prec G a b w x)
    (pxy : Prec G a b x y) : False := by
  have puw := K.prec_trans (K.extC hu) (K.extC hv) (K.extC hw) puv pvw
  have pvx := K.prec_trans (K.extC hv) (K.extC hw) (K.extC hx) pvw pwx
  have pwy := K.prec_trans (K.extC hw) (K.extC hx) (K.extC hy) pwx pxy
  have pux := K.prec_trans (K.extC hu) (K.extC hv) (K.extC hx) puv pvx
  have pvy := K.prec_trans (K.extC hv) (K.extC hw) (K.extC hy) pvw pwy
  have puy := K.prec_trans (K.extC hu) (K.extC hv) (K.extC hy) puv pvy
  exact G.no7 K.hb hy.1 hx.1 hw.1 hv.1 hu.1 K.ha
    (sg_no_CCCCC G.toGeo hu.2 hv.2 hw.2 hx.2 hy.2 (K.sup_l (K.extC hu) (K.extC hv) puv) (K.sup_rC hu (K.extC hv) puv) (K.btw (K.extC hu) (K.extC hv) (K.extC hw) puv pvw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extC hv) (K.extC hx) puv pvx (K.angCC hu hx pux)) (K.btw (K.extC hu) (K.extC hv) (K.extC hy) puv pvy (K.angCC hu hy puy)) (K.sup_l (K.extC hu) (K.extC hw) puw) (K.sup_rC hu (K.extC hw) puw) (K.btw (K.extC hu) (K.extC hw) (K.extC hx) puw pwx (K.angCC hu hx pux)) (K.btw (K.extC hu) (K.extC hw) (K.extC hy) puw pwy (K.angCC hu hy puy)) (K.sup_l (K.extC hu) (K.extC hx) pux) (K.sup_rC hu (K.extC hx) pux) (K.btw (K.extC hu) (K.extC hx) (K.extC hy) pux pxy (K.angCC hu hy puy)) (K.sup_l (K.extC hu) (K.extC hy) puy) (K.sup_rC hu (K.extC hy) puy) (K.sup_l (K.extC hv) (K.extC hw) pvw) (K.sup_rC hv (K.extC hw) pvw) (K.btw (K.extC hv) (K.extC hw) (K.extC hx) pvw pwx (K.angCC hv hx pvx)) (K.btw (K.extC hv) (K.extC hw) (K.extC hy) pvw pwy (K.angCC hv hy pvy)) (K.sup_l (K.extC hv) (K.extC hx) pvx) (K.sup_rC hv (K.extC hx) pvx) (K.btw (K.extC hv) (K.extC hx) (K.extC hy) pvx pxy (K.angCC hv hy pvy)) (K.sup_l (K.extC hv) (K.extC hy) pvy) (K.sup_rC hv (K.extC hy) pvy) (K.sup_l (K.extC hw) (K.extC hx) pwx) (K.sup_rC hw (K.extC hx) pwx) (K.btw (K.extC hw) (K.extC hx) (K.extC hy) pwx pxy (K.angCC hw hy pwy)) (K.sup_l (K.extC hw) (K.extC hy) pwy) (K.sup_rC hw (K.extC hy) pwy) (K.sup_l (K.extC hx) (K.extC hy) pxy) (K.sup_rC hx (K.extC hy) pxy))

theorem no_DDDDD (K : Config G a b) {u v w x y : Pt}
    (hu : InD G a b u)
    (hv : InD G a b v)
    (hw : InD G a b w)
    (hx : InD G a b x)
    (hy : InD G a b y)
    (pyx : Prec G a b y x)
    (pxw : Prec G a b x w)
    (pwv : Prec G a b w v)
    (pvu : Prec G a b v u) : False := by
  have pyw := K.prec_trans (K.extD hy) (K.extD hx) (K.extD hw) pyx pxw
  have pxv := K.prec_trans (K.extD hx) (K.extD hw) (K.extD hv) pxw pwv
  have pwu := K.prec_trans (K.extD hw) (K.extD hv) (K.extD hu) pwv pvu
  have pyv := K.prec_trans (K.extD hy) (K.extD hx) (K.extD hv) pyx pxv
  have pxu := K.prec_trans (K.extD hx) (K.extD hw) (K.extD hu) pxw pwu
  have pyu := K.prec_trans (K.extD hy) (K.extD hx) (K.extD hu) pyx pxu
  exact G.no7 (G.memR K.ha) hy.1 hx.1 hw.1 hv.1 hu.1 K.hb
    (sg_no_DDDDD G.toGeo hu.2 hv.2 hw.2 hx.2 hy.2 (K.sup_l (K.extD hy) (K.extD hx) pyx) (K.sup_rD hy (K.extD hx) pyx) (K.btw' (K.extD hy) (K.extD hx) (K.extD hw) pyx pxw (K.angDD hy hw pyw)) (K.btw' (K.extD hy) (K.extD hx) (K.extD hv) pyx pxv (K.angDD hy hv pyv)) (K.btw' (K.extD hy) (K.extD hx) (K.extD hu) pyx pxu (K.angDD hy hu pyu)) (K.sup_l (K.extD hy) (K.extD hw) pyw) (K.sup_rD hy (K.extD hw) pyw) (K.btw' (K.extD hy) (K.extD hw) (K.extD hv) pyw pwv (K.angDD hy hv pyv)) (K.btw' (K.extD hy) (K.extD hw) (K.extD hu) pyw pwu (K.angDD hy hu pyu)) (K.sup_l (K.extD hy) (K.extD hv) pyv) (K.sup_rD hy (K.extD hv) pyv) (K.btw' (K.extD hy) (K.extD hv) (K.extD hu) pyv pvu (K.angDD hy hu pyu)) (K.sup_l (K.extD hy) (K.extD hu) pyu) (K.sup_rD hy (K.extD hu) pyu) (K.sup_l (K.extD hx) (K.extD hw) pxw) (K.sup_rD hx (K.extD hw) pxw) (K.btw' (K.extD hx) (K.extD hw) (K.extD hv) pxw pwv (K.angDD hx hv pxv)) (K.btw' (K.extD hx) (K.extD hw) (K.extD hu) pxw pwu (K.angDD hx hu pxu)) (K.sup_l (K.extD hx) (K.extD hv) pxv) (K.sup_rD hx (K.extD hv) pxv) (K.btw' (K.extD hx) (K.extD hv) (K.extD hu) pxv pvu (K.angDD hx hu pxu)) (K.sup_l (K.extD hx) (K.extD hu) pxu) (K.sup_rD hx (K.extD hu) pxu) (K.sup_l (K.extD hw) (K.extD hv) pwv) (K.sup_rD hw (K.extD hv) pwv) (K.btw' (K.extD hw) (K.extD hv) (K.extD hu) pwv pvu (K.angDD hw hu pwu)) (K.sup_l (K.extD hw) (K.extD hu) pwu) (K.sup_rD hw (K.extD hu) pwu) (K.sup_l (K.extD hv) (K.extD hu) pvu) (K.sup_rD hv (K.extD hu) pvu))

theorem no_CCCCD (K : Config G a b) {u v w x d : Pt}
    (hu : InC G a b u)
    (hv : InC G a b v)
    (hw : InC G a b w)
    (hx : InC G a b x)
    (hd : InD G a b d)
    (puv : Prec G a b u v)
    (pvw : Prec G a b v w)
    (pwx : Prec G a b w x)
    (pxd : Prec G a b x d) : False := by
  have puw := K.prec_trans (K.extC hu) (K.extC hv) (K.extC hw) puv pvw
  have pvx := K.prec_trans (K.extC hv) (K.extC hw) (K.extC hx) pvw pwx
  have pwd := K.prec_trans (K.extC hw) (K.extC hx) (K.extD hd) pwx pxd
  have pux := K.prec_trans (K.extC hu) (K.extC hv) (K.extC hx) puv pvx
  have pvd := K.prec_trans (K.extC hv) (K.extC hw) (K.extD hd) pvw pwd
  have pud := K.prec_trans (K.extC hu) (K.extC hv) (K.extD hd) puv pvd
  exact G.no7 K.ha K.hb hd.1 hx.1 hw.1 hv.1 hu.1
    (sg_no_CCCCD G.toGeo K.nb K.hab hu.2 hv.2 hw.2 hx.2 hd.2 (K.sup_l (K.extC hu) (K.extC hv) puv) (K.sup_rC hu (K.extC hv) puv) (K.btw (K.extC hu) (K.extC hv) (K.extC hw) puv pvw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extC hv) (K.extC hx) puv pvx (K.angCC hu hx pux)) (K.btw (K.extC hu) (K.extC hv) (K.extD hd) puv pvd (K.angCD hu hd)) (K.sup_l (K.extC hu) (K.extC hw) puw) (K.sup_rC hu (K.extC hw) puw) (K.btw (K.extC hu) (K.extC hw) (K.extC hx) puw pwx (K.angCC hu hx pux)) (K.btw (K.extC hu) (K.extC hw) (K.extD hd) puw pwd (K.angCD hu hd)) (K.sup_l (K.extC hu) (K.extC hx) pux) (K.sup_rC hu (K.extC hx) pux) (K.btw (K.extC hu) (K.extC hx) (K.extD hd) pux pxd (K.angCD hu hd)) (K.sup_l (K.extC hu) (K.extD hd) pud) (K.sup_rC hu (K.extD hd) pud) (K.sup_l (K.extC hv) (K.extC hw) pvw) (K.sup_rC hv (K.extC hw) pvw) (K.btw (K.extC hv) (K.extC hw) (K.extC hx) pvw pwx (K.angCC hv hx pvx)) (K.btw (K.extC hv) (K.extC hw) (K.extD hd) pvw pwd (K.angCD hv hd)) (K.sup_l (K.extC hv) (K.extC hx) pvx) (K.sup_rC hv (K.extC hx) pvx) (K.btw (K.extC hv) (K.extC hx) (K.extD hd) pvx pxd (K.angCD hv hd)) (K.sup_l (K.extC hv) (K.extD hd) pvd) (K.sup_rC hv (K.extD hd) pvd) (K.sup_l (K.extC hw) (K.extC hx) pwx) (K.sup_rC hw (K.extC hx) pwx) (K.btw (K.extC hw) (K.extC hx) (K.extD hd) pwx pxd (K.angCD hw hd)) (K.sup_l (K.extC hw) (K.extD hd) pwd) (K.sup_rC hw (K.extD hd) pwd) (K.sup_l (K.extC hx) (K.extD hd) pxd) (K.sup_rC hx (K.extD hd) pxd))

theorem no_CDDDD (K : Config G a b) {u v w x d : Pt}
    (hu : InD G a b u)
    (hv : InD G a b v)
    (hw : InD G a b w)
    (hx : InD G a b x)
    (hd : InC G a b d)
    (pdx : Prec G a b d x)
    (pxw : Prec G a b x w)
    (pwv : Prec G a b w v)
    (pvu : Prec G a b v u) : False := by
  have pdw := K.prec_trans (K.extC hd) (K.extD hx) (K.extD hw) pdx pxw
  have pxv := K.prec_trans (K.extD hx) (K.extD hw) (K.extD hv) pxw pwv
  have pwu := K.prec_trans (K.extD hw) (K.extD hv) (K.extD hu) pwv pvu
  have pdv := K.prec_trans (K.extC hd) (K.extD hx) (K.extD hv) pdx pxv
  have pxu := K.prec_trans (K.extD hx) (K.extD hw) (K.extD hu) pxw pwu
  have pdu := K.prec_trans (K.extC hd) (K.extD hx) (K.extD hu) pdx pxu
  exact G.no7 K.hb (G.memR K.ha) (G.memR hd.1) hx.1 hw.1 hv.1 hu.1
    (sg_no_CDDDD G.toGeo K.na K.hab hu.2 hv.2 hw.2 hx.2 hd.2 (K.sup_l (K.extC hd) (K.extD hx) pdx) (K.sup_rC hd (K.extD hx) pdx) (K.btw (K.extC hd) (K.extD hx) (K.extD hw) pdx pxw (K.angCD hd hw)) (K.btw (K.extC hd) (K.extD hx) (K.extD hv) pdx pxv (K.angCD hd hv)) (K.btw (K.extC hd) (K.extD hx) (K.extD hu) pdx pxu (K.angCD hd hu)) (K.sup_l (K.extC hd) (K.extD hw) pdw) (K.sup_rC hd (K.extD hw) pdw) (K.btw (K.extC hd) (K.extD hw) (K.extD hv) pdw pwv (K.angCD hd hv)) (K.btw (K.extC hd) (K.extD hw) (K.extD hu) pdw pwu (K.angCD hd hu)) (K.sup_l (K.extC hd) (K.extD hv) pdv) (K.sup_rC hd (K.extD hv) pdv) (K.btw (K.extC hd) (K.extD hv) (K.extD hu) pdv pvu (K.angCD hd hu)) (K.sup_l (K.extC hd) (K.extD hu) pdu) (K.sup_rC hd (K.extD hu) pdu) (K.sup_l (K.extD hx) (K.extD hw) pxw) (K.sup_rD hx (K.extD hw) pxw) (K.btw' (K.extD hx) (K.extD hw) (K.extD hv) pxw pwv (K.angDD hx hv pxv)) (K.btw' (K.extD hx) (K.extD hw) (K.extD hu) pxw pwu (K.angDD hx hu pxu)) (K.sup_l (K.extD hx) (K.extD hv) pxv) (K.sup_rD hx (K.extD hv) pxv) (K.btw' (K.extD hx) (K.extD hv) (K.extD hu) pxv pvu (K.angDD hx hu pxu)) (K.sup_l (K.extD hx) (K.extD hu) pxu) (K.sup_rD hx (K.extD hu) pxu) (K.sup_l (K.extD hw) (K.extD hv) pwv) (K.sup_rD hw (K.extD hv) pwv) (K.btw' (K.extD hw) (K.extD hv) (K.extD hu) pwv pvu (K.angDD hw hu pwu)) (K.sup_l (K.extD hw) (K.extD hu) pwu) (K.sup_rD hw (K.extD hu) pwu) (K.sup_l (K.extD hv) (K.extD hu) pvu) (K.sup_rD hv (K.extD hu) pvu))

theorem no_DCCCC (K : Config G a b) {u v w x d : Pt}
    (hu : InC G a b u)
    (hv : InC G a b v)
    (hw : InC G a b w)
    (hx : InC G a b x)
    (hd : InD G a b d)
    (pdu : Prec G a b d u)
    (puv : Prec G a b u v)
    (pvw : Prec G a b v w)
    (pwx : Prec G a b w x) : False := by
  have pdv := K.prec_trans (K.extD hd) (K.extC hu) (K.extC hv) pdu puv
  have puw := K.prec_trans (K.extC hu) (K.extC hv) (K.extC hw) puv pvw
  have pvx := K.prec_trans (K.extC hv) (K.extC hw) (K.extC hx) pvw pwx
  have pdw := K.prec_trans (K.extD hd) (K.extC hu) (K.extC hw) pdu puw
  have pux := K.prec_trans (K.extC hu) (K.extC hv) (K.extC hx) puv pvx
  have pdx := K.prec_trans (K.extD hd) (K.extC hu) (K.extC hx) pdu pux
  exact G.no7 K.ha K.hb hx.1 hw.1 hv.1 hu.1 (G.memR (G.memR hd.1))
    (sg_no_DCCCC G.toGeo K.na K.nb (K.next (K.extC hu)) K.hab hu.2 hv.2 hw.2 hx.2 hd.2 (K.sup_l (K.extD hd) (K.extC hu) pdu) (K.sup_rD hd (K.extC hu) pdu) (K.hxp' (K.extD hd) (K.extC hu) pdu (K.angCD hu hd)) (K.btw' (K.extD hd) (K.extC hu) (K.extC hv) pdu puv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extC hu) (K.extC hw) pdu puw (K.angCD hw hd)) (K.btw' (K.extD hd) (K.extC hu) (K.extC hx) pdu pux (K.angCD hx hd)) (K.sup_l (K.extD hd) (K.extC hv) pdv) (K.sup_rD hd (K.extC hv) pdv) (K.hxp' (K.extD hd) (K.extC hv) pdv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extC hv) (K.extC hw) pdv pvw (K.angCD hw hd)) (K.btw' (K.extD hd) (K.extC hv) (K.extC hx) pdv pvx (K.angCD hx hd)) (K.sup_l (K.extD hd) (K.extC hw) pdw) (K.sup_rD hd (K.extC hw) pdw) (K.btw' (K.extD hd) (K.extC hw) (K.extC hx) pdw pwx (K.angCD hx hd)) (K.sup_l (K.extD hd) (K.extC hx) pdx) (K.sup_rD hd (K.extC hx) pdx) (K.hxp' (K.extD hd) (K.extC hx) pdx (K.angCD hx hd)) (K.sup_l (K.extC hu) (K.extC hv) puv) (K.sup_rC hu (K.extC hv) puv) (K.btw (K.extC hu) (K.extC hv) (K.extC hw) puv pvw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extC hv) (K.extC hx) puv pvx (K.angCC hu hx pux)) (K.sup_l (K.extC hu) (K.extC hw) puw) (K.sup_rC hu (K.extC hw) puw) (K.btw (K.extC hu) (K.extC hw) (K.extC hx) puw pwx (K.angCC hu hx pux)) (K.sup_l (K.extC hu) (K.extC hx) pux) (K.sup_rC hu (K.extC hx) pux) (K.sup_l (K.extC hv) (K.extC hw) pvw) (K.sup_rC hv (K.extC hw) pvw) (K.btw (K.extC hv) (K.extC hw) (K.extC hx) pvw pwx (K.angCC hv hx pvx)) (K.sup_l (K.extC hv) (K.extC hx) pvx) (K.sup_rC hv (K.extC hx) pvx) (K.sup_l (K.extC hw) (K.extC hx) pwx) (K.sup_rC hw (K.extC hx) pwx))

theorem no_DDDDC (K : Config G a b) {u v w x d : Pt}
    (hu : InD G a b u)
    (hv : InD G a b v)
    (hw : InD G a b w)
    (hx : InD G a b x)
    (hd : InC G a b d)
    (pxw : Prec G a b x w)
    (pwv : Prec G a b w v)
    (pvu : Prec G a b v u)
    (pud : Prec G a b u d) : False := by
  have pxv := K.prec_trans (K.extD hx) (K.extD hw) (K.extD hv) pxw pwv
  have pwu := K.prec_trans (K.extD hw) (K.extD hv) (K.extD hu) pwv pvu
  have pvd := K.prec_trans (K.extD hv) (K.extD hu) (K.extC hd) pvu pud
  have pxu := K.prec_trans (K.extD hx) (K.extD hw) (K.extD hu) pxw pwu
  have pwd := K.prec_trans (K.extD hw) (K.extD hv) (K.extC hd) pwv pvd
  have pxd := K.prec_trans (K.extD hx) (K.extD hw) (K.extC hd) pxw pwd
  exact G.no7 K.hb (G.memR K.ha) hx.1 hw.1 hv.1 hu.1 hd.1
    (sg_no_DDDDC G.toGeo K.na K.hab hu.2 hv.2 hw.2 hx.2 hd.2 (K.sup_l (K.extD hx) (K.extD hw) pxw) (K.sup_rD hx (K.extD hw) pxw) (K.btw' (K.extD hx) (K.extD hw) (K.extD hv) pxw pwv (K.angDD hx hv pxv)) (K.btw' (K.extD hx) (K.extD hw) (K.extD hu) pxw pwu (K.angDD hx hu pxu)) (K.btw' (K.extD hx) (K.extD hw) (K.extC hd) pxw pwd (K.angCD hd hx)) (K.sup_l (K.extD hx) (K.extD hv) pxv) (K.sup_rD hx (K.extD hv) pxv) (K.btw' (K.extD hx) (K.extD hv) (K.extD hu) pxv pvu (K.angDD hx hu pxu)) (K.btw' (K.extD hx) (K.extD hv) (K.extC hd) pxv pvd (K.angCD hd hx)) (K.sup_l (K.extD hx) (K.extD hu) pxu) (K.sup_rD hx (K.extD hu) pxu) (K.btw' (K.extD hx) (K.extD hu) (K.extC hd) pxu pud (K.angCD hd hx)) (K.sup_l (K.extD hx) (K.extC hd) pxd) (K.sup_rD hx (K.extC hd) pxd) (K.sup_l (K.extD hw) (K.extD hv) pwv) (K.sup_rD hw (K.extD hv) pwv) (K.btw' (K.extD hw) (K.extD hv) (K.extD hu) pwv pvu (K.angDD hw hu pwu)) (K.btw' (K.extD hw) (K.extD hv) (K.extC hd) pwv pvd (K.angCD hd hw)) (K.sup_l (K.extD hw) (K.extD hu) pwu) (K.sup_rD hw (K.extD hu) pwu) (K.btw' (K.extD hw) (K.extD hu) (K.extC hd) pwu pud (K.angCD hd hw)) (K.sup_l (K.extD hw) (K.extC hd) pwd) (K.sup_rD hw (K.extC hd) pwd) (K.sup_l (K.extD hv) (K.extD hu) pvu) (K.sup_rD hv (K.extD hu) pvu) (K.btw' (K.extD hv) (K.extD hu) (K.extC hd) pvu pud (K.angCD hd hv)) (K.sup_l (K.extD hv) (K.extC hd) pvd) (K.sup_rD hv (K.extC hd) pvd) (K.sup_l (K.extD hu) (K.extC hd) pud) (K.sup_rD hu (K.extC hd) pud))

theorem no_CCCDs (K : Config G a b) {u v w d e : Pt}
    (hu : InC G a b u)
    (hv : InC G a b v)
    (hw : InC G a b w)
    (hd : InD G a b d)
    (he : InD G a b e)
    (puv : Prec G a b u v)
    (pvw : Prec G a b v w)
    (pwd : Prec G a b w d)
    (sed : Sub G e d) : False := by
  have puw := K.prec_trans (K.extC hu) (K.extC hv) (K.extC hw) puv pvw
  have pvd := K.prec_trans (K.extC hv) (K.extC hw) (K.extD hd) pvw pwd
  have pud := K.prec_trans (K.extC hu) (K.extC hv) (K.extD hd) puv pvd
  have pue := K.inherit_rDC he hd hu sed pud
  have pve := K.inherit_rDC he hd hv sed pvd
  have pwe := K.inherit_rDC he hd hw sed pwd
  exact G.no7 K.ha K.hb hd.1 he.1 hw.1 hv.1 hu.1
    (sg_no_CCCDs G.toGeo K.na K.nb (K.next (K.extC hv)) (K.next (K.extD hd)) (K.next (K.extD he)) K.hab hu.2 hv.2 hw.2 hd.2 he.2 (K.sup_l (K.extC hu) (K.extC hv) puv) (K.sup_rC hu (K.extC hv) puv) (K.hxp (K.extC hu) (K.extC hv) puv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extC hv) (K.extC hw) puv pvw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extC hv) (K.extD hd) puv pvd (K.angCD hu hd)) (K.sup_l (K.extC hu) (K.extC hw) puw) (K.sup_rC hu (K.extC hw) puw) (K.hxp (K.extC hu) (K.extC hw) puw (K.angCC hu hw puw)) (K.btw (K.extC hu) (K.extC hw) (K.extD hd) puw pwd (K.angCD hu hd)) (K.sup_l (K.extC hu) (K.extD hd) pud) (K.sup_rC hu (K.extD hd) pud) (K.hxp (K.extC hu) (K.extD hd) pud (K.angCD hu hd)) (K.sup_l (K.extC hv) (K.extC hw) pvw) (K.sup_rC hv (K.extC hw) pvw) (K.hxp (K.extC hv) (K.extC hw) pvw (K.angCC hv hw pvw)) (K.btw (K.extC hv) (K.extC hw) (K.extD hd) pvw pwd (K.angCD hv hd)) (K.sup_l (K.extC hv) (K.extD hd) pvd) (K.sup_rC hv (K.extD hd) pvd) (K.hxp (K.extC hv) (K.extD hd) pvd (K.angCD hv hd)) (K.sup_l (K.extC hw) (K.extD hd) pwd) (K.sup_rC hw (K.extD hd) pwd) (K.hxp (K.extC hw) (K.extD hd) pwd (K.angCD hw hd)) (K.btw (K.extC hu) (K.extC hv) (K.extD he) puv pve (K.angCD hu he)) (K.btw (K.extC hu) (K.extC hw) (K.extD he) puw pwe (K.angCD hu he)) (K.sup_l (K.extC hu) (K.extD he) pue) (K.sup_rC hu (K.extD he) pue) (K.hxp (K.extC hu) (K.extD he) pue (K.angCD hu he)) (K.btw (K.extC hv) (K.extC hw) (K.extD he) pvw pwe (K.angCD hv he)) (K.sup_l (K.extC hv) (K.extD he) pve) (K.sup_rC hv (K.extD he) pve) (K.sup_l (K.extC hw) (K.extD he) pwe) (K.sup_rC hw (K.extD he) pwe) (K.tri (K.extD he) (K.extD hd) sed))

theorem no_CsDDD (K : Config G a b) {u v w d e : Pt}
    (hu : InD G a b u)
    (hv : InD G a b v)
    (hw : InD G a b w)
    (hd : InC G a b d)
    (he : InC G a b e)
    (pdw : Prec G a b d w)
    (pwv : Prec G a b w v)
    (pvu : Prec G a b v u)
    (sed : Sub G e d) : False := by
  have pdv := K.prec_trans (K.extC hd) (K.extD hw) (K.extD hv) pdw pwv
  have pwu := K.prec_trans (K.extD hw) (K.extD hv) (K.extD hu) pwv pvu
  have pdu := K.prec_trans (K.extC hd) (K.extD hw) (K.extD hu) pdw pwu
  have pew := K.inherit_lCD he hd hw sed pdw
  have pev := K.inherit_lCD he hd hv sed pdv
  have peu := K.inherit_lCD he hd hu sed pdu
  exact G.no7 K.hb (G.memR K.ha) (G.memR hd.1) (G.memR he.1) hw.1 hv.1 hu.1
    (sg_no_CsDDD G.toGeo K.na K.nb (K.next (K.extD hw)) (K.next (K.extC hd)) K.hab hu.2 hv.2 hw.2 hd.2 he.2 (K.sup_l (K.extC hd) (K.extD hw) pdw) (K.sup_rC hd (K.extD hw) pdw) (K.hxp (K.extC hd) (K.extD hw) pdw (K.angCD hd hw)) (K.btw (K.extC hd) (K.extD hw) (K.extD hv) pdw pwv (K.angCD hd hv)) (K.btw (K.extC hd) (K.extD hw) (K.extD hu) pdw pwu (K.angCD hd hu)) (K.sup_l (K.extC hd) (K.extD hv) pdv) (K.sup_rC hd (K.extD hv) pdv) (K.hxp (K.extC hd) (K.extD hv) pdv (K.angCD hd hv)) (K.btw (K.extC hd) (K.extD hv) (K.extD hu) pdv pvu (K.angCD hd hu)) (K.sup_l (K.extC hd) (K.extD hu) pdu) (K.sup_rC hd (K.extD hu) pdu) (K.hxp (K.extC hd) (K.extD hu) pdu (K.angCD hd hu)) (K.sup_l (K.extD hw) (K.extD hv) pwv) (K.sup_rD hw (K.extD hv) pwv) (K.btw' (K.extD hw) (K.extD hv) (K.extD hu) pwv pvu (K.angDD hw hu pwu)) (K.sup_l (K.extD hw) (K.extD hu) pwu) (K.sup_rD hw (K.extD hu) pwu) (K.hxp' (K.extD hw) (K.extD hu) pwu (K.angDD hw hu pwu)) (K.sup_l (K.extD hv) (K.extD hu) pvu) (K.sup_rD hv (K.extD hu) pvu) (K.sup_l (K.extC he) (K.extD hw) pew) (K.sup_rC he (K.extD hw) pew) (K.btw (K.extC he) (K.extD hw) (K.extD hv) pew pwv (K.angCD he hv)) (K.btw (K.extC he) (K.extD hw) (K.extD hu) pew pwu (K.angCD he hu)) (K.sup_l (K.extC he) (K.extD hv) pev) (K.sup_rC he (K.extD hv) pev) (K.btw (K.extC he) (K.extD hv) (K.extD hu) pev pvu (K.angCD he hu)) (K.sup_l (K.extC he) (K.extD hu) peu) (K.sup_rC he (K.extD hu) peu) (K.tri (K.extC he) (K.extC hd) sed))

theorem no_DsCCC (K : Config G a b) {u v w d e : Pt}
    (hu : InC G a b u)
    (hv : InC G a b v)
    (hw : InC G a b w)
    (hd : InD G a b d)
    (he : InD G a b e)
    (pdu : Prec G a b d u)
    (puv : Prec G a b u v)
    (pvw : Prec G a b v w)
    (sed : Sub G e d) : False := by
  have pdv := K.prec_trans (K.extD hd) (K.extC hu) (K.extC hv) pdu puv
  have puw := K.prec_trans (K.extC hu) (K.extC hv) (K.extC hw) puv pvw
  have pdw := K.prec_trans (K.extD hd) (K.extC hu) (K.extC hw) pdu puw
  have peu := K.inherit_lDC he hd hu sed pdu
  have pev := K.inherit_lDC he hd hv sed pdv
  have pew := K.inherit_lDC he hd hw sed pdw
  exact G.no7 K.ha K.hb hw.1 hv.1 hu.1 (G.memR (G.memR he.1)) (G.memR (G.memR hd.1))
    (sg_no_DsCCC G.toGeo K.na K.nb (K.next (K.extC hu)) (K.next (K.extC hv)) (K.next (K.extD hd)) K.hab hu.2 hv.2 hw.2 hd.2 he.2 (K.sup_l (K.extD hd) (K.extC hu) pdu) (K.sup_rD hd (K.extC hu) pdu) (K.hxp' (K.extD hd) (K.extC hu) pdu (K.angCD hu hd)) (K.btw' (K.extD hd) (K.extC hu) (K.extC hv) pdu puv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extC hu) (K.extC hw) pdu puw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extC hv) pdv) (K.sup_rD hd (K.extC hv) pdv) (K.hxp' (K.extD hd) (K.extC hv) pdv (K.angCD hv hd)) (K.btw' (K.extD hd) (K.extC hv) (K.extC hw) pdv pvw (K.angCD hw hd)) (K.sup_l (K.extD hd) (K.extC hw) pdw) (K.sup_rD hd (K.extC hw) pdw) (K.sup_l (K.extC hu) (K.extC hv) puv) (K.sup_rC hu (K.extC hv) puv) (K.hxp (K.extC hu) (K.extC hv) puv (K.angCC hu hv puv)) (K.btw (K.extC hu) (K.extC hv) (K.extC hw) puv pvw (K.angCC hu hw puw)) (K.sup_l (K.extC hu) (K.extC hw) puw) (K.sup_rC hu (K.extC hw) puw) (K.sup_l (K.extC hv) (K.extC hw) pvw) (K.sup_rC hv (K.extC hw) pvw) (K.sup_l (K.extD he) (K.extC hu) peu) (K.sup_rD he (K.extC hu) peu) (K.hxp' (K.extD he) (K.extC hu) peu (K.angCD hu he)) (K.btw' (K.extD he) (K.extC hu) (K.extC hv) peu puv (K.angCD hv he)) (K.btw' (K.extD he) (K.extC hu) (K.extC hw) peu puw (K.angCD hw he)) (K.sup_l (K.extD he) (K.extC hv) pev) (K.sup_rD he (K.extC hv) pev) (K.btw' (K.extD he) (K.extC hv) (K.extC hw) pev pvw (K.angCD hw he)) (K.sup_l (K.extD he) (K.extC hw) pew) (K.sup_rD he (K.extC hw) pew) (K.tri (K.extD he) (K.extD hd) sed))

theorem no_DDDCs (K : Config G a b) {u v w d e : Pt}
    (hu : InD G a b u)
    (hv : InD G a b v)
    (hw : InD G a b w)
    (hd : InC G a b d)
    (he : InC G a b e)
    (pwv : Prec G a b w v)
    (pvu : Prec G a b v u)
    (pud : Prec G a b u d)
    (sed : Sub G e d) : False := by
  have pwu := K.prec_trans (K.extD hw) (K.extD hv) (K.extD hu) pwv pvu
  have pvd := K.prec_trans (K.extD hv) (K.extD hu) (K.extC hd) pvu pud
  have pwd := K.prec_trans (K.extD hw) (K.extD hv) (K.extC hd) pwv pvd
  have pwe := K.inherit_rCD he hd hw sed pwd
  have pve := K.inherit_rCD he hd hv sed pvd
  have pue := K.inherit_rCD he hd hu sed pud
  exact G.no7 K.hb (G.memR K.ha) hw.1 hv.1 hu.1 he.1 hd.1
    (sg_no_DDDCs G.toGeo K.na K.nb (K.next (K.extD hu)) (K.next (K.extD hv)) (K.next (K.extD hw)) (K.next (K.extC hd)) K.hab hu.2 hv.2 hw.2 hd.2 he.2 (K.sup_l (K.extD hw) (K.extD hv) pwv) (K.sup_rD hw (K.extD hv) pwv) (K.hxp' (K.extD hw) (K.extD hv) pwv (K.angDD hw hv pwv)) (K.btw' (K.extD hw) (K.extD hv) (K.extD hu) pwv pvu (K.angDD hw hu pwu)) (K.btw' (K.extD hw) (K.extD hv) (K.extC hd) pwv pvd (K.angCD hd hw)) (K.sup_l (K.extD hw) (K.extD hu) pwu) (K.sup_rD hw (K.extD hu) pwu) (K.hxp' (K.extD hw) (K.extD hu) pwu (K.angDD hw hu pwu)) (K.btw' (K.extD hw) (K.extD hu) (K.extC hd) pwu pud (K.angCD hd hw)) (K.sup_l (K.extD hw) (K.extC hd) pwd) (K.sup_rD hw (K.extC hd) pwd) (K.hxp' (K.extD hw) (K.extC hd) pwd (K.angCD hd hw)) (K.sup_l (K.extD hv) (K.extD hu) pvu) (K.sup_rD hv (K.extD hu) pvu) (K.hxp' (K.extD hv) (K.extD hu) pvu (K.angDD hv hu pvu)) (K.btw' (K.extD hv) (K.extD hu) (K.extC hd) pvu pud (K.angCD hd hv)) (K.sup_l (K.extD hv) (K.extC hd) pvd) (K.sup_rD hv (K.extC hd) pvd) (K.hxp' (K.extD hv) (K.extC hd) pvd (K.angCD hd hv)) (K.sup_l (K.extD hu) (K.extC hd) pud) (K.sup_rD hu (K.extC hd) pud) (K.hxp' (K.extD hu) (K.extC hd) pud (K.angCD hd hu)) (K.btw' (K.extD hw) (K.extD hv) (K.extC he) pwv pve (K.angCD he hw)) (K.btw' (K.extD hw) (K.extD hu) (K.extC he) pwu pue (K.angCD he hw)) (K.sup_l (K.extD hw) (K.extC he) pwe) (K.sup_rD hw (K.extC he) pwe) (K.hxp' (K.extD hw) (K.extC he) pwe (K.angCD he hw)) (K.btw' (K.extD hv) (K.extD hu) (K.extC he) pvu pue (K.angCD he hv)) (K.sup_l (K.extD hv) (K.extC he) pve) (K.sup_rD hv (K.extC he) pve) (K.sup_l (K.extD hu) (K.extC he) pue) (K.sup_rD hu (K.extC he) pue) (K.tri (K.extC he) (K.extC hd) sed))

theorem no_CDDDC (K : Config G a b) {x y d e f : Pt}
    (hx : InC G a b x)
    (hy : InC G a b y)
    (hd : InD G a b d)
    (he : InD G a b e)
    (hf : InD G a b f)
    (pxd : Prec G a b x d)
    (pde : Prec G a b d e)
    (pef : Prec G a b e f)
    (pfy : Prec G a b f y) : False := by
  have pxe := K.prec_trans (K.extC hx) (K.extD hd) (K.extD he) pxd pde
  have pdf := K.prec_trans (K.extD hd) (K.extD he) (K.extD hf) pde pef
  have pey := K.prec_trans (K.extD he) (K.extD hf) (K.extC hy) pef pfy
  have pxf := K.prec_trans (K.extC hx) (K.extD hd) (K.extD hf) pxd pdf
  have pdy := K.prec_trans (K.extD hd) (K.extD he) (K.extC hy) pde pey
  have pxy := K.prec_trans (K.extC hx) (K.extD hd) (K.extC hy) pxd pdy
  exact G.no7 (G.memR (G.memR K.hb)) K.ha hx.1 (G.memR (G.memR hd.1)) (G.memR (G.memR he.1)) (G.memR (G.memR hf.1)) (G.memR (G.memR hy.1))
    (sg_no_CDDDC G.toGeo K.na K.nb (K.next (K.extC hy)) (K.next (K.extD hd)) (K.next (K.extD he)) K.hab hx.2 hy.2 hd.2 he.2 hf.2 (K.sup_l (K.extC hx) (K.extD hd) pxd) (K.sup_rC hx (K.extD hd) pxd) (K.hxp (K.extC hx) (K.extD hd) pxd (K.angCD hx hd)) (K.btw (K.extC hx) (K.extD hd) (K.extD he) pxd pde (K.angCD hx he)) (K.btw (K.extC hx) (K.extD hd) (K.extD hf) pxd pdf (K.angCD hx hf)) (K.btw (K.extC hx) (K.extD hd) (K.extC hy) pxd pdy (K.angCC hx hy pxy)) (K.sup_l (K.extC hx) (K.extD he) pxe) (K.sup_rC hx (K.extD he) pxe) (K.hxp (K.extC hx) (K.extD he) pxe (K.angCD hx he)) (K.btw (K.extC hx) (K.extD he) (K.extD hf) pxe pef (K.angCD hx hf)) (K.btw (K.extC hx) (K.extD he) (K.extC hy) pxe pey (K.angCC hx hy pxy)) (K.sup_l (K.extC hx) (K.extD hf) pxf) (K.sup_rC hx (K.extD hf) pxf) (K.btw (K.extC hx) (K.extD hf) (K.extC hy) pxf pfy (K.angCC hx hy pxy)) (K.sup_l (K.extC hx) (K.extC hy) pxy) (K.sup_rC hx (K.extC hy) pxy) (K.hxp (K.extC hx) (K.extC hy) pxy (K.angCC hx hy pxy)) (K.sup_l (K.extD hd) (K.extD he) pde) (K.sup_rD hd (K.extD he) pde) (K.hxp' (K.extD hd) (K.extD he) pde (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extD he) (K.extD hf) pde pef (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extD he) (K.extC hy) pde pey (K.angCD hy hd)) (K.sup_l (K.extD hd) (K.extD hf) pdf) (K.sup_rD hd (K.extD hf) pdf) (K.hxp' (K.extD hd) (K.extD hf) pdf (K.angDD hd hf pdf)) (K.btw' (K.extD hd) (K.extD hf) (K.extC hy) pdf pfy (K.angCD hy hd)) (K.sup_l (K.extD hd) (K.extC hy) pdy) (K.sup_rD hd (K.extC hy) pdy) (K.hxp' (K.extD hd) (K.extC hy) pdy (K.angCD hy hd)) (K.sup_l (K.extD he) (K.extD hf) pef) (K.sup_rD he (K.extD hf) pef) (K.hxp' (K.extD he) (K.extD hf) pef (K.angDD he hf pef)) (K.btw' (K.extD he) (K.extD hf) (K.extC hy) pef pfy (K.angCD hy he)) (K.sup_l (K.extD he) (K.extC hy) pey) (K.sup_rD he (K.extC hy) pey) (K.hxp' (K.extD he) (K.extC hy) pey (K.angCD hy he)) (K.sup_l (K.extD hf) (K.extC hy) pfy))

theorem no_DCCCD (K : Config G a b) {x y d e f : Pt}
    (hx : InD G a b x)
    (hy : InD G a b y)
    (hd : InC G a b d)
    (he : InC G a b e)
    (hf : InC G a b f)
    (pyf : Prec G a b y f)
    (pfe : Prec G a b f e)
    (ped : Prec G a b e d)
    (pdx : Prec G a b d x) : False := by
  have pye := K.prec_trans (K.extD hy) (K.extC hf) (K.extC he) pyf pfe
  have pfd := K.prec_trans (K.extC hf) (K.extC he) (K.extC hd) pfe ped
  have pex := K.prec_trans (K.extC he) (K.extC hd) (K.extD hx) ped pdx
  have pyd := K.prec_trans (K.extD hy) (K.extC hf) (K.extC hd) pyf pfd
  have pfx := K.prec_trans (K.extC hf) (K.extC he) (K.extD hx) pfe pex
  have pyx := K.prec_trans (K.extD hy) (K.extC hf) (K.extD hx) pyf pfx
  exact G.no7 K.ha K.hb hx.1 hd.1 he.1 hf.1 (G.memR (G.memR hy.1))
    (sg_no_DCCCD G.toGeo K.na K.nb (K.next (K.extD hy)) (K.next (K.extC hd)) (K.next (K.extC he)) (K.next (K.extC hf)) K.hab hx.2 hy.2 hd.2 he.2 hf.2 (K.sup_l (K.extD hy) (K.extC hf) pyf) (K.sup_rD hy (K.extC hf) pyf) (K.hxp' (K.extD hy) (K.extC hf) pyf (K.angCD hf hy)) (K.btw' (K.extD hy) (K.extC hf) (K.extC he) pyf pfe (K.angCD he hy)) (K.btw' (K.extD hy) (K.extC hf) (K.extC hd) pyf pfd (K.angCD hd hy)) (K.btw' (K.extD hy) (K.extC hf) (K.extD hx) pyf pfx (K.angDD hy hx pyx)) (K.sup_l (K.extD hy) (K.extC he) pye) (K.sup_rD hy (K.extC he) pye) (K.hxp' (K.extD hy) (K.extC he) pye (K.angCD he hy)) (K.btw' (K.extD hy) (K.extC he) (K.extC hd) pye ped (K.angCD hd hy)) (K.btw' (K.extD hy) (K.extC he) (K.extD hx) pye pex (K.angDD hy hx pyx)) (K.sup_l (K.extD hy) (K.extC hd) pyd) (K.sup_rD hy (K.extC hd) pyd) (K.hxp' (K.extD hy) (K.extC hd) pyd (K.angCD hd hy)) (K.btw' (K.extD hy) (K.extC hd) (K.extD hx) pyd pdx (K.angDD hy hx pyx)) (K.sup_l (K.extD hy) (K.extD hx) pyx) (K.sup_rD hy (K.extD hx) pyx) (K.hxp' (K.extD hy) (K.extD hx) pyx (K.angDD hy hx pyx)) (K.sup_l (K.extC hf) (K.extC he) pfe) (K.sup_rC hf (K.extC he) pfe) (K.btw (K.extC hf) (K.extC he) (K.extC hd) pfe ped (K.angCC hf hd pfd)) (K.btw (K.extC hf) (K.extC he) (K.extD hx) pfe pex (K.angCD hf hx)) (K.sup_l (K.extC hf) (K.extC hd) pfd) (K.sup_rC hf (K.extC hd) pfd) (K.btw (K.extC hf) (K.extC hd) (K.extD hx) pfd pdx (K.angCD hf hx)) (K.sup_l (K.extC hf) (K.extD hx) pfx) (K.sup_rC hf (K.extD hx) pfx) (K.hxp (K.extC hf) (K.extD hx) pfx (K.angCD hf hx)) (K.sup_l (K.extC he) (K.extC hd) ped) (K.sup_rC he (K.extC hd) ped) (K.hxp (K.extC he) (K.extC hd) ped (K.angCC he hd ped)) (K.btw (K.extC he) (K.extC hd) (K.extD hx) ped pdx (K.angCD he hx)) (K.sup_l (K.extC he) (K.extD hx) pex) (K.sup_rC he (K.extD hx) pex) (K.hxp (K.extC he) (K.extD hx) pex (K.angCD he hx)) (K.sup_l (K.extC hd) (K.extD hx) pdx) (K.sup_rC hd (K.extD hx) pdx) (K.hxp (K.extC hd) (K.extD hx) pdx (K.angCD hd hx)))

theorem no_CsDDC (K : Config G a b) {x y z d e : Pt}
    (hx : InC G a b x)
    (hy : InC G a b y)
    (hz : InC G a b z)
    (hd : InD G a b d)
    (he : InD G a b e)
    (pxd : Prec G a b x d)
    (pde : Prec G a b d e)
    (pey : Prec G a b e y)
    (szx : Sub G z x) : False := by
  have pxe := K.prec_trans (K.extC hx) (K.extD hd) (K.extD he) pxd pde
  have pdy := K.prec_trans (K.extD hd) (K.extD he) (K.extC hy) pde pey
  have pxy := K.prec_trans (K.extC hx) (K.extD hd) (K.extC hy) pxd pdy
  have pzd := K.inherit_lCD hz hx hd szx pxd
  have pze := K.inherit_lCD hz hx he szx pxe
  have pzy := K.prec_trans (K.extC hz) (K.extD hd) (K.extC hy) pzd pdy
  exact G.no7 (G.memR (G.memR K.hb)) K.ha hx.1 hz.1 (G.memR (G.memR hd.1)) (G.memR (G.memR he.1)) (G.memR (G.memR hy.1))
    (sg_no_CsDDC G.toGeo K.na K.nb (K.next (K.extC hx)) (K.next (K.extC hy)) (K.next (K.extD hd)) (K.next (K.extD he)) K.hab hx.2 hy.2 hz.2 hd.2 he.2 (K.sup_l (K.extC hx) (K.extD hd) pxd) (K.sup_rC hx (K.extD hd) pxd) (K.hxp (K.extC hx) (K.extD hd) pxd (K.angCD hx hd)) (K.btw (K.extC hx) (K.extD hd) (K.extD he) pxd pde (K.angCD hx he)) (K.btw (K.extC hx) (K.extD hd) (K.extC hy) pxd pdy (K.angCC hx hy pxy)) (K.sup_l (K.extC hx) (K.extD he) pxe) (K.sup_rC hx (K.extD he) pxe) (K.hxp (K.extC hx) (K.extD he) pxe (K.angCD hx he)) (K.btw (K.extC hx) (K.extD he) (K.extC hy) pxe pey (K.angCC hx hy pxy)) (K.sup_l (K.extC hx) (K.extC hy) pxy) (K.sup_rC hx (K.extC hy) pxy) (K.hxp (K.extC hx) (K.extC hy) pxy (K.angCC hx hy pxy)) (K.sup_l (K.extD hd) (K.extD he) pde) (K.sup_rD hd (K.extD he) pde) (K.hxp' (K.extD hd) (K.extD he) pde (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extD he) (K.extC hy) pde pey (K.angCD hy hd)) (K.sup_l (K.extD hd) (K.extC hy) pdy) (K.sup_rD hd (K.extC hy) pdy) (K.hxp' (K.extD hd) (K.extC hy) pdy (K.angCD hy hd)) (K.sup_l (K.extD he) (K.extC hy) pey) (K.hxp' (K.extD he) (K.extC hy) pey (K.angCD hy he)) (K.sup_l (K.extC hz) (K.extD hd) pzd) (K.sup_rC hz (K.extD hd) pzd) (K.hxp (K.extC hz) (K.extD hd) pzd (K.angCD hz hd)) (K.btw (K.extC hz) (K.extD hd) (K.extD he) pzd pde (K.angCD hz he)) (K.btw (K.extC hz) (K.extD hd) (K.extC hy) pzd pdy (K.angCC hz hy pzy)) (K.sup_l (K.extC hz) (K.extD he) pze) (K.sup_rC hz (K.extD he) pze) (K.btw (K.extC hz) (K.extD he) (K.extC hy) pze pey (K.angCC hz hy pzy)) (K.tri (K.extC hz) (K.extC hx) szx))

theorem no_DCCDs (K : Config G a b) {x y z d e : Pt}
    (hx : InD G a b x)
    (hy : InD G a b y)
    (hz : InD G a b z)
    (hd : InC G a b d)
    (he : InC G a b e)
    (pye : Prec G a b y e)
    (ped : Prec G a b e d)
    (pdx : Prec G a b d x)
    (szx : Sub G z x) : False := by
  have pyd := K.prec_trans (K.extD hy) (K.extC he) (K.extC hd) pye ped
  have pex := K.prec_trans (K.extC he) (K.extC hd) (K.extD hx) ped pdx
  have pyx := K.prec_trans (K.extD hy) (K.extC he) (K.extD hx) pye pex
  have pez := K.inherit_rDC hz hx he szx pex
  have pdz := K.inherit_rDC hz hx hd szx pdx
  have pyz := K.prec_trans (K.extD hy) (K.extC hd) (K.extD hz) pyd pdz
  exact G.no7 K.ha K.hb hx.1 hz.1 hd.1 he.1 (G.memR (G.memR hy.1))
    (sg_no_DCCDs G.toGeo K.na K.nb (K.next (K.extD hx)) (K.next (K.extD hy)) (K.next (K.extD hz)) (K.next (K.extC hd)) (K.next (K.extC he)) K.hab hx.2 hy.2 hz.2 hd.2 he.2 (K.sup_l (K.extD hy) (K.extC he) pye) (K.sup_rD hy (K.extC he) pye) (K.hxp' (K.extD hy) (K.extC he) pye (K.angCD he hy)) (K.btw' (K.extD hy) (K.extC he) (K.extC hd) pye ped (K.angCD hd hy)) (K.btw' (K.extD hy) (K.extC he) (K.extD hx) pye pex (K.angDD hy hx pyx)) (K.sup_l (K.extD hy) (K.extC hd) pyd) (K.sup_rD hy (K.extC hd) pyd) (K.hxp' (K.extD hy) (K.extC hd) pyd (K.angCD hd hy)) (K.btw' (K.extD hy) (K.extC hd) (K.extD hx) pyd pdx (K.angDD hy hx pyx)) (K.sup_l (K.extD hy) (K.extD hx) pyx) (K.sup_rD hy (K.extD hx) pyx) (K.hxp' (K.extD hy) (K.extD hx) pyx (K.angDD hy hx pyx)) (K.sup_l (K.extC he) (K.extC hd) ped) (K.sup_rC he (K.extC hd) ped) (K.hxp (K.extC he) (K.extC hd) ped (K.angCC he hd ped)) (K.btw (K.extC he) (K.extC hd) (K.extD hx) ped pdx (K.angCD he hx)) (K.sup_l (K.extC he) (K.extD hx) pex) (K.sup_rC he (K.extD hx) pex) (K.hxp (K.extC he) (K.extD hx) pex (K.angCD he hx)) (K.sup_l (K.extC hd) (K.extD hx) pdx) (K.sup_rC hd (K.extD hx) pdx) (K.btw' (K.extD hy) (K.extC he) (K.extD hz) pye pez (K.angDD hy hz pyz)) (K.btw' (K.extD hy) (K.extC hd) (K.extD hz) pyd pdz (K.angDD hy hz pyz)) (K.sup_l (K.extD hy) (K.extD hz) pyz) (K.sup_rD hy (K.extD hz) pyz) (K.hxp' (K.extD hy) (K.extD hz) pyz (K.angDD hy hz pyz)) (K.btw (K.extC he) (K.extC hd) (K.extD hz) ped pdz (K.angCD he hz)) (K.sup_l (K.extC he) (K.extD hz) pez) (K.sup_rC he (K.extD hz) pez) (K.sup_l (K.extC hd) (K.extD hz) pdz) (K.sup_rC hd (K.extD hz) pdz) (K.tri (K.extD hz) (K.extD hx) szx))

theorem no_CDDCs (K : Config G a b) {x y z d e : Pt}
    (hx : InC G a b x)
    (hy : InC G a b y)
    (hz : InC G a b z)
    (hd : InD G a b d)
    (he : InD G a b e)
    (pxd : Prec G a b x d)
    (pde : Prec G a b d e)
    (pey : Prec G a b e y)
    (szy : Sub G z y) : False := by
  have pxe := K.prec_trans (K.extC hx) (K.extD hd) (K.extD he) pxd pde
  have pdy := K.prec_trans (K.extD hd) (K.extD he) (K.extC hy) pde pey
  have pxy := K.prec_trans (K.extC hx) (K.extD hd) (K.extC hy) pxd pdy
  have pdz := K.inherit_rCD hz hy hd szy pdy
  have pez := K.inherit_rCD hz hy he szy pey
  have pxz := K.prec_trans (K.extC hx) (K.extD hd) (K.extC hz) pxd pdz
  exact G.no7 (G.memR (G.memR K.hb)) K.ha hx.1 (G.memR (G.memR hd.1)) (G.memR (G.memR he.1)) (G.memR (G.memR hz.1)) (G.memR (G.memR hy.1))
    (sg_no_CDDCs G.toGeo K.na K.nb (K.next (K.extC hx)) (K.next (K.extC hy)) (K.next (K.extC hz)) (K.next (K.extD hd)) (K.next (K.extD he)) K.hab hx.2 hy.2 hz.2 hd.2 he.2 (K.sup_l (K.extC hx) (K.extD hd) pxd) (K.sup_rC hx (K.extD hd) pxd) (K.hxp (K.extC hx) (K.extD hd) pxd (K.angCD hx hd)) (K.btw (K.extC hx) (K.extD hd) (K.extD he) pxd pde (K.angCD hx he)) (K.btw (K.extC hx) (K.extD hd) (K.extC hy) pxd pdy (K.angCC hx hy pxy)) (K.sup_l (K.extC hx) (K.extD he) pxe) (K.sup_rC hx (K.extD he) pxe) (K.hxp (K.extC hx) (K.extD he) pxe (K.angCD hx he)) (K.btw (K.extC hx) (K.extD he) (K.extC hy) pxe pey (K.angCC hx hy pxy)) (K.sup_l (K.extC hx) (K.extC hy) pxy) (K.sup_rC hx (K.extC hy) pxy) (K.hxp (K.extC hx) (K.extC hy) pxy (K.angCC hx hy pxy)) (K.sup_l (K.extD hd) (K.extD he) pde) (K.sup_rD hd (K.extD he) pde) (K.hxp' (K.extD hd) (K.extD he) pde (K.angDD hd he pde)) (K.btw' (K.extD hd) (K.extD he) (K.extC hy) pde pey (K.angCD hy hd)) (K.sup_l (K.extD hd) (K.extC hy) pdy) (K.sup_rD hd (K.extC hy) pdy) (K.hxp' (K.extD hd) (K.extC hy) pdy (K.angCD hy hd)) (K.sup_l (K.extD he) (K.extC hy) pey) (K.sup_rD he (K.extC hy) pey) (K.hxp' (K.extD he) (K.extC hy) pey (K.angCD hy he)) (K.btw (K.extC hx) (K.extD hd) (K.extC hz) pxd pdz (K.angCC hx hz pxz)) (K.btw (K.extC hx) (K.extD he) (K.extC hz) pxe pez (K.angCC hx hz pxz)) (K.sup_l (K.extC hx) (K.extC hz) pxz) (K.sup_rC hx (K.extC hz) pxz) (K.hxp (K.extC hx) (K.extC hz) pxz (K.angCC hx hz pxz)) (K.btw' (K.extD hd) (K.extD he) (K.extC hz) pde pez (K.angCD hz hd)) (K.sup_l (K.extD hd) (K.extC hz) pdz) (K.sup_rD hd (K.extC hz) pdz) (K.hxp' (K.extD hd) (K.extC hz) pdz (K.angCD hz hd)) (K.tri (K.extC hz) (K.extC hy) szy))

theorem no_DsCCD (K : Config G a b) {x y z d e : Pt}
    (hx : InD G a b x)
    (hy : InD G a b y)
    (hz : InD G a b z)
    (hd : InC G a b d)
    (he : InC G a b e)
    (pye : Prec G a b y e)
    (ped : Prec G a b e d)
    (pdx : Prec G a b d x)
    (szy : Sub G z y) : False := by
  have pyd := K.prec_trans (K.extD hy) (K.extC he) (K.extC hd) pye ped
  have pex := K.prec_trans (K.extC he) (K.extC hd) (K.extD hx) ped pdx
  have pyx := K.prec_trans (K.extD hy) (K.extC he) (K.extD hx) pye pex
  have pze := K.inherit_lDC hz hy he szy pye
  have pzd := K.inherit_lDC hz hy hd szy pyd
  have pzx := K.prec_trans (K.extD hz) (K.extC hd) (K.extD hx) pzd pdx
  exact G.no7 K.ha K.hb hx.1 hd.1 he.1 (G.memR (G.memR hz.1)) (G.memR (G.memR hy.1))
    (sg_no_DsCCD G.toGeo K.na K.nb (K.next (K.extD hx)) (K.next (K.extD hy)) (K.next (K.extC hd)) (K.next (K.extC he)) K.hab hx.2 hy.2 hz.2 hd.2 he.2 (K.sup_l (K.extD hy) (K.extC he) pye) (K.sup_rD hy (K.extC he) pye) (K.hxp' (K.extD hy) (K.extC he) pye (K.angCD he hy)) (K.btw' (K.extD hy) (K.extC he) (K.extC hd) pye ped (K.angCD hd hy)) (K.btw' (K.extD hy) (K.extC he) (K.extD hx) pye pex (K.angDD hy hx pyx)) (K.sup_l (K.extD hy) (K.extC hd) pyd) (K.sup_rD hy (K.extC hd) pyd) (K.hxp' (K.extD hy) (K.extC hd) pyd (K.angCD hd hy)) (K.btw' (K.extD hy) (K.extC hd) (K.extD hx) pyd pdx (K.angDD hy hx pyx)) (K.sup_l (K.extD hy) (K.extD hx) pyx) (K.sup_rD hy (K.extD hx) pyx) (K.hxp' (K.extD hy) (K.extD hx) pyx (K.angDD hy hx pyx)) (K.sup_l (K.extC he) (K.extC hd) ped) (K.sup_rC he (K.extC hd) ped) (K.hxp (K.extC he) (K.extC hd) ped (K.angCC he hd ped)) (K.btw (K.extC he) (K.extC hd) (K.extD hx) ped pdx (K.angCD he hx)) (K.sup_l (K.extC he) (K.extD hx) pex) (K.sup_rC he (K.extD hx) pex) (K.hxp (K.extC he) (K.extD hx) pex (K.angCD he hx)) (K.sup_l (K.extC hd) (K.extD hx) pdx) (K.sup_rC hd (K.extD hx) pdx) (K.hxp (K.extC hd) (K.extD hx) pdx (K.angCD hd hx)) (K.sup_l (K.extD hz) (K.extC he) pze) (K.sup_rD hz (K.extC he) pze) (K.btw' (K.extD hz) (K.extC he) (K.extC hd) pze ped (K.angCD hd hz)) (K.btw' (K.extD hz) (K.extC he) (K.extD hx) pze pex (K.angDD hz hx pzx)) (K.sup_l (K.extD hz) (K.extC hd) pzd) (K.sup_rD hz (K.extC hd) pzd) (K.btw' (K.extD hz) (K.extC hd) (K.extD hx) pzd pdx (K.angDD hz hx pzx)) (K.sup_l (K.extD hz) (K.extD hx) pzx) (K.tri (K.extD hz) (K.extD hy) szy))

theorem no_CsDCs (K : Config G a b) {x y z w d : Pt}
    (hx : InC G a b x)
    (hy : InC G a b y)
    (hz : InC G a b z)
    (hw : InC G a b w)
    (hd : InD G a b d)
    (pxd : Prec G a b x d)
    (pdy : Prec G a b d y)
    (szx : Sub G z x)
    (swy : Sub G w y) : False := by
  have pxy := K.prec_trans (K.extC hx) (K.extD hd) (K.extC hy) pxd pdy
  have pzd := K.inherit_lCD hz hx hd szx pxd
  have pdw := K.inherit_rCD hw hy hd swy pdy
  have pzy := K.prec_trans (K.extC hz) (K.extD hd) (K.extC hy) pzd pdy
  have pxw := K.prec_trans (K.extC hx) (K.extD hd) (K.extC hw) pxd pdw
  have pzw := K.prec_trans (K.extC hz) (K.extD hd) (K.extC hw) pzd pdw
  exact G.no7 (G.memR (G.memR K.hb)) K.ha hx.1 hz.1 (G.memR (G.memR hd.1)) (G.memR (G.memR hw.1)) (G.memR (G.memR hy.1))
    (sg_no_CsDCs G.toGeo K.na K.nb (K.next (K.extC hx)) (K.next (K.extC hy)) (K.next (K.extC hw)) (K.next (K.extD hd)) K.hab hx.2 hy.2 hz.2 hw.2 hd.2 (K.sup_l (K.extC hx) (K.extD hd) pxd) (K.sup_rC hx (K.extD hd) pxd) (K.hxp (K.extC hx) (K.extD hd) pxd (K.angCD hx hd)) (K.btw (K.extC hx) (K.extD hd) (K.extC hy) pxd pdy (K.angCC hx hy pxy)) (K.sup_l (K.extC hx) (K.extC hy) pxy) (K.sup_rC hx (K.extC hy) pxy) (K.hxp (K.extC hx) (K.extC hy) pxy (K.angCC hx hy pxy)) (K.sup_l (K.extD hd) (K.extC hy) pdy) (K.sup_rD hd (K.extC hy) pdy) (K.hxp' (K.extD hd) (K.extC hy) pdy (K.angCD hy hd)) (K.sup_l (K.extC hz) (K.extD hd) pzd) (K.sup_rC hz (K.extD hd) pzd) (K.hxp (K.extC hz) (K.extD hd) pzd (K.angCD hz hd)) (K.btw (K.extC hz) (K.extD hd) (K.extC hy) pzd pdy (K.angCC hz hy pzy)) (K.sup_l (K.extC hz) (K.extC hy) pzy) (K.sup_rC hz (K.extC hy) pzy) (K.btw (K.extC hx) (K.extD hd) (K.extC hw) pxd pdw (K.angCC hx hw pxw)) (K.sup_l (K.extC hx) (K.extC hw) pxw) (K.sup_rC hx (K.extC hw) pxw) (K.hxp (K.extC hx) (K.extC hw) pxw (K.angCC hx hw pxw)) (K.sup_l (K.extD hd) (K.extC hw) pdw) (K.sup_rD hd (K.extC hw) pdw) (K.hxp' (K.extD hd) (K.extC hw) pdw (K.angCD hw hd)) (K.btw (K.extC hz) (K.extD hd) (K.extC hw) pzd pdw (K.angCC hz hw pzw)) (K.sup_l (K.extC hz) (K.extC hw) pzw) (K.tri (K.extC hz) (K.extC hx) szx) (K.tri (K.extC hw) (K.extC hy) swy))

theorem no_DsCDs (K : Config G a b) {x y z w d : Pt}
    (hx : InD G a b x)
    (hy : InD G a b y)
    (hz : InD G a b z)
    (hw : InD G a b w)
    (hd : InC G a b d)
    (pyd : Prec G a b y d)
    (pdx : Prec G a b d x)
    (szx : Sub G z x)
    (swy : Sub G w y) : False := by
  have pyx := K.prec_trans (K.extD hy) (K.extC hd) (K.extD hx) pyd pdx
  have pdz := K.inherit_rDC hz hx hd szx pdx
  have pwd := K.inherit_lDC hw hy hd swy pyd
  have pyz := K.prec_trans (K.extD hy) (K.extC hd) (K.extD hz) pyd pdz
  have pwx := K.prec_trans (K.extD hw) (K.extC hd) (K.extD hx) pwd pdx
  have pwz := K.prec_trans (K.extD hw) (K.extC hd) (K.extD hz) pwd pdz
  exact G.no7 K.ha K.hb hx.1 hz.1 hd.1 (G.memR (G.memR hw.1)) (G.memR (G.memR hy.1))
    (sg_no_DsCDs G.toGeo K.na K.nb (K.next (K.extD hx)) (K.next (K.extD hy)) (K.next (K.extD hw)) (K.next (K.extC hd)) K.hab hx.2 hy.2 hz.2 hw.2 hd.2 (K.sup_l (K.extD hy) (K.extC hd) pyd) (K.sup_rD hy (K.extC hd) pyd) (K.hxp' (K.extD hy) (K.extC hd) pyd (K.angCD hd hy)) (K.btw' (K.extD hy) (K.extC hd) (K.extD hx) pyd pdx (K.angDD hy hx pyx)) (K.sup_l (K.extD hy) (K.extD hx) pyx) (K.sup_rD hy (K.extD hx) pyx) (K.hxp' (K.extD hy) (K.extD hx) pyx (K.angDD hy hx pyx)) (K.sup_l (K.extC hd) (K.extD hx) pdx) (K.sup_rC hd (K.extD hx) pdx) (K.hxp (K.extC hd) (K.extD hx) pdx (K.angCD hd hx)) (K.btw' (K.extD hy) (K.extC hd) (K.extD hz) pyd pdz (K.angDD hy hz pyz)) (K.sup_l (K.extD hy) (K.extD hz) pyz) (K.sup_rD hy (K.extD hz) pyz) (K.hxp' (K.extD hy) (K.extD hz) pyz (K.angDD hy hz pyz)) (K.sup_l (K.extC hd) (K.extD hz) pdz) (K.sup_rC hd (K.extD hz) pdz) (K.hxp (K.extC hd) (K.extD hz) pdz (K.angCD hd hz)) (K.sup_l (K.extD hw) (K.extC hd) pwd) (K.sup_rD hw (K.extC hd) pwd) (K.hxp' (K.extD hw) (K.extC hd) pwd (K.angCD hd hw)) (K.btw' (K.extD hw) (K.extC hd) (K.extD hx) pwd pdx (K.angDD hw hx pwx)) (K.sup_l (K.extD hw) (K.extD hx) pwx) (K.sup_rD hw (K.extD hx) pwx) (K.hxp' (K.extD hw) (K.extD hx) pwx (K.angDD hw hx pwx)) (K.btw' (K.extD hw) (K.extC hd) (K.extD hz) pwd pdz (K.angDD hw hz pwz)) (K.sup_l (K.extD hw) (K.extD hz) pwz) (K.tri (K.extD hz) (K.extD hx) szx) (K.tri (K.extD hw) (K.extD hy) swy))

end ErdosSzekeres.CapOrbit
