/* Program B: exact re-check of 33-point sets (integers of any size, no floating point).

   check_b sets  DIR FIRST LAST        general position; all 7-subsets in convex position, by growing
                                       subsets in increasing label order (a subset is extended only while
                                       all of its 4-subsets are in convex position); for sets with exactly
                                       one heptagon a class number of the order type (up to relabelling and
                                       reflection, and up to relabelling only), from the least of 14 (7) sign
                                       words that start at a vertex of the heptagon
   check_b brute DIR FIRST LAST        number of convex 7-subsets by testing all C(33,7) = 4,272,048 subsets
   check_b maps  DIR FILE              lines "member rep multiplier p0 ... p32": det sign of every triple of the
                                       member equals multiplier times the sign of the image triple of rep

   Output: tab separated lines on standard output. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

#define N 33
#define LIMBS 160
typedef uint64_t u64;
typedef struct { int neg, n; uint32_t d[LIMBS]; } big;        /* sign and magnitude, n limbs, no leading zeros */

static void die(const char *s) { fprintf(stderr, "check_b: %s\n", s); exit(2); }

static int cmpmag(const big *a, const big *b) {
    if (a->n != b->n) return a->n < b->n ? -1 : 1;
    for (int i = a->n - 1; i >= 0; i--) if (a->d[i] != b->d[i]) return a->d[i] < b->d[i] ? -1 : 1;
    return 0;
}
static void trim(big *a) { while (a->n > 0 && a->d[a->n - 1] == 0) a->n--; if (a->n == 0) a->neg = 0; }
static void sub(big *r, const big *a, const big *b) {          /* r = a - b */
    if (a->neg != b->neg) {                                    /* magnitudes add */
        u64 c = 0; int n = a->n > b->n ? a->n : b->n; if (n + 1 > LIMBS) die("size");
        for (int i = 0; i < n; i++) { c += (u64)(i < a->n ? a->d[i] : 0) + (i < b->n ? b->d[i] : 0); r->d[i] = (uint32_t)c; c >>= 32; }
        r->n = n; if (c) r->d[r->n++] = (uint32_t)c;
        r->neg = a->neg; trim(r); if (r->n == 0) r->neg = 0; return;
    }
    int s = cmpmag(a, b); const big *x = s >= 0 ? a : b, *y = s >= 0 ? b : a; int64_t br = 0;
    for (int i = 0; i < x->n; i++) {
        int64_t t = (int64_t)x->d[i] - (i < y->n ? y->d[i] : 0) - br; br = t < 0; if (t < 0) t += (int64_t)1 << 32; r->d[i] = (uint32_t)t;
    }
    r->n = x->n; r->neg = s >= 0 ? a->neg : !a->neg; trim(r);
}
static void mul(big *r, const big *a, const big *b) {
    if (a->n + b->n > LIMBS) die("size");
    memset(r->d, 0, sizeof(uint32_t) * (size_t)(a->n + b->n + 1 > LIMBS ? LIMBS : a->n + b->n + 1));
    for (int i = 0; i < a->n; i++) {
        u64 c = 0;
        for (int j = 0; j < b->n; j++) { c += (u64)a->d[i] * b->d[j] + r->d[i + j]; r->d[i + j] = (uint32_t)c; c >>= 32; }
        r->d[i + b->n] = (uint32_t)c;
    }
    r->n = a->n + b->n; r->neg = a->neg != b->neg; trim(r);
}
static int cmp(const big *a, const big *b) {
    if (a->neg != b->neg) return a->neg ? -1 : 1;
    int s = cmpmag(a, b); return a->neg ? -s : s;
}
static void parse(big *r, const char *t) {
    memset(r, 0, sizeof *r); int neg = 0; if (*t == '-') { neg = 1; t++; } if (!*t) die("number");
    for (; *t; t++) {
        if (*t < '0' || *t > '9') die("digit");
        u64 c = (u64)(*t - '0');
        for (int i = 0; i < r->n; i++) { c += (u64)r->d[i] * 10; r->d[i] = (uint32_t)c; c >>= 32; }
        if (c) { if (r->n == LIMBS / 2 - 2) die("size"); r->d[r->n++] = (uint32_t)c; }
    }
    r->neg = neg; trim(r);
}

typedef struct { big x, y; } pt;
static pt P[N + 1];
static int8_t S[N][N][N];                                      /* sign of det, all ordered triples */
static u64 Lft[N][N];                                          /* Lft[a][b] bit c: det(a, b, c) > 0 */

static int detsign(int a, int b, int c) {
    static big u, v, w, z, l, r;
    sub(&u, &P[b].x, &P[a].x); sub(&v, &P[c].y, &P[a].y); sub(&w, &P[b].y, &P[a].y); sub(&z, &P[c].x, &P[a].x);
    mul(&l, &u, &v); mul(&r, &w, &z); return cmp(&l, &r);
}
static int readset(const char *dir, int id) {                  /* 1 = ok, 0 = not 33 rows */
    static char f[4096], s[2][8192]; snprintf(f, sizeof f, "%s/best_%03d.txt", dir, id);
    FILE *h = fopen(f, "r"); if (!h) die("open"); int n = 0;
    while (fscanf(h, "%8191s %8191s", s[0], s[1]) == 2) { if (n > N - 1) { fclose(h); return 0; } parse(&P[n].x, s[0]); parse(&P[n].y, s[1]); n++; }
    fclose(h); return n == N;
}
static int signs(void) {                                       /* number of collinear triples */
    int bad = 0; memset(S, 0, sizeof S); memset(Lft, 0, sizeof Lft);
    for (int a = 0; a < N; a++) for (int b = a + 1; b < N; b++) for (int c = b + 1; c < N; c++) {
        int s = detsign(a, b, c); if (!s) bad++;
        S[a][b][c] = S[b][c][a] = S[c][a][b] = (int8_t)s; S[b][a][c] = S[a][c][b] = S[c][b][a] = (int8_t)-s;
    }
    for (int a = 0; a < N; a++) for (int b = 0; b < N; b++) for (int c = 0; c < N; c++) if (S[a][b][c] > 0) Lft[a][b] |= (u64)1 << c;
    return bad;
}
static int inside(int d, int a, int b, int c) { int s = S[a][b][d]; return s == S[b][c][d] && s == S[c][a][d]; }
static u64 C4[N][N][N];                                        /* C4[i][j][k] bit l, i<j<k<l: the four are in convex position */
static void quads(void) {
    memset(C4, 0, sizeof C4);
    for (int i = 0; i < N; i++) for (int j = i + 1; j < N; j++) for (int k = j + 1; k < N; k++) for (int l = k + 1; l < N; l++)
        if (!inside(l, i, j, k) && !inside(k, i, j, l) && !inside(j, i, k, l) && !inside(i, j, k, l)) C4[i][j][k] |= (u64)1 << l;
}
#define MAXH 100000
static int cur[7], found, hept[MAXH][7];
static void grow(int k, u64 cand) {
    if (k == 7) { if (found == MAXH) die("too many"); memcpy(hept[found], cur, sizeof cur); found++; return; }
    while (cand) {
        int p = __builtin_ctzll(cand); cand &= cand - 1;
        u64 c = cand;                                          /* only larger labels */
        for (int i = 0; i < k; i++) for (int j = i + 1; j < k; j++) c &= C4[cur[i]][cur[j]][p];
        cur[k] = p; grow(k + 1, c);
    }
}

/* ---- order type words ---- */
#define NT (N * (N - 1) * (N - 2) / 6)
#define WB ((NT + 7) / 8)
static int ca, cb, cf;
static int turn(int i, int j) { return (S[ca][i][j] > 0) ^ cf; }
static int angcmp(const void *x, const void *y) {              /* counterclockwise from the ray ca -> cb, mirrored if cf */
    int i = *(const int *)x, j = *(const int *)y; if (i == j) return 0;
    int hi = turn(cb, i), hj = turn(cb, j); if (hi != hj) return hi ? -1 : 1;
    return turn(i, j) ? -1 : 1;
}
static void word(int a, int b, int f, uint8_t *w) {
    int o[N], n = 0; o[n++] = a; o[n++] = b; for (int i = 0; i < N; i++) if (i != a && i != b) o[n++] = i;
    ca = a; cb = b; cf = f; qsort(o + 2, N - 2, sizeof(int), angcmp);
    memset(w, 0, WB); int t = 0;
    for (int i = 0; i < N; i++) for (int j = i + 1; j < N; j++) for (int k = j + 1; k < N; k++, t++)
        if ((S[o[i]][o[j]][o[k]] > 0) ^ f) w[t >> 3] |= (uint8_t)(0x80 >> (t & 7));
}
static void canon(const int *h, uint8_t *un, uint8_t *ori) {
    uint8_t w[WB]; int first = 1; u64 M = 0; for (int i = 0; i < 7; i++) M |= (u64)1 << h[i];
    for (int f = 0; f < 2; f++) for (int i = 0; i < 7; i++) {
        int a = h[i], b = -1;                                  /* f = 0: next vertex counterclockwise; f = 1: clockwise */
        for (int j = 0; j < 7; j++) if (j != i) {
            u64 want = M & ~((u64)1 << a) & ~((u64)1 << h[j]);
            if (f == 0 ? (Lft[a][h[j]] & M) == want : (Lft[h[j]][a] & M) == want) b = h[j];
        }
        if (b < 0) die("boundary");
        word(a, b, f, w);
        if (first) { memcpy(un, w, WB); memcpy(ori, w, WB); first = 0; }
        else { if (memcmp(w, un, WB) < 0) memcpy(un, w, WB); if (!f && memcmp(w, ori, WB) < 0) memcpy(ori, w, WB); }
    }
}
typedef struct { int id, n, (*h)[7]; uint8_t un[WB], ori[WB]; int cu, co; } rec;
static rec *R; static int nr;
static int byun(const void *a, const void *b) { return memcmp(R[*(const int *)a].un, R[*(const int *)b].un, WB); }
static int byor(const void *a, const void *b) { return memcmp(R[*(const int *)a].ori, R[*(const int *)b].ori, WB); }

static void sets(const char *dir, int a, int b) {
    R = calloc((size_t)(b - a + 1), sizeof(rec)); int one = 0; int *ix = malloc(sizeof(int) * (size_t)(b - a + 1));
    for (int id = a; id <= b; id++) {
        rec *r = &R[nr++]; r->id = id; r->cu = r->co = -1;
        if (!readset(dir, id) || signs()) { r->n = -1; continue; }
        quads(); found = 0; grow(0, ((u64)1 << N) - 1);
        r->n = found; r->h = malloc(sizeof(int) * 7 * (size_t)(found + 1)); if (!r->h) die("memory");
        memcpy(r->h, hept, sizeof(int) * 7 * (size_t)found);
        if (found == 1) { canon(hept[0], r->un, r->ori); ix[one++] = nr - 1; }
    }
    qsort(ix, (size_t)one, sizeof(int), byun); int c = 0;
    for (int i = 0; i < one; i++) { if (i == 0 || memcmp(R[ix[i]].un, R[ix[i - 1]].un, WB)) c++; R[ix[i]].cu = c; }
    int cu = c; c = 0; qsort(ix, (size_t)one, sizeof(int), byor);
    for (int i = 0; i < one; i++) { if (i == 0 || memcmp(R[ix[i]].ori, R[ix[i - 1]].ori, WB)) c++; R[ix[i]].co = c; }
    for (int i = 0; i < nr; i++) {
        printf("%d\t", R[i].id); if (R[i].n < 0) { printf("BAD\t-\t-\t-\t-\n"); continue; }
        printf("GP\t%d\t", R[i].n);
        for (int j = 0; j < R[i].n; j++) for (int k = 0; k < 7; k++) printf("%s%d", k ? "," : j ? ";" : "", R[i].h[j][k]);
        if (R[i].n == 0) printf("-");
        printf("\t%d\t%d\n", R[i].cu, R[i].co);
    }
    fprintf(stderr, "sets %d, one heptagon %d, classes %d, oriented classes %d\n", nr, one, cu, c);
}
static void brute(const char *dir, int a, int b) {
    for (int id = a; id <= b; id++) {
        if (!readset(dir, id) || signs()) { printf("%d\tBAD\n", id); continue; }
        long tot = 0, conv = 0; int s[7]; for (int i = 0; i < 7; i++) s[i] = i;
        for (;;) {
            u64 M = 0; for (int i = 0; i < 7; i++) M |= (u64)1 << s[i];
            int ok = 1; tot++;
            for (int i = 0; i < 7 && ok; i++) {                /* s[i] is a hull vertex iff some directed edge has all others on its left */
                int e = 0; u64 rest = M & ~((u64)1 << s[i]);
                for (int j = 0; j < 7 && !e; j++) if (j != i) e = (Lft[s[i]][s[j]] & M) == (rest & ~((u64)1 << s[j]));
                ok = e;
            }
            conv += ok;
            int i = 6; while (i >= 0 && s[i] == N - 7 + i) i--; if (i < 0) break;
            s[i]++; for (int j = i + 1; j < 7; j++) s[j] = s[j - 1] + 1;
        }
        printf("%d\tGP\t%ld\t%ld\n", id, conv, tot); fflush(stdout);
    }
}
static int8_t T[N][N][N];
static void maps(const char *dir, const char *file) {
    FILE *h = fopen(file, "r"); if (!h) die("open"); int m, r, g, n = 0, bad = 0, last = -1; long tr = 0; int8_t (*cache)[N][N] = T;
    while (fscanf(h, "%d %d %d", &m, &r, &g) == 3) {
        int p[N]; for (int i = 0; i < N; i++) if (fscanf(h, "%d", &p[i]) != 1) die("map");
        u64 seen = 0; int ok = g == 1 || g == -1; for (int i = 0; i < N; i++) { if (p[i] < 0 || p[i] >= N) ok = 0; else seen |= (u64)1 << p[i]; }
        if (seen != ((u64)1 << N) - 1) ok = 0;
        if (r != last) { if (!readset(dir, r) || signs()) die("rep"); memcpy(cache, S, sizeof S); last = r; }
        if (!readset(dir, m) || signs()) die("member");
        if (ok) for (int a = 0; a < N; a++) for (int b = a + 1; b < N; b++) for (int c = b + 1; c < N; c++, tr++)
            if (S[a][b][c] != g * cache[p[a]][p[b]][p[c]]) ok = 0;
        if (!ok) { bad++; printf("BAD\t%d\t%d\n", m, r); }
        n++;
    }
    fclose(h); printf("maps %d, triples %ld, bad %d\n", n, tr, bad);
}
int main(int c, char **v) {
    if (c == 5 && !strcmp(v[1], "sets")) sets(v[2], atoi(v[3]), atoi(v[4]));
    else if (c == 5 && !strcmp(v[1], "brute")) brute(v[2], atoi(v[3]), atoi(v[4]));
    else if (c == 4 && !strcmp(v[1], "maps")) maps(v[2], v[3]);
    else die("usage: sets DIR FIRST LAST | brute DIR FIRST LAST | maps DIR FILE");
    return 0;
}
