"""Program A: exact check of stored weighted trees (Python standard library only, integers only, no project imports).

Statement checked for a context k of the table, with its 12 fixed states (missing = 1, occupied = 0):
  there is no 0/1 vector h on the 252 states with h = 1 on the missing states and h = 0 on the occupied states,
  with sum(h) <= 64 and, for every one of the 3,131 rows (S, d) of the catalog, sum(h over S) >= d.

A tree proves it if (1) every node is reached exactly once from the root, (2) every split is on a state that is not yet
fixed, the child "zero" adds the state to the occupied ones and the child "one" to the missing ones, and (3) every leaf
(M missing, O occupied, F the other states, b = 64 - |M|) carries a capacity c >= 0 and row weights w_r >= 0 with
  margin1 = sum w_r * max(0, d_r - |S_r & M|)  -  c*b  -  sum over F of max(0, A_i - c)  >  0,    A_i = sum of w_r over rows containing i.
Why a positive margin closes the leaf: for a feasible h, sum w_r max(0, d_r - |S_r & M|) <= sum over F of A_i h_i
  <= sum over F of (c + max(0, A_i - c)) h_i <= c*b + sum over F of max(0, A_i - c).
margin2 is the form of the compiled checker (rows already satisfied by M are dropped, full demands, loads on M paid for):
  margin2 = sum w_r d_r - c*b - sum over M of A'_i - sum over F of max(0, A'_i - c), A' over the kept rows only.
margin3 does not use the capacity: residual demands of the kept rows minus the b largest values of A' on F.
Always margin1 <= margin2 <= margin3; a leaf is accepted only if margin1 > 0 (the strictest of the three).

Usage: treecheck.py CATALOG.json CONTEXTS.jsonl BUDGET LIST.tsv > OUT.tsv      (LIST: context <tab> path of a .json.gz tree)
"""
import gzip
import hashlib
import json
import sys
import zlib

N, NBASE, NROWS, DEPTH, NCTX = 252, 2685, 3131, 12, 4096


class Bad(Exception):
    pass


def need(ok, why):
    if not ok:
        raise Bad(why)


def natural(x):
    return type(x) is int and x >= 0


def strict(data):
    def pairs(items):
        d = {}
        for k, v in items:
            need(k not in d, "duplicate key")
            d[k] = v
        return d

    def no(_):
        raise Bad("number that is not an integer")
    try:
        return json.loads(data, object_pairs_hook=pairs, parse_float=no, parse_constant=no)
    except Bad:
        raise
    except (ValueError, RecursionError) as e:
        raise Bad("not JSON") from e


def load_catalog(path):
    d = strict(open(path, "rb").read())
    need(len(d["states"]) == N and len(d["constraints"]) == NROWS, "catalog size")
    rows = []
    for r, c in enumerate(d["constraints"]):
        need(set(c) - {"kind", "derivation_row"} == {"support", "rhs"}, "row keys")
        need(("kind" in c) == ("derivation_row" in c) == (r >= NBASE), "base rows first, derived rows after them")
        need(r < NBASE or c["derivation_row"] == r, "number of a derived row")
        s, demand = c["support"], c["rhs"]
        need(type(s) is list and all(natural(i) and i < N for i in s) and len(set(s)) == len(s), "row support")
        need(natural(demand) and 1 <= demand <= len(s), "row demand")
        rows.append((tuple(s), frozenset(s), demand))
    return rows


def load_contexts(path):
    """The whole table must be one complete binary partition of depth 12, with leaf k of the partition = row k."""
    lines = open(path, "rb").read().splitlines()
    need(len(lines) == NCTX, "number of contexts")
    split, table = {}, []
    for k, line in enumerate(lines):
        r = strict(line)
        need(r["ctx"] == k and type(r["ctx"]) is int and r["depth"] == DEPTH and len(r["path"]) == DEPTH, "context header")
        node, fixed = 0, {0: [], 1: []}
        for step in r["path"]:
            need(type(step) is list and len(step) == 2, "path step")
            v, bit = step
            need(natural(v) and v < N and type(bit) is int and bit in (0, 1), "path values")
            need(v not in fixed[0] and v not in fixed[1], "state fixed twice")
            need(split.setdefault(node, v) == v, "two splits at one node")
            fixed[bit].append(v)
            node = 2 * node + 1 + bit
        need(node == NCTX - 1 + k, "leaf number")
        need(r["missing"] == sorted(fixed[1]) and r["occupied"] == sorted(fixed[0]), "boundaries differ from the path")
        table.append(dict(ctx=k, path=r["path"], missing=r["missing"], occupied=r["occupied"], b63_nodes=r["nodes"], b63_leaves=r["leaves"]))
    need(set(split) == set(range(NCTX - 1)), "incomplete partition")
    return table, [split[i] for i in range(NCTX - 1)]


def leaf_margins(rows, budget, missing, occupied, node):
    need(set(node) == {"type", "capacity", "weights"}, "leaf keys")
    c, weights = node["capacity"], node["weights"]
    need(natural(c), "capacity")
    need(type(weights) is list, "weights")
    b = budget - len(missing)
    need(b >= 0, "more missing states than the budget")
    full, kept, seen = [0] * N, [0] * N, set()
    lower = demand_sum = weight_sum = n_kept = 0
    for pair in weights:
        need(type(pair) is list and len(pair) == 2, "weight entry")
        r, w = pair
        need(natural(r) and r < len(rows) and r not in seen, "row index")
        need(natural(w), "weight")
        seen.add(r)
        s, sset, d = rows[r]
        residual = d - len(sset & missing)
        for i in s:
            full[i] += w
        if residual > 0 and w > 0:
            for i in s:
                kept[i] += w
            lower += w * residual
            demand_sum += w * d
            weight_sum += w
            n_kept += 1
    free = [i for i in range(N) if i not in missing and i not in occupied]
    m1 = lower - c * b - sum(full[i] - c for i in free if full[i] > c)
    m2 = demand_sum - c * b - sum(kept[i] for i in missing) - sum(kept[i] - c for i in free if kept[i] > c)
    m3 = lower - sum(sorted((kept[i] for i in free), reverse=True)[:b])
    if not m1 <= m2 <= m3:
        raise AssertionError("the three margins are out of order")
    return c, len(weights), n_kept, weight_sum, m1, m2, m3


def check_tree(tree, row, rows, budget):
    """Returns the summary of an accepted tree; raises Bad otherwise."""
    need(type(tree) is dict and set(tree) == {"context", "budget", "missing", "occupied", "path", "status", "root", "nodes"}, "tree keys")
    need(tree["context"] == row["ctx"] and type(tree["context"]) is int and tree["budget"] == budget and tree["status"] == "closed", "tree header")
    need(tree["root"] == 0 and type(tree["root"]) is int, "root")
    for name in ("missing", "occupied", "path"):
        need(tree[name] == row[name], "boundary differs from the table")
    nodes = tree["nodes"]
    need(type(nodes) is list and nodes, "nodes")
    seen, digest = set(), hashlib.sha256()
    stack = [(0, frozenset(row["missing"]), frozenset(row["occupied"]), 0)]
    leaves = depth_max = weaker_only = 0
    mins = [None] * 3
    weight_max = over = entries = dropped = 0
    while stack:
        i, missing, occupied, depth = stack.pop()
        need(natural(i) and i < len(nodes) and i not in seen, "node reached twice or out of range")
        seen.add(i)
        node = nodes[i]
        need(type(node) is dict and "type" in node, "node")
        if node["type"] == "branch":
            need(set(node) == {"type", "vertex", "zero", "one"}, "branch keys")
            v = node["vertex"]
            need(natural(v) and v < N, "split state out of range")
            need(v not in missing and v not in occupied, "split on a fixed state")
            stack.append((node["one"], missing | {v}, occupied, depth + 1))
            stack.append((node["zero"], missing, occupied | {v}, depth + 1))
            continue
        need(node["type"] == "weighted", "node that is neither a branch nor a weighted leaf")
        c, listed, kept, ws, m1, m2, m3 = leaf_margins(rows, budget, missing, occupied, node)
        if m1 <= 0 < m2:
            weaker_only += 1
        need(m1 > 0, f"leaf inequality fails (margins {m1} {m2} {m3})")
        digest.update(f"{i} {depth} {len(missing)} {len(occupied)} {c} {listed} {kept} {ws} {m1} {m2} {m3}\n".encode())
        leaves += 1
        depth_max = max(depth_max, depth + 1)
        weight_max = max(weight_max, ws)
        entries += listed
        dropped += listed - kept
        over += ws >= 1 << 22
        mins = [m if o is None else min(o, m) for o, m in zip(mins, (m1, m2, m3))]
    need(len(seen) == len(nodes), "nodes that are never reached")
    return dict(nodes=len(nodes), leaves=leaves, depth=depth_max, min1=mins[0], min2=mins[1], min3=mins[2], weight_sum_max=weight_max,
                weight_sums_at_least_2_22=over, entries=entries, dropped=dropped, weaker_only=weaker_only, digest=digest.hexdigest())


def check_file(path, k, table, rows, budget):
    """The entry point of the real run and of every control."""
    try:
        raw = gzip.decompress(open(path, "rb").read())
    except (OSError, EOFError, zlib.error) as e:
        raise Bad("not a gzip file") from e
    return check_tree(strict(raw), table[k], rows, budget)


COLUMNS = ("nodes", "leaves", "depth", "min1", "min2", "min3", "weight_sum_max", "entries", "dropped", "digest")


def main():
    catalog, contexts, budget, listing = sys.argv[1:5]
    rows, (table, _) = load_catalog(catalog), load_contexts(contexts)
    bad = 0
    for line in open(listing, encoding="utf-8"):
        k, path = line.rstrip("\n").split("\t")
        try:
            r = check_file(path, int(k), table, rows, int(budget))
            print(k, "ACCEPTED", *(r[c] for c in COLUMNS), sep="\t", flush=True)
        except Bad as e:
            bad += 1
            print(k, "REJECTED", e, sep="\t", flush=True)
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
