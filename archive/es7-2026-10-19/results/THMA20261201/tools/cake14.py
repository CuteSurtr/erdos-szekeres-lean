#!/usr/bin/env python3
"""cake14.py BIN_DIR PROOF_DIR: the 14 half-turn pieces whose first cake_lpr run found no file (incident of 30 Nov) and whose accepted re-check kept only
the verdict. The text is printed again (SHA-256 = row), the kept proof decompressed (SHA-256 = row), cake_lpr run on them; its output is kept in
data/halfturn/cake14/TAG.cake.out and must be exactly the line 's VERIFIED UNSAT'."""
import hashlib, json, os, re, subprocess, sys, tempfile
H = os.path.dirname(os.path.abspath(__file__)); D = H + '/../data/halfturn'; CAKE = os.path.expanduser('~/.local/bin/cake_lpr'); rows = [json.loads(re.sub(r':\.(\d)', r':0.\1', l)) for l in open(D + '/results.jsonl')]
tags = sorted({r['tag'] for r in rows if r['verdict'] == 'REJECTED'}); acc = {r['tag']: r for r in rows if r['verdict'] == 's VERIFIED UNSAT'}; out = []
sha = lambda p: hashlib.sha256(open(p, 'rb').read()).hexdigest()
for t in tags:
    r = acc[t]
    with tempfile.TemporaryDirectory(dir=os.environ.get('TMPDIR')) as d:
        subprocess.run([sys.argv[1] + '/ht34'] + r['args'].split() + [d + '/x.cnf'], check=True); subprocess.run(['zstd', '-q', '-d', f'{sys.argv[2]}/{t}.lrat.zst', '-o', d + '/x.lrat'], check=True)
        same = sha(d + '/x.cnf') == r['cnf_sha256'] and sha(d + '/x.lrat') == r['lrat_sha256']
        o = subprocess.run([CAKE, f"--CML_HEAP_SIZE={max(1200, r['heap_mb'])}" if 'heap_mb' in r else '--CML_HEAP_SIZE=3000', d + '/x.cnf', d + '/x.lrat'], capture_output=True, text=True).stdout
        open(f'{D}/cake14/{t}.cake.out', 'w').write(o); ok = same and o == 's VERIFIED UNSAT\n' and sha(d + '/x.cnf') == r['cnf_sha256']
        out.append({'tag': t, 'text_and_proof_equal': same, 'output_is_exactly_the_line': o == 's VERIFIED UNSAT\n', 'ok': ok}); print(out[-1], flush=True)
json.dump({'cake_lpr_sha256': sha(CAKE), 'pieces': out}, open(D + '/cake14/summary.json', 'w'), indent=1); print(len(out), 'pieces,', sum(x['ok'] for x in out), 'ok'); sys.exit(0 if all(x['ok'] for x in out) else 1)
