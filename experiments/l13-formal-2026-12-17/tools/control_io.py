"""Golden L12/L13 controls and adversarial, EOF-bounded extraction tests."""
import json
import os
from pathlib import Path
import struct
import subprocess
import tempfile

from bind_cubes import run_comparison
from bind_rows import digest
from gen_data import ROOT, require


def main():
    work = Path(os.environ["L13_WORK"])
    d13 = Path(os.environ["L13_CAMPAIGN"])
    d12 = Path(os.environ["L12_CAMPAIGN"])
    native, extract = work / "bin/n857print", work / "bin/extract"
    result = []
    def passed(name):
        result.append(name)
        print("PASS", name, flush=True)
    def rejects(name, command, message):
        p = subprocess.run(command, stdout=subprocess.DEVNULL, stderr=subprocess.PIPE, timeout=40)
        require(p.returncode != 0 and message.encode() in p.stderr, f"{name}: {p.returncode}, {p.stderr!r}")
        passed(name)

    with tempfile.TemporaryDirectory(dir=work / "tmp") as tmp:
        tmp = Path(tmp)
        desc, mutant = tmp / "candidate", tmp / "mutant.cnf"
        expected = {12: (85708, 318100, 1235, 2364), 13: (85749, 318100, 1316, 4035)}
        counts = {12: 96, 13: 416}
        for b, src in [(12, d12), (13, d13)]:
            cmd = [native, str(b)]
            layout, chain = tmp / f"layout{b}", tmp / f"map{b}"
            layout.write_bytes(subprocess.check_output(cmd+["layout"]))
            chain.write_bytes(subprocess.check_output(cmd+["chain-map"]))
            fields, sentinel, unit = layout.read_bytes().splitlines(keepends=True)
            spec = tuple(map(int, fields.split()))
            require(spec == expected[b], f"unexpected measured layout {b}")
            lits = subprocess.check_output(cmd+["leaves"]).splitlines()
            require(len(lits) == counts[b], "leaf count")
            path = lits[0].split()
            cid = "".join("h" if int(v)<0 else "o" for v in path)
            cnf = src / "cnfs" / f"cube_{cid}.cnf"
            with cnf.open("rb") as f:
                for _ in range(spec[1]+len(path)+1):
                    require(f.readline(32768).endswith(b"\n"), "truncated eager")
                k = 0
                while f.readline(32768) != sentinel:
                    k += 1
                    require(k <= spec[3], "missing row sentinel")
                for _ in range(spec[2]-1):
                    require(f.readline(32768).endswith(b"\n"), "partial counter")
                lazy_start = f.tell()
            ext = [extract, layout, chain, cnf, str(len(path)), desc, str(k)]
            subprocess.run(ext, check=True, stdout=subprocess.DEVNULL)
            _, checksum = run_comparison(cmd+["cube", "0", desc], cnf)
            rec = json.loads((src / "cube_receipts.json").read_bytes())["cubes"]
            require(checksum == next(r["cnf_sha256"] for r in rec if r["id"]==cid), "historical hash")
            passed(f"L{b} golden complete cube {cid}")
            rows = json.loads((src / "row_receipts.json").read_bytes())["rows"]
            for i in [0, len(rows)-1]:
                target = tmp / "row.cnf"
                with target.open("wb") as out:
                    subprocess.run(cmd+["row",str(i)], stdout=out, check=True)
                require(digest(target) == rows[i]["cnf_sha256"], "golden row")
                passed(f"L{b} golden row {i}")
            rejects(f"L{b} row past end", cmd+["row",str(spec[3])], "row index out of range")
            rejects(f"L{b} leaf past end", cmd+["cube",str(counts[b]),desc], "cube index out of range")
            if b == 12:
                continue
            def frame(k, n, payload=b""):
                return b"N857" + struct.pack("<II", k,n) + payload
            for name,data,reason in [
                ("short descriptor header", b"N85", "descriptor header"),
                ("out-of-range row prefix", frame(k+spec[3],0), "row prefix out of range"),
                ("descriptor truncation", frame(k,1,b"\0"*5), "descriptor count or EOF"),
                ("trailing descriptor byte", frame(k,0,b"x"), "descriptor count or EOF"),
                ("selector 56", frame(k,1,bytes((0,0,0,1,2,56))), "selector out of range"),
                ("illegal chain level", frame(k,1,bytes((2,6,0,1,2,3))), "invalid chain level"),
                ("unknown descriptor tag", frame(k,1,bytes((7,3,0,1,2,3))), "invalid descriptor tag"),
                ("vacuous S packet", frame(k,1,bytes((0,0,1,1,2,3))), "empty descriptor expansion"),
            ]:
                desc.write_bytes(data)
                rejects(name,cmd+["cube","0",desc],reason)
            raw = cnf.read_bytes()
            sentinel_pos = raw.index(sentinel, lazy_start-100000)
            # Only the test copy is changed. The real-input parser also enforces exact EOF.
            cases = [
                ("missing counter sentinel",raw[:sentinel_pos], "unexpected EOF"),
                ("counter sentinel beyond row limit",raw[:sentinel_pos]+b"1 0\n"*(spec[3]+1),
                 "counter sentinel absent"),
                ("truncated counter",raw[:sentinel_pos+len(sentinel)],"unexpected EOF"),
                ("truncated lazy input",raw[:lazy_start+3],"unterminated"),
                ("missing final unit",raw[:-len(unit)],"unexpected EOF"),
                ("wrong final unit",raw[:-len(unit)]+b"-1 0\n","wrong final"),
                ("extra final byte",raw+b"x","trailing CNF bytes")]
            test_ext = [extract,layout,chain,mutant,str(len(path)),desc,str(k)]
            for name, data, reason in cases:
                mutant.write_bytes(data)
                rejects(name,test_ext,reason)
            # Alter a continuation in a real S packet without changing the extracted descriptor.
            pos = lazy_start
            while True:
                end = raw.index(b"\n",pos)
                if len(raw[pos:end].split()) == 12:
                    break
                pos = end+1
            pos = end+1
            end = raw.index(b"\n",pos)
            line = raw[pos:end].split()
            line[-2] = str(-int(line[-2])).encode()
            mutant.write_bytes(raw[:pos] + b" ".join(line) + raw[end:])
            subprocess.run(test_ext,check=True,stdout=subprocess.DEVNULL)
            try:
                run_comparison(cmd+["cube","0",desc],mutant)
            except ValueError as e:
                require("byte mismatch" in str(e),str(e))
            else:
                raise RuntimeError("accepted an altered signotope continuation")
            passed("full Lean binding rejects a changed interior signotope clause")
            # Drop a complete descriptor and correct its declared packet count.
            data = desc.read_bytes()
            rows, n = struct.unpack("<II", data[4:12])
            desc.write_bytes(frame(rows,n-1,data[12:-6]))
            try:
                run_comparison(cmd+["cube","0",desc],cnf)
            except ValueError as e:
                require("byte mismatch" in str(e),str(e))
            else:
                raise RuntimeError("accepted a missing descriptor")
            passed("full Lean binding rejects a dropped descriptor")
    print(f"{len(result)} I/O controls passed")


if __name__ == "__main__":
    main()
