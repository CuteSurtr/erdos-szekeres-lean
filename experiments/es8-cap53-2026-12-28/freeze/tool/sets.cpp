// sets pack TEXT OUT.bin            : clauses of TEXT as int32, 0 ends a clause, literal order kept (input of the solver)
// sets sort OUT.srt FILE...         : FILE = text (.txt/.cl) or .bin; sorted literals, padded to 11, sorted, duplicates removed; prints numbers
// sets order GEO.txt TAIL.txt SET OUT: the geometry clauses of SET, in the order of SET, each written exactly as in GEO.txt; exit 1 if one is not there
// sets cmp A.srt B.srt              : are the two sets equal? prints |A\B|, |B\A| and examples
// sets sub GEO.srt TAIL.txt CNF [unit...] : every clause of the DIMACS file CNF is in GEO.srt, in TAIL.txt or one of the listed units; prints counts, exit 0 only then. Header count, literal range and 0 at every line end are checked.
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <array>
#include <unordered_map>
#include <vector>
#include <string>
#include <algorithm>
#include <parallel/algorithm>
#include <sys/mman.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>
using namespace std; const int W=11; typedef array<int,W> R;
struct M{const char*p;size_t n;M(const char*f){int d=open(f,O_RDONLY);struct stat s;if(d<0||fstat(d,&s)){perror(f);exit(2);}n=s.st_size;p=n?(const char*)mmap(0,n,PROT_READ,MAP_SHARED,d,0):"";close(d);}};
[[noreturn]] void die(const char*m){fprintf(stderr,"%s\n",m);exit(2);}
template<class G>void text(const char*p,const char*e,G g){ vector<int> c; while(p<e){ c.clear(); for(;;){ bool m=*p=='-'; if(m)p++; if(p>=e||*p<'0'||*p>'9')die("bad character"); long x=0; while(p<e&&*p>='0'&&*p<='9'){x=x*10+*p++-'0';if(x>2000000000)die("big number");} if(!x){ if(m||p>=e||*p!='\n')die("0 not at line end"); p++; break;} if(p>=e||*p!=' ')die("bad separator"); p++; c.push_back(m?-x:x);} g(c);} }
R norm(vector<int> c){ sort(c.begin(),c.end()); c.erase(unique(c.begin(),c.end()),c.end()); if(c.size()>W||c.empty())die("clause length"); for(int l:c)if(l>0&&binary_search(c.begin(),c.end(),-l))die("tautology"); R r; r.fill(0); copy(c.begin(),c.end(),r.begin()); return r; }
int main(int n,char**v){ if(n<4)die("usage"); string a=v[1];
 if(a=="pack"){ M m(v[2]); FILE*f=fopen(v[3],"w"); size_t k=0; text(m.p,m.p+m.n,[&](vector<int>&c){c.push_back(0);fwrite(c.data(),4,c.size(),f);k++;}); fclose(f); printf("packed %zu clauses\n",k); return 0; }
 if(a=="order"){ if(n<6)die("usage"); M g(v[2]),h(v[3]),m(v[4]); struct H{size_t operator()(const R&r)const{size_t x=1469598103934665603ull;for(int l:r)x=(x^(unsigned)l)*1099511628211ull;return x;}}; unordered_map<R,int,H> I; vector<vector<int>> O; size_t t=0,x=0; auto srt=[](vector<int> c){sort(c.begin(),c.end());return c;}; vector<vector<int>> T; text(h.p,h.p+h.n,[&](vector<int>&c){T.push_back(srt(c));}); sort(T.begin(),T.end());
  text(m.p,m.p+m.n,[&](vector<int>&c){ t++; if(binary_search(T.begin(),T.end(),srt(c))){x++;return;} if(I.emplace(norm(c),(int)O.size()).second)O.push_back({}); });
  text(g.p,g.p+g.n,[&](vector<int>&c){ if(c.size()>W)return; auto i=I.find(norm(c)); if(i!=I.end()&&O[i->second].empty())O[i->second]=c; }); size_t miss=0; for(auto&c:O)miss+=c.empty(); FILE*f=fopen(v[5],"w"); for(auto&c:O)if(!c.empty()){for(int l:c)fprintf(f,"%d ",l);fputs("0\n",f);} fclose(f); printf("read %zu, tail clauses left out %zu, different geometry clauses %zu, not in the frozen geometry %zu\n",t,x,O.size(),miss); return miss?1:0; }
 if(a=="sort"){ vector<R> A; for(int i=3;i<n;i++){ string s=v[i]; M m(v[i]); size_t k=A.size(); if(s.size()>4&&s.substr(s.size()-4)==".bin"){ const int*p=(const int*)m.p,*e=p+m.n/4; vector<int> c; while(p<e){ if(*p)c.push_back(*p);else{A.push_back(norm(c));c.clear();} p++; } if(!c.empty())die("open clause"); } else text(m.p,m.p+m.n,[&](vector<int>&c){A.push_back(norm(c));}); printf("%s: %zu clauses\n",v[i],A.size()-k);} size_t t=A.size(); __gnu_parallel::sort(A.begin(),A.end(),__gnu_parallel::quicksort_tag()); A.erase(unique(A.begin(),A.end()),A.end()); FILE*f=fopen(v[2],"w"); fwrite(A.data(),sizeof(R),A.size(),f); fclose(f); printf("total %zu, different %zu, repeated %zu\n",t,A.size(),t-A.size()); return 0; }
 if(a=="cmp"){ M x(v[2]),y(v[3]); const R*p=(const R*)x.p,*pe=p+x.n/sizeof(R),*q=(const R*)y.p,*qe=q+y.n/sizeof(R); size_t o[2]={0,0}; auto show=[&](const R&r,int k){ if(o[k]++<3){printf("only in %d:",k+1);for(int l:r)if(l)printf(" %d",l);puts("");} }; while(p<pe||q<qe){ if(q==qe||(p<pe&&*p<*q))show(*p++,0); else if(p==pe||*q<*p)show(*q++,1); else p++,q++; } printf("only in first %zu, only in second %zu: %s\n",o[0],o[1],o[0]+o[1]?"DIFFERENT":"EQUAL SETS"); return o[0]+o[1]?1:0; }
 if(a=="sub"){ if(n<5)die("usage"); M x(v[2]),h(v[3]),m(v[4]); const R*p=(const R*)x.p,*pe=p+x.n/sizeof(R); typedef vector<int> V; vector<V> T,U; auto srt=[](V c){sort(c.begin(),c.end());c.erase(unique(c.begin(),c.end()),c.end());return c;}; text(h.p,h.p+h.n,[&](V&c){T.push_back(srt(c));}); sort(T.begin(),T.end()); for(int i=5;i<n;i++)U.push_back({atoi(v[i])});
  int nv,nc,k=0; if(sscanf(m.p,"p cnf %d %d%n",&nv,&nc,&k)!=2||m.p[k]!='\n')die("header"); size_t t=0,u=0,g=0,w=0,bad=0;
  text(m.p+k+1,m.p+m.n,[&](V&c){ t++; for(int l:c)if(abs(l)>nv)die("literal above header"); V r=srt(c); if(r.empty())die("empty clause"); R q; q.fill(0); if(r.size()<=W)copy(r.begin(),r.end(),q.begin()); if(find(U.begin(),U.end(),r)!=U.end())u++; else if(binary_search(T.begin(),T.end(),r))w++; else if(r.size()<=W&&binary_search(p,pe,q))g++; else if(bad++<3){printf("NOT IN THE FROZEN TEXT:");for(int l:c)printf(" %d",l);puts("");} });
  bool ok=!bad&&t==(size_t)nc; printf("clauses %zu header %d geometry %zu tail %zu units %zu foreign %zu %s\n",t,nc,g,w,u,bad,ok?"SUBSET_OK":"SUBSET_FAILED"); return ok?0:1; }
 die("usage"); }
