// sub CNF LRAT OUT.cnf OUT.lrat OUT.idx: keep the LRAT steps that the empty clause needs and the formula clauses that these steps use; both renumbered
// (formula clauses 1..m', steps m'+1..); deletions recomputed after the last use; OUT.idx lists the line numbers (1-based clause numbers) of the kept clauses.
// Untrusted: the result is checked (lrats), and that OUT.cnf consists of clauses of CNF is checked separately (second.py).
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <string>
#include <vector>
#include <sys/mman.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>
using namespace std;
typedef long long ll;
static const char* mapf(const char* p, size_t& n) { int fd = open(p, O_RDONLY); struct stat st; if (fd < 0 || fstat(fd, &st)) { perror(p); exit(1); } n = st.st_size; const char* q = (const char*)mmap(0, n, PROT_READ, MAP_PRIVATE, fd, 0); if (q == MAP_FAILED) { perror("mmap"); exit(1); } return q; }
int main(int argc, char** argv) {
  if (argc != 6) return 1;
  size_t N, C; const char* c = mapf(argv[1], C); const char* p = mapf(argv[2], N);
  long nv, nc; if (sscanf(c, "p cnf %ld %ld", &nv, &nc) != 2) return 1;
  struct Step { ll id; size_t off; }; vector<Step> st; vector<int> pos;   // pos[id - nc] = index in st + 1
  size_t i = 0; bool empty = false;
  while (i < N && !empty) {
    const char* e = (const char*)memchr(p + i, '\n', N - i); size_t en = e ? e - p : N;
    ll id = 0; size_t j = i; while (p[j] >= '0' && p[j] <= '9') id = id * 10 + (p[j++] - '0');
    if (p[j] == ' ' && p[j + 1] == 'd') { i = en + 1; continue; }
    st.push_back({id, j}); if ((size_t)(id - nc) >= pos.size()) pos.resize((id - nc) * 3 / 2 + 1024, 0); pos[id - nc] = st.size();
    size_t k = j; while (p[k] == ' ') k++; if (p[k] == '0' && p[k + 1] == ' ') empty = true;
    i = en + 1;
  }
  if (!empty) { fprintf(stderr, "no empty clause\n"); return 1; }
  vector<char> need(st.size(), 0), used(nc + 1, 0); need.back() = 1; vector<ll> lastStep(st.size(), -1), lastForm(nc + 1, -1);
  auto nums = [&](size_t off, vector<ll>& lits, vector<ll>& hints) { lits.clear(); hints.clear(); vector<ll>* v = &lits; size_t k = off;
    for (int z = 0; z < 2;) { while (p[k] == ' ') k++; bool neg = p[k] == '-'; if (neg) k++; ll x = 0; while (p[k] >= '0' && p[k] <= '9') x = x * 10 + (p[k++] - '0'); if (!x) { z++; v = &hints; } else v->push_back(neg ? -x : x); } };
  vector<ll> L, H; ll kept = 0, hints = 0;
  for (ll s = (ll)st.size() - 1; s >= 0; s--) if (need[s]) { kept++; nums(st[s].off, L, H); hints += H.size();
    for (ll h : H) { if (h < 0) { fprintf(stderr, "RAT hint\n"); return 1; } if (h <= nc) { used[h] = 1; if (lastForm[h] < 0) lastForm[h] = s; } else { ll t = pos[h - nc] - 1; if (t < 0 || t >= s) { fprintf(stderr, "bad hint\n"); return 1; } need[t] = 1; if (lastStep[t] < 0) lastStep[t] = s; } } }
  vector<ll> newF(nc + 1, 0); ll m = 0; FILE* ix = fopen(argv[5], "w"); for (ll h = 1; h <= nc; h++) if (used[h]) { newF[h] = ++m; fprintf(ix, "%lld\n", h); } fclose(ix);
  FILE* o = fopen(argv[3], "w"); setvbuf(o, nullptr, _IOFBF, 1 << 22); fprintf(o, "p cnf %ld %lld\n", nv, m);
  const char* q = (const char*)memchr(c, '\n', C) + 1; ll h = 0; while (q < c + C) { const char* e = (const char*)memchr(q, '\n', c + C - q); if (!e) e = c + C; h++; if (h <= nc && used[h]) { fwrite(q, 1, e - q, o); fputc('\n', o); } q = e + 1; }
  if (h != nc) { fprintf(stderr, "clause count %lld differs from header %ld\n", h, nc); return 1; } if (fclose(o)) return 1;
  vector<ll> newS(st.size(), 0); ll k = m; vector<vector<ll>> del(0);
  // clauses to delete after a step, grouped by step
  vector<ll> headD(st.size(), 0); vector<pair<ll, ll>> dl; dl.reserve(kept);
  for (size_t s = 0; s < st.size(); s++) if (need[s]) newS[s] = ++k;
  vector<vector<ll>>* D = nullptr; (void)D;
  for (ll f = 1; f <= nc; f++) if (used[f]) dl.push_back({lastForm[f], newF[f]});
  for (size_t s = 0; s < st.size(); s++) if (need[s] && lastStep[s] >= 0) dl.push_back({lastStep[s], newS[s]});
  // counting sort by step
  vector<ll> cnt(st.size() + 1, 0); for (auto& x : dl) cnt[x.first + 1]++; for (size_t s = 0; s < st.size(); s++) cnt[s + 1] += cnt[s]; vector<ll> ord(dl.size()); { vector<ll> at(cnt.begin(), cnt.end() - 1); for (auto& x : dl) ord[at[x.first]++] = x.second; }
  FILE* r = fopen(argv[4], "w"); setvbuf(r, nullptr, _IOFBF, 1 << 22);
  for (size_t s = 0; s < st.size(); s++) if (need[s]) { nums(st[s].off, L, H); fprintf(r, "%lld", newS[s]); for (ll x : L) fprintf(r, " %lld", x); fputs(" 0", r); for (ll x : H) fprintf(r, " %lld", x <= nc ? newF[x] : newS[pos[x - nc] - 1]); fputs(" 0\n", r);
    if (cnt[s + 1] > cnt[s] && s + 1 < st.size()) { fprintf(r, "%lld d", newS[s]); for (ll t = cnt[s]; t < cnt[s + 1]; t++) fprintf(r, " %lld", ord[t]); fputs(" 0\n", r); } }
  if (fclose(r)) return 1; printf("{\"steps\": %zu, \"kept\": %lld, \"hints\": %lld, \"clauses\": %ld, \"used\": %lld}\n", st.size(), kept, hints, nc, m); return 0;
}
