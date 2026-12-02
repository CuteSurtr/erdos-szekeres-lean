/* lrat_used N_FULL < full.lrat : the numbers (0-based positions, increasing, one per line) of the clauses of the full formula that the proof cites as hints */
#include <stdio.h>
#include <stdlib.h>
int main(int ac, char **av) {
  long N = ac == 2 ? atol(av[1]) : 0, v; int c; if (N < 1) return 2; char *u = calloc(N + 1, 1);
  for (;;) { /* one line: id [d] numbers 0 [numbers 0] */
    int zeros = 0, del = 0, first = 1; c = getchar(); if (c == EOF) break;
    while (c != '\n' && c != EOF) {
      if (c == ' ' || c == '\t' || c == '\r') { c = getchar(); continue; }
      if (c == 'd') { del = 1; c = getchar(); continue; }
      if (c == '-') c = getchar(); if (c < '0' || c > '9') { fprintf(stderr, "bad character\n"); return 2; }
      v = 0; while (c >= '0' && c <= '9') { v = v * 10 + c - '0'; c = getchar(); }
      if (first) { first = 0; continue; }
      if (!v) zeros++; else if (!del && zeros == 1 && v <= N) u[v] = 1;
    }
  }
  for (v = 1; v <= N; v++) if (u[v]) printf("%ld\n", v - 1);
  return 0;
}
