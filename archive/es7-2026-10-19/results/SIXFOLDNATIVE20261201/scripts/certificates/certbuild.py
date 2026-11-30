"""Lean build helpers of the four certificate families (orientation, recovered, bracket and chord certificates)."""
import argparse
import gzip
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile

PACKAGE = Path(__file__).resolve().parents[2]
SOURCES = PACKAGE / "lean/certificates"
INPUTS = PACKAGE / "inputs/certificates"
PUBLIC = INPUTS / "public"


def sha(path):
    with open(path, "rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()


def data(name):
    """Bytes of an input file; large ones are stored as .gz and checked by the caller's SHA-256 pin."""
    path = INPUTS / name
    if path.is_file():
        return path.read_bytes()
    with gzip.open(INPUTS / (name + ".gz"), "rb") as stream:
        return stream.read()


def save(path, record):
    path.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile("w", dir=path.parent, delete=False) as out:
        json.dump(record, out, indent=2)
        out.write("\n")
        out.flush()
        os.fsync(out.fileno())
    os.chmod(out.name, 0o644)
    os.replace(out.name, path)


def compile_module(source, lean, env, project):
    subprocess.run([lean, "-j1", "-s", "65536", "-M", "6500", "-DwarningAsError=true", "--root=.",
                    "-o", source.with_suffix(".olean").name, "./" + source.name], cwd=source.parent, env=env, check=True)


def audit_module(work, module, names, lean, env, project):
    audit = work / "IndependentImport.lean"
    audit.write_text("import " + module + "\n" + "\n".join("assert_no_sorry " + n + "\n#print axioms " + n for n in names) + "\n")
    result = subprocess.run([lean, "-j1", "-DwarningAsError=true", audit.name], cwd=work, env=env, capture_output=True, text=True)
    if result.returncode:
        raise RuntimeError(result.stdout + result.stderr)
    if project is not None:
        with (Path(project) / "axioms.txt").open("a") as log:
            log.write("== " + module + "\n" + result.stdout)
    axioms = {name: sorted(x.strip() for x in entries.split(","))
              for name, entries in re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]+)\]", result.stdout)}
    allowed = {"propext", "Classical.choice", "Quot.sound", "Lean.ofReduceBool", "Lean.trustCompiler"}
    if set(axioms) != set(names) or any(set(entries) - allowed for entries in axioms.values()):
        raise ValueError(axioms)
    return axioms


def add_arguments(parser):
    parser.add_argument("--work", type=Path, required=True, help="scratch folder")
    parser.add_argument("--lean", type=Path, required=True, help="lean executable of the toolchain v4.24.0")
    parser.add_argument("--packages", type=Path, required=True, help="folder with the compiled Mathlib packages")
    parser.add_argument("--library", type=Path, required=True, help="compiled library modules (stage 1, <work>/library)")
    parser.add_argument("--receipts", type=Path, required=True, help="output folder for the receipts of this run")


def toolchain(args):
    """Returns (lean, search path, log folder)."""
    packages = sorted(p / ".lake/build/lib/lean" for p in args.packages.absolute().iterdir() if (p / ".lake/build/lib/lean").is_dir())
    args.receipts.mkdir(parents=True, exist_ok=True)
    return args.lean.absolute(), [str(args.library.absolute()), *map(str, packages)], args.receipts.absolute()
