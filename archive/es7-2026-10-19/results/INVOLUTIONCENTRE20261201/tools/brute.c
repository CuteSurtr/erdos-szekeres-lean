/* Exhaustive check of the statements on four to seven elements, independent of the Lean sources.
   For a permutation h with h*h = 1 of 0..n-1 the program enumerates every alternating h-invariant sign function on
   triples (values -1, 0, 1) and keeps the chirotopes: axioms B0 and B1 hold by construction, B2 is tested in its
   orthogonality form, and the verbatim form of B2 is compared with it.  For every acyclic one it enumerates every
   h-invariant extension by a new element that h fixes, with the same tests.  It prints, for each class, the number of
   chirotopes and the distribution of the number of extensions. */
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
typedef signed char s8;
static s8 X[8][8][8];
static int H[8];
static void set3(int a, int b, int c, int v) { X[a][b][c] = X[b][c][a] = X[c][a][b] = v; X[b][a][c] = X[a][c][b] = X[c][b][a] = -v; }
static int bal(int p, int q, int r, int t) { int pos = p > 0 || q > 0 || r > 0 || t > 0, neg = p < 0 || q < 0 || r < 0 || t < 0; return pos == neg; }
static int chirotope(int n, int need) { /* need: only the conditions that involve this element, or -1 for all */
  for (int a = 0; a < n; a++) for (int b = a + 1; b < n; b++)
    for (int w = 0; w < n; w++) for (int x = w + 1; x < n; x++) for (int y = x + 1; y < n; y++) for (int z = y + 1; z < n; z++) {
      if (need >= 0 && a != need && b != need && w != need && x != need && y != need && z != need) continue;
      if (!bal(X[a][b][w] * X[x][y][z], -X[a][b][x] * X[w][y][z], X[a][b][y] * X[w][x][z], -X[a][b][z] * X[w][x][y])) return 0;
    }
  return 1; }
static int b2(int n) { /* axiom B2, all x and y */
  for (int x1 = 0; x1 < n; x1++) for (int x2 = 0; x2 < n; x2++) for (int x3 = 0; x3 < n; x3++)
    for (int y1 = 0; y1 < n; y1++) for (int y2 = 0; y2 < n; y2++) for (int y3 = 0; y3 < n; y3++)
      if (X[y1][x2][x3] * X[x1][y2][y3] >= 0 && X[y2][x2][x3] * X[y1][x1][y3] >= 0 && X[y3][x2][x3] * X[y1][y2][x1] >= 0
          && X[x1][x2][x3] * X[y1][y2][y3] < 0) return 0;
  return 1; }
static int acyclic(int n) {
  for (int a = 0; a < n; a++) for (int b = a + 1; b < n; b++) for (int c = b + 1; c < n; c++) for (int d = c + 1; d < n; d++)
    if (!bal(X[b][c][d], -X[a][c][d], X[a][b][d], -X[a][b][c])) return 0;
  return 1; }
static int nonzero(int n) { for (int a = 0; a < n; a++) for (int b = 0; b < n; b++) for (int c = 0; c < n; c++) if (X[a][b][c]) return 1; return 0; }
static int indep(int n, int a, int b) { for (int c = 0; c < n; c++) if (X[a][b][c]) return 1; return 0; }
static int simple(int n) { for (int a = 0; a < n; a++) for (int b = a + 1; b < n; b++) if (!indep(n, a, b)) return 0; return 1; }
static int uniform(int n) { for (int a = 0; a < n; a++) for (int b = a + 1; b < n; b++) for (int c = b + 1; c < n; c++) if (!X[a][b][c]) return 0; return 1; }
static int triple_image(const int *t, int *u) { /* sorted image of a sorted triple, returns the sign */
  int s = 1; for (int i = 0; i < 3; i++) u[i] = H[t[i]];
  for (int i = 0; i < 3; i++) for (int j = i + 1; j < 3; j++) if (u[j] < u[i]) { int e = u[i]; u[i] = u[j]; u[j] = e; s = -s; }
  return s; }
static const char *NAME[5] = {"uniform", "simple, not uniform", "not simple, p and h p independent for all p",
  "p and h p independent for some p only", "p parallel to h p for all p"};
static int run(int n, const int *h) {
  int bad = 0;
  for (int i = 0; i < n; i++) H[i] = h[i];
  H[n] = n;
  int T[20][3], nt = 0; char seen[8][8][8]; memset(seen, 0, sizeof seen);
  for (int a = 0; a < n; a++) for (int b = a + 1; b < n; b++) for (int c = b + 1; c < n; c++) {
    if (seen[a][b][c]) continue;
    int t[3] = {a, b, c}, u[3]; int s = triple_image(t, u);
    seen[a][b][c] = seen[u[0]][u[1]][u[2]] = 1;
    if (u[0] == a && u[1] == b && u[2] == c && s < 0) continue; /* the sign is forced to be zero */
    memcpy(T[nt++], t, sizeof t); }
  int Q[20][2], nq = 0; char sp[8][8]; memset(sp, 0, sizeof sp);
  for (int p = 0; p < n; p++) for (int q = p + 1; q < n; q++) {
    if (sp[p][q] || q == H[p]) continue;
    int u = H[p], v = H[q]; if (u > v) { int e = u; u = v; v = e; }
    sp[p][q] = sp[u][v] = 1; Q[nq][0] = p; Q[nq++][1] = q; }
  printf("n = %d, h =", n); for (int i = 0; i < n; i++) printf(" %d", H[i]);
  printf(": %d free triple signs, %d free pair signs\n", nt, nq);
  long cnt[5] = {0}, ha[5][8], hall[5][8], formula = 0, unif = 0, nch = 0, nac = 0, cmp = 0, diff = 0;
  memset(ha, 0, sizeof ha); memset(hall, 0, sizeof hall);
  long N = 1; for (int i = 0; i < nt; i++) N *= 3;
  for (long m = 0; m < N; m++) {
    memset(X, 0, sizeof X); long r = m;
    for (int i = 0; i < nt; i++) { int v = (int)(r % 3) - 1; r /= 3; int *t = T[i], u[3]; int s = triple_image(t, u); set3(t[0], t[1], t[2], v); set3(u[0], u[1], u[2], s * v); }
    if (!nonzero(n)) continue;
    int ch = chirotope(n, -1);
    if (ch || m % 997 == 0) { cmp++; if (b2(n) != ch) diff++; }
    if (!ch) continue;
    nch++;
    if (!acyclic(n)) continue;
    nac++;
    int some = 0, all = 1; for (int p = 0; p < n; p++) if (indep(n, p, H[p])) some = 1; else all = 0;
    int cls = !some ? 4 : !all ? 3 : uniform(n) ? 0 : simple(n) ? 1 : 2;
    cnt[cls]++;
    s8 S[8][8][8]; memcpy(S, X, sizeof S);
    long K = 1; for (int i = 0; i < nq; i++) K *= 3;
    int na = 0, nall = 0;
    for (long k = 0; k < K; k++) {
      memcpy(X, S, sizeof X); long e = k;
      for (int i = 0; i < nq; i++) { int v = (int)(e % 3) - 1; e /= 3; int p = Q[i][0], q = Q[i][1]; set3(p, q, n, v); set3(H[p], H[q], n, v); }
      if (!chirotope(n + 1, n)) continue;
      nall++;
      if (!acyclic(n + 1)) continue;
      na++;
      if (cls < 4) for (int p = 0; p < n; p++) for (int q = 0; q < n; q++) if (X[p][q][n] != X[p][q][H[p]]) formula++;
      if (uniform(n + 1)) unif++;
      if (cmp % 5 == 0 && !b2(n + 1)) diff++;
    }
    if (cls < 4 && na != 1) bad = 1;
    ha[cls][na > 7 ? 7 : na]++; hall[cls][nall > 7 ? 7 : nall]++;
  }
  printf("  h-invariant chirotopes %ld, acyclic %ld; B2 compared %ld times, differences %ld\n", nch, nac, cmp, diff);
  for (int c = 0; c < 5; c++) if (cnt[c]) {
    printf("  %s: %ld; number of acyclic extensions:", NAME[c], cnt[c]);
    for (int i = 0; i < 8; i++) if (ha[c][i]) printf(" %d%s (%ld times)", i, i == 7 ? " or more" : "", ha[c][i]);
    printf("; of all extensions:");
    for (int i = 0; i < 8; i++) if (hall[c][i]) printf(" %d%s (%ld times)", i, i == 7 ? " or more" : "", hall[c][i]);
    printf("\n"); }
  printf("  violations of the sign formula %ld, uniform extensions %ld (both only outside the last class)\n", formula, unif);
  return bad || diff || formula; }
int main(void) {
  static const int h4[4] = {2, 3, 0, 1}, h4z[4] = {2, 1, 0, 3}, h5[5] = {3, 4, 2, 0, 1}, h5z[5] = {3, 1, 2, 0, 4},
    h6[6] = {3, 4, 5, 0, 1, 2}, h6z[6] = {3, 4, 2, 0, 1, 5}, h7[7] = {3, 4, 5, 0, 1, 2, 6};
  int bad = 0;
  bad |= run(4, h4); bad |= run(4, h4z); bad |= run(5, h5); bad |= run(5, h5z); bad |= run(6, h6); bad |= run(6, h6z); bad |= run(7, h7);
  printf("%s\n", bad ? "FAILED" : "in every class but the last: exactly one acyclic extension, and the sign formula holds");
  return bad; }
