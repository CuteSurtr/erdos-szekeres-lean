"""Summarize source and serialized object identities after each new module's kernel replay."""

import hashlib
import os
import re
from pathlib import Path

from gen_data import ROOT

REPLAY = re.compile(r"^(L13\.\w+) constants (\d+) axioms #\[\] not-added\(safe\) \[\] unsafe/partial \[\]$")


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def main():
    work = Path(os.environ["L13_WORK"])
    logs = sorted((work / "logs/replay").glob("L13.*.log")) + [work / "logs/End.log"]
    evidence = {}
    for log in logs:
        for line in log.read_text().splitlines():
            if m := REPLAY.fullmatch(line):
                name = m[1]
                if name in evidence:
                    raise ValueError(f"duplicate replay evidence for {name}")
                evidence[name] = (m[2], str(log.relative_to(work)))
    srcs = sorted((ROOT / "L13").glob("*.lean"))
    names = {"L13." + src.stem for src in srcs}
    if evidence.keys() != names:
        raise ValueError(f"replay and source module sets differ: {evidence.keys() ^ names}")
    print("module\tsource_sha256\tolean_sha256\treplayed_constants\treplay_log")
    for src in srcs:
        mod = "L13." + src.stem
        obj = work / "olean/L13" / src.with_suffix(".olean").name
        count, log = evidence[mod]
        print(mod, digest(src), digest(obj), count, log, sep="\t")


if __name__ == "__main__":
    main()
