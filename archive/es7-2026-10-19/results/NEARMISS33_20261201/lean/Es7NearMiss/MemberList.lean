import Es7NearMiss.OrderCheck
import Es7NearMiss.RepIndex

/-! Lists of members together with the checks of the two records. Core library only. -/

namespace NearMiss

/-- The check of a member, the checks of its two records, and its representative is in the list of
representatives. -/
def MemberOK (q : Member) : Prop :=
  memberOK q.m q.a q.b q.perm = true ∧ check q.r q.a = true ∧ check q.s q.b = true ∧ (q.s, q.b) ∈ reps

theorem mem_nil : ∀ q ∈ ([] : List Member), MemberOK q := by simp

theorem mem_cons {r s : Record} {a b : Aux} {m : Nat} {perm : List Nat} {l : List Member}
    (h : memberOK m a b perm = true) (hr : check r a = true) (hs : (s, b) ∈ reps)
    (t : ∀ q ∈ l, MemberOK q) : ∀ q ∈ (⟨r, a, s, b, m, perm⟩ : Member) :: l, MemberOK q := by
  intro q hq
  rcases List.mem_cons.mp hq with rfl | hq
  · exact ⟨h, hr, reps_ok _ hs, hs⟩
  · exact t q hq

theorem mem_append {k l : List Member} (h : ∀ q ∈ k, MemberOK q) (t : ∀ q ∈ l, MemberOK q) :
    ∀ q ∈ k ++ l, MemberOK q := by
  intro q hq
  rcases List.mem_append.mp hq with hq | hq
  · exact h q hq
  · exact t q hq

end NearMiss
