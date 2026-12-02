#!/usr/bin/env python3
"""E3 test for the text of this project (pattern of e3-20261125/e3all.py): cake_lpr c14ff498 with one argument parses
the file and prints the parsed formula; its clause lines must equal the file's byte for byte, the header must give the
same clause count and cake's largest variable may not exceed the header's. heap 9000 MB (20 million clauses). usage: e3_check.py TEXT.cnf"""
import hashlib, os, subprocess, sys
CAKE = os.path.expanduser("~/.local/bin/cake_lpr")
p = sys.argv[1]
h = hashlib.sha256(open(CAKE, "rb").read()).hexdigest()
assert h.startswith("c14ff498"), h
text = open(p, "rb").read().split(b"\n")
c = subprocess.run([CAKE, "--CML_HEAP_SIZE=9000", "--CML_STACK_SIZE=1000", p], capture_output=True)
cake = c.stdout.split(b"\n")
assert not c.stderr.strip(), c.stderr[:200]
th, ch = text[0].split(), cake[0].split()
res = {"cnf_sha256": hashlib.sha256(open(p, "rb").read()).hexdigest(), "cake_sha256": h,
       "header_file": text[0].decode(), "header_cake": cake[0].decode(),
       "clause_lines_equal": text[1:] == cake[1:],
       "ok": th[:2] == [b"p", b"cnf"] and text[1:] == cake[1:] and int(th[3]) == int(ch[3]) and int(ch[2]) <= int(th[2])}
import json
print(json.dumps(res))
sys.exit(0 if res["ok"] else 1)
