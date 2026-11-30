"""Write lean/OmissionFacts.lean: the three finite certificates used by OmissionSearch.card_le_ten.

Labels 0..5 are the six core points, labels 6, 7, ... the other points. A configuration is a list of omissions
(three labels each). Starting from the empty configuration the search adds an omission through the next exterior
point (15 possibilities, two core points are in it) or, when all exterior points are covered, through a core point.
A configuration is closed by a *cut* (a pair a, b and a third label u such that no four-element set contains u,
avoids a and b and meets all its omissions), or it contains a relabelled copy of an earlier configuration.
The output is only data. Lean checks it in the kernel (theorems facts11_ok, facts12_ok, facts13_ok).

    python3 -B omission_facts.py OUTPUT.lean          # about half a minute
    python3 -B omission_facts.py --control            # with ten points the search must fail (a real example exists)
"""
from itertools import combinations, permutations
import sys

EDGES = list(combinations(range(6), 2))
CORE_PERMUTATIONS = list(permutations(range(6)))


def bits(t):
    return 1 << t[0] | 1 << t[1] | 1 << t[2]


def hit(omissions, avoid, chosen, more):
    """Is there a set containing `chosen`, at most `more` further labels, none in `avoid`, meeting all omissions?"""
    for t in omissions:
        if not t & chosen:
            if more == 0:
                return False
            rest = t & ~avoid
            while rest:
                b = rest & -rest
                rest ^= b
                if hit(omissions, avoid, chosen | b, more - 1):
                    return True
            return False
    return True


def cut(config, N):
    masks = [bits(t) for t in config]
    pairs = []
    for t in config:
        if (t[0], t[1]) not in pairs:
            pairs.append((t[0], t[1]))
    for source in (range(6), range(N)):
        for p in combinations(source, 2):
            if p not in pairs:
                pairs.append(p)
    for a, b in pairs:
        for u in list(range(6, N)) + list(range(6)):
            if u != a and u != b and not hit(masks, 1 << a | 1 << b, 1 << u, 3):
                return a, b, u
    return None


def relabelling(small, big, N):
    """A permutation of the labels, core to core, which maps every omission of `small` onto one of `big`."""
    targets = {frozenset(t) for t in big}
    if len({frozenset(t) for t in small}) != len(small):
        return None
    for p in CORE_PERMUTATIONS:
        core = dict(enumerate(p))

        def place(i, outer):
            if i == len(small):
                return outer
            t = small[i]
            inner = {core[x] for x in t if x < 6}
            outside = [x for x in t if x >= 6]
            for s in targets:
                free = [x for x in s if x >= 6]
                if inner != {x for x in s if x < 6} or len(free) != len(outside) or len(free) > 1:
                    continue
                extended = outer
                if outside:
                    x, y = outside[0], free[0]
                    if x in outer:
                        if outer[x] != y:
                            continue
                    else:
                        if y in outer.values():
                            continue
                        extended = {**outer, x: y}
                found = place(i + 1, extended)
                if found is not None:
                    return found
            return None

        outer = place(0, {})
        if outer is not None:
            rest = [y for y in range(6, N) if y not in outer.values()]
            return [core[i] for i in range(6)] + [outer[x] if x in outer else rest.pop(0) for x in range(6, N)]
    return None


class Search:
    def __init__(self, N, full):
        self.N, self.full = N, full
        self.facts = []

    def child(self, config):
        w = cut(config, self.N)
        if w is not None:
            return ("cut",) + w
        for j, (earlier, _) in enumerate(self.facts):
            if len(earlier) <= len(config):
                p = relabelling(earlier, config, self.N)
                if p is not None:
                    return "same", j, p
        self.refute(config)
        return "same", len(self.facts) - 1, list(range(self.N))

    def refute(self, config):
        k = len(config)
        if k < self.N - 6 and all(t[2] == 6 + i for i, t in enumerate(config)):
            rule = ("ext", 6 + k, [self.child(config + [(a, b, 6 + k)]) for a, b in EDGES])
        else:
            uncovered = [v for v in range(self.N) if not any(v in t for t in config)]
            if not self.full or not uncovered:
                raise SystemExit(f"open configuration for {self.N} points: {config}")
            best = None
            for v in uncovered:
                kids = [(v, c, z) for c in range(6) if c != v for z in range(self.N)
                        if z != v and z != c and (z >= 6 or c < z)]
                bad = sum(cut(config + [t], self.N) is None for t in kids)
                if best is None or bad < best[0]:
                    best = bad, v, kids
            _, v, kids = best
            rule = ("cov", v, [self.child(config + [t]) for t in kids])
        self.facts.append((config, rule))


HEAD = """import OmissionSearch

/-! Certificates for `OmissionSearch.checkFacts`, written by `tools/omission_facts.py`. Every fact is a list of
omissions (three labels each) which cannot occur together. Its children are closed by a cut (two labels of a pair and
a third label for which no quadruple exists) or by a relabelling of an earlier fact. -/

namespace OmissionSearch

"""

TAIL = """theorem facts11_ok : checkFacts 11 true [] facts11 = true := by decide +kernel
theorem facts12_ok : checkFacts 12 true [] facts12 = true := by decide +kernel
theorem facts13_ok : checkFacts 13 false [] facts13 = true := by decide +kernel

/-- **At most ten points.** -/
theorem card_le_ten {α : Type*} [DecidableEq α] {W C : Finset α} {T : Finset α → Prop} (cov : Covering W C T) :
    W.card ≤ 10 := by
  by_contra! big
  have cases : W.card = 11 ∨ W.card = 12 ∨ 13 ≤ W.card := by omega
  rcases cases with h | h | h
  · exact impossible cov (N := 11) (by decide) (by omega) (fun _ => h) facts11_ok
  · exact impossible cov (N := 12) (by decide) (by omega) (fun _ => h) facts12_ok
  · exact impossible cov (N := 13) (by decide) h (full := false) (fun e => Bool.noConfusion e) facts13_ok

end OmissionSearch

assert_no_sorry OmissionSearch.card_le_ten
#print axioms OmissionSearch.facts11_ok
#print axioms OmissionSearch.facts12_ok
#print axioms OmissionSearch.facts13_ok
#print axioms OmissionSearch.card_le_ten
"""


def lean(N, facts):
    rows = []
    for config, (rule, x, kids) in facts:
        given = "[" + ",".join("(%d,%d,%d)" % tuple(t) for t in config) + "]"
        steps = [".cut %d %d %d" % tuple(c[1:]) if c[0] == "cut" else ".same %d [%s]" % (c[1], ",".join(map(str, c[2])))
                 for c in kids]
        out, cur = [], ""
        for s in steps:
            if len(cur) + len(s) > 105:
                out.append(cur)
                cur = ""
            cur += s + ", "
        out.append(cur.rstrip(", "))
        rows.append("  ⟨%s, .%s %d, [\n    %s]⟩" % (given, rule, x, "\n    ".join(line.rstrip() for line in out)))
    return f"def facts{N} : List Fact := [\n" + ",\n".join(rows) + "]\n\n"


def main():
    if sys.argv[1] == "--control":
        s = Search(10, True)
        s.refute([])
        raise SystemExit("ten points were refuted, which is wrong")
    text = HEAD
    for N, full in ((11, True), (12, True), (13, False)):
        s = Search(N, full)
        s.refute([])
        kids = [c for _, r in s.facts for c in r[2]]
        print(N, "points:", len(s.facts), "facts,", len(kids), "children,", sum(c[0] == "cut" for c in kids), "cuts")
        text += lean(N, s.facts)
    with open(sys.argv[1], "w") as f:
        f.write(text + TAIL)


if __name__ == "__main__":
    main()
