// ev GEO.bin LIST: LIST lines "assignment tail units..." ; evaluates every clause of the complete text (geometry, units, tail) under each assignment, prints the number of false clauses
#include <cstdio>
#include <vector>
#include <string>
#include <fstream>
#include <sstream>
#include <iostream>
#include <iterator>
#include <omp.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <fcntl.h>
using namespace std;
int main(int,char**v){ int d=open(v[1],O_RDONLY); struct stat s; fstat(d,&s); const int*G=(const int*)mmap(0,s.st_size,PROT_READ,MAP_SHARED,d,0); size_t n=s.st_size/4; vector<string> L; { ifstream f(v[2]); string l; while(getline(f,l))L.push_back(l); } vector<string> R(L.size());
#pragma omp parallel for schedule(dynamic)
 for(size_t i=0;i<L.size();i++){ stringstream q(L[i]); string a,t; q>>a>>t; vector<int> U; int x; while(q>>x)U.push_back(x); ifstream f(a,ios::binary); vector<char> V((istreambuf_iterator<char>(f)),{}); auto T=[&](int l){return l>0?V.at(l)!=0:V.at(-l)==0;}; size_t k=0,bg=0,bt=0,bu=0,nt=0; bool ok=false; for(size_t j=0;j<n;j++){ if(!G[j]){k++;bg+=!ok;ok=false;} else if(!ok)ok=T(G[j]); } ifstream h(t); string l; while(getline(h,l)){ stringstream z(l); ok=false; while(z>>x&&x)ok|=T(x); nt++; bt+=!ok; } for(int u:U)bu+=!T(u); char b[300]; snprintf(b,300,"%s geometry %zu false %zu | tail %zu false %zu | units %zu false %zu",a.c_str(),k,bg,nt,bt,U.size(),bu); R[i]=b; }
 for(auto&r:R)puts(r.c_str()); }
