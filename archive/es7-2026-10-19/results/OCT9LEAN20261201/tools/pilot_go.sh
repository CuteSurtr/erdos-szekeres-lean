#!/bin/bash
# go.sh LO HI R: print the cube's formula (if absent) and solve it without a proof (pilot)
cd /home/jay/research/data/formalize-20261201/d11lean/pilot; n=c_$1_$2_$3; [ -e $n.cnf ] || ../exe/.lake/build/bin/oct9 $1 $2 $3 > $n.cnf
/usr/bin/time -o $n.time -f '%e s %M KB' cadical -t 7200 $n.cnf > $n.out 2>&1; { echo "$n"; grep -E '^s |c conflicts|total process time' $n.out; cat $n.time; } > $n.res
