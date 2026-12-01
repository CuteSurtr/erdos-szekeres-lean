#!/bin/sh
# Compile the modules, audit the axioms and run the negative controls.
# LEAN_PATH must reach Mathlib v4.24.0 and the compiled ErdosSzekeres library (for example inside
# "lake env" of the project repository).  The compiler can be set with the variable LEAN.
set -e
here=$(cd "$(dirname "$0")" && pwd)
LEAN=${LEAN:-lean}
FLAGS="-j1 -s 65536 -DElab.async=false"
WORDS='sorry|admit|native_decide|implemented_by|skipKernelTC'
cd "$here"
shasum -a 256 -c SHA256SUMS > /dev/null || { echo "FAIL: checksum mismatch"; exit 1; }
echo "checksums agree"
out=$(mktemp -d)
mkdir -p "$out/RotInterval"
# forbidden words in the sources, after a test that the search finds a planted one
printf 'theorem x : (1 : Nat) = 2 := by\n  s%sy\n' orr > "$out/planted.txt"
grep -q -w -E "$WORDS" "$out/planted.txt" || { echo "FAIL: the word search does not work"; exit 1; }
if grep -n -w -E "$WORDS" RotInterval/*.lean; then echo "FAIL: forbidden word in a source file"; exit 1; fi
if grep -n -E '^(private |noncomputable )*(axiom|unsafe|opaque) ' RotInterval/*.lean; then echo "FAIL: forbidden declaration"; exit 1; fi
echo "no forbidden word in the sources (the search found the planted one)"
LEAN_PATH="$LEAN_PATH:$out"; export LEAN_PATH
"$LEAN" --version
for m in Order Base Polar Polygon Main Sharp Example; do
  "$LEAN" $FLAGS -o "$out/RotInterval/$m.olean" -i "$out/RotInterval/$m.ilean" "RotInterval/$m.lean"
  echo "compiled $m"
done
"$LEAN" $FLAGS RotInterval/Audit.lean > "$out/audit.log"
want=$(grep -c '^#print axioms' RotInterval/Audit.lean)
one=$(tr '\n' ' ' < "$out/audit.log" | tr -s ' ')
all=$(printf '%s' "$one" | grep -o 'depends on axioms' | wc -l | tr -d ' ')
good=$(printf '%s' "$one" | grep -o 'depends on axioms: \[propext, Classical.choice, Quot.sound\]' | wc -l | tr -d ' ')
cat "$out/audit.log"
[ "$want" = "$good" ] && [ "$want" = "$all" ] || { echo "FAIL: axioms"; exit 1; }
echo "axioms: $good of $want theorems depend on exactly propext, Classical.choice, Quot.sound"
# negative controls: each file must be rejected with exactly one error, a type mismatch
for f in controls/*.lean; do
  if "$LEAN" $FLAGS "$f" > "$out/control.log" 2>&1; then echo "FAIL: control $f was accepted"; exit 1; fi
  n=$(grep -c 'error' "$out/control.log" || true)
  if [ "$n" != 1 ] || ! grep -q -i 'type mismatch' "$out/control.log"; then
    cat "$out/control.log"; echo "FAIL: control $f was rejected for another reason"; exit 1
  fi
  echo "control $f rejected:"; cat "$out/control.log"
done
# an unproved statement must show sorryAx in the axioms audit
printf 'theorem cheat : (1 : Nat) = 2 := by\n  s%sy\n#print axioms cheat\n' orr > "$out/Cheat.lean"
"$LEAN" "$out/Cheat.lean" > "$out/cheat.log" 2>&1 || true
grep 'sorryAx' "$out/cheat.log" || { echo "FAIL: the axioms audit does not notice an unproved statement"; exit 1; }
rm -rf "$out"
echo "ALL CHECKS PASSED"
