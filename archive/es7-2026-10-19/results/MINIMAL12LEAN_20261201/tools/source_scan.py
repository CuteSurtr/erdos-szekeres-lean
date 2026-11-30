#!/usr/bin/env python3
"""Scan Lean sources, with comments and strings removed, for constructs that could weaken a proof.

Usage: python3 -I source_scan.py REPOSITORY_ROOT FILE_OR_DIRECTORY...
"""
from pathlib import Path
import re
import sys

ROOT = Path(sys.argv[1])
WORDS = ["sorry", "admit", "sorryAx", "native_decide", "axiom", "constant", "implemented_by", "extern", "unsafe", "opaque",
         "csimp", "reduceBool", "ofReduceBool", "trustCompiler", "skipKernelTC", "run_cmd", "run_tac", "macro", "macro_rules",
         "elab", "elab_rules", "syntax", "partial", "IO", "unsafeCast", "ptrAddrUnsafe"]
PATTERN = re.compile(r"(?<![\w.«])(" + "|".join(map(re.escape, WORDS)) + r")(?![\w'»])")


def strip(text):
    out, i, depth = [], 0, 0
    while i < len(text):
        if text.startswith("/-", i):
            depth += 1
            i += 2
        elif depth and text.startswith("-/", i):
            depth -= 1
            i += 2
        elif depth:
            out.append("\n" if text[i] == "\n" else " ")
            i += 1
        elif text.startswith("--", i):
            while i < len(text) and text[i] != "\n":
                i += 1
        elif text[i] == '"':
            i += 1
            while text[i] != '"':
                i += 2 if text[i] == "\\" else 1
            i += 1
            out.append('""')
        else:
            out.append(text[i])
            i += 1
    return "".join(out)


files = []
for name in sys.argv[2:]:
    p = ROOT / name
    files += sorted(p.rglob("*.lean")) if p.is_dir() else [p]
hits = lines = 0
for f in files:
    text = strip(f.read_text(encoding="utf-8"))
    lines += text.count("\n")
    for n, line in enumerate(text.split("\n"), 1):
        for m in PATTERN.finditer(line):
            hits += 1
            print("%s:%d: %s: %s" % (f.relative_to(ROOT), n, m.group(1), line.strip()[:100]))
print("%d files, %d lines, %d hits" % (len(files), lines, hits))
