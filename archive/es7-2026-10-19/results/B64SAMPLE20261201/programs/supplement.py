"""Three steps that the other programs leave out; added after the separate check (no other program was changed).
  supplement.py WORK sources      writes the Lean sources of the two receipts that were compiled again (Contexts0122To0840, Contexts0192To0195) to
                                  WORK/data/lean, rendered by tapecheck.group_text; a source whose SHA-256 differs from its receipt is not written.  After run_all.sh.
  supplement.py WORK duplicates   compares the bundle trees of the sample (WORK/out/items.json) with the public list mac_bundle_duplicates_20261125.tsv
                                  (WORK/inputs/public-mac_bundle_duplicates.tsv): same file name in both of its path columns, the tree's SHA-256 in both of its
                                  hash columns, check "OK".  Only the list is read, not the second copies it names.  After run_all.sh.
  supplement.py WORK all-trees    writes WORK/out/all-trees.tsv: the store, the 12 columns of program A (WORK/out/all-A.tsv) and the tree SHA-256
                                  (WORK/out/all-items.json).  After the additional run (list_all.py, both tree checkers).
Exit code 1 if anything differs."""
import hashlib, json, sys
from pathlib import Path

W, step = Path(sys.argv[1]), sys.argv[2]
sha = lambda b: hashlib.sha256(b).hexdigest()


def sources():
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    sys.argv = ["tapecheck.py", str(W), "/dev/null"]
    import tapecheck as C
    D = W / "data/lean"
    D.mkdir(parents=True, exist_ok=True)
    bad = 0
    for name, receipts, trees in (("Contexts0122To0840", W / "inputs/Pilot groups", W / "inputs/pilot-trees"),
                                  ("Contexts0192To0195", W / "inputs/Lean groups", W / "data/bundle")):
        r = json.loads((receipts / f"{name}.json").read_bytes())
        ids = [e["ctx"] for e in r["contexts"]]
        text = C.group_text(ids, {k: C.load(trees / f"ctx-{k}-b64.json.gz") for k in ids}).encode()
        ok = sha(text) == r["source_sha256"]
        if ok:
            (D / f"{name}.lean").write_bytes(text)
        bad += not ok
        print(sha(text), f"{name}.lean", "= receipt" if ok else "DIFFERS FROM THE RECEIPT (not written)")
    return bad


def duplicates():
    lines = (W / "inputs/public-mac_bundle_duplicates.tsv").read_text().splitlines()
    if lines[0].split("\t") != ["proof_file", "zst_bytes", "zst_sha256", "survivor", "survivor_sha256", "check"]:
        raise SystemExit("unexpected header of the list")
    listed = {}
    for line in lines[1:]:
        f = line.split("\t")
        name = f[0].rsplit("/", 1)[-1]
        if f[3].rsplit("/", 1)[-1] == name and f[2] == f[4] and f[5] == "OK":
            listed[name] = f[2]
    trees = {(i["ctx"], i["tree_sha256"]) for i in json.loads((W / "out/items.json").read_bytes()) if i["source"] == "bundle"}
    found = sum(listed.get(f"ctx-{k}-b64.json.gz") == h for k, h in trees)
    print(f"{found} of {len(trees)} bundle trees of the sample are in the public list with the same SHA-256 ({len(lines) - 1} lines in the list)")
    return len(trees) - found


def all_trees():
    items = json.loads((W / "out/all-items.json").read_bytes())
    A, B = ((W / f"out/all-{x}.tsv").read_bytes() for x in "AB")
    lines = A.decode().splitlines()
    if A != B or len(lines) != len(items) or any(a.split("\t")[0] != str(it[1]) for it, a in zip(items, lines)):
        print("the outputs of the two programs differ or do not match the list")
        return 1
    head = ("store\tcontext\tverdict\tnodes\tleaves\tdepth\tmin_margin1\tmin_margin2\tmin_margin3\tmax_weight_sum\tweights\tsatisfied_rows"
            "\tleaf_digest\ttree_sha256\n")
    text = head + "".join(f"{it[0]}\t{a}\t{it[7]}\n" for it, a in zip(items, lines))
    (W / "out/all-trees.tsv").write_text(text)
    print(sha(text.encode()), "all-trees.tsv,", len(items), "trees")
    return 0


sys.exit(1 if {"sources": sources, "duplicates": duplicates, "all-trees": all_trees}[step]() else 0)
