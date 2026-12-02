"""compare_axioms.py SUMMARY LOG...: the axioms that summary.py found for every target against the `#print axioms` lines of Lean."""
import re, sys
mine = {}
for l in open(sys.argv[1]):
    p = l.rstrip('\n').split('\t')
    if len(p) == 4: mine[p[0]] = set(filter(None, p[3].strip('[]').split(', ')))
lean = {}
for f in sys.argv[2:]:
    t = open(f).read()
    for n, a in re.findall(r"'([^\n]*?)' depends on axioms: \[([^\]]*)\]", t): lean[n] = set(re.split(r',\s*', a.strip()))
    for n in re.findall(r"'([^\n]*?)' does not depend on any axioms", t): lean[n] = set()
both = [n for n in mine if n in lean]; bad = [n for n in both if mine[n] != lean[n]]
print(f'{len(mine)} targets, {len(both)} of them with a #print axioms line, different: {len(bad)}', bad)
