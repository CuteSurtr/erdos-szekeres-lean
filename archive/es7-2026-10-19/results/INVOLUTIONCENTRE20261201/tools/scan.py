#!/usr/bin/env python3
"""scan.py DIRECTORY : no forbidden Lean command in the sources (tools/Replay.lean, a program, is not a source of the proof), and no absolute
home path, e-mail address or similar in any file."""
import os, re, sys
root = sys.argv[1]; bad = 0; nlean = nfiles = 0
lean_bad = re.compile(r'\b(sorry|admit|axiom|native_decide|skipKernelTC|implemented_by|extern|unsafe|opaque|ofReduceBool|trustCompiler|reduceBool)\b')
any_bad = re.compile('/' + 'Users/|/' + 'home/|[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+' + r'\.[A-Za-z]{2,}')
for d, _, fs in os.walk(root):
    for f in fs:
        p = os.path.join(d, f); nfiles += 1
        try: s = open(p, encoding='utf8').read()
        except UnicodeDecodeError: print('not text:', p); bad = 1; continue
        if f.endswith('.lean') and os.path.basename(d) != 'tools':
            nlean += 1
            code = re.sub(r'/-.*?-/', ' ', s, flags=re.S); code = re.sub(r'--.*', ' ', code)
            if os.path.basename(f).startswith('Audit'): code = re.sub(r'#print axioms .*', ' ', code)
            for m in lean_bad.finditer(code): print('forbidden', m.group(0), p); bad = 1
        for m in any_bad.finditer(s): print('private?', m.group(0), p); bad = 1
print('scan:', nlean, 'Lean files,', nfiles, 'files,', 'FAILED' if bad else 'nothing found')
sys.exit(bad)
