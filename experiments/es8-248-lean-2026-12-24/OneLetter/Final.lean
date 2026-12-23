import OneLetter.Main
import OneLetter.Caps
import OneLetter.BuildCoord
import OneLetter.Transpose
import OneLetter.TheoremC
import OneLetter.Lrat
import ES8H3.OutgoingDiagram

/-!
# Theorems K6 and F: final statements

`cap k` is 12, 16, 19, 21 for `k = 2, 3, 4, 5` and 22 otherwise.  The bound 22 needs no solver.  The other four bounds
use one hypothesis `Verdict k (cap k + 1)` each: the formula `Enc.cnf k (cap k + 1)`, defined in `Formula.lean`, is
unsatisfiable.  A window is given by its block `a, ..., a+k-1`, its fixed letters `D` and the word length `A + B`; there
is no condition on its split.  Letter `l` of a word is entry `l - 1` of the list.
-/

open ErdosSzekeres ErdosSzekeres.Omission L13.WordDeletion

namespace OneLetter

def cap (k : ℕ) : ℕ := if k = 2 then 12 else if k = 3 then 16 else if k = 4 then 19 else if k = 5 then 21 else 22

/-- The four external verdicts. -/
structure LabelVerdicts : Prop where
  two : Verdict 2 13
  three : Verdict 3 17
  four : Verdict 4 20
  five : Verdict 5 22

theorem labelVerdicts_of_leanLrat (h2 : LeanLrat 2 13) (h3 : LeanLrat 3 17) (h4 : LeanLrat 4 20) (h5 : LeanLrat 5 22) :
    LabelVerdicts :=
  ⟨verdict_of_leanLrat h2, verdict_of_leanLrat h3, verdict_of_leanLrat h4, verdict_of_leanLrat h5⟩

section

variable {n A B k a : ℕ} {D : Finset ℕ} {w : Fin n → List Bool} {f : Fin n → Fin n → ℕ × ℕ}

theorem window_card_le_cap (V : LabelVerdicts) {cc : Fin n → Fin n → Fin n → Bool} (hc : Orientation cc)
    (hw : IsWindow (A + B) D a k)
    (adm : Admissible (· < ·) (fun u v z => cc u v z = false) (fun u v z => cc u v z = true) w A B f)
    (noOct : ¬ Sys.HasOct cc) (Y : Finset (Fin n)) (hY : ∀ v ∈ Y, InWindow (A + B) D a k (letters (w v))) :
    Y.card ≤ cap k := by
  have main {m : ℕ} (hv : Verdict k m) : Y.card < m :=
    window_card_lt_of_csys (fun N s no => by simpa using s.card_lt no hv) hc hw adm noOct Y hY
  unfold cap
  split_ifs with h2 h3 h4 h5
  · subst h2; exact Nat.lt_succ_iff.mp (main V.two)
  · subst h3; exact Nat.lt_succ_iff.mp (main V.three)
  · subst h4; exact Nat.lt_succ_iff.mp (main V.four)
  · subst h5; exact Nat.lt_succ_iff.mp (main V.five)
  · exact window_card_le hc hw adm noOct Y hY

variable (c : Configuration n) (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
  (adm : Admissible (· < ·) (fun u v z : Fin n => c.cup u v z = false) (fun u v z : Fin n => c.cup u v z = true) w A B f)
  (hw : IsWindow (A + B) D a k)
include noOct adm hw

/-- **Theorem F** (with K6), modulo the four verdicts: a one-letter window with `k` rows has at most `cap k` points. -/
theorem oneLetter_card_le_cap (V : LabelVerdicts) (Y : Finset (Fin n))
    (hY : ∀ v ∈ Y, InWindow (A + B) D a k (letters (w v))) : Y.card ≤ cap k :=
  window_card_le_cap V (orientation c) hw adm (fun h => noOct (octagon_of_hasOct c h)) Y hY

omit noOct adm in
/-- **Theorem C' for admissible words.**  `e` lists the points of the window from right to left and `q` gives the
intervals `Z` and `T` of their words (they exist by `exists_shape`); `csys` has the arrows, types and coordinates of
`Coord.lean`, and one of the three cases holds. -/
theorem theoremC_words (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (adm : Admissible (· < ·) (fun u v z : Fin n => c.cup u v z = false) (fun u v z : Fin n => c.cup u v z = true) w A B f)
    {N : ℕ} (e : Fin N → Fin n) (he : StrictAnti e) (q : Fin N → Shape (A + B) a k)
    (hq : ∀ x m, 1 ≤ m → m < A + B → cnt (letters (w (e x))) m + (if (q x).zl ≤ m ∧ m < (q x).zh then 1 else 0) =
      cnt D m + 1 + (if (q x).tl ≤ m ∧ m < (q x).th then 1 else 0)) :
    let s := csys (cc := fun x y z : Fin n => c.cup x y z) (orientation c) hw adm e he q hq
    (∃ o, ((s.e o = true ∧ s.g o = true) ∨ s.ClosedAt o) ∧
      CondA (fun x y : {x // x ≠ o} => s.rel x.1 y.1) (fun x y => s.ty x.1 y.1) (fun x => s.a x.1) (fun x => s.b x.1) k) ∨
    ((∀ o, ¬ s.ClosedAt o) ∧ CondB s.rel s.ty s.a s.b k) := by
  refine CSys.theoremC _ ?_
  rintro ⟨g, inj, pos⟩
  refine noOct (octagon_of_hasOct c ⟨fun i => e (g i.rev), fun i j h => ?_, fun i j l ij jl => ?_⟩)
  · exact Fin.rev_injective (inj (he.injective h))
  · exact pos l.rev j.rev i.rev (Fin.rev_lt_rev.mpr jl) (Fin.rev_lt_rev.mpr ij)

/-- the transposed data of a co-one-letter window -/
theorem coWindow {m : ℕ} (Y : Finset (Fin n)) (hY : ∀ v ∈ Y, InCoWindow (A + B) D a k (letters (w v)))
    (bound : ∀ {cc : Fin n → Fin n → Fin n → Bool} {w' : Fin n → List Bool} {f' : Fin n → Fin n → ℕ × ℕ} {D' : Finset ℕ}
      {a' : ℕ}, Orientation cc → IsWindow (B + A) D' a' k →
      Admissible (· < ·) (fun u v z => cc u v z = false) (fun u v z => cc u v z = true) w' B A f' →
      ¬ Sys.HasOct cc → (∀ v ∈ Y, InWindow (B + A) D' a' k (letters (w' v))) → Y.card ≤ m) : Y.card ≤ m := by
  have hc := orientation c
  have no : ¬ Sys.HasOct (fun x y z : Fin n => c.cup x y z) := fun h => noOct (octagon_of_hasOct c h)
  refine bound (w' := fun v => flip (w v)) (f' := fun u v => ((f u v).2, (f u v).1)) (D' := flipD (A + B) D a k)
    (a' := A + B + 2 - a - k) hc.not (Nat.add_comm A B ▸ flip_isWindow hw) ?_ (not_hasOct hc no) fun v hv => ?_
  · simpa only [Bool.not_eq_false', Bool.not_eq_true'] using flip_admissible adm
  · have len : (w v).length = A + B := by
      have := adm.counts v; have := count_bits (w v); omega
    have := flip_inWindow hw len (hY v hv)
    rwa [Nat.add_comm B A]

/-- **Theorem K6 for co-one-letter windows**, without solver. -/
theorem coOneLetter_card_le (Y : Finset (Fin n)) (hY : ∀ v ∈ Y, InCoWindow (A + B) D a k (letters (w v))) :
    Y.card ≤ 22 :=
  coWindow c noOct adm hw Y hY fun hc hw adm no hY => window_card_le hc hw adm no Y hY

/-- **Theorem F for co-one-letter windows**, modulo the four verdicts. -/
theorem coOneLetter_card_le_cap (V : LabelVerdicts) (Y : Finset (Fin n))
    (hY : ∀ v ∈ Y, InCoWindow (A + B) D a k (letters (w v))) : Y.card ≤ cap k :=
  coWindow c noOct adm hw Y hY fun hc hw adm no hY => window_card_le_cap V hc hw adm no Y hY

end

/-! ### Faces: some letters are prescribed and deleted -/

/-- The words of a face, written in the face's own letters: all words of the configuration agree with the fixed slots. -/
theorem face_card_le_cap (V : LabelVerdicts) {n A B k a : ℕ} {D : Finset ℕ} {f : Fin n → Fin n → ℕ × ℕ}
    (c : Configuration n) (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) {w : List (Slot (Fin n))}
    (adm : Admissible (· < ·) (fun u v z : Fin n => c.cup u v z = false) (fun u v z : Fin n => c.cup u v z = true)
      (word w) A B f) (hw : IsWindow (A - fixed w true + (B - fixed w false)) D a k) (Y : Finset (Fin n))
    (hY : ∀ v ∈ Y, InWindow (A - fixed w true + (B - fixed w false)) D a k (letters (shortened w v))) :
    Y.card ≤ cap k ∧ Y.card ≤ 22 :=
  ⟨oneLetter_card_le_cap c noOct (delete_prescribed adm) hw V Y hY,
    oneLetter_card_le c noOct (delete_prescribed adm) hw Y hY⟩

/-! ### The root box: outgoing words, `A = 5`, `B = 6` -/

section root

variable {n k a : ℕ} {D : Finset ℕ} (c : Configuration n) (nc : ¬ c.HasCap 7)
  (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (hw : IsWindow 11 D a k) (Y : Finset (Fin n))
include nc noOct hw

theorem root_card_le (hY : ∀ v ∈ Y, InWindow 11 D a k (letters (ES8H3.outWord c v))) : Y.card ≤ 22 :=
  oneLetter_card_le (A := 5) (B := 6) c noOct (ES8H3.outWord_admissible c nc noOct) hw Y hY

theorem root_co_card_le (hY : ∀ v ∈ Y, InCoWindow 11 D a k (letters (ES8H3.outWord c v))) : Y.card ≤ 22 :=
  coOneLetter_card_le (A := 5) (B := 6) c noOct (ES8H3.outWord_admissible c nc noOct) hw Y hY

theorem root_card_le_cap (V : LabelVerdicts) (hY : ∀ v ∈ Y, InWindow 11 D a k (letters (ES8H3.outWord c v))) :
    Y.card ≤ cap k :=
  oneLetter_card_le_cap (A := 5) (B := 6) c noOct (ES8H3.outWord_admissible c nc noOct) hw V Y hY

theorem root_co_card_le_cap (V : LabelVerdicts) (hY : ∀ v ∈ Y, InCoWindow 11 D a k (letters (ES8H3.outWord c v))) :
    Y.card ≤ cap k :=
  coOneLetter_card_le_cap (A := 5) (B := 6) c noOct (ES8H3.outWord_admissible c nc noOct) hw V Y hY

end root

end OneLetter

#print axioms OneLetter.root_card_le
#print axioms OneLetter.theoremC_words
#print axioms OneLetter.labelVerdicts_of_leanLrat
#print axioms OneLetter.root_co_card_le
#print axioms OneLetter.oneLetter_card_le_cap
#print axioms OneLetter.face_card_le_cap
#print axioms OneLetter.coOneLetter_card_le_cap
#print axioms OneLetter.root_card_le_cap
#print axioms OneLetter.root_co_card_le_cap
