#!/bin/bash
# run.sh: C2(6) at 15 points: the kept binary LRAT (hash bound) as text, checked by cake_lpr and by lrats
W=/home/jay/research/data/oldsecond-20261201/c2six; P=/home/jay/research/data/roadmap-20261115/pm1115/p1; cd $W
echo "cnf $(sha256sum $P/c2_nolcup6_m15.cnf | cut -c1-64)"; zstd -dcq $P/c2_nolcup6_m15.lrat.zst | tee >(sha256sum | cut -c1-64 > bin.sha) | ./bin2text > c2.lrat; sleep 1; echo "binary proof $(cat bin.sha)"; echo "text proof $(sha256sum c2.lrat | cut -c1-64) $(stat -c %s c2.lrat) bytes"
/usr/bin/time -f 'cake %e s %M KB' ~/.local/bin/cake_lpr --CML_HEAP_SIZE=6000 --CML_STACK_SIZE=1000 $P/c2_nolcup6_m15.cnf c2.lrat > cake.out 2> cake.err; echo "cake_lpr $(sha256sum ~/.local/bin/cake_lpr | cut -c1-8): $(grep -x 's VERIFIED UNSAT' cake.out || echo NOT ACCEPTED)"; tail -1 cake.err
grep -v '^c' $P/c2_nolcup6_m15.cnf > nocomment.cnf; echo "text without comment lines $(sha256sum nocomment.cnf | cut -c1-64)"; /usr/bin/time -f 'lrats %e s %M KB' /home/jay/research/data/formalize-20261122/lratstream/bin/lrats nocomment.cnf < c2.lrat 2> lrats.err | tail -1; tail -1 lrats.err
zstd -q -f -T2 -10 c2.lrat -o c2.lrat.zst && zstd -dcq c2.lrat.zst | sha256sum | cut -c1-64; echo "finished $(date '+%F %T')"
