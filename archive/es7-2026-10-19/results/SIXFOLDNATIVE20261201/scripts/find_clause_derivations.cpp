// Find short clause derivations for the reflected A formula in the original B formula.
#include <algorithm>
#include <array>
#include <charconv>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>

using Clause = std::array<int, 6>;
struct HashClause {
    std::size_t operator()(const Clause& c) const {
        std::size_t h = 5381;
        for (int lit : c) h = (h * 16777619U) ^ static_cast<unsigned>(lit);
        return h;
    }
};

static Clause parse(const std::string& line) {
    Clause c{};
    size_t n = 0;
    const char* pos = line.data();
    const char* end = pos + line.size();
    while (pos < end) {
        while (pos < end && *pos == ' ') ++pos;
        int v = 0;
        auto [after, err] = std::from_chars(pos, end, v);
        if (err != std::errc()) throw std::runtime_error("Malformed input");
        pos = after;
        if (!v) return c;
        if (n+1 >= c.size()) throw std::runtime_error("Clause too long");
        c[n++] = v;
    }
    throw std::runtime_error("Unterminated clause");
}
static void canonical(Clause& c) {
    auto end = std::find(c.begin(),c.end(),0);
    std::sort(c.begin(),end);
    auto last = std::unique(c.begin(),end);
    std::fill(last,c.end(),0);
}

int main(int argc, char** argv) {
    if (argc != 5) return 2;
    std::ifstream a(argv[1]),b(argv[2]),permutation(argv[3]);
    std::ofstream output(argv[4]);
    if (!a || !b || !permutation || !output) throw std::runtime_error("Input or output unavailable");
    std::vector<int> map(1), units(78060);
    int v;
    while (permutation>>v) map.push_back(v);
    if (map.size()!=78060) throw std::runtime_error("Wrong variable count");
    std::string line;
    std::getline(b,line);
    if(line!="p cnf 78059 2387083") throw std::runtime_error("Unexpected B base");
    std::vector<Clause> base(1);
    base.reserve(2387084);
    while (std::getline(b,line)) {
        auto c=parse(line);
        const int id=static_cast<int>(base.size());
        if (c[1]==0) {
            auto& u=units.at(std::abs(c[0]));
            if (u && (u>0)!=(c[0]>0)) throw std::runtime_error("Contradictory units");
            u=c[0]>0?id:-id;
        }
        base.push_back(c);
    }
    auto fact=[&](int lit) {int u=units.at(std::abs(lit));return lit>0?u:-u;};
    std::unordered_map<Clause,int,HashClause> normalized;
    normalized.reserve(base.size());
    for (size_t index=1;index<base.size();++index) {
        Clause reduced{};
        size_t n=0;
        bool known=false;
        for(int x:base[index]) {
            if(!x) break;
            if(fact(x)>0) {known=true;break;}
            if(!fact(x)) reduced[n++]=x;
        }
        if(!known) {
            canonical(reduced);
            normalized.emplace(reduced,static_cast<int>(index));
        }
    }
    auto find_subclause=[&](Clause c) {
        canonical(c);
        auto direct=normalized.find(c);
        if(direct!=normalized.end()) return direct->second;
        const unsigned n=std::find(c.begin(),c.end(),0)-c.begin();
        if(n==0) return 0;
        for(unsigned bits=(1U<<n)-2;bits>0;--bits) {
            Clause sub{};unsigned i=0;
            for(unsigned j=0;j<n;++j) if((bits>>j)&1) sub[i++]=c[j];
            auto it=normalized.find(sub);
            if(it!=normalized.end()) return it->second;
        }
        return 0;
    };
    long totals[4]={};
    int failures=0,count=0;
    std::getline(a,line);
    if(line!="p cnf 78059 2387083") throw std::runtime_error("Unexpected A base");
    while(std::getline(a,line)) {
        ++count;
        Clause c=parse(line);
        int id=0,order=0,kind=0;
        for (int& lit:c) {
            if(!lit) break;
            lit=lit>0?map.at(lit):-map.at(-lit);
            if(fact(lit)>0) id=fact(lit);
        }
        canonical(c);
        if(!id) {
            kind=1;
            for(int lit:c) {
                if(!lit) break;
                if(std::find(c.begin(),c.end(),-lit)!=c.end()) {id=-1;break;}
            }
        }
        if(!id) {kind=2;id=find_subclause(c);}
        if(!id) {
            kind=3;
            for(int j=1;j<=240&&!id;++j) {
                int missing=0,remain=0;
                for(int lit:base[j]) {
                    if(!lit) break;
                    if(std::find(c.begin(),c.end(),lit)==c.end()) {++missing;remain=lit;}
                }
                if(missing!=1) continue;
                Clause extended=c;
                auto last=std::find(extended.begin(),extended.end(),0);
                if(last+1>=extended.end()) throw std::runtime_error("Extended clause too long");
                *last=-remain;
                id=find_subclause(extended);
                if(id) order=j;
            }
        }
        if(id) ++totals[kind];
        else if(++failures<=8) {std::cerr<<"Unmatched A row "<<count<<" mapped:";for(int lit:c) if(lit) std::cerr<<" "<<lit;std::cerr<<"\n";}
        output<<id<<' '<<order<<'\n';
    }
    std::cout<<"A rows "<<count<<" B rows "<<base.size()-1<<" original units "<<totals[0]<<" tautologies "<<totals[1]
             <<" original clauses modulo units "<<totals[2]<<" with one transitivity step "<<totals[3]<<" unmatched "<<failures<<"\n";
    output.flush();
    return failures || count!=2387083 || base.size()!=2387084 || !output.good();
}

