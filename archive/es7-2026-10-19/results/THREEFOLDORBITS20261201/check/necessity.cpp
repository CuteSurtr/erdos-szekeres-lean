// necessity SPEC CNF [MAP]
// Checks, clause by clause, that every clause of CNF follows from
//   * the hypotheses listed in SPEC (signs of triples, convex four-sets, coverage conditions),
//   * the three-term Grassmann-Pluecker sign relations of a uniform rank-three chirotope,
//   * acyclicity (no four-set has a constant circuit),
//   * the definition of the flag of a four-set (true exactly when the circuit splits two against two),
//   * "no K ordinary labels are in convex position" in the designated-point form,
// under the reading of the variables given below.  A clause is accepted only if the assignment that falsifies
// it, together with the hypotheses, violates one such condition on an explicit small set of labels.
//
// Variables.  Labels 0..N-1.  With "sym 3" the labels 0..3M-1 form M orbits {3i,3i+1,3i+2} under
// t -> t+1 (mod 3) inside an orbit; a label 3M (if N=3M+1) is fixed.  Variables are numbered along the
// lexicographic list of triples (one per orbit of triples, positive for the first sorted triple met) and
// then along the lexicographic list of four-sets (one per orbit).  With "sym 1" the orbits are single;
// "old K0" means that triples and four-sets inside the first K0 labels carry no variable (their signs are
// hypotheses).
// With a MAP file (lines "T a b c lit" and "F a b c d var", written by enc2 or lazy2) the variables are read from it
// instead; the program checks that the map respects the symmetry and gives different orbits different variables.
#include <cstdio>
#include <cstdlib>
#include <cstring>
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
typedef array<int,3> T3; typedef array<int,4> F4;
static int N=0,M=0,K=7,sym=3,old_=0; static int NV=0;
static vector<int> tv; static vector<int> cv; // indexes over N^3 / N^4 (sorted)
static inline int it(int a,int b,int c){return (a*N+b)*N+c;}
static inline int iq(int a,int b,int c,int d){return ((a*N+b)*N+c)*N+d;}
static int rot(int v,int k){ if(sym==1||v>=3*M) return v; return 3*(v/3)+(v%3+k)%3; }
static int par3(int a,int b,int c){int s=1; if(a>b)s=-s; if(a>c)s=-s; if(b>c)s=-s; return s;}
static vector<vector<pair<T3,int>>> vT; static vector<vector<F4>> vF;
static vector<signed char> hT,hC,al; static vector<signed char> oldT; // oldT over N^3 sorted: constant sign
static vector<char> isOrder; static set<F4> qdecl;
struct Cov{int j; vector<int> p;}; static vector<Cov> covs;
static int sgnTri(int a,int b,int c){ // sorted or not; returns 0 unknown
  int p=par3(a,b,c); int x=min(a,min(b,c)),z=max(a,max(b,c)),y=a+b+c-x-z;
  int o=oldT[it(x,y,z)]; if(o) return p*o;
  int l=tv[it(x,y,z)]; if(!l) return 0; int v=abs(l); int s=l>0?1:-1;
  int val=al[v]?al[v]:hT[v]; return p*s*val; }
static int circ(const F4&f,int out[4]){ int a=f[0],b=f[1],c=f[2],d=f[3];
  int s0=sgnTri(b,c,d),s1=sgnTri(a,c,d),s2=sgnTri(a,b,d),s3=sgnTri(a,b,c);
  out[0]=s0; out[1]=-s1; out[2]=s2; out[3]=-s3; return s0&&s1&&s2&&s3; }
static int convTruth(const F4&f){ int c[4]; if(!circ(f,c)) return 0; int p=0; for(int i=0;i<4;i++) if(c[i]>0)p++; if(p==0||p==4) return 2; return p==2?1:-1; }
static FILE*wit=nullptr; static int lastP[5]; static vector<int> lastK;
static bool gpViol(const int P[5]){ for(int i=0;i<5;i++) lastP[i]=P[i];
  for(int i=0;i<5;i++){ int a=P[i],r[4],k=0; for(int j=0;j<5;j++) if(j!=i) r[k++]=P[j];
    int x=sgnTri(a,r[0],r[1]); if(!x) continue; int y=sgnTri(a,r[2],r[3]); if(!y) continue;
    int z=sgnTri(a,r[0],r[2]); if(!z) continue; int w=sgnTri(a,r[1],r[3]); if(!w) continue;
    int u=sgnTri(a,r[0],r[3]); if(!u) continue; int t=sgnTri(a,r[1],r[2]); if(!t) continue;
    int A=x*y,B=-z*w,C=u*t; if(A==B&&B==C) return true; }
  return false; }
static int fourViol(const F4&f){ int t=convTruth(f); if(t==2) return 4; if(t==0) return 0; int v=cv[iq(f[0],f[1],f[2],f[3])]; if(v&&hC[v]&&hC[v]!=t) return 5; if(t<0&&qdecl.count(f)) return 5; return 0; }
static bool flagTrue(int q,int a,int b,int c){ F4 f={q,a,b,c}; sort(f.begin(),f.end()); int v=cv[iq(f[0],f[1],f[2],f[3])];
  if(v==0){ if(qdecl.count(f)) return true; int t=convTruth(f); return t==1; } // old four-set, or four-set without a flag
  if(al[v]) return al[v]>0; return hC[v]>0; }
static bool dfs(int q,vector<int>&U,int need,int start,int ord){
  if((int)U.size()==need) return true;
  for(int x=start;x<ord;x++){ if(x==q) continue; bool in=false; for(int u:U) if(u==x){in=true;break;} if(in) continue;
    bool ok=true; for(size_t i=0;i<U.size()&&ok;i++) for(size_t j=i+1;j<U.size()&&ok;j++) if(!flagTrue(q,U[i],U[j],x)) ok=false;
    if(!ok) continue; U.push_back(x); if(dfs(q,U,need,x+1,ord)) return true; U.pop_back(); }
  return false; }
static long cnt[16]; static const char*nm[16]={"unit_hypothesis","unit_order","subsumed_by_unit","GP","acyclic","convex_definition","no_K","coverage","","","","","","","",""};
static int classify(const vector<int>&cl){
  // returns code or -1
  if(cl.size()==1){ int v=abs(cl[0]),s=cl[0]>0?1:-1; if(!vT[v].empty()&&hT[v]==s) return isOrder[v]?1:0; if(!vF[v].empty()&&hC[v]==s) return 0; }
  for(int l:cl){ int v=abs(l),s=l>0?1:-1; if((!vT[v].empty()&&hT[v]==s)||(!vF[v].empty()&&hC[v]==s)) return 2; }
  vector<int> O,C; for(int l:cl){ if(!vT[abs(l)].empty()) O.push_back(l); else C.push_back(l); }
  int ret=-1;
  for(int l:cl) al[abs(l)]=(l>0?-1:1);
  do{
    if(C.empty()&&!O.empty()){
      int v0=abs(O[0]); const T3 t0=vT[v0][0].first; vector<set<int>> bases;
      if(O.size()>=2){ for(auto&r:vT[abs(O.back())]){ set<int> U(t0.begin(),t0.end()); U.insert(r.first.begin(),r.first.end()); if(U.size()<=5) bases.push_back(U);} }
      else bases.push_back(set<int>(t0.begin(),t0.end()));
      for(int pass=0;pass<2&&ret<0;pass++){
        if(pass==1){ bases.clear(); for(auto&r:vT[v0]) bases.push_back(set<int>(r.first.begin(),r.first.end())); }
        for(auto&U:bases){ if(ret>=0) break; vector<int> u(U.begin(),U.end());
          if(u.size()==4){ F4 f={u[0],u[1],u[2],u[3]}; int w=fourViol(f); if(w){ret=w;break;} }
          if(u.size()==3){ for(int x=0;x<N&&ret<0;x++){ if(U.count(x)) continue; F4 f={u[0],u[1],u[2],x}; sort(f.begin(),f.end()); int w=fourViol(f); if(w) ret=w; } if(ret>=0) break; }
          if(u.size()==5){ int P[5]; for(int i=0;i<5;i++)P[i]=u[i]; if(gpViol(P)) ret=3; else { for(int i=0;i<5&&ret<0;i++){ F4 f; int k=0; for(int j=0;j<5;j++) if(j!=i) f[k++]=u[j]; int w=fourViol(f); if(w) ret=w; } } }
          else if(u.size()==4){ for(int x=0;x<N&&ret<0;x++){ if(U.count(x)) continue; vector<int> w=u; w.push_back(x); sort(w.begin(),w.end()); int P[5]; for(int i=0;i<5;i++)P[i]=w[i]; if(gpViol(P)) ret=3; } }
          else if(u.size()==3){ for(int x=0;x<N&&ret<0;x++){ if(U.count(x)) continue; for(int y=x+1;y<N&&ret<0;y++){ if(U.count(y)) continue; vector<int> w=u; w.push_back(x); w.push_back(y); sort(w.begin(),w.end()); int P[5]; for(int i=0;i<5;i++)P[i]=w[i]; if(gpViol(P)) ret=3; } } }
        }
      }
      if(ret>=0) break;
      for(auto&cv_:covs){ bool all=true; for(int i:cv_.p){ bool some=false; for(int t=0;t<3;t++) if(sgnTri(3*i,3*i+1,3*cv_.j+t)<0) some=true; if(!some){all=false;break;} } if(all){ret=7;break;} }
      break;
    }
    if(!C.empty()){
      // definition of one flag
      for(int l:C){ int v=abs(l); for(auto&f:vF[v]){ int t=convTruth(f); if(t==2){ret=4;break;} if(t!=0&&t!=al[v]){ret=5;break;} } if(ret>=0) break; }
      if(ret>=0) break;
      bool neg=true; for(int l:C) if(l>0) neg=false;
      if(neg){ int ord=(N==3*M||M==0)?N:3*M; if(sym==1) ord=N;
        F4 f=vF[abs(C[0])][0]; for(int qi=0;qi<4&&ret<0;qi++){ int q=f[qi]; if(q>=ord) continue; vector<int> U; for(int i=0;i<4;i++) if(i!=qi) U.push_back(f[i]); bool okk=true; for(int x:U) if(x>=ord) okk=false; if(!okk) continue; if(!flagTrue(q,U[0],U[1],U[2])) continue;
          // extend in increasing order of new labels, all labels allowed
          if(dfs(q,U,K-1,0,ord)){ ret=6; lastK=U; lastK.push_back(q); } } }
      break;
    }
  }while(0);
  for(int l:cl) al[abs(l)]=0;
  return ret; }
int main(int argc,char**argv){
  if(getenv("WITNESS")) wit=fopen(getenv("WITNESS"),"w"); // optional list of the label sets used
  ifstream sp(argv[1]); string line; vector<array<int,4>> S; vector<int> Sord; vector<F4> Q;
  struct Spec{};
  vector<string> lines; while(getline(sp,line)) lines.push_back(line);
  for(auto&l:lines){ istringstream is(l); string k; if(!(is>>k)) continue; if(k[0]=='#') continue;
    if(k=="n") is>>N; else if(k=="m") is>>M; else if(k=="K") is>>K; else if(k=="sym") is>>sym; else if(k=="old") is>>old_;
    else if(k=="S"||k=="O"){ array<int,4> a; is>>a[0]>>a[1]>>a[2]>>a[3]; S.push_back(a); Sord.push_back(k=="O"); }
    else if(k=="Q"){ F4 f; is>>f[0]>>f[1]>>f[2]>>f[3]; sort(f.begin(),f.end()); Q.push_back(f);} 
    else if(k=="P"){ Cov c; is>>c.j; int x; while(is>>x) c.p.push_back(x); covs.push_back(c);} }
  tv.assign(N*N*N,0); oldT.assign(N*N*N,0); cv.assign((size_t)N*N*N*N,0); int nv=0; int G=sym==3?3:1; int ntri=0;
  vT.push_back({}); vF.push_back({});
  if(argc<4){
  for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++){ if(c<old_) continue; if(tv[it(a,b,c)]) continue; nv++; vT.push_back({}); vF.push_back({});
    for(int k=0;k<G;k++){ int u[3]={rot(a,k),rot(b,k),rot(c,k)}; int p=par3(u[0],u[1],u[2]); sort(u,u+3); int idx=it(u[0],u[1],u[2]);
      if(tv[idx]&&tv[idx]!=p*nv){ fprintf(stderr,"inconsistent triple orbit\n"); return 2; }
      if(!tv[idx]){ tv[idx]=p*nv; vT[nv].push_back({T3{u[0],u[1],u[2]},p}); } } }
  ntri=nv;
  for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++)for(int d=c+1;d<N;d++){ if(d<old_) continue; if(cv[iq(a,b,c,d)]) continue; nv++; vT.push_back({}); vF.push_back({});
    for(int k=0;k<G;k++){ F4 u={rot(a,k),rot(b,k),rot(c,k),rot(d,k)}; sort(u.begin(),u.end()); int idx=iq(u[0],u[1],u[2],u[3]); if(!cv[idx]){cv[idx]=nv; vF[nv].push_back(u);} } }
  } else {
    ifstream mp(argv[3]); string k; int a,b,c,d,v; vector<array<int,4>> tr; vector<array<int,5>> fo; int mx=0;
    while(mp>>k){ if(k=="T"){ mp>>a>>b>>c>>v; tr.push_back({a,b,c,v}); mx=max(mx,abs(v)); } else if(k=="F"){ mp>>a>>b>>c>>d>>v; fo.push_back({a,b,c,d,v}); mx=max(mx,v); } else { fprintf(stderr,"bad map\n"); return 2; } }
    nv=mx; vT.assign(nv+1,{}); vF.assign(nv+1,{});
    for(auto&t:tr){ if(!(t[0]<t[1]&&t[1]<t[2]&&t[2]<N)) return 2; tv[it(t[0],t[1],t[2])]=t[3]; vT[abs(t[3])].push_back({T3{t[0],t[1],t[2]},t[3]>0?1:-1}); }
    for(auto&f:fo){ if(!(f[0]<f[1]&&f[1]<f[2]&&f[2]<f[3]&&f[3]<N)) return 2; cv[iq(f[0],f[1],f[2],f[3])]=f[4]; vF[f[4]].push_back(F4{f[0],f[1],f[2],f[3]}); }
    // symmetry and separation of the map
    for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++){ if(c<old_) continue; int l=tv[it(a,b,c)]; if(!l){ fprintf(stderr,"map misses a triple\n"); return 2; }
      for(int q=1;q<G;q++){ int u[3]={rot(a,q),rot(b,q),rot(c,q)}; int p=par3(u[0],u[1],u[2]); sort(u,u+3); if(tv[it(u[0],u[1],u[2])]!=p*l){ fprintf(stderr,"map breaks the symmetry\n"); return 2; } } }
    for(int v=1;v<=nv;v++){ if(!vT[v].empty()&&!vF[v].empty()){ fprintf(stderr,"map uses a variable twice\n"); return 2; }
      if(!vT[v].empty()){ ntri++; set<T3> o; T3 t=vT[v][0].first; for(int q=0;q<G;q++){ T3 u={rot(t[0],q),rot(t[1],q),rot(t[2],q)}; sort(u.begin(),u.end()); o.insert(u); } if(o.size()!=vT[v].size()){ fprintf(stderr,"map merges triples\n"); return 2; } for(auto&x:vT[v]) if(!o.count(x.first)){ fprintf(stderr,"map merges triples\n"); return 2; } }
      if(!vF[v].empty()){ set<F4> o; F4 t=vF[v][0]; for(int q=0;q<G;q++){ F4 u={rot(t[0],q),rot(t[1],q),rot(t[2],q),rot(t[3],q)}; sort(u.begin(),u.end()); o.insert(u); } if(o.size()!=vF[v].size()){ fprintf(stderr,"map merges four-sets\n"); return 2; } for(auto&x:vF[v]) if(!o.count(x)){ fprintf(stderr,"map merges four-sets\n"); return 2; } } }
  }
  NV=nv; hT.assign(nv+1,0); hC.assign(nv+1,0); al.assign(nv+1,0); isOrder.assign(nv+1,0);
  long ns=0; for(size_t i=0;i<S.size();i++){ auto a=S[i]; int p=par3(a[0],a[1],a[2]); int u[3]={a[0],a[1],a[2]}; sort(u,u+3); int idx=it(u[0],u[1],u[2]); int val=p*a[3];
    if(u[2]<old_){ if(oldT[idx]&&oldT[idx]!=val){fprintf(stderr,"conflicting old sign\n");return 2;} oldT[idx]=val; continue; }
    int l=tv[idx]; int v=abs(l); int s=(l>0?1:-1)*val; if(hT[v]&&hT[v]!=s){fprintf(stderr,"conflicting hypothesis on %d %d %d\n",a[0],a[1],a[2]);return 2;} if(!hT[v]&&Sord[i]) isOrder[v]=1; if(!Sord[i]) isOrder[v]=0; hT[v]=s; ns++; }
  for(auto&f:Q){ int v=cv[iq(f[0],f[1],f[2],f[3])]; if(v) hC[v]=1; qdecl.insert(f); }
  if(old_) for(int a=0;a<old_;a++)for(int b=a+1;b<old_;b++)for(int c=b+1;c<old_;c++) if(!oldT[it(a,b,c)]){fprintf(stderr,"missing old sign\n");return 2;}
  // flags whose four triples are all hypotheses
  long derived=0; for(int v=1;v<=nv;v++) for(auto&f:vF[v]){ int t=convTruth(f); if(t==2){fprintf(stderr,"hypotheses give a constant circuit on %d %d %d %d\n",f[0],f[1],f[2],f[3]);return 2;} if(t){ if(hC[v]&&hC[v]!=t){fprintf(stderr,"conflicting flag\n");return 2;} if(!hC[v]) derived++; hC[v]=t; } }
  ifstream f(argv[2]); string tok; long nc=0,bad=0; vector<int> cl; vector<vector<int>> ex; int hdrv=0; long hdrc=0;
  while(getline(f,line)){ if(line.empty()||line[0]=='c') continue; if(line[0]=='p'){ sscanf(line.c_str(),"p cnf %d %ld",&hdrv,&hdrc); continue; }
    const char*s=line.c_str(); char*e; while(true){ long v=strtol(s,&e,10); if(e==s) break; s=e; if(v==0){ nc++; for(int l:cl) if(abs(l)>NV||(vT[abs(l)].empty()&&vF[abs(l)].empty())){fprintf(stderr,"variable without a meaning\n");return 2;} int r=classify(cl); if(wit&&r==3){ fprintf(wit,"5"); for(int i=0;i<5;i++) fprintf(wit," %d",lastP[i]); fprintf(wit,"\n"); } if(wit&&r==6){ sort(lastK.begin(),lastK.end()); fprintf(wit,"K"); for(int x:lastK) fprintf(wit," %d",x); fprintf(wit,"\n"); } if(r<0){bad++; if(ex.size()<3) ex.push_back(cl);} else cnt[r]++; cl.clear(); } else cl.push_back((int)v); } }
  printf("labels %d orbits %d K %d variables %d (triples %d, four-sets %d) sign hypotheses %ld derived flags %ld\n",N,M,K,NV,ntri,NV-ntri,ns,derived);
  printf("clauses %ld header %ld unjustified %ld :",nc,hdrc,bad); for(int i=0;i<8;i++) if(cnt[i]) printf(" %s=%ld",nm[i],cnt[i]); printf("\n");
  for(auto&c:ex){ printf("UNJUSTIFIED:"); for(int l:c) printf(" %d",l); printf("\n"); }
  printf(bad==0&&nc>0&&nc==hdrc?"RESULT every clause follows from the hypotheses and the axioms\n":"RESULT FAILED\n");
  return bad==0&&nc==hdrc?0:1; }
