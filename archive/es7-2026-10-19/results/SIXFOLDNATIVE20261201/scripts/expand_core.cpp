// Renumber a core proof for the complete formula: core clause k (k <= s) becomes clause positions[k]+1 of the formula,
// derived clause s+j becomes total+j. The result is an LRAT proof for the complete formula.
// usage: expand_core POSITIONS.txt CORE.lrat TOTAL OUT.lrat
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fcntl.h>
#include <stdexcept>
#include <string>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>
#include <vector>

struct Mapped {
    const char* p = nullptr;
    size_t n = 0;
    explicit Mapped(const char* name) {
        int fd = open(name, O_RDONLY);
        struct stat st;
        if (fd < 0 || fstat(fd, &st)) throw std::runtime_error(std::string("cannot open ") + name);
        n = static_cast<size_t>(st.st_size);
        p = static_cast<const char*>(mmap(nullptr, n, PROT_READ, MAP_PRIVATE, fd, 0));
        if (p == MAP_FAILED) throw std::runtime_error("cannot map");
        close(fd);
    }
};

int main(int argc, char** argv) {
    if (argc != 5) { fprintf(stderr, "usage: expand_core POSITIONS CORE TOTAL OUT\n"); return 2; }
    Mapped positions(argv[1]), proof(argv[2]);
    const long total = atol(argv[3]);
    std::vector<long> pos;
    for (const char *q = positions.p, *e = q + positions.n; q < e;) {
        if (*q < '0' || *q > '9') { ++q; continue; }
        long x = 0;
        while (q < e && *q >= '0' && *q <= '9') x = 10 * x + (*q++ - '0');
        if (x >= total || (!pos.empty() && x <= pos.back())) throw std::runtime_error("bad positions");
        pos.push_back(x);
    }
    const long s = static_cast<long>(pos.size());
    auto id = [&](long k) -> long {
        if (k <= 0) throw std::runtime_error("bad clause id");
        return k <= s ? pos[static_cast<size_t>(k - 1)] + 1 : total + (k - s);
    };
    FILE* f = fopen(argv[4], "wb");
    if (!f) throw std::runtime_error("cannot write");
    std::vector<char> out;
    out.reserve(1 << 22);
    auto flush = [&]() { if (fwrite(out.data(), 1, out.size(), f) != out.size()) throw std::runtime_error("write failed"); out.clear(); };
    auto number = [&](long v) {
        char t[24];
        int k = 24;
        unsigned long u = v < 0 ? static_cast<unsigned long>(-v) : static_cast<unsigned long>(v);
        do { t[--k] = static_cast<char>('0' + u % 10); u /= 10; } while (u);
        if (v < 0) t[--k] = '-';
        out.insert(out.end(), t + k, t + 24);
    };
    std::vector<long> v;
    for (const char *q = proof.p, *e = q + proof.n; q < e;) {
        v.clear();
        bool deletion = false;
        while (q < e && *q != '\n') {
            if (*q == ' ') { ++q; continue; }
            if (*q == 'd') { deletion = true; ++q; continue; }
            bool minus = *q == '-';
            if (minus) ++q;
            if (q >= e || *q < '0' || *q > '9') throw std::runtime_error("malformed proof line");
            long x = 0;
            while (q < e && *q >= '0' && *q <= '9') x = 10 * x + (*q++ - '0');
            v.push_back(minus ? -x : x);
        }
        ++q;
        if (v.size() < 2 || v.back()) throw std::runtime_error("unterminated proof line");
        number(id(v[0]));
        if (deletion) {
            out.insert(out.end(), {' ', 'd'});
            for (size_t i = 1; i + 1 < v.size(); ++i) { out.push_back(' '); number(id(v[i])); }
        } else {
            size_t i = 1;
            for (; v[i]; ++i) { out.push_back(' '); number(v[i]); }
            out.insert(out.end(), {' ', '0'});
            for (++i; i + 1 < v.size(); ++i) { out.push_back(' '); number(v[i] > 0 ? id(v[i]) : -id(-v[i])); }
        }
        out.insert(out.end(), {' ', '0', '\n'});
        if (out.size() > (1 << 22) - 65536) flush();
    }
    flush();
    if (fclose(f)) throw std::runtime_error("write failed");
    return 0;
}
