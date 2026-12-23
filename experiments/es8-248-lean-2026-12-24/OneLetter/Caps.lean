import OneLetter.ModelWalk
import OneLetter.ModelCoord

/-! The label formula bounds window systems. -/

namespace OneLetter

open Enc

theorem Lin.card_lt {V : Type*} [Fintype V] {lt : V → V → Prop} {chi : V → V → V → Bool} {k m : ℕ}
    {t : V → V → Bool} {a b : V → ℕ} (h : Lin lt chi k t a b) (noOct : ¬ Sys.HasOct chi) (hv : Verdict k m) :
    Fintype.card V < m := by
  classical
  haveI := h.order
  letI := linearOrderOfSTO lt
  have h' : Lin (· < ·) chi k t a b := h
  by_contra hm
  refine not_verdict (t := t) (a := a) (b := b) hv fun c hc => ?_
  simp only [formula, List.mem_append] at hc
  rcases hc with ((hc | hc) | hc) | hc
  · exact holds_arrowPart h' noOct c hc
  · exact holds_walkPart h' noOct c hc
  · exact holds_coordPart h' noOct c hc
  · exact holds_countPart h' noOct (not_lt.mp hm) c hc

theorem CSys.card_lt {V : Type*} [LinearOrder V] [Fintype V] {k m : ℕ} (s : CSys V k) (noOct : ¬ Sys.HasOct s.chi)
    (hv : Verdict k m) : Fintype.card V < m := by
  rcases s.exists_lin with h | ⟨o, ho, h⟩
  · exact h.card_lt noOct hv
  · exact h.card_lt noOct hv

end OneLetter
