import Mathlib

example (P Q : Prop) : P → Q → P := by
  intro p q
  exact p

example (P : Prop) : ¬(P ∧ ¬P) := by
  intro h
  exact h.2 h.1

example (P Q R : Prop) :
    (P → Q → R) → P ∧ Q → R := by
  intro f h
  apply f
  · exact h.1
  · exact h.2

#eval '·'.toNat
#eval '`'.toNat
