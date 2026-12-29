#!/bin/bash
# build_geo.sh: geometry.txt from gen.py; parts joined in the order a = 0..69
cd "$(dirname "$0")"; python=/home/jay/research/data/six10-linux-20261105/venv.disk/bin/python
$python -B gen.py geo && for a in $(seq 0 69); do cat q$a.part; done >> geometry.txt && rm -f q*.part k*.part && wc -l < geometry.txt > geometry.count && cat geometry.count
