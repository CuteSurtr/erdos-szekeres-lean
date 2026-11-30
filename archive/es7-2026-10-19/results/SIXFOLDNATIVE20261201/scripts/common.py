"""Shared helpers: hashing, atomic JSON files, and Lean runs whose raw output is kept."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import signal
import subprocess
import tempfile
import time

PACKAGE = Path(__file__).resolve().parent.parent
LEAN_SOURCES = PACKAGE / "lean"
RECEIPTS = PACKAGE / "receipts"
INPUTS = PACKAGE / "inputs"
STANDARD = {"propext", "Classical.choice", "Quot.sound"}
NATIVE = STANDARD | {"Lean.ofReduceBool", "Lean.trustCompiler"}


def sha(path):
    with open(path, "rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def digest(data):
    return hashlib.sha256(data).hexdigest()


def save(path, record):
    """Write JSON atomically."""
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile("w", dir=path.parent, delete=False) as out:
        json.dump(record, out, indent=1)
        out.write("\n")
        out.flush()
        os.fsync(out.fileno())
    os.chmod(out.name, 0o644)
    os.replace(out.name, path)


def read_json(path):
    return json.loads(Path(path).read_bytes())


def add_lean_arguments(parser):
    parser.add_argument("--lean", type=Path, required=True,
                        help="the lean executable of the toolchain leanprover/lean4:v4.24.0")
    parser.add_argument("--packages", type=Path, required=True,
                        help="folder that holds mathlib, batteries, ... with compiled .lake/build/lib/lean")
    parser.add_argument("--work", type=Path, required=True, help="build folder (objects, generated files, logs)")
    parser.add_argument("--memory", type=int, default=11000, help="memory limit of one Lean process in MB")


class LeanError(RuntimeError):
    pass


class Lean:
    """Run Lean on one file at a time. All raw outputs go to <work>/logs."""

    def __init__(self, args):
        self.lean = args.lean.absolute()
        self.work = args.work.absolute()
        self.memory = args.memory
        self.logs = self.work / "logs"
        self.logs.mkdir(parents=True, exist_ok=True)
        packages = args.packages.absolute()
        self.packages = sorted(p / ".lake/build/lib/lean" for p in packages.iterdir()
                               if (p / ".lake/build/lib/lean").is_dir())
        if not any((p / "Mathlib.olean").is_file() for p in self.packages):
            raise SystemExit("no compiled Mathlib below --packages")
        self.paths = []

    def version(self):
        return subprocess.check_output([self.lean, "--version"], text=True).strip()

    def add(self, *folders):
        for folder in folders:
            folder = Path(folder).absolute()
            if folder not in self.paths:
                self.paths.insert(0, folder)
        return self

    def environment(self):
        keep = {k: v for k, v in os.environ.items() if k in ("PATH", "HOME", "TMPDIR", "LANG")}
        return dict(keep, LEAN_NUM_THREADS="1", LEAN_PATH=os.pathsep.join(map(str, [*self.paths, *self.packages])))

    def run(self, source, output=None, root=None, strict=True, log=None, check=True):
        """Compile `source` (and write the object `output`). Returns the parsed #print axioms lines."""
        source = Path(source).absolute()
        folder = source.parent
        root = Path(root).absolute() if root else folder
        command = [str(self.lean), "-j1", "-s", "65536", "-M", str(self.memory)]
        if strict:
            command.append("-DwarningAsError=true")
        command.append("--root=" + os.path.relpath(root, folder))
        if output is not None:
            output = Path(output).absolute()
            output.parent.mkdir(parents=True, exist_ok=True)
            command += ["-o", os.path.relpath(output, folder)]
        command.append("./" + source.name)  # include_str needs a parent folder
        started = time.monotonic()
        with tempfile.TemporaryFile() as raw:
            child = subprocess.Popen(command, cwd=folder, env=self.environment(), stdout=raw, stderr=subprocess.STDOUT)
            try:
                _, status, usage = os.wait4(child.pid, 0)
            except BaseException:
                os.kill(child.pid, signal.SIGTERM)
                os.wait4(child.pid, 0)
                raise
            child.returncode = os.waitstatus_to_exitcode(status)
            raw.seek(0)
            text = raw.read().decode(errors="replace")
        seconds = time.monotonic() - started
        module = str(source.relative_to(root).with_suffix("")).replace("/", ".") if root in source.parents else source.stem
        entry = dict(module=module, returncode=child.returncode, seconds=round(seconds, 2),
                     max_rss_bytes=usage.ru_maxrss, source_sha256=sha(source))
        if output is not None and child.returncode == 0 and output.is_file():
            entry["object_sha256"] = sha(output)
        with (self.logs / "lean-runs.jsonl").open("a") as stream:
            stream.write(json.dumps(entry) + "\n")
        if log is not None:
            log = Path(log)
            log.parent.mkdir(parents=True, exist_ok=True)
            log.write_text(text)
        elif text.strip():
            with (self.logs / "lean-output.txt").open("a") as stream:
                stream.write("== " + module + "\n" + text)
        if check and (child.returncode or (strict and "error:" in text)):
            raise LeanError(f"Lean returned {child.returncode} for {source.name}\n{text[:400]}\n...\n{text[-2500:]}")
        return entry, text

    def compile(self, source, output, **options):
        entry, text = self.run(source, output, **options)
        return entry

    def audit(self, module, names, folder, allowed, log, required=None):
        """Import a compiled module in a new Lean process, print the axioms of `names` and keep the raw output."""
        folder = Path(folder)
        folder.mkdir(parents=True, exist_ok=True)
        path = folder / ("Import" + module.replace(".", "") + ".lean")
        path.write_text("import " + module + "\nimport Mathlib.Util.AssertNoSorry\n" +
                        "".join("assert_no_sorry " + n + "\n#print axioms " + n + "\n" for n in names))
        _, text = self.run(path, log=log)
        axioms = parse_axioms(text)
        if set(axioms) != set(names):
            raise LeanError("incomplete axioms audit of " + module + ": " + str(set(names) ^ set(axioms)))
        for name, used in axioms.items():
            if set(used) - allowed:
                raise LeanError(f"unexpected axioms in {name}: {used}")
        return axioms


def parse_axioms(text):
    found = {name: [a.strip() for a in raw.split(",")]
             for name, raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]+)\]", text)}
    found.update({name: [] for name in re.findall(r"'([^']+)' does not depend on any axioms", text)})
    return found


def locked(folder):
    """Only one driver may write to a work folder."""
    import fcntl
    folder = Path(folder)
    folder.mkdir(parents=True, exist_ok=True)
    stream = (folder / ".lock").open("a+")
    fcntl.flock(stream, fcntl.LOCK_EX)
    return stream


def parser(description):
    result = argparse.ArgumentParser(description=description)
    add_lean_arguments(result)
    return result
