#!/usr/bin/env python3
"""Generate Lean certificate modules Cert958.lean, Cert1059.lean, Cert959.lean, Cert10510.lean
from the verified JSON certificates of mirror_k9_k10."""
import json, os, sys

SRC_DIR = sys.argv[1] if len(sys.argv) > 1 else os.environ.get("MIRROR_CERTS_DIR", ".")
OUT_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "src", "Mirror910")

JOBS = [
    ("etv_9_5_8_cert.json", "Cert958", "cert958"),
    ("etv_10_5_9_cert.json", "Cert1059", "cert1059"),
    ("etv_9_5_9_cert.json", "Cert959", "cert959"),
    ("etv_10_5_10_cert.json", "Cert10510", "cert10510"),
]

def emit_tree(nodes, idx):
    nd = nodes[idx]
    if nd["type"] == "weighted":
        ws = ", ".join(f"({ri}, {w})" for ri, w in nd["weights"])
        return f"OTree.leaf {nd['capacity']} [{ws}]"
    elif nd["type"] == "branch":
        return f"OTree.branch {nd['vertex']} ({emit_tree(nodes, nd['zero'])}) ({emit_tree(nodes, nd['one'])})"
    else:
        raise ValueError(f"Unexpected node type {nd}")

for fname, mod, prefix in JOBS:
    d = json.load(open(os.path.join(SRC_DIR, fname)))
    CB = d["CB"]
    G = d["G"]
    budget = d["hole_budget_excluded"]
    states = d["states"]
    rows = d["rows"]
    nodes = d["tree"]["nodes"]
    root_nd = nodes[d["tree"]["root"]]
    assert root_nd["type"] == "branch" and root_nd["vertex"] == 0
    assert nodes[root_nd["one"]]["type"] == "pending"
    tree_expr = emit_tree(nodes, root_nd["zero"])

    st_str = ", ".join(f"({a}, {b}, {c})" for a, b, c in states)
    rc_lines = []
    for r in rows:
        supp = ", ".join(map(str, r["support"]))
        rhs = r["rhs"]
        cert = r["cert"]
        if isinstance(cert, dict) and "baek_K" in cert:
            k1, k2 = cert["baek_K"]
            rc_lines.append(f"  RowCert.baek {k1} {k2} ⟨[{supp}], {rhs}⟩")
        else:
            cyc = ", ".join(map(str, cert))
            rc_lines.append(f"  RowCert.cycle [{cyc}] ⟨[{supp}], {rhs}⟩")

    CHUNK = 16
    chunks = [rc_lines[k:k + CHUNK] for k in range(0, len(rc_lines), CHUNK)]
    chunk_defs = []
    chunk_thms = []
    for ci, ch in enumerate(chunks):
        chunk_defs.append(f"def {prefix}_rows_{ci} : List RowCert := [\n" + ",\n".join(ch) + "\n]")
        chunk_thms.append(f"theorem {prefix}_rows_ok_{ci} : {prefix}_rows_{ci}.all (checkRowCert {CB} {G} {prefix}_states) = true := by decide +kernel")
    rows_concat = " ++ ".join(f"{prefix}_rows_{ci}" for ci in range(len(chunks)))

    def glue_proof(k):
        if k == 0:
            return f"{prefix}_rows_ok_0"
        return f"all_append_of ({glue_proof(k - 1)}) {prefix}_rows_ok_{k}"

    code = f"""import Mirror910.States

/-!
# Kernel-checked omission certificate for {d['problem']}
Generated from `{fname}` (CB = {CB}, G = {G}, N = {len(states)}, budget = {budget}, rows = {len(rows)}).
-/

namespace Mirror910

def {prefix}_states : List State3 := [{st_str}]

""" + "\n\n".join(chunk_defs) + f"""

def {prefix}_rows : List RowCert := {rows_concat}

def {prefix}_tree : OTree := {tree_expr}

theorem {prefix}_cat_ok : checkCatalog {CB} {prefix}_states = true := by decide +kernel

""" + "\n".join(chunk_thms) + f"""

theorem {prefix}_rows_ok : {prefix}_rows.all (checkRowCert {CB} {G} {prefix}_states) = true :=
  {glue_proof(len(chunks) - 1)}

theorem {prefix}_tree_ok : checkTree {prefix}_states.length ({prefix}_rows.map RowCert.toRow) {budget} [0] [] {prefix}_tree = true := by
  decide +kernel

theorem {prefix}_ok : checkCert {CB} {G} {budget} {prefix}_states {prefix}_rows {prefix}_tree = true :=
  checkCert_of_parts {prefix}_cat_ok {prefix}_rows_ok {prefix}_tree_ok

theorem {prefix}_bound (X : Finset ErdosSzekeres.Point) (hX : MirrorGen.ETV {G} 5 {CB + 2} X) :
    X.card ≤ {len(states) - budget - 1} := by
  have h := etv_bound_of_cert (CB := {CB}) (G := {G}) (budget := {budget}) (by decide) {prefix}_ok X hX
  have hlen : {prefix}_states.length - {budget} - 1 = {len(states) - budget - 1} := by decide +kernel
  omega

end Mirror910
"""
    with open(os.path.join(OUT_DIR, f"{mod}.lean"), "w") as out:
        out.write(code)
    print(f"Wrote {mod}.lean: N={len(states)}, rows={len(rows)} ({len(chunks)} chunks), budget={budget}, UB={len(states)-budget-1}")
