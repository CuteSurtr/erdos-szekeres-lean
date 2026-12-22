import L13.WordDeletion

open L13.WordDeletion

example {V : Type} (A B : Nat) (before : V → V → Prop)
    (cap cup : V → V → V → Prop) (w : List (Slot V)) (f : V → V → Nat × Nat) :
    Admissible before cap cup (word w) A B f →
    Admissible before cap cup (shortened w) (A-fixed w true) (B-fixed w false)
      (fun u v ↦ project w B (f u v)) := delete_prescribed

/-- info: 'L13.WordDeletion.delete_prescribed' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms delete_prescribed
