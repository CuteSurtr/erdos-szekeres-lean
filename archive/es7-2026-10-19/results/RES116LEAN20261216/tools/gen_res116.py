#!/usr/bin/env python3
"""Generate Res116/{Cat,C*,Root}.lean from the finalized ResidualBound 116 exact tree
(`residual_b37/`). Nothing here is trusted: Lean's kernel (`CompactChecker.Fast2` via
`decide +kernel`) verifies every leaf and every `split_pm` join."""
import gzip
import hashlib
import json
import os
import sys
from pathlib import Path

RES_DIR = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(
    os.environ.get("RES116_DIR", ".")
)
OUT_DIR = Path(__file__).resolve().parent.parent / "src" / "Res116"
OUT_DIR.mkdir(parents=True, exist_ok=True)

N = 154
BUDGET = 37
CAT_BASE = 131072
K = 1 << 24
PER_WORD = 8
BLOCK_LIMIT = 64
MAX_CHUNK_LEAVES = 2500


def parse_rows(path: Path):
    rows = []
    for ln in path.read_text().splitlines():
        if ln and ln[0].isdigit():
            toks = list(map(int, ln.split()))
            rhs, sz = toks[0], toks[1]
            sup = toks[2:]
            assert len(sup) == sz
            rows.append((sup, rhs))
    return rows


def build_trie(items, depth=0):
    """Build exact binary trie structure matching CompactChecker.Fcat2650."""
    if not items:
        return ("empty",)
    if len(items) == 1:
        r, sup, rhs = items[0]
        return ("row", r, sup, rhs)
    left = [it for it in items if ((it[0] >> depth) & 1) == 0]
    right = [it for it in items if ((it[0] >> depth) & 1) == 1]
    return ("node", build_trie(left, depth + 1), build_trie(right, depth + 1))


def emit_cat(rows):
    assert len(rows) == 2656
    old_items = [(r, rows[r][0], rows[r][1]) for r in range(2650)]
    new_items = [(r, rows[r][0], rows[r][1]) for r in range(2656)]
    t_old = build_trie(old_items)
    t_new = build_trie(new_items)

    def old_name(node, path):
        if node[0] == "empty":
            return "FCat.empty"
        if node[0] == "row":
            return f"fcat2650_r{node[1]}"
        return "fcat2650" if path == "" else f"fcat2650_n{path}"

    def new_name(node, path):
        if node[0] == "empty":
            return "FCat.empty"
        if node[0] == "row":
            return f"fcatRes116_r{node[1]}"
        return "fcatRes116" if path == "" else f"fcatRes116_n{path}"

    def_lines = []
    # Track which old subtrees need wf extracted from fcat2650_wf
    used_old_paths = []
    # Map path -> (kind, expr_name, children_info)
    new_nodes = []

    def diff(no, nn, path, old_path):
        if no == nn:
            nm = old_name(no, old_path)
            used_old_paths.append((old_path, nm))
            return ("old", nm)
        if nn[0] == "row":
            r, sup, rhs = nn[1], nn[2], nn[3]
            nm = new_name(nn, path)
            s_str = "[" + ", ".join(map(str, sup)) + "]"
            def_lines.append(
                f"noncomputable def {nm} : FCat := FCat.row {s_str} {rhs} (codeL {CAT_BASE} {s_str})"
            )
            new_nodes.append(("row", nm, None, None))
            return ("new", nm)
        assert nn[0] == "node"
        if no[0] == "node":
            lo, ro = no[1], no[2]
            l_op, r_op = old_path + "0", old_path + "1"
        elif no[0] == "row":
            if ((no[1] >> len(path)) & 1) == 0:
                lo, ro = no, ("empty",)
            else:
                lo, ro = ("empty",), no
            l_op, r_op = old_path, old_path
        else:
            lo, ro = ("empty",), ("empty",)
            l_op, r_op = old_path, old_path
        l_ref = diff(lo, nn[1], path + "0", l_op)
        r_ref = diff(ro, nn[2], path + "1", r_op)
        nm = new_name(nn, path)
        def_lines.append(f"noncomputable def {nm} : FCat := FCat.node {l_ref[1]} {r_ref[1]}")
        new_nodes.append(("node", nm, l_ref, r_ref))
        return ("new", nm)

    root_ref = diff(t_old, t_new, "", "")
    assert root_ref == ("new", "fcatRes116")

    # Emit old-node wf projections from fcat2650_wf along every ancestor path of used_old_paths
    old_wf_done = set()
    old_wf_lines = []

    def get_old_node(path):
        cur = t_old
        for ch in path:
            assert cur[0] == "node", f"path {path} hit leaf in t_old"
            cur = cur[1] if ch == "0" else cur[2]
        return cur

    def ensure_old_wf(path):
        if path in old_wf_done:
            return
        old_wf_done.add(path)
        if path == "":
            return
        parent = path[:-1]
        ensure_old_wf(parent)
        pnode = get_old_node(parent)
        assert pnode[0] == "node"
        lnm = old_name(pnode[1], parent + "0")
        rnm = old_name(pnode[2], parent + "1")
        p_thm = "fcat2650_wf" if parent == "" else f"fcatRes116W.o_{old_name(pnode, parent)}"
        cnm = lnm if path[-1] == "0" else rnm
        side = ".1" if path[-1] == "0" else ".2"
        old_wf_lines.append(
            f"theorem fcatRes116W.o_{cnm} : {cnm}.wf {N} {CAT_BASE} = true :=\n"
            f"  (Res116.wf_node.mp (show (FCat.node {lnm} {rnm}).wf {N} {CAT_BASE} = true from {p_thm})){side}"
        )

    for path, nm in used_old_paths:
        if nm != "FCat.empty":
            ensure_old_wf(path)

    new_wf_lines = []
    for kind, nm, l_ref, r_ref in new_nodes:
        if kind == "row":
            new_wf_lines.append(
                f"theorem fcatRes116W.w_{nm} : {nm}.wf {N} {CAT_BASE} = true := by decide +kernel"
            )
        else:
            def ref_wf(ref):
                if ref[1] == "FCat.empty":
                    return "rfl"
                return f"fcatRes116W.o_{ref[1]}" if ref[0] == "old" else f"fcatRes116W.w_{ref[1]}"
            tname = "fcatRes116_wf" if nm == "fcatRes116" else f"fcatRes116W.w_{nm}"
            new_wf_lines.append(
                f"theorem {tname} : {nm}.wf {N} {CAT_BASE} = true :=\n"
                f"  show (FCat.node {l_ref[1]} {r_ref[1]}).wf {N} {CAT_BASE} = true from\n"
                f"    Res116.wf_node.mpr ⟨{ref_wf(l_ref)}, {ref_wf(r_ref)}⟩"
            )

    cat_src = "\n".join([
        "import CompactChecker.Fcat2650",
        "",
        "/-! Binary trie catalog `fcatRes116` extending `fcat2650` with rows 2650..2655",
        "(`Lo(16)`, `Lo*(16)`, `F(20)`, `R5a(14)`, `R5b(14)`, `R5c(14)`). -/",
        "",
        "set_option maxRecDepth 100000",
        "",
        "namespace Res116",
        "theorem wf_node {n b : ℕ} {l r : CompactChecker.FCat} :",
        "    (CompactChecker.FCat.node l r).wf n b = true ↔ l.wf n b = true ∧ r.wf n b = true := by",
        "  simp [CompactChecker.FCat.wf]",
        "end Res116",
        "",
        "namespace CompactChecker",
        *def_lines,
        *old_wf_lines,
        *new_wf_lines,
        "end CompactChecker",
        "",
    ])
    (OUT_DIR / "Cat.lean").write_text(cat_src)
    print(f"Wrote Cat.lean ({len(cat_src)} bytes, {len(new_nodes)} new nodes)")


def lean_path(p):
    return "[" + ", ".join(f"({v}, {x})" for v, x in p) + "]"


def normalize(rows, nd, missing_set):
    return [(r, w) for r, w in nd["weights"]
            if w and rows[r][1] > len(set(rows[r][0]) & missing_set)]


def pack_words(codes, per_word, J):
    codes = codes + [0] * (-len(codes) % per_word)
    return [sum(codes[i + t] * (J ** t) for t in range(per_word))
            for i in range(0, len(codes), per_word)]


def lean_leaf_test(rows, m, budget, base, K_val, J, k, cap, mask, words):
    BN = base ** N
    Q = 0
    for y in words:
        for _ in range(k):
            e, y = y % J, y // J
            r, w = e // K_val, e % K_val
            if r < m and rows[r][1] > 0:
                Q += w * (sum(base ** i for i in rows[r][0]) + BN * rows[r][1])
    big = (N + 1) * base
    X, p = 0, Q
    for i in range(N):
        v = mask[i]
        c, p = p % base, p // base
        X += c + big if v == 1 else 0 if v == 2 else max(0, c - cap)
    T = Q // BN
    return 1 < base and T < base and cap * max(0, budget - X // big) + X % big < T


def load_merged_tree(raw_dir: Path):
    """Merge master.json and ctx-{0..127}.json.gz into one clean flat node list."""
    master = json.loads((raw_dir / "master.json").read_text())
    assert master["budget"] == BUDGET
    mnodes = master["nodes"]
    merged = []

    def add_sub(sub_nodes, idx, remap):
        if idx in remap:
            return remap[idx]
        nd = sub_nodes[idx]
        if nd["type"] == "branch":
            z = add_sub(sub_nodes, nd["zero"], remap)
            o = add_sub(sub_nodes, nd["one"], remap)
            new_id = len(merged)
            merged.append({"type": "branch", "vertex": nd["vertex"], "zero": z, "one": o})
        elif nd["type"] == "weighted":
            new_id = len(merged)
            merged.append({"type": "weighted", "capacity": nd["capacity"], "weights": nd["weights"]})
        elif nd["type"] == "over_budget":
            new_id = len(merged)
            merged.append({"type": "over_budget"})
        else:
            raise ValueError(f"Unexpected sub node type: {nd['type']}")
        remap[idx] = new_id
        return new_id

    def add_master(i, path_pairs):
        nd = mnodes[i]
        if nd["type"] == "branch":
            v = nd["vertex"]
            assert v != 0
            z = add_master(nd["zero"], [(v, 2)] + path_pairs)
            o = add_master(nd["one"], [(v, 1)] + path_pairs)
            new_id = len(merged)
            merged.append({"type": "branch", "vertex": v, "zero": z, "one": o})
            return new_id
        elif nd["type"] == "context":
            cid = nd["context"]
            sub = json.loads(gzip.decompress((raw_dir / f"ctx-{cid}.json.gz").read_bytes()))
            # Verify path agreement
            exp_m = {v for v, x in path_pairs if x == 1}
            exp_o = {v for v, x in path_pairs if x == 2}
            assert set(sub["missing"]) == exp_m and set(sub["occupied"]) == exp_o, f"ctx {cid} path mismatch"
            return add_sub(sub["nodes"], sub["root"], {})
        elif nd["type"] == "weighted":
            new_id = len(merged)
            merged.append({"type": "weighted", "capacity": nd["capacity"], "weights": nd["weights"]})
            return new_id
        elif nd["type"] == "over_budget":
            new_id = len(merged)
            merged.append({"type": "over_budget"})
            return new_id
        else:
            raise ValueError(f"Unexpected master node type: {nd['type']}")

    root_id = add_master(master["root"], [(0, 2)])
    return merged, root_id


def main():
    rows = parse_rows(RES_DIR / "res_b37_c42.rows")
    m = len(rows)
    assert m == 2656
    J = K << m.bit_length()
    emit_cat(rows)

    print("Loading & merging master.json + 128 contexts...", flush=True)
    nodes, root_id = load_merged_tree(RES_DIR / "raw")

    # Compute leaf counts and paths (innermost-first, starting from [(0, 2)])
    counts = {}
    paths = {root_id: [(0, 2)]}
    order = []
    stack = [root_id]
    while stack:
        u = stack.pop()
        order.append(u)
        nd = nodes[u]
        if nd["type"] == "branch":
            v = nd["vertex"]
            paths[nd["zero"]] = [(v, 2)] + paths[u]
            paths[nd["one"]] = [(v, 1)] + paths[u]
            stack.append(nd["one"])
            stack.append(nd["zero"])
    for u in reversed(order):
        nd = nodes[u]
        counts[u] = counts[nd["zero"]] + counts[nd["one"]] if nd["type"] == "branch" else 1
    print(f"Merged tree: {len(nodes)} nodes, {counts[root_id]} leaves", flush=True)

    # Partition top of tree into chunks of at most MAX_CHUNK_LEAVES leaves
    chunk_roots = []
    top_branches = []

    def split_top(u):
        if counts[u] <= MAX_CHUNK_LEAVES or nodes[u]["type"] != "branch":
            chunk_roots.append(u)
        else:
            top_branches.append(u)
            split_top(nodes[u]["zero"])
            split_top(nodes[u]["one"])

    split_top(root_id)
    print(f"Partitioned into {len(chunk_roots)} chunks (max {max(counts[c] for c in chunk_roots)} leaves), {len(top_branches)} top joins", flush=True)

    chunk_mod_map = {}
    total_leaves_checked = 0
    for ci, cr in enumerate(chunk_roots):
        mod_name = f"C{ci:03d}"
        chunk_mod_map[cr] = f"Res116.{mod_name}"

        # Collect blocks inside chunk
        blocks = []
        uppers = []

        def part_chunk(u):
            if counts[u] <= BLOCK_LIMIT or nodes[u]["type"] != "branch":
                blocks.append(u)
            else:
                uppers.append(u)
                part_chunk(nodes[u]["zero"])
                part_chunk(nodes[u]["one"])

        part_chunk(cr)

        # Find max demand sum in this chunk for adaptive leaf base
        max_d = 0
        leaf_stack = [cr]
        while leaf_stack:
            x = leaf_stack.pop()
            nd = nodes[x]
            if nd["type"] == "branch":
                leaf_stack.append(nd["zero"])
                leaf_stack.append(nd["one"])
            elif nd["type"] == "weighted":
                ms = {v for v, fl in paths[x] if fl == 1}
                ent = normalize(rows, nd, ms)
                dsum = sum(w * rows[r][1] for r, w in ent)
                if dsum > max_d:
                    max_d = dsum
                for _, w in ent:
                    assert w < K, f"weight {w} >= K={K}"
        base = 1 << max(1, max_d.bit_length())
        assert base > max_d and base > 1

        def mask_of(u):
            mm = [0] * N
            for v, fl in reversed(paths[u]):
                mm[v] = fl
            return mm

        def emit_term(x):
            nonlocal total_leaves_checked
            nd = nodes[x]
            if nd["type"] == "branch":
                return f"(.split {nd['vertex']} {emit_term(nd['zero'])} {emit_term(nd['one'])})"
            if nd["type"] == "over_budget":
                total_leaves_checked += 1
                ms = {v for v, fl in paths[x] if fl == 1}
                assert len(ms) > BUDGET
                return ".overBudget"
            ms = {v for v, fl in paths[x] if fl == 1}
            ent = normalize(rows, nd, ms)
            assert all(rows[r][1] >= 1 for r, _ in ent)
            codes = [r * K + w for r, w in ent]
            words = pack_words(codes, PER_WORD, J)
            assert lean_leaf_test(rows, m, BUDGET, base, K, J, PER_WORD, nd["capacity"], mask_of(x), words), \
                f"lean_leaf_test failed at chunk {mod_name} node {x}"
            total_leaves_checked += 1
            lst = "[" + ", ".join(map(str, words)) + "]"
            return f"(.leaf {nd['capacity']} (natlits% {lst}))"

        params = f"fcatRes116 {m} {N} {BUDGET} {base} {K} {J} {PER_WORD}"
        sparams = f"fcatRes116 {m} {N} {BUDGET} {CAT_BASE} {base} {K} {J} {PER_WORD}"
        feas = lambda u: f"¬ ∃ holes : Fin {N} → ℕ, FFeas fcatRes116 {m} {N} {BUDGET} (pmask (zerosF {N}) {lean_path(paths[u])}) holes"

        lines = [
            "import Res116.Cat",
            "import CompactChecker.Path",
            "open CompactChecker",
            "set_option maxRecDepth 100000",
            f"namespace Res116.{mod_name}",
            f"-- chunk {ci} (node {cr}): {counts[cr]} leaves in {len(blocks)} blocks, base={base}",
        ]
        for b in blocks:
            pstr = lean_path(paths[b])
            lines.append(f"noncomputable def b{b} : PTree := {emit_term(b)}")
            lines.append(f"theorem chk{b} : checkF2 {params} b{b} (pmask (zerosF {N}) {pstr}) = true := by decide +kernel")
            lines.append(f"theorem ex{b} : {feas(b)} :=")
            lines.append(f"  checkF2_feas {sparams} fcatRes116_wf b{b} (pmask (zerosF {N}) {pstr}) chk{b}")
        for u in reversed(uppers):
            v = nodes[u]["vertex"]
            pstr = lean_path(paths[u])
            lines.append(f"theorem ex{u} : {feas(u)} :=")
            lines.append(f"  split_pm fcatRes116 {m} {N} {BUDGET} (zerosF {N}) {pstr} {v} ex{nodes[u]['zero']} ex{nodes[u]['one']}")
        lines.append(f"theorem root : {feas(cr)} := ex{cr}")
        lines.append(f"end Res116.{mod_name}")
        out_p = OUT_DIR / f"{mod_name}.lean"
        out_p.write_text("\n".join(lines) + "\n")
        print(f"  Wrote {mod_name}.lean: {counts[cr]} leaves, {len(blocks)} blocks, base=2^{base.bit_length()-1}, {out_p.stat().st_size//1024} KB", flush=True)

    assert total_leaves_checked == counts[root_id], (total_leaves_checked, counts[root_id])

    # Emit Root.lean joining all chunks
    root_lines = [
        *[f"import Res116.C{ci:03d}" for ci in range(len(chunk_roots))],
        "import CompactChecker.Path",
        "open CompactChecker",
        "set_option maxRecDepth 100000",
        "namespace Res116",
    ]

    def ref_top(u):
        return f"{chunk_mod_map[u]}.root" if u in chunk_mod_map else f"top_{u}"

    for u in reversed(top_branches):
        v = nodes[u]["vertex"]
        pstr = lean_path(paths[u])
        feas_u = f"¬ ∃ holes : Fin {N} → ℕ, FFeas fcatRes116 {m} {N} {BUDGET} (pmask (zerosF {N}) {pstr}) holes"
        root_lines.append(f"theorem top_{u} : {feas_u} :=")
        root_lines.append(
            f"  split_pm fcatRes116 {m} {N} {BUDGET} (zerosF {N}) {pstr} {v} {ref_top(nodes[u]['zero'])} {ref_top(nodes[u]['one'])}"
        )
    root_feas = f"¬ ∃ holes : Fin {N} → ℕ, FFeas fcatRes116 {m} {N} {BUDGET} (pmask (zerosF {N}) [(0, 2)]) holes"
    root_lines.append(f"theorem root : {root_feas} := {ref_top(root_id)}")
    root_lines.append("end Res116")
    (OUT_DIR / "Root.lean").write_text("\n".join(root_lines) + "\n")
    print(f"Wrote Root.lean! ALL {total_leaves_checked} leaves verified by Python lean_leaf_test!")


if __name__ == "__main__":
    sys.setrecursionlimit(100000)
    main()
