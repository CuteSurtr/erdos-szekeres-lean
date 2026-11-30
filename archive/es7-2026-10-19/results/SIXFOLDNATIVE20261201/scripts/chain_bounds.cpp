// Produce upper bounds on increasing convex and concave chains with common endpoints.
#include <algorithm>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

static int rank3(int i, int j, int k) {
    return k * (k - 1) * (k - 2) / 6 + j * (j - 1) / 2 + i;
}

int main(int argc, char **argv) {
    if (argc != 5) return 2;
    int n = std::stoi(argv[1]);
    if (n < 3 || n > 128) return 2;
    std::ifstream source(argv[2]); std::string data; source >> data;
    int triples = rank3(0, 1, n);
    if (data.size() != static_cast<size_t>((triples + 3) / 4)) return 3;
    const std::string digits = "0123456789abcdef";
    std::vector<unsigned char> positive(triples), high(2 * triples), ends(2 * n * n);
    for (int r = 0; r < triples; ++r) {
        auto value = digits.find(data[r / 4]);
        if (value == digits.npos) return 3;
        positive[r] = (value >> (r % 4)) & 1;
    }
    // high[2*rank(h,i,j)+s] concerns chains with h<i<j ending in i,j.
    // For i=h the two-point chain is handled directly.
    int bound = 0;
    for (int h = 0; h < n; ++h) {
        for (int j = h + 1; j < n; ++j) {
            int endpoint[2] = {2, 2};
            for (int i = h + 1; i < j; ++i) {
                const int dest = 2 * rank3(h, i, j);
                high[dest + positive[rank3(h, i, j)]] = 3;
                for (int k = h + 1; k < i; ++k) {
                    const int side = positive[rank3(k, i, j)];
                    int previous = high[2 * rank3(h, k, i) + side];
                    if (previous > 0 && previous + 1 > high[dest + side])
                        high[dest + side] = static_cast<unsigned char>(previous + 1);
                }
                for (int side = 0; side < 2; ++side)
                    endpoint[side] = std::max(endpoint[side], static_cast<int>(high[dest + side]));
            }
            for (int s = 0; s < 2; ++s)
                ends[2 * (h * n + j) + s] = static_cast<unsigned char>(endpoint[s]);
            bound = std::max(bound, endpoint[0] + endpoint[1] - 2);
        }
    }
    auto write = [&](const char *path, const std::vector<unsigned char> &xs) {
        std::ofstream output(path, std::ios::binary);
        for (auto value : xs) {
            if (value >= digits.size()) throw std::runtime_error("Chain height too large for the format");
            output.put(digits[value]);
        }
        if (!output.good()) throw std::runtime_error("Could not store heights");
    };
    write(argv[3], high); write(argv[4], ends); std::cout << bound << '\n';
}
