// Recover candidate descriptors. Only a complete subsequent native rendering can bind a file.
#include <algorithm>
#include <array>
#include <charconv>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <string_view>
#include <vector>

static void check(bool ok, const char* what) {
    if (!ok) throw std::runtime_error(what);
}

class Input {
    std::FILE* f;
    std::array<char, 32768> buf;
public:
    explicit Input(const char* path) : f(std::fopen(path, "rb")) { check(f, "cannot open CNF"); }
    ~Input() { std::fclose(f); }
    std::string_view line() {
        check(std::fgets(buf.data(), buf.size(), f), "unexpected EOF in CNF");
        size_t n = std::strlen(buf.data());
        check(n && buf[n-1] == '\n', "unterminated, overlong or nontext line");
        return std::string_view(buf.data(), n-1);
    }
    void end() { check(std::fgetc(f) == EOF && !std::ferror(f), "trailing CNF bytes or I/O error"); }
};

static int number(std::string_view& s) {
    int v;
    auto res = std::from_chars(s.data(), s.data()+s.size(), v);
    check(res.ec == std::errc{}, "expected integer");
    s.remove_prefix(res.ptr-s.data());
    if (!s.empty()) {
        check(s.front() == ' ', "expected token delimiter");
        s.remove_prefix(1);
    }
    return v;
}

using Record = std::array<uint8_t, 6>;

static Record descriptor(std::string_view s, const std::vector<Record>& lookup, int nv) {
    std::array<int, 12> lits{};
    size_t n = 0;
    while (!s.empty()) {
        check(n < lits.size(), "overlong lazy clause");
        int v = number(s);
        check(-nv <= v && v <= nv && (v != 0 || s.empty()), "invalid lazy literal");
        lits[n++] = v;
    }
    check((n == 12 || n == 10 || n == 9) && lits[n-1] == 0, "lazy clause arity or terminator");
    Record r{};
    for (size_t i = 0; i < 4; ++i) {
        check(-56 <= lits[i] && lits[i] <= -1, "invalid lazy selector");
        r[i+2] = static_cast<uint8_t>(-lits[i]-1);
        for (size_t j = 0; j < i; ++j) check(lits[i] != lits[j], "repeated lazy selector");
    }
    if (n != 12) {
        check(lits[4] < 0, "expected negative chain literal");
        const auto& entry = lookup.at(-lits[4]);
        check(entry[0] && std::equal(r.begin()+2, r.begin()+5, entry.begin()+2), "invalid chain atom");
        r[0] = entry[0];
        r[1] = entry[1];
    }
    return r;
}

static void word(std::ostream& o, uint32_t n) {
    for (int j = 0; j < 4; ++j) o.put(static_cast<char>((n >> (8*j)) & 255));
}

int main(int argc, char** argv) try {
    check(argc == 7, "usage: extract LAYOUT CHAIN_MAP CNF DEPTH OUT_DESC EXPECTED_ROW_PREFIX");
    std::ifstream layout(argv[1]), table(argv[2]);
    int nv, pre, counter, maxrows;
    std::string firstCounter, finalUnit, extra;
    check(bool(layout >> nv >> pre >> counter >> maxrows) && counter > 0 && pre > 0, "layout");
    std::getline(layout, extra);
    check(std::getline(layout, firstCounter) && std::getline(layout, finalUnit) &&
          !std::getline(layout, extra), "counter layout");
    check(nv > 0 && nv < 1000000 && maxrows >= 0 && maxrows < 100000, "layout bounds");
    std::vector<Record> lookup(nv+1);
    int v, tag, k, a, b, c;
    while (table >> v >> tag >> k >> a >> b >> c) {
        check(v > 0 && v <= nv && (tag == 1 || tag == 2) && k >= 3 && k <= 6 &&
              a >= 0 && a < 56 && b >= 0 && b < 56 && c >= 0 && c < 56 && !lookup[v][0],
              "chain map");
        lookup[v] = {uint8_t(tag), uint8_t(k), uint8_t(a), uint8_t(b), uint8_t(c), 0};
    }
    check(table.eof(), "chain map parse error");
    Input in(argv[3]);
    auto header = in.line();
    check(header.starts_with("p cnf "), "DIMACS header");
    header.remove_prefix(6);
    check(number(header) == nv, "variable count");
    const int clauses = number(header);
    const int depth = std::stoi(argv[4]);
    check(header.empty() && clauses > 0 && depth >= 0 && depth <= 56 &&
          clauses >= pre+depth+counter+1, "clause count");
    for (int i = 0; i < pre+depth; ++i) in.line();
    int rows = 0;
    while (in.line() != firstCounter) {
        check(++rows <= maxrows, "counter sentinel absent before row limit");
    }
    check(rows == std::stoi(argv[6]), "row prefix differs from inventory");
    for (int i = 1; i < counter; ++i) in.line();
    int left = clauses - (pre+depth+rows+counter+1);
    check(left >= 0, "header underflow");
    std::ofstream out(argv[5], std::ios::binary);
    out.exceptions(std::ios::failbit | std::ios::badbit);
    out.write("N857", 4);
    word(out, rows);
    word(out, 0);
    uint32_t packets = 0, sig = 0;
    while (left > 0) {
        auto r = descriptor(in.line(), lookup, nv);
        int width = r[0] == 0 ? 8 : 1;
        check(left >= width, "partial signotope packet in declared lazy block");
        for (int i = 1; i < width; ++i) {
            auto line = in.line();
            check(line.ends_with(" 0"), "unterminated signotope clause");
        }
        out.write(reinterpret_cast<const char*>(r.data()), r.size());
        ++packets;
        sig += width == 8;
        left -= width;
    }
    check(in.line() == finalUnit, "wrong final counter unit");
    in.end();
    out.seekp(8);
    word(out, packets);
    out.close();
    std::cout << rows << ' ' << clauses << ' ' << sig << ' ' << packets-sig << '\n';
    return 0;
} catch (const std::exception& e) {
    std::cerr << e.what() << '\n';
    return 1;
}
