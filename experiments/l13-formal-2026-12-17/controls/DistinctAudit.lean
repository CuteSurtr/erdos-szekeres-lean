import L13.Distinct

example : L13.rows.Nodup := L13.distinct_rows
example : ∀ s ∈ L13.rows, s.Nodup := L13.rows_nodup

/-- info: 'L13.distinct_rows' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms L13.distinct_rows
