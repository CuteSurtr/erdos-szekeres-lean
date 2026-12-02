/* lrat_remap POSITIONS N_FULL [CORE_CNF] < core.lrat > full.lrat
   Renumbers an LRAT proof of a selected sub-formula (clauses numbered 1..n, n = number of positions) to the numbering of the
   full formula (N_FULL clauses): core clause i -> POSITIONS[i]+1 (positions are 0-based), derived clause d > n -> d - n + N_FULL + k.
   With CORE_CNF: every core clause that repeats a literal first gets one extra step (its clause without the repetition, hint: the
   clause itself; ids N_FULL+1 .. N_FULL+k) and later steps refer to that copy, because the checker does not merge equal literals.
   Literals are copied unchanged.  Any malformed line is an error.  The renumbering is not trusted: a wrong one can only be rejected. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
static long *pos, n, N, k2, *alt;
static char *ib, *ob; static size_t il, ip, op; enum { IB = 1 << 22, OB = 1 << 22 };
static int gc(void) { if (ip == il) { il = fread(ib, 1, IB, stdin); ip = 0; if (!il) return EOF; } return (unsigned char)ib[ip++]; }
static void fl(void) { if (fwrite(ob, 1, op, stdout) != op) { fprintf(stderr, "write error\n"); exit(2); } op = 0; }
static void pc(char c) { if (op == OB) fl(); ob[op++] = c; }
static void pn(long v) { char t[24]; int k = 0; if (v < 0) { pc('-'); v = -v; } do t[k++] = '0' + v % 10; while (v /= 10); while (k) pc(t[--k]); }
static void die(const char *m, long line) { fprintf(stderr, "lrat_remap: %s at line %ld\n", m, line); exit(2); }
static long mp(long v, long line) { long a = v < 0 ? -v : v; long r; if (a < 1) die("bad id", line); r = a <= n ? (alt && alt[a - 1] ? alt[a - 1] : pos[a - 1] + 1) : a - n + N + k2; return v < 0 ? -r : r; }
/* token reader on one line: returns 1 number, 2 letter d, 0 end of line, -1 eof */
static long val; static int eol;
static int tok(long line) {
  int c, s = 1; long v = 0; if (eol) { eol = 0; return 0; }
  do c = gc(); while (c == ' ' || c == '\t' || c == '\r');
  if (c == EOF) return -1; if (c == '\n') return 0;
  if (c == 'd') { c = gc(); if (c != ' ' && c != '\n') die("bad token", line); if (c == '\n') eol = 1; return 2; }
  if (c == '-') { s = -1; c = gc(); }
  if (c < '0' || c > '9') die("bad character", line);
  while (c >= '0' && c <= '9') { v = v * 10 + (c - '0'); c = gc(); }
  if (c == '\n' || c == EOF) eol = 1; else if (c != ' ' && c != '\t' && c != '\r') die("bad separator", line);
  val = s * v; return 1;
}
int main(int ac, char **av) {
  FILE *f; long cap = 1 << 20, v, line = 0, derived = 0, dels = 0, rat = 0; int k;
  if (ac != 3 && ac != 4) return fprintf(stderr, "usage: lrat_remap POSITIONS N_FULL [CORE_CNF]\n"), 2;
  ib = malloc(IB); ob = malloc(OB); pos = malloc(cap * sizeof *pos); N = atol(av[2]); f = fopen(av[1], "r"); if (!f || N < 1) die("bad arguments", 0);
  while (fscanf(f, "%ld", &v) == 1) { if (n == cap) pos = realloc(pos, (cap *= 2) * sizeof *pos); if (v < 0 || v >= N || (n && v <= pos[n - 1])) die("bad position", n); pos[n++] = v; }
  if (!feof(f)) die("bad positions file", n);
  fclose(f);
  if (ac == 4) {
    long a, b, i = 0, m = 0, cc = 0, *c = malloc(sizeof(long) * (cc = 1 << 16)); f = fopen(av[3], "r"); int ch = 0;
    if (f) while ((ch = fgetc(f)) == 'c') while ((ch = fgetc(f)) != '\n' && ch != EOF) {}
    if (!f || ungetc(ch, f) == EOF || fscanf(f, "p cnf %ld %ld", &a, &b) != 2 || b != n) die("bad core formula", 0);
    alt = calloc(n, sizeof *alt);
    while (fscanf(f, "%ld", &v) == 1) {
      if (v) { if (m == cc) c = realloc(c, sizeof(long) * (cc *= 2)); c[m++] = v; continue; }
      long u = 0, j, r; for (j = 0; j < m; j++) { r = 0; while (r < u && c[r] != c[j]) r++; if (r == u) c[u++] = c[j]; }
      if (i >= n) die("too many core clauses", i);
      if (u < m) { alt[i] = N + ++k2; pn(alt[i]); for (j = 0; j < u; j++) { pc(' '); pn(c[j]); } pc(' '); pc('0'); pc(' '); pn(pos[i] + 1); pc(' '); pc('0'); pc('\n'); }
      i++; m = 0;
    }
    if (i != n || m) die("core formula ends early", i);
    fclose(f);
  }
  for (;;) {
    line++; k = tok(line); if (k == -1) break; if (k == 0) continue; if (k != 1 || val < 1) die("bad line start", line);
    long id = val; if ((k = tok(line)) < 1) die("short line", line);
    if (k == 2) { pn(id <= n ? N + k2 : id - n + N + k2); pc(' '); pc('d'); dels++; while ((k = tok(line)) == 1 && val) { pc(' '); pn(mp(val, line)); } if (k != 1) die("unterminated deletion", line); pc(' '); pc('0'); pc('\n'); }
    else {
      if (id <= n) die("derived id inside the formula", line); derived++; pn(id - n + N + k2);
      while (k == 1 && val) { pc(' '); pn(val); k = tok(line); } if (k != 1) die("unterminated clause", line); pc(' '); pc('0');
      while ((k = tok(line)) == 1 && val) { if (val < 0) rat++; pc(' '); pn(mp(val, line)); } if (k != 1) die("unterminated hints", line); pc(' '); pc('0'); pc('\n');
    }
    k = tok(line); if (k == 1 || k == 2) die("trailing tokens", line);
    if (k == -1) break;
  }
  fl(); fflush(stdout); fprintf(stderr, "core %ld full %ld derived %ld deletions %ld rat_hints %ld merged_copies %ld\n", n, N, derived, dels, rat, k2); return 0;
}
