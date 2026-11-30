// Restrict a trimmed LRAT derivation to the input clauses named in its hints and renumber it densely.
// Same output, byte for byte, as select_lrat_core.py (which is kept as the reference), but faster.
// usage: select_core FORMULA.cnf TRIMMED.lrat OUTDIR   -> OUTDIR/core.cnf, OUTDIR/core.lrat, OUTDIR/positions.txt
#include <cstdint>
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
    explicit Mapped(const std::string& name) {
        int fd = open(name.c_str(), O_RDONLY);
        struct stat st;
        if (fd < 0 || fstat(fd, &st)) throw std::runtime_error("cannot open " + name);
        n = static_cast<size_t>(st.st_size);
        if (n) {
            p = static_cast<const char*>(mmap(nullptr, n, PROT_READ, MAP_PRIVATE, fd, 0));
            if (p == MAP_FAILED) throw std::runtime_error("cannot map " + name);
        }
        close(fd);
    }
    ~Mapped() { if (n) munmap(const_cast<char*>(p), n); }
};

struct Out {
    FILE* f;
    std::vector<char> buf;
    explicit Out(const std::string& name) : f(fopen(name.c_str(), "wb")) {
        if (!f) throw std::runtime_error("cannot write " + name);
        buf.reserve(1 << 22);
    }
    void flush() {
        if (fwrite(buf.data(), 1, buf.size(), f) != buf.size()) throw std::runtime_error("write failed");
        buf.clear();
    }
    void raw(const char* s, size_t k) {
        if (buf.size() + k > (1 << 22) - 64) flush();
        if (k > (1 << 22) - 64) { if (fwrite(s, 1, k, f) != k) throw std::runtime_error("write failed"); return; }
        buf.insert(buf.end(), s, s + k);
    }
    void number(long v) {
        char t[24];
        int k = 24;
        unsigned long u = v < 0 ? static_cast<unsigned long>(-v) : static_cast<unsigned long>(v);
        do { t[--k] = static_cast<char>('0' + u % 10); u /= 10; } while (u);
        if (v < 0) t[--k] = '-';
        raw(t + k, static_cast<size_t>(24 - k));
    }
    ~Out() { flush(); fclose(f); }
};

// Reads one line into v. Returns 0 at the end of the file, 1 for an addition, 2 for a deletion, 3 for an empty or comment line.
static int parse_line(const char*& q, const char* end, std::vector<long>& v) {
    v.clear();
    if (q >= end) return 0;
    int kind = 1, field = 0;
    while (q < end && *q != '\n') {
        if (*q == ' ' || *q == '\r' || *q == '\t') { ++q; continue; }
        if (*q == 'c' && field == 0) { kind = 3; while (q < end && *q != '\n') ++q; break; }
        if (*q == 'd' && field == 1) { kind = 2; ++q; ++field; continue; }
        bool minus = false;
        if (*q == '-') { minus = true; ++q; }
        if (q >= end || *q < '0' || *q > '9') throw std::runtime_error("malformed LRAT line");
        long x = 0;
        while (q < end && *q >= '0' && *q <= '9') x = 10 * x + (*q++ - '0');
        v.push_back(minus ? -x : x);
        ++field;
    }
    if (q < end) ++q;
    if (v.empty() && kind != 3) kind = 3;
    return kind;
}

int main(int argc, char** argv) {
    if (argc != 4) { fprintf(stderr, "usage: select_core FORMULA TRIMMED OUTDIR\n"); return 2; }
    Mapped formula(argv[1]), proof(argv[2]);
    const std::string dir = std::string(argv[3]) + "/";
    const char* fend = formula.p + formula.n;
    const char* q = formula.p;
    while (q < fend && strncmp(q, "p cnf ", 6)) { while (q < fend && *q != '\n') ++q; ++q; }
    if (q >= fend) throw std::runtime_error("no DIMACS header");
    char* next = nullptr;
    const long variables = strtol(q + 6, &next, 10);
    const long total = strtol(next, &next, 10);
    std::vector<char> used(static_cast<size_t>(total) + 1);
    std::vector<uint32_t> mapping;
    std::vector<long> additions, v;
    const char* r = proof.p;
    const char* rend = proof.p + proof.n;
    size_t count = 0;
    auto zero = [&]() { size_t i = 1; while (i < v.size() && v[i]) ++i; return i; };
    for (int kind; (kind = parse_line(r, rend, v));) {
        if (kind != 1) continue;
        const size_t split = zero();
        if (split >= v.size() || v.back()) throw std::runtime_error("unterminated LRAT addition");
        for (size_t i = split + 1; i + 1 < v.size(); ++i) {
            const long a = labs(v[i]);
            if (a > 0 && a <= total && !used[static_cast<size_t>(a)]) { used[static_cast<size_t>(a)] = 1; ++count; }
        }
        additions.push_back(v[0]);
    }
    long largest = total;
    for (long a : additions) { if (a <= total) throw std::runtime_error("derived clause id inside the formula"); if (a > largest) largest = a; }
    mapping.assign(static_cast<size_t>(largest) + 1, 0);
    uint32_t id = 0;
    {
        Out positions(dir + "positions.txt");
        for (long i = 1; i <= total; ++i) if (used[static_cast<size_t>(i)]) {
            if (id) positions.raw(" ", 1);
            positions.number(i - 1);
            mapping[static_cast<size_t>(i)] = ++id;
        }
    }
    for (long a : additions) {
        if (mapping[static_cast<size_t>(a)]) throw std::runtime_error("duplicate derived clause id");
        mapping[static_cast<size_t>(a)] = ++id;
    }
    {
        Out core(dir + "core.cnf");
        core.raw("p cnf ", 6); core.number(variables); core.raw(" ", 1); core.number(static_cast<long>(count)); core.raw("\n", 1);
        long i = 0;
        for (const char* s = formula.p; s < fend;) {
            const char* e = static_cast<const char*>(memchr(s, '\n', static_cast<size_t>(fend - s)));
            e = e ? e + 1 : fend;
            if (*s != 'p' && *s != 'c' && *s != '\n') {
                ++i;
                if (i <= total && used[static_cast<size_t>(i)]) core.raw(s, static_cast<size_t>(e - s));
            }
            s = e;
        }
        if (i != total) throw std::runtime_error("clause count differs from the header");
    }
    {
        Out out(dir + "core.lrat");
        long last = static_cast<long>(count);
        r = proof.p;
        for (int kind; (kind = parse_line(r, rend, v));) {
            if (kind == 3) continue;
            if (kind == 2) {
                bool any = false;
                for (size_t i = 1; i < v.size(); ++i) {
                    const long k = v[i];
                    if (k <= 0 || k > largest || !mapping[static_cast<size_t>(k)]) continue;
                    if (!any) { out.number(last); out.raw(" d", 2); any = true; }
                    out.raw(" ", 1); out.number(mapping[static_cast<size_t>(k)]);
                }
                if (any) out.raw(" 0\n", 3);
                continue;
            }
            const size_t split = zero();
            last = mapping[static_cast<size_t>(v[0])];
            out.number(last);
            for (size_t i = 1; i <= split; ++i) { out.raw(" ", 1); out.number(v[i]); }
            for (size_t i = split + 1; i + 1 < v.size(); ++i) {
                const long k = labs(v[i]);
                if (k > largest || !mapping[static_cast<size_t>(k)]) throw std::runtime_error("hint to an unknown clause");
                out.raw(" ", 1); out.number(v[i] > 0 ? static_cast<long>(mapping[static_cast<size_t>(k)]) : -static_cast<long>(mapping[static_cast<size_t>(k)]));
            }
            out.raw(" 0\n", 3);
        }
    }
    printf("%zu %zu\n", count, additions.size());
    return 0;
}
