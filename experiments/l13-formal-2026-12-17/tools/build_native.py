"""Build the native printer from checked-in Lean source using pinned local import objects."""
import csv
import hashlib
import os
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[1]
ARCH = ROOT.parents[1] / "archive/es7-2026-10-19/results"
WORK = Path(os.environ["L13_WORK"])
OLD = Path(os.environ["L13_PRIOR"]) / "work_n857/olean"
TC = Path(subprocess.check_output(["lean", "--print-prefix"], text=True).strip()) / "bin"
ENV = dict(os.environ, LEAN_PATH=f"{WORK}/olean:{OLD}")
NATIVE = WORK / "native"


def sha(path):
    with path.open("rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()


def run(*args):
    print("+", *args, flush=True)
    subprocess.run(args, env=ENV, check=True)


def main():
    version = subprocess.check_output([TC / "lean", "--version"], text=True)
    if "(version 4.24.0," not in version:
        raise RuntimeError(version)
    print(version, flush=True)
    for d in [WORK / "olean/L13", NATIVE, WORK / "bin"]:
        d.mkdir(parents=True, exist_ok=True)
    objects = []
    def compile_c(c, opts):
        o = c.with_suffix(".o")
        run(TC / "leanc", opts, "-DNDEBUG", "-c", c, "-o", o)
        objects.append(o)

    prior = ARCH / "N857LEAN20261216"
    with (prior / "logs/build.tsv").open() as f:
        for row in csv.DictReader(f, delimiter="\t"):
            mod = row["module"]
            if mod.startswith("N857Geo.") or mod == "N857Enc.Print":
                continue
            rel = Path(*mod.split("."))
            root = ARCH / "ENCBLEAN" if mod.startswith("EncB.") else prior / "src"
            src, imported = root / rel.with_suffix(".lean"), OLD / rel.with_suffix(".olean")
            if row["rc"] != "0" or (sha(src), sha(imported)) != (row["src_sha256"], row["olean_sha256"]):
                raise RuntimeError(f"prior module identity: {mod}")
            c = NATIVE / f"{mod}.c"
            run(TC / "lean", "-j1", "-R", root, "-c", c, src)
            compile_c(c, "-O0" if "RowsData" in mod else "-O2")
    for name in ["Masks", "Rows", "Tree", "Render", "Print"]:
        c = NATIVE / f"{name}.c"
        run(TC / "lean", "-j1", "-R", ROOT, "-o", WORK / f"olean/L13/{name}.olean",
            "-c", c, ROOT / f"L13/{name}.lean")
        compile_c(c, "-O0" if name == "Masks" else "-O2")
    run(TC / "leanc", "-o", WORK / "bin/n857print.tmp", *objects)
    (WORK / "bin/n857print.tmp").replace(WORK / "bin/n857print")
    print("printer SHA-256", sha(WORK / "bin/n857print"))


if __name__ == "__main__":
    main()
