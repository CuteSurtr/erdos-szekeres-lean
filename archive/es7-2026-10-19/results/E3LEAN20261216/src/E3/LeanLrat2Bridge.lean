import E3.Bridge

/-!
# E3.LeanLrat2Bridge: Exact `String.posOf` / `String.extract` bridge for `LeanLrat2.lean` (Std-only)

Proves that `LEANLRAT20261125/tools/LeanLrat2.lean`'s exact runtime string-splitting functions:
- `lrHead s := s.extract 0 (s.posOf '\n')`
- `lrBody s := let p := s.posOf '\n'; s.extract (s.next p) s.endPos`

split any string of the form `String.mk (h ++ '\n' :: t)` (with `'\n' ∉ h`) into `String.mk h` and
`String.mk t`, and derives the exact verbatim `LeanLrat2` soundness theorem:
- `E3.textUnsat_of_leanlrat2`:
  `lrBody (CNF.dimacs cnf) = lrBody text → lrHead text = s!"p cnf {nv} {nc}" → LRAT.check proof cnf = true → TextUnsat text`
- `E3.unsat_of_leanlrat2_render`:
  for any well-formed `F`, if `EncB.render nv F` passes `LeanLrat2`, then `¬ EncB.DimacsSatisfiable F`.
-/

namespace E3

open EncB Std.Sat Std.Tactic.BVDecide

/-- Exact `head` function of `LEANLRAT20261125/tools/LeanLrat2.lean:63`. -/
def lrHead (s : String) : String :=
  s.extract 0 (s.posOf '\n')

/-- Exact `body` function of `LEANLRAT20261125/tools/LeanLrat2.lean:61`. -/
def lrBody (s : String) : String :=
  let p := s.posOf '\n'
  s.extract (s.next p) s.endPos

/-! ## UTF-8 position helpers on `List Char` -/

/-- UTF-8 byte length of a `List Char`, matching `String.utf8ByteSize`. -/
def utf8Len : List Char → Nat
  | [] => 0
  | c :: cs => c.utf8Size + utf8Len cs

theorem utf8Len_append (xs ys : List Char) : utf8Len (xs ++ ys) = utf8Len xs + utf8Len ys := by
  induction xs with
  | nil => simp [utf8Len]
  | cons c cs ih => simp [utf8Len, ih, Nat.add_assoc]

theorem utf8Len_eq_go (cs : List Char) : String.utf8ByteSize.go cs = utf8Len cs := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    simp only [String.utf8ByteSize.go, utf8Len, ih, Nat.add_comm]

theorem endPos_eq (cs : List Char) : (String.mk cs).endPos = ⟨utf8Len cs⟩ := by
  simp only [String.endPos, String.utf8ByteSize, utf8Len_eq_go]

theorem pos_add_char (p : String.Pos) (c : Char) : p + c = ⟨p.byteIdx + c.utf8Size⟩ := rfl

theorem utf8GetAux_prefix (xs : List Char) (c : Char) (ys : List Char) (p : String.Pos) :
    String.utf8GetAux (xs ++ c :: ys) p ⟨p.byteIdx + utf8Len xs⟩ = c := by
  induction xs generalizing p with
  | nil =>
    simp [utf8Len, String.utf8GetAux]
  | cons a as ih =>
    have hpos : 0 < a.utf8Size := Char.utf8Size_pos a
    have hne : p ≠ ⟨p.byteIdx + (a.utf8Size + utf8Len as)⟩ := by
      intro he
      have := congrArg String.Pos.byteIdx he
      dsimp at this
      omega
    simp only [List.cons_append, utf8Len, String.utf8GetAux, hne, ↓reduceIte]
    have heq : (⟨p.byteIdx + (a.utf8Size + utf8Len as)⟩ : String.Pos) =
        ⟨(p + a).byteIdx + utf8Len as⟩ := by
      rw [pos_add_char]
      exact congrArg String.Pos.mk (Nat.add_assoc _ _ _).symm
    rw [heq]
    exact ih (p + a)

theorem get_at_prefix (xs : List Char) (c : Char) (ys : List Char) :
    (String.mk (xs ++ c :: ys)).get ⟨utf8Len xs⟩ = c := by
  have h := utf8GetAux_prefix xs c ys 0
  simpa [String.get] using h

theorem next_at_prefix (xs : List Char) (c : Char) (ys : List Char) :
    (String.mk (xs ++ c :: ys)).next ⟨utf8Len xs⟩ = ⟨utf8Len xs + c.utf8Size⟩ := by
  simp only [String.next, get_at_prefix, pos_add_char]

theorem posOfAux_prefix (xs : List Char) (ys : List Char) :
    ∀ (pre : List Char) (suf : List Char),
      xs = pre ++ suf → '\n' ∉ suf →
      String.posOfAux (String.mk (xs ++ '\n' :: ys)) '\n' (String.mk (xs ++ '\n' :: ys)).endPos
        ⟨utf8Len pre⟩ = ⟨utf8Len xs⟩ := by
  intro pre suf hxs hno
  induction suf generalizing pre with
  | nil =>
    have hpre : pre = xs := by simpa using hxs.symm
    subst hpre
    rw [String.posOfAux]
    have hlt : (⟨utf8Len pre⟩ : String.Pos) < (String.mk (pre ++ '\n' :: ys)).endPos := by
      rw [endPos_eq, utf8Len_append]
      change utf8Len pre < utf8Len pre + ('\n'.utf8Size + utf8Len ys)
      have hpos : 0 < '\n'.utf8Size := Char.utf8Size_pos '\n'
      omega
    rw [dif_pos hlt]
    have hget : (String.mk (pre ++ '\n' :: ys)).get ⟨utf8Len pre⟩ = '\n' :=
      get_at_prefix pre '\n' ys
    simp [hget]
  | cons c cs ih =>
    rw [String.posOfAux]
    have hxs' : xs ++ '\n' :: ys = pre ++ c :: (cs ++ '\n' :: ys) := by
      rw [hxs]; simp [List.append_assoc]
    have hlt : (⟨utf8Len pre⟩ : String.Pos) < (String.mk (xs ++ '\n' :: ys)).endPos := by
      rw [hxs', endPos_eq, utf8Len_append]
      change utf8Len pre < utf8Len pre + (c.utf8Size + utf8Len (cs ++ '\n' :: ys))
      have hpos : 0 < c.utf8Size := Char.utf8Size_pos c
      omega
    rw [dif_pos hlt]
    have hget : (String.mk (xs ++ '\n' :: ys)).get ⟨utf8Len pre⟩ = c := by
      rw [hxs']; exact get_at_prefix pre c (cs ++ '\n' :: ys)
    have hne : c ≠ '\n' := fun e => hno (e ▸ List.mem_cons_self)
    have hbeq : ((String.mk (xs ++ '\n' :: ys)).get ⟨utf8Len pre⟩ == '\n') = false := by
      rw [hget]; exact beq_false_of_ne hne
    rw [hbeq]
    simp only [Bool.false_eq_true, ↓reduceIte]
    have hnext : (String.mk (xs ++ '\n' :: ys)).next ⟨utf8Len pre⟩ = ⟨utf8Len (pre ++ [c])⟩ := by
      rw [hxs', next_at_prefix, utf8Len_append]
      simp [utf8Len]
    rw [hnext]
    exact ih (pre ++ [c]) (by rw [hxs]; simp [List.append_assoc])
      (fun hm => hno (List.mem_cons_of_mem c hm))

theorem posOf_nl_prefix (xs ys : List Char) (hno : '\n' ∉ xs) :
    (String.mk (xs ++ '\n' :: ys)).posOf '\n' = ⟨utf8Len xs⟩ := by
  have h := posOfAux_prefix xs ys [] xs (by simp) hno
  simpa [String.posOf, utf8Len] using h

theorem extract_go2_prefix (xs ys : List Char) (p : String.Pos) :
    String.extract.go₂ (xs ++ ys) p ⟨p.byteIdx + utf8Len xs⟩ = xs := by
  induction xs generalizing p with
  | nil =>
    cases ys with
    | nil => simp [utf8Len, String.extract.go₂]
    | cons y ys => simp [utf8Len, String.extract.go₂]
  | cons a as ih =>
    have hpos : 0 < a.utf8Size := Char.utf8Size_pos a
    have hne : p ≠ ⟨p.byteIdx + (a.utf8Size + utf8Len as)⟩ := by
      intro he
      have := congrArg String.Pos.byteIdx he
      dsimp at this
      omega
    simp only [List.cons_append, utf8Len, String.extract.go₂, hne, ↓reduceIte]
    have heq : (⟨p.byteIdx + (a.utf8Size + utf8Len as)⟩ : String.Pos) =
        ⟨(p + a).byteIdx + utf8Len as⟩ := by
      rw [pos_add_char]
      exact congrArg String.Pos.mk (Nat.add_assoc _ _ _).symm
    rw [heq, ih (p + a)]

theorem extract_go1_skip (xs ys : List Char) (p e : String.Pos) :
    String.extract.go₁ (xs ++ ys) p ⟨p.byteIdx + utf8Len xs⟩ e =
      String.extract.go₂ ys ⟨p.byteIdx + utf8Len xs⟩ e := by
  induction xs generalizing p with
  | nil =>
    cases ys with
    | nil => simp [utf8Len, String.extract.go₁, String.extract.go₂]
    | cons y ys => simp [utf8Len, String.extract.go₁]
  | cons a as ih =>
    have hpos : 0 < a.utf8Size := Char.utf8Size_pos a
    have hne : p ≠ ⟨p.byteIdx + (a.utf8Size + utf8Len as)⟩ := by
      intro he
      have := congrArg String.Pos.byteIdx he
      dsimp at this
      omega
    simp only [List.cons_append, utf8Len, String.extract.go₁, hne, ↓reduceIte]
    have heq : (⟨p.byteIdx + (a.utf8Size + utf8Len as)⟩ : String.Pos) =
        ⟨(p + a).byteIdx + utf8Len as⟩ := by
      rw [pos_add_char]
      exact congrArg String.Pos.mk (Nat.add_assoc _ _ _).symm
    rw [heq]
    exact ih (p + a)

theorem lrHead_prefix (xs ys : List Char) (hno : '\n' ∉ xs) :
    lrHead (String.mk (xs ++ '\n' :: ys)) = String.mk xs := by
  unfold lrHead
  rw [posOf_nl_prefix xs ys hno]
  cases xs with
  | nil =>
    simp [String.extract, utf8Len]
  | cons a as =>
    have hpos : 0 < a.utf8Size := Char.utf8Size_pos a
    have hnotge : ¬ ((0 : String.Pos).byteIdx ≥ utf8Len (a :: as)) := by
      change ¬ (0 ≥ a.utf8Size + utf8Len as)
      omega
    simp only [String.extract, hnotge, ↓reduceIte]
    have hgo1 : String.extract.go₁ ((a :: as) ++ '\n' :: ys) 0 0 ⟨utf8Len (a :: as)⟩ =
        String.extract.go₂ ((a :: as) ++ '\n' :: ys) 0 ⟨utf8Len (a :: as)⟩ := by
      simp [String.extract.go₁]
    rw [hgo1]
    have hgo2 := extract_go2_prefix (a :: as) ('\n' :: ys) 0
    simpa using congrArg String.mk hgo2

theorem lrBody_prefix (xs ys : List Char) (hno : '\n' ∉ xs) :
    lrBody (String.mk (xs ++ '\n' :: ys)) = String.mk ys := by
  unfold lrBody
  dsimp only
  rw [posOf_nl_prefix xs ys hno, next_at_prefix xs '\n' ys, endPos_eq]
  cases ys with
  | nil =>
    have hge : utf8Len xs + '\n'.utf8Size ≥ utf8Len (xs ++ ['\n']) := by
      rw [utf8Len_append]; simp [utf8Len]
    simp [String.extract, hge]
  | cons b bs =>
    have hpos : 0 < b.utf8Size := Char.utf8Size_pos b
    have hnotge : ¬ (utf8Len xs + '\n'.utf8Size ≥ utf8Len (xs ++ '\n' :: b :: bs)) := by
      rw [utf8Len_append]; simp only [utf8Len]; omega
    simp only [String.extract, hnotge, ↓reduceIte]
    have hxs' : xs ++ '\n' :: b :: bs = (xs ++ ['\n']) ++ (b :: bs) := by
      simp [List.append_assoc]
    have hlen1 : utf8Len xs + '\n'.utf8Size = utf8Len (xs ++ ['\n']) := by
      rw [utf8Len_append]; simp [utf8Len]
    have hlen2 : utf8Len (xs ++ '\n' :: b :: bs) = utf8Len (xs ++ ['\n']) + utf8Len (b :: bs) := by
      rw [hxs', utf8Len_append]
    rw [hlen2, hxs', hlen1]
    have hskip := extract_go1_skip (xs ++ ['\n']) (b :: bs) ⟨0⟩ ⟨utf8Len (xs ++ ['\n']) + utf8Len (b :: bs)⟩
    have hgo2 := extract_go2_prefix (b :: bs) [] ⟨utf8Len (xs ++ ['\n'])⟩
    simp only [List.append_nil, Nat.zero_add] at hskip hgo2
    change String.mk (String.extract.go₁ (xs ++ ['\n'] ++ b :: bs) ⟨0⟩ ⟨utf8Len (xs ++ ['\n'])⟩
      ⟨utf8Len (xs ++ ['\n']) + utf8Len (b :: bs)⟩) = String.mk (b :: bs)
    rw [hskip, hgo2]

/-- `lrBody (Std.Sat.CNF.dimacs cnf)` is identically `dimacsBody cnf`. -/
theorem lrBody_dimacs (cnf : CNF Nat) : lrBody (CNF.dimacs cnf) = dimacsBody cnf := by
  have h1 : CNF.dimacs cnf = String.mk
      ((['p', ' ', 'c', 'n', 'f', ' '] ++ natDigits (maxLit 0 cnf + 1) ++
        ' ' :: natDigits cnf.length) ++ '\n' :: (dimacsBody cnf).data) := by
    apply String.ext
    rw [dimacs_eq_headerR_append_body, String.data_append, headerR_data, headerChars]
    simp only [List.append_assoc, List.cons_append, List.nil_append]
  rw [h1, lrBody_prefix _ _ (headerLine_no_nl _ _)]

/-! ## Every string accepted by `EncB.parseDimacs` splits cleanly at its first `'\n'` -/

theorem natRun_nl_exists {v : Nat} : ∀ {cs : List Char} {n : Nat} {rest : List Char},
    natRun '\n' v cs = some (n, rest) → ∃ h, '\n' ∉ h ∧ cs = h ++ '\n' :: rest
  | [], _, _, h => by simp [natRun] at h
  | c :: cs, n, rest, h => by
    unfold natRun at h
    split at h
    · rename_i hc
      subst hc
      simp only [Option.some.injEq, Prod.mk.injEq] at h
      exact ⟨[], by simp, by rw [h.2]; rfl⟩
    · rename_i hne
      split at h
      · obtain ⟨h', hno, heq⟩ := natRun_nl_exists h
        refine ⟨c :: h', ?_, by rw [heq]; rfl⟩
        intro hm
        rcases List.mem_cons.1 hm with rfl | hm'
        · exact hne rfl
        · exact hno hm'
      · simp at h

theorem parseNatTerm_nl_exists {cs : List Char} {n : Nat} {rest : List Char}
    (h : parseNatTerm '\n' cs = some (n, rest)) :
    ∃ pre, '\n' ∉ pre ∧ cs = pre ++ '\n' :: rest := by
  cases cs with
  | nil => simp [parseNatTerm] at h
  | cons c cs =>
    dsimp only [parseNatTerm] at h
    split at h
    · rename_i hc
      subst hc
      cases cs with
      | nil => simp at h
      | cons d ds =>
        dsimp only at h
        split at h
        · rename_i hd
          subst hd
          simp only [Option.some.injEq, Prod.mk.injEq] at h
          exact ⟨['0'], by decide, by rw [h.2]; rfl⟩
        · simp at h
    · split at h
      · rename_i hdig
        obtain ⟨pre, hno, heq⟩ := natRun_nl_exists h
        have hne_nl : c ≠ '\n' := ne_of_isDigit hdig newline_not_digit
        refine ⟨c :: pre, ?_, by rw [heq]; rfl⟩
        intro hm
        rcases List.mem_cons.1 hm with rfl | hm'
        · exact hne_nl rfl
        · exact hno hm'
      · simp at h

theorem natRun_space_no_nl {v : Nat} : ∀ {cs : List Char} {n : Nat} {rest : List Char},
    natRun ' ' v cs = some (n, rest) → ∃ h, '\n' ∉ h ∧ cs = h ++ ' ' :: rest
  | [], _, _, h => by simp [natRun] at h
  | c :: cs, n, rest, h => by
    unfold natRun at h
    split at h
    · rename_i hc
      subst hc
      simp only [Option.some.injEq, Prod.mk.injEq] at h
      exact ⟨[], by simp, by rw [h.2]; rfl⟩
    · rename_i hne
      split at h
      · rename_i hdig
        obtain ⟨h', hno, heq⟩ := natRun_space_no_nl h
        have hne_nl : c ≠ '\n' := ne_of_isDigit hdig newline_not_digit
        refine ⟨c :: h', ?_, by rw [heq]; rfl⟩
        intro hm
        rcases List.mem_cons.1 hm with rfl | hm'
        · exact hne_nl rfl
        · exact hno hm'
      · simp at h

theorem parseNatTerm_space_no_nl {cs : List Char} {n : Nat} {rest : List Char}
    (h : parseNatTerm ' ' cs = some (n, rest)) :
    ∃ pre, '\n' ∉ pre ∧ cs = pre ++ ' ' :: rest := by
  cases cs with
  | nil => simp [parseNatTerm] at h
  | cons c cs =>
    dsimp only [parseNatTerm] at h
    split at h
    · rename_i hc
      subst hc
      cases cs with
      | nil => simp at h
      | cons d ds =>
        dsimp only at h
        split at h
        · rename_i hd
          subst hd
          simp only [Option.some.injEq, Prod.mk.injEq] at h
          exact ⟨['0'], by decide, by rw [h.2]; rfl⟩
        · simp at h
    · split at h
      · rename_i hdig
        obtain ⟨pre, hno, heq⟩ := natRun_space_no_nl h
        have hne_nl : c ≠ '\n' := ne_of_isDigit hdig newline_not_digit
        refine ⟨c :: pre, ?_, by rw [heq]; rfl⟩
        intro hm
        rcases List.mem_cons.1 hm with rfl | hm'
        · exact hne_nl rfl
        · exact hno hm'
      · simp at h

theorem stripPrefix_eq_append : ∀ {p cs rest : List Char},
    stripPrefix p cs = some rest → cs = p ++ rest
  | [], _, _, h => by simp [stripPrefix] at h; simpa using h
  | _ :: _, [], _, h => by simp [stripPrefix] at h
  | a :: ps, c :: cs, rest, h => by
    unfold stripPrefix at h
    split at h
    · rename_i heq
      subst heq
      rw [stripPrefix_eq_append h]; rfl
    · simp at h

theorem parseDimacs_has_first_nl {text : String} {nv : Nat} {F : List (List Int)}
    (hp : parseDimacs text = some (nv, F)) :
    ∃ h t, '\n' ∉ h ∧ text = String.mk (h ++ '\n' :: t) := by
  unfold parseDimacs parseDimacsChars at hp
  cases h1 : stripPrefix ['p', ' ', 'c', 'n', 'f', ' '] text.data with
  | none => rw [h1] at hp; simp at hp
  | some r1 =>
    rw [h1] at hp
    dsimp only at hp
    cases h2 : parseNatTerm ' ' r1 with
    | none => rw [h2] at hp; simp at hp
    | some p2 =>
      rw [h2] at hp
      dsimp only at hp
      cases h3 : parseNatTerm '\n' p2.2 with
      | none => rw [h3] at hp; simp at hp
      | some p3 =>
        obtain ⟨pre1, hno1, hr1⟩ := parseNatTerm_space_no_nl h2
        obtain ⟨pre2, hno2, hr2⟩ := parseNatTerm_nl_exists h3
        have hdata : text.data = (['p', ' ', 'c', 'n', 'f', ' '] ++ pre1 ++ ' ' :: pre2) ++ '\n' :: p3.2 := by
          rw [stripPrefix_eq_append h1, hr1, hr2]
          simp [List.append_assoc]
        refine ⟨['p', ' ', 'c', 'n', 'f', ' '] ++ pre1 ++ ' ' :: pre2, p3.2, ?_, ?_⟩
        · intro hm
          rcases List.mem_append.1 hm with hm | hm
          · rcases List.mem_append.1 hm with hm | hm
            · simp at hm
            · exact hno1 hm
          · rcases List.mem_cons.1 hm with hm | hm
            · exact absurd hm (by decide)
            · exact hno2 hm
        · apply String.ext
          exact hdata

/-! ## Exact verbatim `LeanLrat2.lean` E3 soundness theorems -/

/-- **E3 (exact verbatim `LEANLRAT20261125/tools/LeanLrat2.lean` check, e.g. T208):**
If `lrBody (CNF.dimacs cnf) = lrBody text`, `lrHead text = s!"p cnf {nv} {nc}"`, and
`Std.Tactic.BVDecide.LRAT.check proof cnf = true`, then **`TextUnsat text`**. -/
theorem textUnsat_of_leanlrat2 (cnf : CNF Nat) (proof : Array LRAT.IntAction)
    (nv nc : Nat) (text : String)
    (hbody : lrBody (CNF.dimacs cnf) = lrBody text)
    (hhead : lrHead text = s!"p cnf {nv} {nc}")
    (hchk : LRAT.check proof cnf = true) :
    TextUnsat text := by
  intro nv' F hp
  obtain ⟨h, t, hno, htext⟩ := parseDimacs_has_first_nl hp
  have hh : String.mk h = s!"p cnf {nv} {nc}" := by
    rw [htext, lrHead_prefix h t hno] at hhead
    exact hhead
  have ht : String.mk t = dimacsBody cnf := by
    rw [htext, lrBody_prefix h t hno, lrBody_dimacs] at hbody
    exact hbody.symm
  have htext' : text = headerR nv nc ++ dimacsBody cnf := by
    apply String.ext
    have hh' : h = (s!"p cnf {nv} {nc}").data := congrArg String.data hh
    have ht' : t = (dimacsBody cnf).data := congrArg String.data ht
    rw [htext]
    change h ++ '\n' :: t = (headerR nv nc ++ dimacsBody cnf).data
    rw [hh', ht', headerLine_str_data, String.data_append, headerR_data, headerChars]
    simp only [List.append_assoc, List.cons_append, List.nil_append]
  exact textUnsat_of_lrat_tolerant cnf proof nv nc text htext' hchk nv' F hp

/-- **End-to-end E3 composition with `EncB.render` for `LeanLrat2.lean`:**
For any well-formed `F`, if `EncB.render nv F` passes `LeanLrat2`'s exact `lrHead`/`lrBody`
round-trip and `Std.Tactic.BVDecide.LRAT.check`, then `¬ EncB.DimacsSatisfiable F`. -/
theorem unsat_of_leanlrat2_render {nv nc : Nat} {F : List (List Int)}
    (hwf : ∀ cl ∈ F, ∀ l ∈ cl, l ≠ 0 ∧ l.natAbs ≤ nv)
    (cnf : CNF Nat) (proof : Array LRAT.IntAction)
    (hbody : lrBody (CNF.dimacs cnf) = lrBody (render nv F))
    (hhead : lrHead (render nv F) = s!"p cnf {nv} {nc}")
    (hchk : LRAT.check proof cnf = true) :
    ¬ DimacsSatisfiable F :=
  textUnsat_of_leanlrat2 cnf proof nv nc (render nv F) hbody hhead hchk nv F (parseDimacs_render nv F hwf)

end E3
