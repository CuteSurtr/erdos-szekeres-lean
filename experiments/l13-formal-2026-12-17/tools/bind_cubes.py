"""Join by literal list and compare every Lean-rendered byte against the frozen CNFs."""
import argparse
import csv
import hashlib
import json
import os
from pathlib import Path
import subprocess

from bind_rows import digest, reserve, write_record
from gen_data import inputs, require


def compare(p, original):
    h = hashlib.sha256()
    count = 0
    with original.open("rb") as f:
        while block := p.stdout.read(1 << 20):
            require(f.read(len(block)) == block, f"{original.name}: byte mismatch at block {count}")
            h.update(block)
            count += len(block)
        require(f.read(1) == b"", f"{original.name}: renderer ended early")
    return count, h.hexdigest()


def run_comparison(cmd, original):
    with subprocess.Popen(cmd, stdout=subprocess.PIPE) as p:
        try:
            count, h = compare(p, original)
            require(p.wait() == 0, f"native printer exit {p.returncode}")
            return count, h
        finally:
            if p.poll() is None:
                p.kill()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--limit", type=int)
    args = parser.parse_args()
    work, directory, audit = (Path(os.environ[k]) for k in ("L13_WORK", "L13_CAMPAIGN", "L13_AUDIT"))
    _, leaves = inputs(directory)
    history, descdir = work / "cubes", work / "descriptors"
    for subdir in (history, descdir):
        subdir.mkdir(exist_ok=True)
    printer, extractor = (work / "bin" / name for name in ("n857print", "extract"))
    cmd = [str(printer), "13"]
    pins = {"printer": digest(printer), "extractor": digest(extractor)}
    layout, chain = (work / f"{mode}.txt" for mode in ("layout", "chain-map"))
    for mode, path in [("layout", layout), ("chain-map", chain)]:
        data = subprocess.check_output(cmd + [mode])
        if path.exists():
            require(path.read_bytes() == data, f"changed {mode}")
        else:
            path.write_bytes(data)
    enum = [tuple(map(int, s.split())) for s in subprocess.check_output(cmd + ["leaves"]).splitlines()]
    require(len(enum) == len(set(enum)) == 416 and set(enum) == leaves.keys(), "literal-list join")
    with (audit / "inventory/coverage.tsv").open() as f:
        cover = list(csv.DictReader(f, delimiter="\t"))
    table = {r["id"]: r for r in cover}
    require(len(cover) == len(table) == 416 and table.keys() == {r["id"] for r in leaves.values()},
            "coverage inventory")
    base = audit.parent / "l13_cnfs.sha256"
    require(digest(base) == "c9a3707dd618874ffbb6163bb44cdafad3a8412eb12951484c4d0bafe23cdfc9",
            "CNF baseline digest")
    names = {n: h for h, n in (s.split() for s in base.read_text().splitlines())}
    require(len(names) == 416 and set(names) == {p.name for p in (directory / "cnfs").iterdir()},
            "CNF file set")
    all_rows = []
    for i, lits in enumerate(enum):
        if args.limit is not None and i >= args.limit:
            return
        reserve(work)
        leaf = leaves[lits]
        cid = leaf["id"]
        cnf = directory / "cnfs" / leaf["cnf"]
        want = names[cnf.name]
        k = int(table[cid]["prefix_k"])
        require(want == table[cid]["baseline_cnf_sha256"], f"inventory digest {cid}")
        path = history / f"{cid}.json"
        desc = descdir / f"{cid}.bin"
        if path.exists():
            saved = json.loads(path.read_text())
            require(saved["tools"] == pins and saved["descriptor_sha256"] == digest(desc) and
                    saved["cnf_sha256"] == digest(cnf) == want and saved["lits"] == list(lits) and
                    saved["bytes"] == cnf.stat().st_size and saved["prefix"] == k and
                    saved["index"] == i and saved["id"] == cid, f"resume mismatch {cid}")
        else:
            tmp = desc.with_suffix(".tmp")
            line = subprocess.check_output([extractor, layout, chain, cnf, str(len(lits)), tmp, str(k)])
            prefix, clauses, sig, ch = map(int, line.split())
            require(prefix == k and tmp.stat().st_size == 12+6*(sig+ch), f"descriptors {cid}")
            count, h = run_comparison(cmd + ["cube", str(i), str(tmp)], cnf)
            require(h == want and count == cnf.stat().st_size, f"CNF identity {cid}")
            with tmp.open("rb") as f:
                os.fsync(f.fileno())
            tmp.replace(desc)
            saved = dict(index=i, id=cid, lits=list(lits), prefix=k, clauses=clauses, sig=sig,
                         chain=ch, bytes=count, cnf_sha256=h, descriptor_sha256=digest(desc), tools=pins)
            write_record(path, saved)
        all_rows.append(saved)
        print(f"{i+1}/416 {cid} {saved['sig']} S packets, {saved['chain']} C clauses", flush=True)
    fields = ["index", "id", "prefix", "clauses", "sig", "chain", "bytes", "cnf_sha256", "descriptor_sha256"]
    with (work / "cubes.tsv").open("w") as f:
        out = csv.DictWriter(f, fieldnames=fields, extrasaction="ignore", delimiter="\t", lineterminator="\n")
        out.writeheader()
        out.writerows(all_rows)


if __name__ == "__main__":
    main()
