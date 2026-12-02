#!/bin/bash
# driver.sh: gates of the OCT9 campaign (advisor, 1 Dec 06:07): the pilots r = 5, 7, 11 of the window 3..13 are UNSAT and the end-to-end cube 3,13,0 is accepted by cake_lpr and lrats; then run.py with 5 workers.
# Anything else stops the driver with a reason in driver.log.
W=/home/jay/research/data/formalize-20261201/d11lean; cd $W/run; log() { echo "$(date '+%F %T') $*" >> driver.log; }
for r in 5 7 11; do
  while [ ! -e $W/pilot/c_3_13_$r.res ]; do systemctl --user is-active --quiet esr-d11-pilot-$r.service || { sleep 5; [ -e $W/pilot/c_3_13_$r.res ] || { log "pilot $r ended without a result: STOP"; exit 1; }; }; sleep 20; done
  grep -qx 's UNSATISFIABLE' $W/pilot/c_3_13_$r.res || { log "pilot $r is not UNSAT: STOP"; exit 1; }; log "pilot $r UNSAT"
done
while systemctl --user is-active --quiet esr-d11-oct9e2e.service; do sleep 20; done
grep -q '"id": "w3_13_r0".*"accepted": true' results.jsonl || { log "end-to-end cube not accepted: STOP"; exit 1; }; log "end-to-end cube accepted"
systemctl --user stop esr-d11-exp2-c_7.service esr-d11-exp2-c_11.service 2>/dev/null
log "campaign starts"; PYTHONDONTWRITEBYTECODE=1 /usr/bin/python3 $W/run/run.py --workers 5 >> run.log 2>&1; log "campaign ended: $(tail -1 run.log)"
