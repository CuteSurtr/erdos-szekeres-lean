// lrat_renum: renumber the added clauses of a (trimmed) LRAT proof consecutively from M + 1 (M = number of input clauses).
// Untrusted; the result is checked. usage: lrat_renum IN.lrat OUT.lrat M
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
int main(int argc, char** argv) {
  if (argc != 4) { fprintf(stderr, "usage: lrat_renum IN OUT M\n"); return 1; }
  FILE* f = fopen(argv[1], "r"); FILE* o = fopen(argv[2], "w"); long M = atol(argv[3]);
  if (!f || !o) { perror("open"); return 1; }
  setvbuf(f, nullptr, _IOFBF, 1 << 22); setvbuf(o, nullptr, _IOFBF, 1 << 22);
  unordered_map<long, long> mp; mp.reserve(1 << 20); long next = M;
  auto g = [&](long id) -> long { if (id <= M) return id; auto it = mp.find(id); if (it == mp.end()) { fprintf(stderr, "unknown id %ld\n", id); exit(2); } return it->second; };
  string line; int c; vector<long> v;
  while (true) {
    line.clear(); while ((c = getc_unlocked(f)) != EOF && c != '\n') line.push_back((char)c);
    if (line.empty() && c == EOF) break;
    if (line.empty()) continue;
    char* p = line.data(); char* e; long id = strtol(p, &e, 10); p = e; while (*p == ' ') p++;
    if (*p == 'd') {
      p++; fprintf(o, "%ld d", next);
      while (true) { long x = strtol(p, &e, 10); if (e == p || x == 0) break; p = e; fprintf(o, " %ld", g(x)); if (x > M) mp.erase(x); }
      fprintf(o, " 0\n");
    } else {
      v.clear(); while (true) { long x = strtol(p, &e, 10); if (e == p) break; p = e; v.push_back(x); }
      long nid = ++next; string out = to_string(nid); int z = 0;
      for (long x : v) { out.push_back(' '); if (x == 0) { z++; out += "0"; } else out += to_string(z == 0 ? x : g(x)); }
      out.push_back('\n'); fputs(out.c_str(), o); mp[id] = nid;
    }
    if (c == EOF) break;
  }
  fclose(o); return 0;
}
