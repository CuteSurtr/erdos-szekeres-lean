#!/bin/bash
# run.sh LRATS: the controls of the streaming checker. Every line prints expected and obtained verdict; exit 1 if one differs.
X=$(realpath "$1"); cd "$(dirname "$0")"; T=../../test; bad=0
t() { # name, expected first three words, cnf, proof
  o=$("$X" "$3" < "$4" 2>&1 | tail -1); g=$(echo "$o" | cut -d' ' -f1-3); r=OK; [ "$g" = "$2" ] || { r=DIFFERS; bad=1; }
  printf '%-34s expected %-14s got %-14s %s\n' "$1" "$2" "$g" "$r"
}
t "php43, its CaDiCaL proof"            "s VERIFIED UNSAT" $T/php43.cnf          $T/php43.lrat
t "php43, declares 50 variables"        "s VERIFIED UNSAT" $T/php43_bighdr.cnf   $T/php43.lrat
t "php43, unused lemma dropped"         "s VERIFIED UNSAT" $T/php43.cnf          $T/php43_dropfirst.lrat
t "tiny, two steps"                     "s VERIFIED UNSAT" tiny.cnf              tiny.lrat
t "php43, one hint wrong"               "s NOT VERIFIED"   $T/php43.cnf          $T/php43_badhint.lrat
t "php43, a hint that does not exist"   "s NOT VERIFIED"   $T/php43.cnf          $T/php43_missing.lrat
t "php43 minus a clause (satisfiable)"  "s NOT VERIFIED"   $T/php43_sat.cnf      $T/php43.lrat
t "php43, a used clause deleted"        "s NOT VERIFIED"   $T/php43.cnf          del.lrat
t "php43, empty proof"                  "s NOT VERIFIED"   $T/php43.cnf          /dev/null
t "tiny satisfiable, the same proof"    "s NOT VERIFIED"   tiny_sat.cnf          tiny.lrat
t "tiny, step with a wrong literal"     "s NOT VERIFIED"   tiny.cnf              tiny_wrong.lrat
t "RAT step on a satisfiable formula"   "s NOT VERIFIED"   rat.cnf               rat.lrat
t "php43 with a comment line"           "s NOT CHECKED"    comment.cnf           $T/php43.lrat
t "declares fewer variables than used"  "s NOT CHECKED"    $T/php43_smallhdr.cnf $T/php43.lrat
t "2^60 variables declared (the bug)"   "s NOT CHECKED"    big.cnf               big.lrat
t "same clauses, 600 variables"         "s NOT VERIFIED"   small.cnf             big.lrat
exit $bad
