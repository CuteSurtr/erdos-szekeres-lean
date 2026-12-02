#!/bin/bash
cd /home/jay/research/data/formalize-20261122/threefold
while systemctl --user is-active --quiet esr-c2t-runa.service; do sleep 30; done
D=1 CAP=7200 xargs -a run/order_b.txt -P 2 -L 1 tools/job.sh
# one more pass for anything missed
D=1 CAP=7200 xargs -a run/list1.txt -P 2 -L 1 tools/job.sh
