/* lrat_select POSITIONS N_FULL < full.lrat > core.lrat
   The inverse renumbering: an LRAT proof of the full formula (N_FULL clauses) that cites only the selected clauses (0-based POSITIONS, increasing)
   becomes a proof of the selected formula.  Citing any other clause of the full formula is an error (deletions of other clauses are dropped). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
static long *pos, n, N; static int *inv;
static char *ib, *ob; static size_t il, ip, op; enum { IB = 1 << 22, OB = 1 << 22 };
static int gc(void) { if (ip == il) { il = fread(ib, 1, IB, stdin); ip = 0; if (!il) return EOF; } return (unsigned char)ib[ip++]; }
static void fl(void) { if (fwrite(ob, 1, op, stdout) != op) { fprintf(stderr, "write error\n"); exit(2); } op = 0; }
static void pc(char c) { if (op == OB) fl(); ob[op++] = c; }
static void pn(long v) { char t[24]; int k = 0; if (v < 0) { pc('-'); v = -v; } do t[k++] = '0' + v % 10; while (v /= 10); while (k) pc(t[--k]); }
static void die(const char *m, long line) { fprintf(stderr, "lrat_select: %s at line %ld\n", m, line); exit(2); }
static long mp(long v, long line) { long a = v < 0 ? -v : v, r; if (a < 1) die("bad id", line); if (a <= N) { r = inv[a]; if (!r) die("a clause outside the selection is cited", line); } else r = a - N + n; return v < 0 ? -r : r; }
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
  if (ac != 3) return fprintf(stderr, "usage: lrat_select POSITIONS N_FULL\n"), 2;
  ib = malloc(IB); ob = malloc(OB); pos = malloc(cap * sizeof *pos); N = atol(av[2]); f = fopen(av[1], "r"); if (!f || N < 1) die("bad arguments", 0);
  while (fscanf(f, "%ld", &v) == 1) { if (n == cap) pos = realloc(pos, (cap *= 2) * sizeof *pos); if (v < 0 || v >= N || (n && v <= pos[n - 1])) die("bad position", n); pos[n++] = v; }
  if (!feof(f)) die("bad positions file", n);
  fclose(f);
  inv = calloc(N + 1, sizeof *inv); for (v = 0; v < n; v++) inv[pos[v] + 1] = (int)(v + 1);
  for (;;) {
    line++; k = tok(line); if (k == -1) break; if (k == 0) continue; if (k != 1 || val < 1) die("bad line start", line);
    long id = val; if ((k = tok(line)) < 1) die("short line", line);
    if (k == 2) { int first = 1; while ((k = tok(line)) == 1 && val) { if (val <= N && !inv[val]) continue; if (first) { pn(id <= N ? n : id - N + n); pc(' '); pc('d'); first = 0; } pc(' '); pn(mp(val, line)); } if (k != 1) die("unterminated deletion", line); if (!first) { dels++; pc(' '); pc('0'); pc('\n'); } }
    else {
      if (id <= N) die("derived id inside the formula", line); derived++; pn(id - N + n);
      while (k == 1 && val) { pc(' '); pn(val); k = tok(line); } if (k != 1) die("unterminated clause", line); pc(' '); pc('0');
      while ((k = tok(line)) == 1 && val) { if (val < 0) rat++; pc(' '); pn(mp(val, line)); } if (k != 1) die("unterminated hints", line); pc(' '); pc('0'); pc('\n');
    }
    k = tok(line); if (k == 1 || k == 2) die("trailing tokens", line);
    if (k == -1) break;
  }
  fl(); fflush(stdout); fprintf(stderr, "core %ld full %ld derived %ld deletions %ld rat_hints %ld\n", n, N, derived, dels, rat); return 0;
}
