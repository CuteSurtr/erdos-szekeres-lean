import N857Enc.Atoms
import N857Enc.CubesData

/-!
# N857Enc.Clauses: exact structured clause families of `lazymono_diag.cpp` (Std-only)

Every clause family is written with pure `List` combinators so `N857Geo` can reason by `List.mem_flatMap`
without unfolding imperative loops. Both the exact runtime stream `renderCubeS` (matching `lazymono_diag.cpp`
clause-for-clause) and the theorem-only universal closure `fullS` (including all valid lazy signotope and
chain-step clauses) are defined here, together with `renderCubeS_subset_fullS`.
-/

namespace N857Enc

def flipIf (bit : Bool) (l : SLit) : SLit := if bit then l.neg else l

def distinct4 (a b c d : Fin 56) : Bool :=
  decide (a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d)

/-! ### 1. Fixed states and cube units -/

def fixedClauses : List (List SLit) :=
  [[selLit ⟨0, by decide⟩ true], [selLit ⟨1, by decide⟩ true]]

def cubeClauses (c : Cube) : List (List SLit) :=
  c.map fun p => [selLit p.1 p.2]

/-! ### 2. Empty & refined-domain exclusions -/

def pairClausesAt (u v : Fin 56) : List (List SLit) :=
  if u == v then []
  else if !can u v then
    [[selLit u false, selLit v false, (befLit u v).neg]]
  else
    let pre := [selLit u false, selLit v false, (befLit u v).neg]
    let capBds := ([⟨2, by decide⟩, ⟨3, by decide⟩] : List (Fin 4)).flatMap fun k =>
      (if mx0 u v < k.val then [pre ++ [capGeLit u v k false]] else []) ++
      (if mn0 u v ≥ k.val then [pre ++ [capGeLit u v k true]] else [])
    let cupBds := ([⟨2, by decide⟩, ⟨3, by decide⟩, ⟨4, by decide⟩, ⟨5, by decide⟩] : List (Fin 6)).flatMap fun k =>
      (if mx1 u v < k.val then [pre ++ [cupGeLit u v k false]] else []) ++
      (if mn1 u v ≥ k.val then [pre ++ [cupGeLit u v k true]] else [])
    let aLo := mn0 u v
    let aHi := mx0 u v
    let bLo := mn1 u v
    let bHi := mx1 u v
    let holes := (List.range (aHi + 1 - aLo)).flatMap fun da =>
      let a := aLo + da
      (List.range (bHi + 1 - bLo)).flatMap fun db =>
        let b := bLo + db
        if a ≤ 3 ∧ b ≤ 5 ∧ !domRef (prof u) (prof v) a b then
          let l1 := if a ≥ 2 then [capGeLit u v (d4 a) false] else []
          let l2 := if a < 3 then [capGeLit u v (d4 (a + 1)) true] else []
          let l3 := if b ≥ 2 then [cupGeLit u v (d6 b) false] else []
          let l4 := if b < 5 then [cupGeLit u v (d6 (b + 1)) true] else []
          [pre ++ l1 ++ l2 ++ l3 ++ l4]
        else []
    capBds ++ cupBds ++ holes

def pairClauses : List (List SLit) :=
  fr56.flatMap fun u => fr56.flatMap fun v => pairClausesAt u v

/-! ### 3. Threshold monotonicity -/

def monoClausesAt (i j : Fin 56) : List (List SLit) :=
  if i.val < j.val then
    let capM := [[selLit i false, selLit j false, capGeLit i j ⟨3, by decide⟩ false, capGeLit i j ⟨2, by decide⟩ true]]
    let cupM := ([⟨2, by decide⟩, ⟨3, by decide⟩, ⟨4, by decide⟩] : List (Fin 6)).map fun k =>
      [selLit i false, selLit j false, cupGeLit i j (d6 (k.val + 1)) false, cupGeLit i j k true]
    capM ++ cupM
  else []

def monoClauses : List (List SLit) :=
  fr56.flatMap fun i => fr56.flatMap fun j => monoClausesAt i j

/-! ### 4. Corner attainment -/

def cornerWitClauses (t s : Fin 56) (ca : Fin 4) (cb : Fin 6) : List (List SLit) :=
  let nw : SLit := (false, .cw t ca cb s)
  [[nw, selLit s true], [nw, befLit s t]] ++
  (if ca.val ≥ 2 && mn0 s t < ca.val then [[nw, capGeLit s t ca true]] else []) ++
  (if ca.val < 3 && mx0 s t ≥ ca.val + 1 then [[nw, capGeLit s t (d4 (ca.val + 1)) false]] else []) ++
  (if cb.val ≥ 2 && mn1 s t < cb.val then [[nw, cupGeLit s t cb true]] else []) ++
  (if cb.val < 5 && mx1 s t ≥ cb.val + 1 then [[nw, cupGeLit s t (d6 (cb.val + 1)) false]] else [])

def cornerClausesAt (t : Fin 56) (a : Nat) : List (List SLit) :=
  if t.val ≥ 1 ∧ a < 3 then
    let pt := prof t
    let b := pt.col a
    if b > 0 ∧ b ≤ 5 ∧ !(a + 1 < 3 && pt.col (a + 1) == b) then
      let ca : Fin 4 := d4 (a + 1)
      let cb : Fin 6 := d6 b
      let wits := fr56.filter fun s => s ≠ t && can s t && domRef (prof s) pt (a + 1) b
      let defCls := wits.flatMap fun s => cornerWitClauses t s ca cb
      let disj := selLit t false :: wits.map fun s => (true, .cw t ca cb s)
      defCls ++ [disj]
    else []
  else []

def cornerClauses : List (List SLit) :=
  fr56.flatMap fun t => (List.range 3).flatMap fun a => cornerClausesAt t a

/-! ### 5. Forced positive triples `TT` -/

def ttClausesAt (a b c : Fin 56) : List (List SLit) :=
  if a.val < b.val ∧ b.val < c.val then
    (if tt a b c then [[selLit a false, selLit b false, selLit c false, oriLit a b c]] else []) ++
    (if tt a c b then [[selLit a false, selLit b false, selLit c false, (oriLit a b c).neg]] else [])
  else []

def ttClauses : List (List SLit) :=
  fr56.flatMap fun a => fr56.flatMap fun b => fr56.flatMap fun c => ttClausesAt a b c

/-! ### 6. Transitivity, cap/cup growth, exact-level chain bounds and k=3 base -/

def tripleClausesAt (a b c : Fin 56) : List (List SLit) :=
  if can a b && c ≠ a && can b c then
    let pre := [selLit a false, selLit b false, selLit c false]
    let preB := pre ++ [(befLit a b).neg, (befLit b c).neg]
    let trans := [preB ++ [befLit a c]]
    if !can a c then trans
    else
      let o := oriLit a b c
      let capG := ([1, 2, 3] : List Nat).flatMap fun k =>
        if mx0 a b < k || (k < 3 && mn0 b c ≥ k + 1) then []
        else
          let l1 := if k ≥ 2 && mn0 a b < k then [capGeLit a b (d4 k) false] else []
          let l2 := if k < 3 then [capGeLit b c (d4 (k + 1)) true] else []
          [preB ++ [o] ++ l1 ++ l2]
      let cupG := ([1, 2, 3, 4, 5] : List Nat).flatMap fun k =>
        if mx1 a b < k || (k < 5 && mn1 b c ≥ k + 1) then []
        else
          let l1 := if k ≥ 2 && mn1 a b < k then [cupGeLit a b (d6 k) false] else []
          let l2 := if k < 5 then [cupGeLit b c (d6 (k + 1)) true] else []
          [preB ++ [o.neg] ++ l1 ++ l2]
      let chainCls :=
        if !isStart (prof a) then []
        else
          let cBds := ([3, 4] : List Nat).flatMap fun k =>
            if hasCvar a b c k then
              let nv : SLit := (false, .chC (d5 k) a b c)
              (if mn0 b c < k - 1 then [pre ++ [nv, capGeLit b c (d4 (k - 1)) true]] else []) ++
              (if k ≤ 3 && mx0 b c ≥ k then [pre ++ [nv, capGeLit b c (d4 k) false]] else [])
            else []
          let uBds := ([3, 4, 5, 6] : List Nat).flatMap fun k =>
            if hasUvar a b c k then
              let nv : SLit := (false, .chU (d7 k) a b c)
              (if mn1 b c < k - 1 then [pre ++ [nv, cupGeLit b c (d6 (k - 1)) true]] else []) ++
              (if k ≤ 5 && mx1 b c ≥ k then [pre ++ [nv, cupGeLit b c (d6 k) false]] else [])
            else []
          let c3 :=
            if hasCvar a b c 3 then
              let l1 := if mx0 a b ≥ 2 then [capGeLit a b ⟨2, by decide⟩ true] else []
              let l2 := if mx0 b c ≥ 3 then [capGeLit b c ⟨3, by decide⟩ true] else []
              [preB ++ [o, (true, .chC ⟨3, by decide⟩ a b c)] ++ l1 ++ l2]
            else []
          let u3 :=
            if hasUvar a b c 3 then
              let l1 := if mx1 a b ≥ 2 then [cupGeLit a b ⟨2, by decide⟩ true] else []
              let l2 := if mx1 b c ≥ 3 then [cupGeLit b c ⟨3, by decide⟩ true] else []
              [preB ++ [o.neg, (true, .chU ⟨3, by decide⟩ a b c)] ++ l1 ++ l2]
            else []
          cBds ++ uBds ++ c3 ++ u3
      trans ++ capG ++ cupG ++ chainCls
  else []

def tripleClauses : List (List SLit) :=
  fr56.flatMap fun a => fr56.flatMap fun b => fr56.flatMap fun c => tripleClausesAt a b c

/-! ### 7. Polygon endpoints (`CE`, `UE`, and `¬CE ∨ ¬UE`) -/

def endpointLinkAt (p u q : Fin 56) : List (List SLit) :=
  if can p u && q ≠ p && can u q && can p q && reach56.getJoint p.val q.val then
    let pre := [selLit p false, selLit u false, selLit q false]
    (if hasCvar p u q 4 then [pre ++ [(false, .chC ⟨4, by decide⟩ p u q), (true, .ce p q)]] else []) ++
    (if hasUvar p u q 6 then [pre ++ [(false, .chU ⟨6, by decide⟩ p u q), (true, .ue p q)]] else [])
  else []

def hasCE (p q : Fin 56) : Bool :=
  reach56.getJoint p.val q.val && can p q &&
    fr56.any fun u => can p u && q ≠ p && can u q && hasCvar p u q 4

def hasUE (p q : Fin 56) : Bool :=
  reach56.getJoint p.val q.val && can p q &&
    fr56.any fun u => can p u && q ≠ p && can u q && hasUvar p u q 6

def endpointClauses : List (List SLit) :=
  (fr56.flatMap fun p => fr56.flatMap fun u => fr56.flatMap fun q => endpointLinkAt p u q) ++
  (fr56.flatMap fun p => fr56.flatMap fun q =>
    if hasCE p q && hasUE p q then
      [[selLit p false, selLit q false, (false, .ce p q), (false, .ue p q)]]
    else [])

/-! ### 8. Coupled-row clauses -/

def rowClause (T : List (Fin 56)) : List SLit :=
  T.map fun s => selLit s false

def rowClauses (R : List (List (Fin 56))) : List (List SLit) :=
  R.map rowClause

/-! ### 9. Sinz sequential counter on `-sel[2..55]` + hole-budget unit -/

def sinzClauses (Lstop : Nat) : List (List SLit) :=
  let kmax := min 54 (Lstop + 1)
  let init := if kmax ≥ 1 then [[selLit ⟨2, by decide⟩ true, (true, .sc ⟨0, by decide⟩ ⟨1, by decide⟩)]] else []
  let steps := (List.finRange 53).flatMap fun idx =>
    let i := idx.val + 1
    let hi : i < 54 := by omega
    let hi' : i + 2 < 56 := by omega
    let si : Fin 54 := ⟨i, hi⟩
    let sprev : Fin 54 := ⟨idx.val, by omega⟩
    let sLit := selLit ⟨i + 2, hi'⟩ true
    let j1 := if kmax ≥ 1 then
      [[sLit, (true, .sc si ⟨1, by decide⟩)], [(false, .sc sprev ⟨1, by decide⟩), (true, .sc si ⟨1, by decide⟩)]]
    else []
    let lim := min (i + 1) kmax
    let jMore := (List.range (lim - 1)).flatMap fun dj =>
      let j := dj + 2
      if hj : j < 55 then
        let sj : Fin 55 := ⟨j, hj⟩
        let sjPrev : Fin 55 := ⟨j - 1, by omega⟩
        (if j ≤ i then [[(false, .sc sprev sj), (true, .sc si sj)]] else []) ++
        [[sLit, (false, .sc sprev sjPrev), (true, .sc si sj)]]
      else []
    j1 ++ jMore
  init ++ steps

def cardLimitClauses (Lstop : Nat) : List (List SLit) :=
  if h : Lstop + 1 ≤ min 54 (Lstop + 1) then
    [[(false, .sc ⟨53, by decide⟩ ⟨Lstop + 1, by omega⟩)]]
  else []

/-! ### 10. Lazy signotope packets (`S`) and chain-step extensions (`C`) -/

def sigClausesAt (a b c d : Fin 56) : List (List SLit) :=
  if distinct4 a b c d then
    let pre := [selLit a false, selLit b false, selLit c false, selLit d false,
                (befLit a b).neg, (befLit b c).neg, (befLit c d).neg]
    let t0 := oriLit a b c
    let t1 := oriLit a b d
    let t2 := oriLit a c d
    let t3 := oriLit b c d
    bad4.map fun pat =>
      pre ++ [flipIf pat.1 t0, flipIf pat.2.1 t1, flipIf pat.2.2.1 t2, flipIf pat.2.2.2 t3]
  else []

def chStepClauseAt (kind : Bool) (k : Nat) (a b c d : Fin 56) : List (List SLit) :=
  if !distinct4 a b c d then []
  else
    let pre := [selLit a false, selLit b false, selLit c false, selLit d false]
    let o := oriLit b c d
    if !kind then
      if k == 3 && hasCvar a b c 3 && hasCvar a c d 4 then
        [pre ++ [(false, .chC ⟨3, by decide⟩ a b c), (befLit c d).neg, o, (true, .chC ⟨4, by decide⟩ a c d)]]
      else []
    else
      if hk : 3 ≤ k ∧ k ≤ 5 then
        if hasUvar a b c k && hasUvar a c d (k + 1) then
          let extra := if k + 1 ≤ 5 && mx1 c d ≥ k + 1 then [cupGeLit c d (d6 (k + 1)) true] else []
          [pre ++ [(false, .chU ⟨k, by omega⟩ a b c), (befLit c d).neg, o.neg,
                   (true, .chU ⟨k + 1, by omega⟩ a c d)] ++ extra]
        else []
      else []

inductive LazyDesc where
  | sig (a b c d : Fin 56)
  | ch (kind : Bool) (k : Nat) (a b c d : Fin 56)
  deriving DecidableEq, Repr

def lazyDescClauses : LazyDesc → List (List SLit)
  | .sig a b c d => sigClausesAt a b c d
  | .ch kind k a b c d => chStepClauseAt kind k a b c d

/-! ### Universal closure `baseS` / `fullS` vs runtime `renderCubeS` -/

noncomputable def allSigClauses : List (List SLit) :=
  fr56.flatMap fun a => fr56.flatMap fun b => fr56.flatMap fun c => fr56.flatMap fun d =>
    sigClausesAt a b c d

noncomputable def allChStepClauses : List (List SLit) :=
  ([false, true] : List Bool).flatMap fun kind =>
  ([3, 4, 5] : List Nat).flatMap fun k =>
  fr56.flatMap fun a => fr56.flatMap fun b => fr56.flatMap fun c => fr56.flatMap fun d =>
    chStepClauseAt kind k a b c d

/-- Cube-free universal CNF (sound for every geometric `Model` with `|S| ≥ 56 - Lstop`). -/
noncomputable def baseS (Lstop : Nat) (R : List (List (Fin 56))) : List (List SLit) :=
  fixedClauses ++ pairClauses ++ monoClauses ++ cornerClauses ++ ttClauses ++
  tripleClauses ++ endpointClauses ++ rowClauses R ++ sinzClauses Lstop ++
  allSigClauses ++ allChStepClauses ++ cardLimitClauses Lstop

/-- Cube-augmented universal CNF. -/
noncomputable def fullS (Lstop : Nat) (R : List (List (Fin 56))) (c : Cube) : List (List SLit) :=
  fixedClauses ++ cubeClauses c ++ pairClauses ++ monoClauses ++ cornerClauses ++ ttClauses ++
  tripleClauses ++ endpointClauses ++ rowClauses R ++ sinzClauses Lstop ++
  allSigClauses ++ allChStepClauses ++ cardLimitClauses Lstop

noncomputable def baseCnf (Lstop : Nat) (R : List (List (Fin 56))) : List (List Int) :=
  (baseS Lstop R).map (toDimacs Lstop)

noncomputable def fullCnf (Lstop : Nat) (R : List (List (Fin 56))) (c : Cube) : List (List Int) :=
  (fullS Lstop R c).map (toDimacs Lstop)

/-- Exact runtime clause sequence matching `lazymono_diag.cpp` lines 207-582! -/
def renderCubeS (Lstop : Nat) (R : List (List (Fin 56))) (c : Cube) (lazy : List LazyDesc) : List (List SLit) :=
  fixedClauses ++ cubeClauses c ++ pairClauses ++ monoClauses ++ cornerClauses ++ ttClauses ++
  tripleClauses ++ endpointClauses ++ rowClauses R ++ sinzClauses Lstop ++
  (lazy.flatMap lazyDescClauses) ++ cardLimitClauses Lstop

def renderCubeCnf (Lstop : Nat) (R : List (List (Fin 56))) (c : Cube) (lazy : List LazyDesc) : List (List Int) :=
  (renderCubeS Lstop R c lazy).map (toDimacs Lstop)

/-! ### Membership lemmas: every runtime clause is in `fullS`! -/

theorem mem_fr56 (a : Fin 56) : a ∈ fr56 := by
  unfold fr56 List.finRange
  exact List.mem_ofFn.2 ⟨a, rfl⟩

theorem mem_allSigClauses {a b c d : Fin 56} {cl : List SLit} (h : cl ∈ sigClausesAt a b c d) :
    cl ∈ allSigClauses := by
  unfold allSigClauses
  exact List.mem_flatMap.2 ⟨a, mem_fr56 a, List.mem_flatMap.2 ⟨b, mem_fr56 b,
    List.mem_flatMap.2 ⟨c, mem_fr56 c, List.mem_flatMap.2 ⟨d, mem_fr56 d, h⟩⟩⟩⟩

theorem mem_allChStepClauses {kind : Bool} {k : Nat} {a b c d : Fin 56} {cl : List SLit}
    (h : cl ∈ chStepClauseAt kind k a b c d) : cl ∈ allChStepClauses := by
  have hk : k ∈ ([3, 4, 5] : List Nat) := by
    unfold chStepClauseAt at h
    split at h
    · simp at h
    · cases kind
      · simp only [Bool.not_false, ↓reduceIte] at h
        split at h
        · rename_i hcond
          simp only [Bool.and_eq_true, beq_iff_eq] at hcond
          simp [hcond.1.1]
        · simp at h
      · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte] at h
        split at h
        · rename_i hcond
          have : k = 3 ∨ k = 4 ∨ k = 5 := by omega
          rcases this with rfl | rfl | rfl <;> simp
        · simp at h
  unfold allChStepClauses
  exact List.mem_flatMap.2 ⟨kind, by cases kind <;> simp,
    List.mem_flatMap.2 ⟨k, hk,
      List.mem_flatMap.2 ⟨a, mem_fr56 a, List.mem_flatMap.2 ⟨b, mem_fr56 b,
        List.mem_flatMap.2 ⟨c, mem_fr56 c, List.mem_flatMap.2 ⟨d, mem_fr56 d, h⟩⟩⟩⟩⟩⟩

theorem mem_fullS_of_mem_baseS {Lstop : Nat} {R : List (List (Fin 56))} {c : Cube} {cl : List SLit}
    (h : cl ∈ baseS Lstop R) : cl ∈ fullS Lstop R c := by
  simp only [baseS, fullS, List.mem_append] at h ⊢
  rcases h with ((((((((((h | h) | h) | h) | h) | h) | h) | h) | h) | h) | h) | h <;> simp [h]

theorem mem_fullS_of_mem_cube {Lstop : Nat} {R : List (List (Fin 56))} {c : Cube} {cl : List SLit}
    (h : cl ∈ cubeClauses c) : cl ∈ fullS Lstop R c := by
  simp only [fullS, List.mem_append, h, true_or, or_true]

/-- **Every clause emitted by `renderCubeS` for ANY lazy descriptor list is in `fullS`.** -/
theorem renderCubeS_subset_fullS (Lstop : Nat) (R : List (List (Fin 56))) (c : Cube) (lazy : List LazyDesc) :
    ∀ cl ∈ renderCubeS Lstop R c lazy, cl ∈ fullS Lstop R c := by
  intro cl hcl
  simp only [renderCubeS, fullS, List.mem_append] at hcl ⊢
  rcases hcl with (((((((((((hcl | hcl) | hcl) | hcl) | hcl) | hcl) | hcl) | hcl) | hcl) | hcl) | hcl) | hcl)
  · simp [hcl]
  · simp [hcl]
  · simp [hcl]
  · simp [hcl]
  · simp [hcl]
  · simp [hcl]
  · simp [hcl]
  · simp [hcl]
  · simp [hcl]
  · simp [hcl]
  · obtain ⟨d, -, hd⟩ := List.mem_flatMap.1 hcl
    cases d with
    | sig a b c' d' =>
      have hm := mem_allSigClauses hd
      simp [hm]
    | ch kind k a b c' d' =>
      have hm := mem_allChStepClauses hd
      simp [hm]
  · simp [hcl]

theorem renderCubeCnf_subset_fullCnf (Lstop : Nat) (R : List (List (Fin 56))) (c : Cube) (lazy : List LazyDesc) :
    ∀ cl ∈ renderCubeCnf Lstop R c lazy, cl ∈ fullCnf Lstop R c := by
  intro cl hcl
  obtain ⟨s, hs, rfl⟩ := List.mem_map.1 hcl
  exact List.mem_map_of_mem (renderCubeS_subset_fullS Lstop R c lazy s hs)

theorem mem_fullS_of_row_subset {Lstop : Nat} {R₁ R₂ : List (List (Fin 56))} {c : Cube} {cl : List SLit}
    (hR : ∀ T ∈ R₁, T ∈ R₂) (hcl : cl ∈ fullS Lstop R₁ c) : cl ∈ fullS Lstop R₂ c := by
  simp only [fullS, List.mem_append] at hcl ⊢
  rcases hcl with ((((((((((((h | h) | h) | h) | h) | h) | h) | h) | h) | h) | h) | h) | h)
  · simp [h]
  · simp [h]
  · simp [h]
  · simp [h]
  · simp [h]
  · simp [h]
  · simp [h]
  · simp [h]
  · obtain ⟨T, hT, rfl⟩ := List.mem_map.1 h
    have hm : rowClause T ∈ rowClauses R₂ := List.mem_map_of_mem (hR T hT)
    simp [hm]
  · simp [h]
  · simp [h]
  · simp [h]
  · simp [h]

/-- Every clause emitted with any prefix `R.take k` of `R` is still in `fullCnf Lstop R c`. -/
theorem renderCubeCnf_take_subset_fullCnf (Lstop k : Nat) (R : List (List (Fin 56))) (c : Cube) (lazy : List LazyDesc) :
    ∀ cl ∈ renderCubeCnf Lstop (R.take k) c lazy, cl ∈ fullCnf Lstop R c := by
  intro cl hcl
  obtain ⟨s, hs, rfl⟩ := List.mem_map.1 hcl
  exact List.mem_map_of_mem (mem_fullS_of_row_subset (fun _ hT => List.mem_of_mem_take hT)
    (renderCubeS_subset_fullS Lstop (R.take k) c lazy s hs))

end N857Enc
