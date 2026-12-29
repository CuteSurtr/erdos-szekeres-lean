#!/bin/bash
# runrow.sh ID "states" SECONDS : encode, solve with proof, check with cake_lpr, print one line, remove the big files
W=/home/jay/research/data/es8-cap53-20261228/gate/fresh/w; P=/home/jay/research/data/six10-linux-20261105/venv.disk/bin/python; cd $W; f=q4/r$1
$P -B -c "import sys,enc;print(*enc.write(list(map(int,sys.argv[1].split())),'$f.cnf'))" "$2" > $f.size
s=$( { /usr/bin/time -f %U timeout -k 5 $3 cadical -q --lrat=true --binary=false $f.cnf $f.lrat | head -1; } 2>&1 | tr '\n' ' ')
v=-; if [[ $s == *UNSAT* ]]; then v=$( { /usr/bin/time -f "%U s %M KB" timeout 120 /home/jay/.local/bin/cake_lpr --CML_HEAP_SIZE=2500 --CML_STACK_SIZE=1000 $f.cnf $f.lrat; } 2>&1 | tr '\n' ' '); fi
echo "$1 | $2 | $(cat $f.size) | $s | $v | $(sha256sum $f.cnf | cut -c1-16)"; rm -f $f.lrat $f.cnf $f.size
