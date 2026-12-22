"""Re-render all ordered L13 row CNFs. Each completed batch has an atomic, resumable record."""
import csv
import hashlib
import json
import os
from pathlib import Path
import subprocess

from gen_data import inputs, require


def digest(path):
    with path.open("rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()


def write_record(path, data):
    temp = path.with_suffix(".tmp")
    with temp.open("w") as f:
        json.dump(data, f, sort_keys=True)
        f.write("\n")
        f.flush()
        os.fsync(f.fileno())
    temp.replace(path)
    fd = os.open(path.parent, os.O_RDONLY)
    try:
        os.fsync(fd)
    finally:
        os.close(fd)


def reserve(work):
    mem = {r[0]: int(r[1]) for line in Path("/proc/meminfo").read_text().splitlines()
           if (r := line.split()) and r[0] == "MemAvailable:"}
    stat = os.statvfs(work)
    require(mem["MemAvailable:"] >= 12 * 1024**2 and stat.f_bavail * stat.f_frsize >= 100 * 1024**3,
            "global reserve reached; resume from completed records")


def main():
    work = Path(os.environ["L13_WORK"])
    campaign = Path(os.environ["L13_CAMPAIGN"])
    masks, _ = inputs(campaign)
    printer = work / "bin/n857print"
    history = work / "rows"
    history.mkdir(exist_ok=True)
    pin = digest(printer)
    cmd = [str(printer), "13"]
    rec = json.loads((campaign / "row_receipts.json").read_bytes())["rows"]
    supports = [list(map(int, s.split())) for s in subprocess.check_output(cmd + ["supports"]).splitlines()]
    require(supports == [r["support"] for r in rec], "native supports do not equal ordered row receipts")
    require(masks == [sum(1 << s for s in row) for row in supports], "mask mismatch")
    binding = []
    for lo in range(0, len(rec), 32):
        reserve(work)
        hi = min(lo + 32, len(rec))
        path = history / f"{lo:04}-{hi:04}.json"
        if path.exists():
            saved = json.loads(path.read_text())
            require(saved["printer"] == pin, f"printer changed: {path}")
            rows = saved["rows"]
        else:
            rows = []
            with subprocess.Popen(cmd + ["rows", str(lo), str(hi)], stdout=subprocess.PIPE) as p:
                try:
                    for i in range(lo, hi):
                        header = p.stdout.readline(128).split()
                        require(len(header) == 3 and header[:2] == [b"ROW", str(i).encode()], f"header {i}")
                        size = int(header[2])
                        require(0 < size <= 1 << 30, f"byte count {i}")
                        h, left = hashlib.sha256(), size
                        while left:
                            block = p.stdout.read(min(left, 1 << 20))
                            require(block, f"unexpected EOF reading row {i}")
                            h.update(block)
                            left -= len(block)
                        require(h.hexdigest() == rec[i]["cnf_sha256"], f"row {i}: CNF digest mismatch")
                        rows.append([i, len(supports[i]), size, h.hexdigest()])
                    require(p.stdout.read(1) == b"" and p.wait() == 0, "extra row bytes or exit failure")
                finally:
                    if p.poll() is None:
                        p.kill()
            write_record(path, {"printer": pin, "rows": rows})
        require(len(rows) == hi-lo and all(r[:2] == [i, len(supports[i])] and r[2] > 0
                and r[3] == rec[i]["cnf_sha256"] for i, r in zip(range(lo, hi), rows, strict=True)),
                f"invalid batch {path}")
        binding.extend(rows)
        print(f"{hi}/{len(rec)} row CNFs matched", flush=True)
    with (work / "rows.tsv").open("w") as f:
        t = csv.writer(f, delimiter="\t", lineterminator="\n")
        t.writerow(["index", "support_length", "bytes", "cnf_sha256"])
        t.writerows(binding)


if __name__ == "__main__":
    main()
