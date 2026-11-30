"""Read the raw `#print axioms` logs and write one TSV row per theorem: name, module, class, axioms as printed.

class = standard  (within propext, Classical.choice, Quot.sound)
        native    (also Lean.ofReduceBool and Lean.trustCompiler)"""
import argparse
from pathlib import Path

import common
import names


def collect(folder):
    rows = []
    for path in sorted(Path(folder).glob("*.txt")):
        for name, axioms in common.parse_axioms(path.read_text()).items():
            if set(axioms) <= common.STANDARD:
                kind = "standard"
            elif set(axioms) <= common.NATIVE:
                kind = "native"
            else:
                raise ValueError("unexpected axioms: " + name)
            rows.append((name, path.stem, kind, ", ".join(axioms)))
    return rows


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--logs", type=Path, required=True)
    parser.add_argument("--out", type=Path)
    parser.add_argument("--check", type=Path, help="compare with an existing TSV")
    args = parser.parse_args()
    rows = collect(args.logs)
    text = "# theorem\tmodule\tclass\taxioms\n" + "".join("\t".join(r) + "\n" for r in sorted(rows))
    if args.out:
        args.out.write_text(text)
    if args.check:
        known = {tuple(line.split("\t")[:2]): line.split("\t")[2:] for line in args.check.read_text().splitlines() if not line.startswith("#")}
        mine = {r[:2]: list(r[2:]) for r in rows}
        different = [k for k in mine if k in known and mine[k] != known[k]]
        if different:
            raise SystemExit("axioms differ from the record: " + str(different))
        print("agrees with", args.check.name, "on", len(set(mine) & set(known)), "rows;", "recorded but not found here:",
              len(set(known) - set(mine)), "; found here only:", len(set(mine) - set(known)))
    found = {r[0]: r[2] for r in rows}
    geometry = [n for group in (names.GEOMETRY, names.FINAL) for module in group for n in group[module]]
    print(len(rows), "theorems:", sum(r[2] == "standard" for r in rows), "standard,", sum(r[2] == "native" for r in rows), "native;",
          "geometry folder:", sum(n in found for n in geometry), "of 98 found,",
          sum(found.get(n) == "standard" for n in names.STANDARD_LEMMAS), "of the 51 lemmas standard")


if __name__ == "__main__":
    main()
