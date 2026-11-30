"""Stage 6a. The six recorded 60-point sets: size, general position, rotation closure, largest convex subset 7.

The tables (orientation bits, chain heights, a 7-point witness) are recomputed from the .pts files in inputs/sixty and
checked by Lean with native evaluation; the generated sources are compared with the 25 November receipts."""
import os
from pathlib import Path
import shutil
import subprocess

import common
import convex_witnesses
import names

WITNESS = common.LEAN_SOURCES / "witness"
SETS = common.INPUTS / "sixty"
RECORDED = common.RECEIPTS / "2026-11-25/sixty"
MODULES = ("PlanarBoundaryChains", "EightfoldCoordinates", "EightfoldChains", "EightfoldVerifiedChains", "SixfoldCoordinates")


def compile_builder(work, cxx):
    work.mkdir(parents=True, exist_ok=True)
    target = work / "chain-bounds"
    subprocess.run([cxx, "-std=c++17", "-O2", str(common.PACKAGE / "scripts/chain_bounds.cpp"), "-o", str(target)], check=True)
    return target


def prepare(record, work, builder):
    name = record["case"]
    folder = work / "cases" / name
    folder.mkdir(exist_ok=True, parents=True)
    path = SETS / record["file"]
    if common.sha(path) != record["sha256"]:
        raise ValueError("recorded point file differs")
    shutil.copyfile(path, folder / "historical.pts")
    coeffs = [list(map(int, s.split("#", 1)[0].split())) for s in path.read_text().splitlines() if s.split("#", 1)[0].strip()]
    n = record["n"]
    if n != 60 or len(coeffs) != n or any(len(row) != 6 for row in coeffs):
        raise ValueError("invalid coefficient list")

    def chart(row):
        a, b, c, d, e, f = row
        x, y = a - c - d + f, b + c - e - f
        return x + 3 * y, y

    coeffs.sort(key=lambda r: chart(r)[0])
    points = [chart(r) for r in coeffs]
    if any(p[0] >= q[0] for p, q in zip(points, points[1:])):
        raise ValueError("the chart did not give strictly increasing horizontal coordinates")
    (folder / "sorted.txt").write_text("".join(" ".join(map(str, row)) + "\n" for row in coeffs))
    count = n * (n - 1) * (n - 2) // 6
    table = bytearray((count + 3) // 4)
    r = 0
    for k, (x2, y2) in enumerate(points):
        for j, (x1, y1) in enumerate(points[:k]):
            for x0, y0 in points[:j]:
                determinant = (x1 - x0) * (y2 - y1) - (y1 - y0) * (x2 - x1)
                if not determinant:
                    raise ValueError("collinear triple")
                if determinant > 0:
                    table[r // 4] |= 1 << (r % 4)
                r += 1
    if r != count:
        raise ValueError("incomplete orientation traversal")
    bits = folder / "orientations.hex"
    bits.write_bytes(bytes(b"0123456789abcdef"[x] for x in table))
    result = int(subprocess.check_output([builder, str(n), bits, folder / "heights.hex", folder / "ends.hex"], text=True))
    if result != record["maximum"]:
        raise ValueError("maximum differs from the record")
    witness = convex_witnesses.read_witness(folder, n, result)
    source = work / (name + ".lean")
    template = (WITNESS / "SixtyPoints.lean.in").read_text()
    source.write_text(template.replace("CHECKEDNAME", name).replace("WITNESSES", ", ".join(map(str, witness))))
    return source, witness


def build(lean, cases, cxx):
    work = lean.work / "witness"
    builder = compile_builder(work, cxx)
    lean.add(work)
    for module in MODULES:
        lean.compile(WITNESS / (module + ".lean"), work / (module + ".olean"))
    axioms, rows = {}, []
    for record in common.read_json(SETS / "sets.json"):
        name = record["case"]
        if name not in cases:
            continue
        old = common.read_json(RECORDED / (name + ".json"))
        source, witness = prepare(record, work, builder)
        lean.compile(source, source.with_suffix(".olean"))
        found = lean.audit(name, [name + "." + s for s in names.SIXTY], lean.work / "audit", common.NATIVE, lean.logs / "axioms" / (name + ".txt"))
        axioms.update(found)
        rows.append(dict(case=name, file=record["file"], points_sha256=record["sha256"], witness_indices=witness,
                         source_sha256=common.sha(source),
                         equal_to_receipt=common.sha(source) == old["source_sha256"] and witness == old["witness_indices_in_chart_order"]
                         and {k: sorted(v) for k, v in found.items()} == old["axioms"]))
        print(name, record["file"], "60 points, largest convex subset 7; equal to the receipt:", rows[-1]["equal_to_receipt"], flush=True)
    return axioms, rows


def main():
    parser = common.parser(__doc__)
    parser.add_argument("--cxx", default="c++")
    parser.add_argument("--case", action="append")
    args = parser.parse_args()
    lean = common.Lean(args)
    lean.add(lean.work / "library")
    cases = args.case or [f"Sixfold0{k}" for k in range(6)]
    with common.locked(lean.work / "stage6a"):
        axioms, rows = build(lean, cases, args.cxx)
        common.save(lean.work / "receipts/stage6-sixty-point-sets.json", dict(lean=lean.version(), sets=rows, axioms=axioms))


if __name__ == "__main__":
    main()
