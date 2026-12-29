#!/bin/bash
# cert53.sh DIR ID: DIR/trim.cnf + DIR/trim.lrat (output of inc3) -> clauses are in the frozen text (sets sub) -> pack -> unpack -> cake_lpr on the UNPACKED proof
# -> hashes -> second clause check by definition (pilot chk.py). Kept: trim.cnf.zst, proof.rp, cert.txt, chk.json. The two text proofs are removed only after everything passed.
# Last line of cert.txt: CERT_OK, or the reason of the failure (then nothing is removed). Exit 0 only with CERT_OK.
F=/home/jay/research/data/es8-cap53-20261228/freeze; O=/home/jay/research/data/es8-4h-20261228; D=$1; ID=$2; cd "$D" || exit 1
# already complete (the driver died before it wrote done.json): nothing to do
if [ "$(tail -n1 cert.txt 2>/dev/null)" = CERT_OK ] && [ ! -e trim.lrat ] && grep -q '"certified": true' chk.json 2>/dev/null && grep -q "proof.rp $(sha256sum proof.rp | cut -c1-64) " cert.txt; then exit 0; fi
exec > cert.txt 2>&1
fail(){ echo "FAILED: $1"; exit 1; }; h(){ sha256sum "$1" | cut -c1-64; }; t(){ /usr/bin/time -f "$1: %U s %e s %M KB" "${@:2}"; }
U=$($F/tool/units.sh "$ID") || fail "unknown cube"
[ -f trim.cnf ] || zstd -qdf trim.cnf.zst -o trim.cnf || fail "no trim.cnf"
c=$(h trim.cnf); echo "cube $ID units $U"
$F/tool/sets sub $F/geometry.srt $F/tail_L16.txt trim.cnf $U | tail -4 | tee sub.out; grep -q 'foreign 0 SUBSET_OK$' sub.out || fail "a clause is not in the frozen text"
t pack $F/tool/rpack c trim.cnf trim.lrat proof.tmp || fail pack
mv proof.tmp proof.rp
t unpack $F/tool/rpack d trim.cnf proof.rp > canon.lrat || fail unpack
for m in 2500 4500 8000; do t cake $F/tool/cake_lpr --CML_HEAP_SIZE=$m --CML_STACK_SIZE=1000 trim.cnf canon.lrat > cake.out; grep -qx "s VERIFIED UNSAT" cake.out && break; done
grep -qx "s VERIFIED UNSAT" cake.out || fail "cake_lpr did not verify: $(tail -c 200 cake.out)"
[ "$(h trim.cnf)" = "$c" ] || fail "trim.cnf changed"
echo "s VERIFIED UNSAT | trim.cnf $c | canon.lrat $(h canon.lrat) $(stat -c %s canon.lrat) bytes | proof.rp $(h proof.rp) $(stat -c %s proof.rp) bytes"
zstd -q -f -12 trim.cnf -o trim.cnf.zst && [ "$(zstd -qdc trim.cnf.zst | sha256sum | cut -c1-64)" = "$c" ] || fail "zstd"
echo CERT_OK                                                   # chk.py wants this as the last line of cert.txt; a later failure adds another last line
PYTHONDONTWRITEBYTECODE=1 /home/jay/research/data/six10-linux-20261105/venv.disk/bin/python -B $F/chk/A2/chk.py "$D" "$ID" --level 16 --rows $F/rows_ok.json --out "$D/chk.json" > chk.out 2>&1 || fail "chk.py: $(tail -c 300 chk.out)"
rm -f canon.lrat trim.cnf sub.out; rm -f trim.lrat
