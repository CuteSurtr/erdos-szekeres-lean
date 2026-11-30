"""Record what the rebuild used: Lean, the Git revisions of the linked packages, tool versions and hashes, machine size."""
import argparse
import os
from pathlib import Path
import platform
import re
import subprocess
import sys

import common


def revision(folder):
    """HEAD of a package checkout, read from its files (Git itself is not run)."""
    git = folder / ".git"
    if git.is_file():
        git = (folder / git.read_text().split(":", 1)[1].strip()).resolve()
    if not (git / "HEAD").is_file():
        return None
    head = (git / "HEAD").read_text().strip()
    if not head.startswith("ref:"):
        return head
    ref = head.split(":", 1)[1].strip()
    if (git / ref).is_file():
        return (git / ref).read_text().strip()
    packed = git / "packed-refs"
    for line in packed.read_text().splitlines() if packed.is_file() else []:
        if line.endswith(" " + ref):
            return line.split()[0]
    return None


def output(command):
    run = subprocess.run(command, capture_output=True, text=True)
    return (run.stdout + run.stderr).strip().splitlines()[0] if (run.stdout + run.stderr).strip() else ""


def main():
    parser = common.parser(__doc__)
    parser.add_argument("--cadical", type=Path, required=True)
    parser.add_argument("--lrat-trim", type=Path, required=True)
    parser.add_argument("--cake-lpr", type=Path, required=True)
    parser.add_argument("--cxx", default="c++")
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    manifest = {p["name"]: p["rev"] for p in common.read_json(common.PACKAGE / "lake-manifest.json")["packages"]}
    packages = {}
    for folder in sorted(args.packages.iterdir()):
        if (folder / ".lake/build/lib/lean").is_dir():
            rev = revision(folder)
            packages[folder.name] = dict(head=rev, manifest=manifest.get(folder.name), equal=rev == manifest.get(folder.name))
    record = dict(
        lean=output([args.lean, "--version"]), lean_executable_sha256=common.sha(args.lean.resolve()),
        toolchain=(common.PACKAGE / "lean-toolchain").read_text().strip(), packages=packages,
        mathlib_olean_sha256=common.sha(args.packages / "mathlib/.lake/build/lib/lean/Mathlib.olean"),
        cadical=dict(version=output([args.cadical, "--version"]), sha256=common.sha(args.cadical)),
        lrat_trim=dict(version=output([args.lrat_trim, "--version"]), sha256=common.sha(args.lrat_trim)),
        cake_lpr=dict(sha256=common.sha(args.cake_lpr)), zstd=re.sub(r"\s+", " ", output(["zstd", "--version"])),
        compiler=output([args.cxx, "--version"]), python=platform.python_version(), system=platform.system(),
        machine=platform.machine(), cpu_count=os.cpu_count(),
        memory_bytes=os.sysconf("SC_PAGE_SIZE") * os.sysconf("SC_PHYS_PAGES"))
    common.save(args.out, record)
    print("environment recorded; package revisions equal the manifest:", all(p["equal"] for p in packages.values()))


if __name__ == "__main__":
    main()
