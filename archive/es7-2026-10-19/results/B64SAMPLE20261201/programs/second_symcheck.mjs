// Second program for the symmetry part and the recount (node, BigInt masks, no packages), written separately from symcheck.py and recount.py.
// A state is read as a lattice path: a word of five 0s and five 1s.  On words: C = reverse the word, T = reverse and exchange the letters, TC = exchange the letters.
// Usage: node second_symcheck.mjs WORK ADDITIONAL_ZIPS RETAINED_ZIPS
import { readFileSync, readdirSync, writeFileSync } from "node:fs";
import { createHash } from "node:crypto";
const [W, ADD, RET] = process.argv.slice(2);
const read = (p) => readFileSync(W + "/" + p);
const json = (p) => JSON.parse(read(p));
const sha = (b) => createHash("sha256").update(b).digest("hex");
const tests = {}; const problems = [];
const test = (name, ok) => { tests[name] = !!ok; if (!ok) problems.push(name); };
const cat = json("inputs/balanced-v2-source.json");
// word of a partition (5 rows, parts non-increasing, bounded by 5): read the boundary from the bottom row to the top row
const word = (s) => { let w = "", x = 0; for (let r = 4; r >= 0; r--) { while (x < s[r]) { w += "1"; x++; } w += "0"; } while (x < 5) { w += "1"; x++; } return w; };
const words = cat.states.map(word); const at = new Map(words.map((w, i) => [w, i]));
test("252 distinct words with five 0s and five 1s", at.size === 252 && words.every((w) => w.length === 10 && [...w].filter((c) => c === "1").length === 5));
const rev = (w) => [...w].reverse().join(""); const swap = (w) => [...w].map((c) => (c === "0" ? "1" : "0")).join("");
const perm = { T: words.map((w) => at.get(swap(rev(w)))), C: words.map((w) => at.get(rev(w))), TC: words.map((w) => at.get(swap(w))) };
const mask = (list) => list.reduce((m, i) => m | (1n << BigInt(i)), 0n);
const move = (p, m) => { let o = 0n; for (let i = 0; i < 252; i++) if ((m >> BigInt(i)) & 1n) o |= 1n << BigInt(p[i]); return o; };
const rows = cat.constraints.map((c) => [mask(c.support), c.rhs]);
const key = ([m, d]) => m.toString(16) + ":" + d; const base = new Set(rows.slice(0, 2685).map(key)); const all = new Set(rows.map(key));
test("3,131 distinct rows, 2,685 of them base rows", all.size === 3131 && base.size === 2685);
const into = {};
for (const [n, p] of Object.entries(perm)) {
  test(n + " is an involution", p.every((v, i) => p[v] === i));
  test(n + " maps the set of base rows onto itself", new Set(rows.slice(0, 2685).map(([m, d]) => key([move(p, m), d]))).size === 2685 && rows.slice(0, 2685).every(([m, d]) => base.has(key([move(p, m), d]))));
  into[n] = rows.filter(([m, d]) => all.has(key([move(p, m), d]))).length;
}
test("TC is the reversal of the state numbers", perm.TC.every((v, i) => v === 251 - i));
const symtxt = [...perm.T, ...perm.C, ...perm.TC].map((v) => v + "\n").join("");
const ref = json("inputs/Catalog symmetries/Reflected context verification.json");
test("state-permutations.txt = SHA-256 of the receipt", sha(symtxt) === ref.generic_data_sha256["state-permutations.txt"]);
// derivations of the 446 further rows, BigInt
const cuts = json("inputs/balanced-v2-cuts.json"); let least = null, good = 0;
cuts.proofs.forEach((pr, j) => {
  const load = new Array(252).fill(0n); let lower = 0n; const seen = new Set(); let ok = pr.row === 2685 + j;
  for (const [r, w] of pr.weights) { if (!(Number.isInteger(r) && r >= 0 && r < pr.row && Number.isInteger(w) && w > 0) || seen.has(r)) ok = false; seen.add(r);
    lower += BigInt(w) * BigInt(cat.constraints[r].rhs); for (const i of cat.constraints[r].support) load[i] += BigInt(w); }
  const inS = new Set(pr.support), c = BigInt(pr.capacity); let up = c * BigInt(pr.rhs - 1);
  for (let i = 0; i < 252; i++) { const e = load[i] - (inS.has(i) ? c : 0n); if (e > 0n) up += e; }
  ok = ok && Number.isInteger(pr.capacity) && pr.capacity >= 0 && key([mask(pr.support), pr.rhs]) === key(rows[2685 + j]) && lower > up;
  if (ok) good++; const m = lower - up; if (least === null || m < least) least = m; });
test("446 derivations hold", good === 446 && cuts.proofs.length === 446);
// contexts
const lines = read("inputs/contexts.jsonl").toString().trimEnd().split("\n").map((l) => JSON.parse(l));
const ctx = lines.map((r) => [mask(r.missing), mask(r.occupied)]);
test("the 4,096 boxes are pairwise disjoint and fill the cube", lines.length === 4096 && ctx.every(([m, o]) => (m & o) === 0n) && lines.every((r) => r.missing.length + r.occupied.length === 12)
  && (() => { // pairwise disjoint + total measure 4096 * 2^-12 = 1
    for (let a = 0; a < 4096; a++) for (let b = a + 1; b < 4096; b++) if (!(ctx[a][0] & ctx[b][1]) && !(ctx[a][1] & ctx[b][0])) return false; return true; })());
const receipts = new Map(); let groupLeaves = 0, files = 0;
for (const f of readdirSync(W + "/inputs/Lean groups")) { if (!f.endsWith(".json")) continue; files++; const r = json("inputs/Lean groups/" + f);
  for (const e of r.contexts) { if (receipts.has(e.ctx)) problems.push("context twice"); receipts.set(e.ctx, e); groupLeaves += e.leaves;
    if (mask(e.missing) !== ctx[e.ctx][0] || mask(e.occupied) !== ctx[e.ctx][1]) problems.push("boundary " + e.ctx); } }
let images = 0;
for (const [k0, [a, b, list]] of Object.entries(Object.fromEntries(Object.entries(JSON.parse(read("inputs/Catalog symmetries/Reflected context verification.json").toString()
  .replace(/(\d{16,})/g, '"$1"')).images_and_covering_contexts)))) {
  const k = Number(k0), im = [move(perm.TC, ctx[k][0]), move(perm.TC, ctx[k][1])];
  const hits = ctx.map((q, i) => [q, i]).filter(([q]) => (im[0] & q[1]) === 0n && (im[1] & q[0]) === 0n).map(([, i]) => i);
  const ok = im[0] === BigInt(a) && im[1] === BigInt(b) && JSON.stringify(hits) === JSON.stringify(list) && hits.every((i) => receipts.has(i));
  // the part of each image covered by the listed boxes: the boxes cut the image into pieces whose measures add up to 1
  let part = 0n; for (const i of hits) { const extra = (ctx[i][0] | ctx[i][1]) & ~(im[0] | im[1]); let n = 0; for (let x = extra; x; x &= x - 1n) n++; part += 1n << BigInt(12 - n); }
  test(`context ${k}: image, list and receipts`, ok); test(`context ${k}: the listed boxes fill the image`, part === 4096n); images++; }
test("eight reflected contexts", images === 8);
// recount
const zips = (d) => new Set(readdirSync(d).filter((f) => /^Context\d{4}\.zip$/.test(f)).map((f) => Number(f.slice(7, 11))));
const z1 = zips(ADD), z2 = zips(RET), pil = json("inputs/Pilot groups/Contexts0122To0840.json").contexts.map((e) => e.ctx), refl = Object.keys(ref.images_and_covering_contexts).map(Number);
const direct = new Set([...receipts.keys(), ...pil, ...z1, ...z2]), union = new Set([...direct, ...refl]);
const orb = json("inputs/Orbit cover/Verified 310-point orbit cover.json");
const recount = { group_files: files, group_contexts: receipts.size, group_leaves: groupLeaves, pilots: pil.length, zips_additional: z1.size, zips_retained: z2.size, zips_distinct: new Set([...z1, ...z2]).size,
  zips_in_both: [...z1].filter((k) => z2.has(k)).length, reflected: refl.length, direct: direct.size, with_receipt: union.size, without_receipt: 4096 - union.size,
  retained: orb.retained_indices.length, retained_with_receipt: orb.retained_indices.filter((k) => union.has(k)).length, omitted: orb.omitted_by_symmetry.length, omitted_with_receipt: orb.omitted_by_symmetry.filter((k) => union.has(k)).length };
const first = json("out/recount.json");
test("recount equals that of recount.py", first.with_receipt === recount.with_receipt && first.direct === recount.direct && first.group_contexts === recount.group_contexts && first.group_leaves === recount.group_leaves
  && first.zips.distinct === recount.zips_distinct && first.zips.in_both === recount.zips_in_both && first.retained_with_receipt === recount.retained_with_receipt && first.omitted_with_receipt === recount.omitted_with_receipt);
const out = { tests, rows_mapped_into_the_catalog: into, least_derivation_margin: Number(least), recount, problems };
writeFileSync(W + "/out/second-symmetry.json", JSON.stringify(out, null, 1) + "\n");
console.log(JSON.stringify(out, null, 1));
