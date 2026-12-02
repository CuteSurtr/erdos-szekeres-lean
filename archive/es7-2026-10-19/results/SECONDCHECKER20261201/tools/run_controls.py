"""run_controls.py EXPORT CONTROLS-FILE RESULTS.tsv: damaged exports must be rejected.

Every line of CONTROLS-FILE holds the arguments of tamper.py. The damaged export is streamed into the stock checker
(NANODA) and, for the names of the rejected declarations, into the driver (NAMED). Nothing is written to disk except
the results: one line per control with the stock exit code and message, and the rejected declarations.
Exit code 101 is a type-checking failure, 1 a refusal while reading (list of permitted axioms); anything else, also a
signal, counts as UNKNOWN and not as a rejection. With SKIP=file the driver alone is run and leaves out the declarations
listed in the file (used where one declaration needs too much memory or the rest takes long); with ONLY=file it
checks only the listed declarations.
"""
import os, re, shlex, subprocess, sys
here = os.path.dirname(os.path.abspath(__file__))
export, controls, results = sys.argv[1:4]
PY = sys.executable
cfg = results + '.json'
open(cfg, 'w').write('{"use_stdin": true, "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"], "unpermitted_axiom_hard_error": true, '
                     '"num_threads": 1, "stack_size_bytes": 4294967296, "nat_extension": true, "string_extension": true, "pp_to_stdout": true, "print_success_message": true}')


def run(args, checker, extra=()):
    t = subprocess.Popen([PY, '-B', os.path.join(here, 'tamper.py'), export, *args], stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    c = subprocess.Popen([checker, cfg, *extra], stdin=t.stdout, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    t.stdout.close()
    o, e = c.communicate(); say = t.stderr.read().decode().strip(); t.wait()
    return c.returncode, o, e, say, t.returncode


with open(results, 'a') as out:
    for l in open(controls):
        args = shlex.split(l, comments=True)
        if not args: continue
        skip = os.environ.get('SKIP') or os.environ.get('ONLY')
        extra = ['1e9', 'skip' if os.environ.get('SKIP') else 'only', skip] if skip else ['1e9']
        rc, o, e, say, ok = run(args, os.environ['NAMED' if skip else 'NANODA'], extra if skip else ())
        msg = ' '.join(x.strip() for x in (o + e).splitlines() if x.strip() and not x.startswith(('axiom ', 'note:', 'run with')) and 'panicked at' not in x)[:300]
        where = ' '.join(re.sub(r'\S*/(src/\S+)', r'\1', x.split('panicked at ')[1]) for x in e.splitlines() if 'panicked at' in x)[:60]
        verdict = {0: 'ACCEPTED', 101: 'REJECTED', 1: 'REFUSED'}.get(rc, 'UNKNOWN') if ok == 0 else 'NOT RUN'
        if rc in (101, 0):
            o2 = o if skip else run(args, os.environ['NAMED'], extra)[1]
            rej = [x.split(' ', 1)[1] for x in o2.splitlines() if x.startswith('REJECTED')]; tail = o2.strip().splitlines()[-1] if o2.strip() else ''
        else: rej, tail = [], ''
        print(' '.join(args), verdict, rc, (where + ' ' + msg).strip(), len(rej), ', '.join(rej[:6]) + (' ...' if len(rej) > 6 else ''), tail, say, sep='\t', file=out, flush=True)
os.remove(cfg)
