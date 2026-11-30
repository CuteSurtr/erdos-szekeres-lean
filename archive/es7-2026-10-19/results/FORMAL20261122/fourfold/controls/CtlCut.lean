import EncB4.CutOk

/-!
Controls for the cut checkers: every corrupted variant below must be rejected (`Cut.ok = false`), and the untouched data
must be accepted. Each `#guard` is evaluated by the interpreter; a wrong result stops the file with an error.
-/
open EncB.Cut4

-- the real data is accepted
#guard cuts.all Cut.ok
-- a gp cut: first one, sign bits 0 and 1 flipped (the three products no longer have one sign)
#guard (match gpData.head? with
  | some (a, b, c, d, e, s) => Cut.ok (.gp a b c d e (s ^^^ 1)) | none => true) == false
#guard (match gpData.head? with
  | some (a, b, c, d, e, s) => Cut.ok (.gp a b c d e (s ^^^ 2)) | none => true) == false
-- a gp cut with two labels exchanged for an invalid code (32)
#guard (match gpData.head? with
  | some (_, b, c, d, e, s) => Cut.ok (.gp 32 b c d e s) | none => true) == false
-- a gp cut with a repeated label
#guard (match gpData.head? with
  | some (a, _, c, d, e, s) => Cut.ok (.gp a a c d e s) | none => true) == false
-- a bq cut: weight of the first row +1 (the exponents no longer cancel)
#guard (match bqData.head? with
  | some (r :: rs) => Cut.ok (.bq ({ r with w := r.w + 1 } :: rs)) | _ => true) == false
-- a bq cut: minority index rotated
#guard (match bqData.head? with
  | some (r :: rs) => Cut.ok (.bq ({ r with mi := (r.mi + 1) % 3 } :: rs)) | _ => true) == false
-- a bq cut: one label replaced by another valid code (breaks distinctness or signs/exponents)
#guard (match bqData.head? with
  | some (r :: rs) => Cut.ok (.bq ({ r with e := (r.e + 1) % 32 } :: rs)) | _ => true) == false
-- a bq cut with the last row dropped
#guard (match bqData.head? with
  | some (_ :: rs) => Cut.ok (.bq rs) | _ => true) == false
-- a bq cut with no rows
#guard Cut.ok (.bq []) == false
-- flipping a sign bit of a single row of a bq cut
#guard (match bqData.head? with
  | some (r :: rs) => Cut.ok (.bq ({ r with s := r.s ^^^ 1 } :: rs)) | _ => true) == false

#print axioms EncB.Cut4.cuts_ok
