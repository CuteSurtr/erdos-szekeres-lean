/* Program B: exact check of stored weighted trees, written separately from treecheck.py.
   Integers only: int64_t values read from the file are bounded by 2^40, every sum is __int128.
   Own JSON reader (integers only, no duplicate keys), own SHA-256, bit masks for the fixed states.
   build: cc -O2 -std=c11 -Wall -Wextra -o treecheck treecheck.c -lz
   usage: treecheck CATALOG.json CONTEXTS.jsonl BUDGET LIST.tsv > OUT.tsv     (LIST: context <tab> path of a .json.gz tree)
   The output has the same columns as treecheck.py, so that the two files can be compared byte by byte. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <stdarg.h>
#include <setjmp.h>
#include <zlib.h>

enum { N = 252, NBASE = 2685, NROWS = 3131, DEPTH = 12, NCTX = 4096 };
#define LIMIT ((int64_t)1 << 40)
typedef __int128 big;

/* ---------- errors ---------- */
static jmp_buf stop;
static char why[256];
static _Noreturn void bad(const char *fmt, ...) { va_list a; va_start(a, fmt); vsnprintf(why, sizeof why, fmt, a); va_end(a); longjmp(stop, 1); }

/* ---------- SHA-256 ---------- */
typedef struct { uint32_t h[8]; uint64_t len; uint8_t buf[64]; size_t fill; } sha;
static const uint32_t K[64] = {
0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,
0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,
0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,
0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2};
#define ROR(x,n) (((x) >> (n)) | ((x) << (32 - (n))))
static void sha_block(sha *s, const uint8_t *p) {
  uint32_t w[64], v[8];
  for (int i = 0; i < 16; i++) w[i] = (uint32_t)p[4*i] << 24 | (uint32_t)p[4*i+1] << 16 | (uint32_t)p[4*i+2] << 8 | p[4*i+3];
  for (int i = 16; i < 64; i++) {
    uint32_t a = ROR(w[i-15],7) ^ ROR(w[i-15],18) ^ (w[i-15] >> 3), b = ROR(w[i-2],17) ^ ROR(w[i-2],19) ^ (w[i-2] >> 10);
    w[i] = w[i-16] + a + w[i-7] + b; }
  memcpy(v, s->h, sizeof v);
  for (int i = 0; i < 64; i++) {
    uint32_t t1 = v[7] + (ROR(v[4],6) ^ ROR(v[4],11) ^ ROR(v[4],25)) + ((v[4] & v[5]) ^ (~v[4] & v[6])) + K[i] + w[i];
    uint32_t t2 = (ROR(v[0],2) ^ ROR(v[0],13) ^ ROR(v[0],22)) + ((v[0] & v[1]) ^ (v[0] & v[2]) ^ (v[1] & v[2]));
    v[7]=v[6]; v[6]=v[5]; v[5]=v[4]; v[4]=v[3]+t1; v[3]=v[2]; v[2]=v[1]; v[1]=v[0]; v[0]=t1+t2; }
  for (int i = 0; i < 8; i++) s->h[i] += v[i];
}
static void sha_init(sha *s) { static const uint32_t h[8] = {0x6a09e667,0xbb67ae85,0x3c6ef372,0xa54ff53a,0x510e527f,0x9b05688c,0x1f83d9ab,0x5be0cd19}; memcpy(s->h, h, sizeof h); s->len = 0; s->fill = 0; }
static void sha_add(sha *s, const void *d, size_t n) { const uint8_t *p = d; s->len += n;
  while (n) { size_t k = 64 - s->fill; if (k > n) k = n; memcpy(s->buf + s->fill, p, k); s->fill += k; p += k; n -= k; if (s->fill == 64) { sha_block(s, s->buf); s->fill = 0; } } }
static void sha_hex(sha *s, char out[65]) { uint64_t bits = s->len * 8; uint8_t one = 0x80, zero = 0, l[8]; sha_add(s, &one, 1);
  while (s->fill != 56) sha_add(s, &zero, 1);
  for (int i = 0; i < 8; i++) l[i] = (uint8_t)(bits >> (56 - 8*i));
  sha_add(s, l, 8); for (int i = 0; i < 8; i++) snprintf(out + 8*i, 9, "%08x", s->h[i]); }

/* ---------- JSON (DOM in an arena) ---------- */
typedef struct val val;
typedef struct { const char *s; size_t n; } str;
struct val { enum { INT, STR, ARR, OBJ, LIT } t; int64_t i; str s; size_t n; val **a; str *k; };
typedef struct chunk { struct chunk *next; } chunk;
static chunk *arena; static char *ap, *aend;
static void *get(size_t n) { n = (n + 15) & ~(size_t)15;
  if (!ap || (size_t)(aend - ap) < n) { size_t c = n > (1u << 20) ? n : (1u << 20); chunk *x = malloc(c + 32); if (!x) abort(); x->next = arena; arena = x; ap = (char *)x + 16; aend = ap + c; }
  void *p = ap; ap += n; return p; }
static void drop_arena(void) { while (arena) { chunk *x = arena->next; free(arena); arena = x; } ap = aend = NULL; }
static const char *p, *pe;
static int depth_now;
static void ws(void) { while (p < pe && (*p == ' ' || *p == '\n' || *p == '\t' || *p == '\r')) p++; }
static int more(void) { if (p >= pe) bad("not JSON"); return (unsigned char)*p; }
static val *new_val(int t) { val *v = get(sizeof *v); memset(v, 0, sizeof *v); v->t = t; return v; }
static str parse_str(void) { if (more() != '"') bad("not JSON"); p++; const char *q = p;
  while (more() != '"') { if (*p == '\\') bad("escape in a string"); p++; }
  str s = {q, (size_t)(p - q)}; p++; return s; }
static val *parse(void) {
  ws(); if (++depth_now > 64) bad("too deep"); int c = more(); val *v;
  if (c == '{' || c == '[') {
    int obj = c == '{'; v = new_val(obj ? OBJ : ARR); p++; size_t cap = 0; ws();
    if (more() == (obj ? '}' : ']')) p++;
    else for (;;) {
      if (v->n == cap) { size_t c2 = cap ? 2*cap : 4; val **a = get(c2 * sizeof *a); if (v->n) memcpy(a, v->a, v->n * sizeof *a); v->a = a;
        if (obj) { str *k = get(c2 * sizeof *k); if (v->n) memcpy(k, v->k, v->n * sizeof *k); v->k = k; } cap = c2; }
      if (obj) { ws(); str s = parse_str(); for (size_t j = 0; j < v->n; j++) if (v->k[j].n == s.n && !memcmp(v->k[j].s, s.s, s.n)) bad("duplicate key");
        v->k[v->n] = s; ws(); if (more() != ':') bad("not JSON"); p++; }
      val *x = parse(); v->a[v->n++] = x; ws();
      int d = more(); p++;
      if (d == ',') continue;
      if (d == (obj ? '}' : ']')) break;
      bad("not JSON"); }
  } else if (c == '"') { v = new_val(STR); v->s = parse_str(); }
  else if (c == '-' || (c >= '0' && c <= '9')) { v = new_val(INT); int neg = c == '-'; if (neg) p++;
    if (p >= pe || *p < '0' || *p > '9') bad("not JSON");
    const char *q = p; int64_t x = 0;
    while (p < pe && *p >= '0' && *p <= '9') { x = 10*x + (*p - '0'); p++; if (x > (int64_t)1 << 56) bad("number too large"); }
    if (*q == '0' && p - q > 1) bad("not JSON");
    if (p < pe && (*p == '.' || *p == 'e' || *p == 'E')) bad("number that is not an integer");
    v->i = neg ? -x : x;
  } else { static const char *lit[] = {"true", "false", "null"}; v = NULL;
    for (int j = 0; j < 3; j++) { size_t n = strlen(lit[j]); if ((size_t)(pe - p) >= n && !memcmp(p, lit[j], n)) { v = new_val(LIT); p += n; break; } }
    if (!v) bad("not JSON"); }
  depth_now--; return v;
}
static val *parse_all(const char *s, size_t n) { p = s; pe = s + n; depth_now = 0; val *v = parse(); ws(); if (p != pe) bad("not JSON"); return v; }
static val *key(const val *o, const char *name) { if (o->t != OBJ) bad("not an object"); size_t n = strlen(name);
  for (size_t j = 0; j < o->n; j++) if (o->k[j].n == n && !memcmp(o->k[j].s, name, n)) return o->a[j];
  bad("missing key %s", name); }
static int64_t integer(const val *v) { if (v->t != INT) bad("not an integer"); return v->i; }
static int64_t natural(const val *v) { int64_t x = integer(v); if (x < 0 || x > LIMIT) bad("negative or too large"); return x; }
static int is_str(const val *v, const char *s) { return v->t == STR && v->s.n == strlen(s) && !memcmp(v->s.s, s, v->s.n); }
static void array(const val *v) { if (v->t != ARR) bad("not a list"); }

/* ---------- files ---------- */
static char *read_gz(const char *path, size_t *n) { /* gzopen also reads plain files; "gz" demands the magic number */
  FILE *f = fopen(path, "rb"); if (!f) bad("cannot open"); int a = getc(f), b = getc(f); fclose(f);
  if (a != 0x1f || b != 0x8b) bad("not a gzip file");
  gzFile g = gzopen(path, "rb"); size_t cap = 1 << 20, k = 0; char *s = malloc(cap); int r;
  for (;;) { if (k == cap) s = realloc(s, cap *= 2); r = gzread(g, s + k, (unsigned)(cap - k > 1u << 30 ? 1u << 30 : cap - k)); if (r <= 0) break; k += (size_t)r; }
  int e = gzclose(g); if (r < 0 || e != Z_OK) { free(s); bad("not a gzip file"); }
  *n = k; return s; }
static char *read_all(const char *path, size_t *n) { FILE *f = fopen(path, "rb"); if (!f) bad("cannot open %s", path); fseek(f, 0, SEEK_END); long l = ftell(f); rewind(f);
  char *s = malloc((size_t)l + 1); if (fread(s, 1, (size_t)l, f) != (size_t)l) bad("cannot read"); fclose(f); *n = (size_t)l; return s; }

/* ---------- masks ---------- */
typedef struct { uint64_t w[4]; } mask;
static int has(const mask *m, int i) { return (int)(m->w[i >> 6] >> (i & 63) & 1); }
static mask with(mask m, int i) { m.w[i >> 6] |= (uint64_t)1 << (i & 63); return m; }
static int count(const mask *m) { int c = 0; for (int i = 0; i < 4; i++) c += __builtin_popcountll(m->w[i]); return c; }
static int common(const mask *a, const mask *b) { int c = 0; for (int i = 0; i < 4; i++) c += __builtin_popcountll(a->w[i] & b->w[i]); return c; }

/* ---------- catalog and table ---------- */
static struct { mask m; int demand, n; uint8_t s[N]; } row[NROWS];
static struct { mask miss, occ; int path[DEPTH][2]; int nm, no, missing[DEPTH], occupied[DEPTH]; } ctx[NCTX];

static void load_catalog(const char *path) {
  size_t n; char *s = read_all(path, &n); val *d = parse_all(s, n), *st = key(d, "states"), *c = key(d, "constraints");
  array(st); array(c); if (st->n != N || c->n != NROWS) bad("catalog size");
  for (int r = 0; r < NROWS; r++) { val *x = c->a[r], *u = key(x, "support"); int64_t dem = natural(key(x, "rhs"));
    if (x->n != (r < NBASE ? 2u : 4u)) bad("row keys");
    if (r >= NBASE && natural(key(x, "derivation_row")) != r) bad("number of a derived row");
    array(u); if (u->n > N) bad("row support");
    for (size_t j = 0; j < u->n; j++) { int64_t i = natural(u->a[j]); if (i >= N || has(&row[r].m, (int)i)) bad("row support"); row[r].m = with(row[r].m, (int)i); row[r].s[j] = (uint8_t)i; }
    if (dem < 1 || dem > (int64_t)u->n) bad("row demand");
    row[r].n = (int)u->n; row[r].demand = (int)dem; }
  free(s); drop_arena(); }

static void load_contexts(const char *path) { /* bottom-up test: the 4,096 paths are the leaves of one full binary tree */
  size_t n; char *s = read_all(path, &n), *q = s, *e = s + n; static int split[NCTX]; memset(split, -1, sizeof split); int k = 0;
  while (q < e) { char *nl = memchr(q, '\n', (size_t)(e - q)); if (!nl) bad("last line"); val *r = parse_all(q, (size_t)(nl - q)); q = nl + 1;
    if (k >= NCTX || integer(key(r, "ctx")) != k || integer(key(r, "depth")) != DEPTH) bad("context header");
    val *pa = key(r, "path"), *vm = key(r, "missing"), *vo = key(r, "occupied"); array(pa); array(vm); array(vo); if (pa->n != DEPTH) bad("path length");
    mask both = {{0}}; memset(&ctx[k], 0, sizeof ctx[k]);
    for (int j = 0; j < DEPTH; j++) { val *t = pa->a[j]; array(t); if (t->n != 2) bad("path step"); int64_t v = natural(t->a[0]), b = integer(t->a[1]);
      if (v >= N || b < 0 || b > 1) bad("path values");
      if (has(&both, (int)v)) bad("state fixed twice");
      both = with(both, (int)v); ctx[k].path[j][0] = (int)v; ctx[k].path[j][1] = (int)b;
      if (b != (k >> (DEPTH - 1 - j) & 1)) bad("the sides of the path are not the binary digits of the number");
      int node = (1 << j) - 1 + (k >> (DEPTH - j)); /* number of the split: level j, the j leading digits of k */
      if (split[node] < 0) split[node] = (int)v; else if (split[node] != v) bad("two splits at one node");
      if (b) ctx[k].miss = with(ctx[k].miss, (int)v); else ctx[k].occ = with(ctx[k].occ, (int)v); }
    for (int i = 0; i < N; i++) { if (has(&ctx[k].miss, i)) ctx[k].missing[ctx[k].nm++] = i; if (has(&ctx[k].occ, i)) ctx[k].occupied[ctx[k].no++] = i; }
    if ((int)vm->n != ctx[k].nm || (int)vo->n != ctx[k].no) bad("boundaries differ from the path");
    for (int j = 0; j < ctx[k].nm; j++) if (integer(vm->a[j]) != ctx[k].missing[j]) bad("boundaries differ from the path");
    for (int j = 0; j < ctx[k].no; j++) if (integer(vo->a[j]) != ctx[k].occupied[j]) bad("boundaries differ from the path");
    drop_arena(); k++; }
  if (k != NCTX) bad("number of contexts");
  for (int i = 0; i < NCTX - 1; i++) if (split[i] < 0) bad("incomplete partition");
  free(s); }

/* ---------- trees ---------- */
static int cmp_desc(const void *a, const void *b) { int64_t x = *(const int64_t *)a, y = *(const int64_t *)b; return (x < y) - (x > y); }
typedef struct { int64_t node; mask miss, occ; int depth; } frame;

static void check_tree(const char *path, int k, int budget, char *out, size_t outn) {
  size_t n; char *volatile s = read_gz(path, &n); static frame *stack; static size_t stack_cap; uint8_t *volatile seen = NULL; jmp_buf outer; memcpy(outer, stop, sizeof stop);
  if (setjmp(stop)) { free(s); free(seen); memcpy(stop, outer, sizeof stop); longjmp(stop, 1); }
  val *t = parse_all(s, n); if (t->t != OBJ || t->n != 8) bad("tree keys");
  if (integer(key(t, "context")) != k || integer(key(t, "budget")) != budget || !is_str(key(t, "status"), "closed")) bad("tree header");
  if (integer(key(t, "root")) != 0) bad("root");
  val *vm = key(t, "missing"), *vo = key(t, "occupied"), *vp = key(t, "path"), *nd = key(t, "nodes"); array(vm); array(vo); array(vp); array(nd);
  if ((int)vm->n != ctx[k].nm || (int)vo->n != ctx[k].no || vp->n != DEPTH) bad("boundary differs from the table");
  for (int j = 0; j < ctx[k].nm; j++) if (integer(vm->a[j]) != ctx[k].missing[j]) bad("boundary differs from the table");
  for (int j = 0; j < ctx[k].no; j++) if (integer(vo->a[j]) != ctx[k].occupied[j]) bad("boundary differs from the table");
  for (int j = 0; j < DEPTH; j++) { array(vp->a[j]); if (vp->a[j]->n != 2 || integer(vp->a[j]->a[0]) != ctx[k].path[j][0] || integer(vp->a[j]->a[1]) != ctx[k].path[j][1]) bad("boundary differs from the table"); }
  if (!nd->n) bad("nodes");
  seen = calloc(nd->n, 1); sha dig; sha_init(&dig);
  size_t sp = 0, reached = 0; long leaves = 0, entries = 0, dropped = 0; int deepest = 0; int64_t min1 = INT64_MAX, min2 = INT64_MAX, min3 = INT64_MAX, wmax = 0;
  static int stamp[NROWS]; static int now = 0;
  if (stack_cap < 2 * nd->n + 4) { stack_cap = 2 * nd->n + 4; stack = realloc(stack, stack_cap * sizeof *stack); }
  stack[sp++] = (frame){0, ctx[k].miss, ctx[k].occ, 0};
  while (sp) { frame f = stack[--sp];
    if (f.node < 0 || f.node >= (int64_t)nd->n || seen[f.node]) bad("node reached twice or out of range");
    seen[f.node] = 1; reached++; val *x = nd->a[f.node]; if (x->t != OBJ) bad("node");
    val *ty = key(x, "type");
    if (is_str(ty, "branch")) { if (x->n != 4) bad("branch keys");
      int64_t v = natural(key(x, "vertex")), z = natural(key(x, "zero")), o = natural(key(x, "one"));
      if (v >= N) bad("split state out of range");
      if (has(&f.miss, (int)v) || has(&f.occ, (int)v)) bad("split on a fixed state");
      stack[sp++] = (frame){o, with(f.miss, (int)v), f.occ, f.depth + 1};
      stack[sp++] = (frame){z, f.miss, with(f.occ, (int)v), f.depth + 1};
      continue; }
    if (!is_str(ty, "weighted")) bad("node that is neither a branch nor a weighted leaf");
    if (x->n != 3) bad("leaf keys");
    int64_t c = natural(key(x, "capacity")); val *w = key(x, "weights"); array(w);
    int nm = count(&f.miss), b = budget - nm; if (b < 0) bad("more missing states than the budget");
    int64_t all[N] = {0}, kept[N] = {0}; big lower = 0, full_demand = 0, weight_sum = 0; long nk = 0; now++;
    for (size_t j = 0; j < w->n; j++) { val *e = w->a[j]; array(e); if (e->n != 2) bad("weight entry");
      int64_t r = natural(e->a[0]), q = natural(e->a[1]); if (r >= NROWS || stamp[r] == now) bad("row index"); stamp[r] = now;
      int sat = common(&row[r].m, &f.miss);
      for (int g = 0; g < 4; g++) for (uint64_t m = row[r].m.w[g]; m; m &= m - 1) all[64*g + __builtin_ctzll(m)] += q;
      if (q > 0 && sat < row[r].demand) { nk++; weight_sum += q; full_demand += (big)q * row[r].demand; lower += (big)q * (row[r].demand - sat);
        for (int h = 0; h < row[r].n; h++) kept[row[r].s[h]] += q; } }
    big m1 = lower - (big)c * b, m2 = full_demand - (big)c * b, m3 = lower; int64_t fr[N]; int nf = 0;
    for (int i = 0; i < N; i++) {
      if (has(&f.miss, i)) m2 -= kept[i];
      else if (!has(&f.occ, i)) { if (all[i] > c) m1 -= all[i] - c; if (kept[i] > c) m2 -= kept[i] - c; fr[nf++] = kept[i]; } }
    qsort(fr, (size_t)nf, sizeof *fr, cmp_desc); for (int i = 0; i < b && i < nf; i++) m3 -= fr[i];
    if (!(m1 <= m2 && m2 <= m3)) { fprintf(stderr, "the three margins are out of order\n"); abort(); }
    big lim = (big)1 << 62; if (m1 <= -lim || m1 >= lim || m2 >= lim || m3 >= lim || m3 <= -lim || weight_sum >= lim) bad("margin out of range");
    if (m1 <= 0) bad("leaf inequality fails (margins %lld %lld %lld)", (long long)m1, (long long)m2, (long long)m3);
    char line[256]; int l = snprintf(line, sizeof line, "%lld %d %d %d %lld %zu %ld %lld %lld %lld %lld\n", (long long)f.node, f.depth, nm, count(&f.occ), (long long)c, w->n, nk,
                                     (long long)weight_sum, (long long)m1, (long long)m2, (long long)m3);
    sha_add(&dig, line, (size_t)l);
    leaves++; entries += (long)w->n; dropped += (long)w->n - nk; if (f.depth + 1 > deepest) deepest = f.depth + 1;
    if (m1 < min1) min1 = (int64_t)m1;
    if (m2 < min2) min2 = (int64_t)m2;
    if (m3 < min3) min3 = (int64_t)m3;
    if (weight_sum > wmax) wmax = (int64_t)weight_sum; }
  if (reached != nd->n) bad("nodes that are never reached");
  char hex[65]; sha_hex(&dig, hex);
  snprintf(out, outn, "ACCEPTED\t%zu\t%ld\t%d\t%lld\t%lld\t%lld\t%lld\t%ld\t%ld\t%s", nd->n, leaves, deepest, (long long)min1, (long long)min2, (long long)min3, (long long)wmax, entries, dropped, hex);
  memcpy(stop, outer, sizeof stop); free(s); free(seen);
}

int main(int argc, char **argv) {
  if (argc != 5) { fprintf(stderr, "usage: treecheck CATALOG CONTEXTS BUDGET LIST\n"); return 2; }
  if (setjmp(stop)) { fprintf(stderr, "input refused: %s\n", why); return 2; }
  load_catalog(argv[1]); load_contexts(argv[2]); int budget = atoi(argv[3]);
  FILE *f = fopen(argv[4], "r"); if (!f) { fprintf(stderr, "no list\n"); return 2; }
  static char line[4096], out[1024]; static volatile int refused = 0;
  while (fgets(line, sizeof line, f)) { line[strcspn(line, "\n")] = 0; char *tab = strchr(line, '\t'); if (!tab) return 2; *tab = 0; volatile int k = atoi(line);
    if (k < 0 || k >= NCTX) return 2;
    if (setjmp(stop)) { refused++; printf("%d\tREJECTED\t%s\n", k, why); }
    else { check_tree(tab + 1, k, budget, out, sizeof out); printf("%d\t%s\n", k, out); }
    drop_arena(); fflush(stdout); }
  fclose(f); return refused ? 1 : 0; }
