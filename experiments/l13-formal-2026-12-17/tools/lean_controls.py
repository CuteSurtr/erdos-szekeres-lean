"""Check positive theorem types, axiom allow-list and exact stronger-bound negative controls."""
import os
import re
from pathlib import Path
import subprocess
from gen_data import ROOT, require

def main():
    log = Path(os.environ["L13_WORK"]) / "logs"
    def check(name):
        p = subprocess.run(["lean", "-j1", "-s65536", str(ROOT / f"controls/{name}.lean")],
                           stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        (log / f"control-{name}.log").write_text(p.stdout)
        return p
    audit = check("Audit")
    require(audit.returncode == 0 and "warning:" not in audit.stdout, f"Audit exit {audit.returncode}")
    expected = set(re.findall(r"^#print axioms (\S+)$", (ROOT / "controls/Audit.lean").read_text(), re.M))
    verdicts = {}
    for name, axioms in re.findall(r"'([^']+)' depends on axioms: \[([^\]]*)\]",audit.stdout):
        verdicts[name] = set(filter(None, axioms.replace("\n"," ").split(", ")))
    for name in re.findall(r"'([^']+)' does not depend on any axioms",audit.stdout):
        verdicts[name] = set()
    require(verdicts.keys() == expected and all(v <= {"propext","Classical.choice","Quot.sound"}
            for v in verdicts.values()), f"axiom audit: {verdicts}")
    print(f"PASS {len(expected)} axiom checks and all positive types", flush=True)
    for name, wanted, actual in [("BadN857","N857Bound 41","N857Bound 42"),
                                  ("BadForces","ForcesConvexNGon 299 8","ForcesConvexNGon 300 8")]:
        p = check(name)
        require(p.returncode == 1 and p.stdout.count("error:") == 1 and "Type mismatch" in p.stdout and
                wanted in p.stdout and actual in p.stdout, f"unexpected {name} output: {p.stdout}")
        print(f"PASS {name} rejected the stronger conclusion", flush=True)

if __name__ == "__main__":
    main()
