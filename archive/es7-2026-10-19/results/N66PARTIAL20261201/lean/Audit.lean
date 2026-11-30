import N66Partial
open ErdosSzekeres ErdosSzekeres.Omission
example : OmissionZRow.N66Bound 64 := OmissionN66Partial.n66_bound_64
example : True := by
  fail_if_success have : OmissionZRow.N66Bound 63 := OmissionN66Partial.n66_bound_64
  trivial
#print axioms OmissionN66Partial.n66_bound_64
#print axioms OmissionN66Partial.six_z_holes
#print OmissionZRow.N66Bound
