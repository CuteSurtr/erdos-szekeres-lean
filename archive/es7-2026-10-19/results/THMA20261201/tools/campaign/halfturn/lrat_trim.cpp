// lrat_trim: keep only the LRAT steps that the empty clause needs; deletions are recomputed (after the last use).
// Untrusted: the trimmed proof is checked by cake_lpr. usage: lrat_trim IN.lrat OUT.lrat
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <string>
#include <sys/mman.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>
using namespace std;
int main(int argc, char** argv) {
  if (argc != 3) { fprintf(stderr, "usage: lrat_trim IN OUT\n"); return 1; }
  int fd = open(argv[1], O_RDONLY); struct stat st; if (fd < 0 || fstat(fd, &st)) { perror("open"); return 1; }
  size_t N = st.st_size; const char* p = (const char*)mmap(0, N, PROT_READ, MAP_PRIVATE, fd, 0);
  if (p == MAP_FAILED) { perror("mmap"); return 1; }
  madvise((void*)p, N, MADV_SEQUENTIAL);
  vector<size_t> off;            // off[id] = line offset + 1 (0 = not an added clause)
  long empty = -1; size_t i = 0; long added = 0;
  while (i < N) {
    size_t s = i; long id = 0; while (i < N && p[i] >= '0' && p[i] <= '9') id = id * 10 + (p[i++] - '0');
    size_t e = (const char*)memchr(p + i, '\n', N - i) ? (const char*)memchr(p + i, '\n', N - i) - p : N;
    if (i < N && p[i] == ' ' && i + 1 < N && p[i + 1] == 'd') { i = e + 1; continue; }
    if (id >= (long)off.size()) off.resize(id + id / 2 + 1024, 0);
    off[id] = s + 1; added++;
    size_t j = i; while (j < e && p[j] == ' ') j++;
    if (j < e && p[j] == '0' && (j + 1 == e || p[j + 1] == ' ')) { empty = id; break; }
    i = e + 1;
  }
  if (empty < 0) { fprintf(stderr, "no empty clause\n"); return 2; }
  vector<unsigned char> need(off.size(), 0); vector<int> last(off.size(), 0);   // last[id] = last needing step
  need[empty] = 1; long kept = 0;
  auto hints = [&](long id, auto&& f) {
    size_t j = off[id] - 1; size_t e = (const char*)memchr(p + j, '\n', N - j) ? (const char*)memchr(p + j, '\n', N - j) - p : N;
    int zeros = 0; bool first = true;
    while (j < e) {
      while (j < e && p[j] == ' ') j++;
      if (j >= e) break;
      bool neg = false; if (p[j] == '-') { neg = true; j++; }
      long v = 0; while (j < e && p[j] >= '0' && p[j] <= '9') v = v * 10 + (p[j++] - '0');
      if (first) { first = false; continue; }
      if (v == 0) { if (++zeros == 2) break; continue; }
      if (zeros == 1) f(v);
      (void)neg;
    }
  };
  for (long id = empty; id > 0; id--) {
    if (id >= (long)need.size() || !need[id] || !off[id]) continue;
    kept++;
    hints(id, [&](long h) { if (h >= (long)need.size()) { need.resize(h + 1024, 0); last.resize(h + 1024, 0); off.resize(h + 1024, 0); }
      if (!need[h]) need[h] = 1; if (last[h] == 0) last[h] = (int)id; });
  }
  FILE* out = fopen(argv[2], "w"); if (!out) { perror("out"); return 1; }
  static char buf[1 << 22]; setvbuf(out, buf, _IOFBF, sizeof buf);
  // ids that die at step id
  for (long id = 1; id <= empty; id++) {
    if (!need[id] || !off[id]) continue;
    size_t j = off[id] - 1; size_t e = (const char*)memchr(p + j, '\n', N - j) ? (const char*)memchr(p + j, '\n', N - j) - p : N;
    fwrite(p + j, 1, e - j, out); fputc('\n', out);
    if (id == empty) break;
    bool any = false;
    hints(id, [&](long h) { if (last[h] == (int)id) { if (!any) { fprintf(out, "%ld d", id); any = true; } fprintf(out, " %ld", h); last[h] = -1; } });
    if (any) fprintf(out, " 0\n");
  }
  fclose(out);
  fprintf(stderr, "added %ld kept %ld\n", added, kept);
  return 0;
}
