// bin2text < binary LRAT > text LRAT (CaDiCaL: 'a' id lits 0 hints 0, 'd' 0-terminated ids; numbers 7 bits per byte, literals 2v + (neg)). Untrusted: the text is checked.
#include <cstdio>
#include <cstdlib>
typedef unsigned long long u64; typedef long long ll;
static int gc() { return getchar_unlocked(); }
static bool num(u64& x) { x = 0; int s = 0, c; do { c = gc(); if (c == EOF) return false; x |= (u64)(c & 127) << s; s += 7; } while (c & 128); return true; }
static ll sg(u64 x) { return (x & 1) ? -(ll)(x >> 1) : (ll)(x >> 1); }
int main() { static char bi[1 << 22], bo[1 << 22]; setvbuf(stdin, bi, _IOFBF, sizeof bi); setvbuf(stdout, bo, _IOFBF, sizeof bo); u64 x, last = 0, n = 0; int c;
  while ((c = gc()) != EOF) {
    if (c == 'a') { if (!num(x)) return 2; last = x >> 1; printf("%llu", last); for (int z = 0; z < 2;) { if (!num(x)) return 2; if (!x) { z++; fputs(" 0", stdout); } else printf(" %lld", sg(x)); } putchar('\n'); }
    else if (c == 'd') { printf("%llu d", last); for (;;) { if (!num(x)) return 2; printf(" %lld", sg(x)); if (!x) break; } putchar('\n'); }
    else { fprintf(stderr, "unexpected byte %d\n", c); return 3; } n++; }
  fprintf(stderr, "%llu lines\n", n); return 0; }
