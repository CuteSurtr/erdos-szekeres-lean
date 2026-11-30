// enc2 SPEC OUT.cnf [MAP]      second encoder, written from the statements only (see specs.py for the hypotheses).
// Differences from the first encoders: Knuth's counterclockwise axioms (interiority on four labels, transitivity on
// five labels) instead of the Grassmann-Pluecker clauses; flags of four-sets are used in one direction only
// (convex implies flag); the polygon clauses use the LARGEST label as designated point; hypotheses on convex
// four-sets are written as orientation clauses; coverage is written with selector variables; other numbering.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <array>
#include <string>
#include <map>
#include <set>
#include <algorithm>
#include <fstream>
#include <sstream>
#include <iostream>
using namespace std;
static int N=0,M=0,K=7,sym=3,old_=0,nv=0; static long nc=0; static FILE*out;
static vector<int> tv; static vector<signed char> cst; static map<array<int,4>,int> fl;
static int par3(int a,int b,int c){int s=1; if(a>b)s=-s; if(a>c)s=-s; if(b>c)s=-s; return s;}
static int rot(int v,int k){ if(sym==1||v>=3*M) return v; return 3*(v/3)+(v%3+k)%3; }
static int IDX(int a,int b,int c){return (a*N+b)*N+c;}
// literal of the statement "a,b,c is positively oriented"; constants are +-BIG
static const int BIG=1<<30;
static int L(int a,int b,int c){ int p=par3(a,b,c); int u[3]={a,b,c}; sort(u,u+3); int i=IDX(u[0],u[1],u[2]); if(cst[i]) return p*cst[i]*BIG; return p*tv[i]; }
static set<vector<int>> seen; static bool dedup=false;
static void emit(vector<int> c){ vector<int> d; for(int l:c){ if(l==BIG) return; if(l==-BIG) continue; d.push_back(l);} sort(d.begin(),d.end(),[](int x,int y){return abs(x)!=abs(y)?abs(x)<abs(y):x<y;}); d.erase(unique(d.begin(),d.end()),d.end()); for(size_t i=0;i+1<d.size();i++) if(d[i]==-d[i+1]) return;
  if(dedup){ if(!seen.insert(d).second) return; }
  for(int l:d) fprintf(out,"%d ",l); fprintf(out,"0\n"); nc++; }
static bool canon(const vector<int>&s){ if(sym==1) return true; for(int k=1;k<3;k++){ vector<int> t; for(int v:s) t.push_back(rot(v,k)); sort(t.begin(),t.end()); if(t<s) return false; } return true; }
static int flag(array<int,4> q){ sort(q.begin(),q.end()); auto i=fl.find(q); if(i!=fl.end()) return i->second; nv++; int G=sym==3?3:1; for(int k=0;k<G;k++){ array<int,4> r={rot(q[0],k),rot(q[1],k),rot(q[2],k),rot(q[3],k)}; sort(r.begin(),r.end()); fl[r]=nv; } return nv; }
int main(int argc,char**argv){ ifstream sp(argv[1]); string line; vector<array<int,4>> S; vector<array<int,4>> Q; vector<pair<int,vector<int>>> P;
  while(getline(sp,line)){ istringstream is(line); string k; if(!(is>>k)) continue; if(k=="n")is>>N; else if(k=="m")is>>M; else if(k=="K")is>>K; else if(k=="sym")is>>sym; else if(k=="old")is>>old_; else if(k=="S"||k=="O"){array<int,4>a; is>>a[0]>>a[1]>>a[2]>>a[3]; S.push_back(a);} else if(k=="Q"){array<int,4>a; is>>a[0]>>a[1]>>a[2]>>a[3]; Q.push_back(a);} else if(k=="P"){int j,x; is>>j; vector<int>v; while(is>>x)v.push_back(x); P.push_back({j,v});} }
  tv.assign(N*N*N,0); cst.assign(N*N*N,0); out=fopen((string(argv[2])+".body").c_str(),"w");
  for(auto&a:S){ int u[3]={a[0],a[1],a[2]}; int p=par3(u[0],u[1],u[2]); sort(u,u+3); if(u[2]<old_) cst[IDX(u[0],u[1],u[2])]=p*a[3]; }
  int G=sym==3?3:1;
  for(int c=N-1;c>=0;c--)for(int b=c-1;b>=0;b--)for(int a=b-1;a>=0;a--){ if(c<old_) continue; if(tv[IDX(a,b,c)]) continue; nv++; for(int k=0;k<G;k++){ int u[3]={rot(a,k),rot(b,k),rot(c,k)}; int p=par3(u[0],u[1],u[2]); sort(u,u+3); tv[IDX(u[0],u[1],u[2])]=p*nv; } }
  // hypotheses
  for(auto&a:S){ int u[3]={a[0],a[1],a[2]}; sort(u,u+3); if(u[2]<old_) continue; dedup=true; emit({a[3]*L(a[0],a[1],a[2])}); dedup=false; }
  for(auto&q:Q){ sort(q.begin(),q.end()); int a=q[0],b=q[1],c=q[2],d=q[3]; int l[4]={L(b,c,d),-L(a,c,d),L(a,b,d),-L(a,b,c)}; dedup=true; for(int m=0;m<16;m++){ int p=__builtin_popcount(m); if(p==2) continue; vector<int> cl; for(int i=0;i<4;i++) cl.push_back((m>>i&1)?-l[i]:l[i]); emit(cl);} dedup=false; }
  seen.clear();
  for(auto&pr:P){ vector<int> sel; for(int i:pr.second){ nv++; int s=nv; sel.push_back(s); for(int k=0;k<3;k++)for(int t=0;t<3;t++) emit({-s,L(3*i+k,3*i+(k+1)%3,3*pr.first+t)}); } emit(sel); }
  // axioms
  for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++)for(int d=c+1;d<N;d++){ if(d<old_) continue; if(!canon({a,b,c,d})) continue; int l[4]={L(b,c,d),-L(a,c,d),L(a,b,d),-L(a,b,c)}; emit({l[0],l[1],l[2],l[3]}); emit({-l[0],-l[1],-l[2],-l[3]}); }
  for(int v0=0;v0<N;v0++)for(int v1=v0+1;v1<N;v1++)for(int v2=v1+1;v2<N;v2++)for(int v3=v2+1;v3<N;v3++)for(int v4=v3+1;v4<N;v4++){ if(v4<old_) continue; if(!canon({v0,v1,v2,v3,v4})) continue; int V[5]={v0,v1,v2,v3,v4};
    for(int i=0;i<5;i++)for(int j=0;j<5;j++){ if(i==j) continue; int t=V[i],s=V[j],r[3],k=0; for(int x=0;x<5;x++) if(x!=i&&x!=j) r[k++]=V[x];
      // two cyclic orientations of the remaining three: tsp tsq tsr tpq tqr => tpr, i.e. not (p->q->r->p with s before all)
      for(int o=0;o<2;o++){ int p=r[0],q=o?r[2]:r[1],w=o?r[1]:r[2]; emit({-L(t,s,p),-L(t,s,q),-L(t,s,w),-L(t,p,q),-L(t,q,w),-L(t,w,p)}); } } }
  // polygons: ordinary labels only
  int ord=(sym==1)?N:3*M; vector<int> st;
  // recursive enumeration of K-sets
  vector<array<int,4>> used; long polys=0;
  vector<int> idx(K); for(int i=0;i<K;i++) idx[i]=i;
  auto constConv=[&](int a,int b,int c,int d){ int l[4]={L(b,c,d),-L(a,c,d),L(a,b,d),-L(a,b,c)}; int p=0; for(int i=0;i<4;i++){ if(abs(l[i])!=BIG) return 0; if(l[i]>0)p++; } return p==2?1:-1; };
  while(true){ // idx is a K-subset of 0..ord-1
    if(!(idx[K-1]<old_)&&canon(idx)){ int d=idx[K-1]; vector<int> cl; bool skip=false;
      // old part must be convex, otherwise the set is not convex anyway
      if(old_){ vector<int> o; for(int x:idx) if(x<old_) o.push_back(x); for(size_t i=0;i<o.size()&&!skip;i++)for(size_t j=i+1;j<o.size()&&!skip;j++)for(size_t k=j+1;k<o.size()&&!skip;k++)for(size_t m=k+1;m<o.size()&&!skip;m++) if(constConv(o[i],o[j],o[k],o[m])==-1) skip=true; }
      if(!skip){ for(int i=0;i<K-1;i++)for(int j=i+1;j<K-1;j++)for(int k=j+1;k<K-1;k++) cl.push_back(-flag({idx[i],idx[j],idx[k],d})); emit(cl); polys++; } }
    int i=K-1; while(i>=0&&idx[i]==ord-K+i) i--; if(i<0) break; idx[i]++; for(int j=i+1;j<K;j++) idx[j]=idx[j-1]+1; }
  // flags: convex => flag
  vector<pair<array<int,4>,int>> F(fl.begin(),fl.end()); set<int> doneF; for(auto&e:F){ if(!doneF.insert(e.second).second) continue; auto q=e.first; int a=q[0],b=q[1],c=q[2],d=q[3]; int l[4]={L(b,c,d),-L(a,c,d),L(a,b,d),-L(a,b,c)}; for(int m=0;m<16;m++){ if(__builtin_popcount(m)!=2) continue; vector<int> cl; for(int i=0;i<4;i++) cl.push_back((m>>i&1)?-l[i]:l[i]); cl.push_back(e.second); emit(cl);} }
  if(argc>3){ FILE*m=fopen(argv[3],"w"); for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++) if(tv[IDX(a,b,c)]) fprintf(m,"T %d %d %d %d\n",a,b,c,tv[IDX(a,b,c)]); for(auto&e:fl) fprintf(m,"F %d %d %d %d %d\n",e.first[0],e.first[1],e.first[2],e.first[3],e.second); fclose(m); }
  fclose(out); FILE*o=fopen(argv[2],"w"); fprintf(o,"p cnf %d %ld\n",nv,nc); FILE*b=fopen((string(argv[2])+".body").c_str(),"r"); vector<char> buf(1<<20); size_t r; while((r=fread(buf.data(),1,buf.size(),b))>0) fwrite(buf.data(),1,r,o); fclose(o); fclose(b); remove((string(argv[2])+".body").c_str());
  printf("%s: labels %d K %d variables %d clauses %ld polygon clauses %ld\n",argv[2],N,K,nv,nc,polys); }
