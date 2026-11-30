// lazy2 base SPEC            > clauses (hypotheses, acyclicity, flags: convex => flag), header on stderr "nv"
// lazy2 seed SPEC SETS      > clauses of the listed label sets (five-sets and K-sets)
// lazy2 map SPEC            > the variable map (read by necessity)
// lazy2 check SPEC MODEL MAX > clauses violated by the model (Knuth transitivity on five labels, polygon clauses)
// Same axioms and hypotheses as enc2, flags numbered in advance.  A loop that adds violated clauses until the
// solver answers UNSAT gives an unsatisfiable subset of the full formula; until a model violates nothing it gives a model.
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <array>
#include <string>
#include <set>
#include <algorithm>
#include <fstream>
#include <sstream>
#include <iostream>
using namespace std;
static int N=0,M=0,K=7,sym=3,nv=0; static vector<int> tv,fv;
static int par3(int a,int b,int c){int s=1; if(a>b)s=-s; if(a>c)s=-s; if(b>c)s=-s; return s;}
static int rot(int v,int k){ if(sym==1||v>=3*M) return v; return 3*(v/3)+(v%3+k)%3; }
static int IDX(int a,int b,int c){return (a*N+b)*N+c;}
static int IQ(int a,int b,int c,int d){return ((a*N+b)*N+c)*N+d;}
static int L(int a,int b,int c){ int p=par3(a,b,c); int u[3]={a,b,c}; sort(u,u+3); return p*tv[IDX(u[0],u[1],u[2])]; }
static vector<signed char> val;
static int sg(int a,int b,int c){ int l=L(a,b,c); return l>0?val[l]:-val[-l]; }
static bool canon(const vector<int>&s){ for(int k=1;k<3;k++){ vector<int> t; for(int v:s) t.push_back(rot(v,k)); sort(t.begin(),t.end()); if(t<s) return false; } return true; }
static void out(vector<int> d){ sort(d.begin(),d.end(),[](int x,int y){return abs(x)!=abs(y)?abs(x)<abs(y):x<y;}); d.erase(unique(d.begin(),d.end()),d.end()); for(size_t i=0;i+1<d.size();i++) if(d[i]==-d[i+1]) return; for(int l:d) printf("%d ",l); printf("0\n"); }
static int ord_; static vector<signed char> cq; static bool cv4(int a,int b,int c,int d){ return cq[IQ(a,b,c,d)]>0; }
static long added=0,maxadd; static vector<int> st;
static void rec(int from){ if(added>=maxadd) return; if((int)st.size()==K){ // polygon: minimal representative not needed, clause on the largest label
    int d=st[K-1]; vector<int> cl; for(int i=0;i<K-1;i++)for(int j=i+1;j<K-1;j++)for(int k=j+1;k<K-1;k++) cl.push_back(-fv[IQ(st[i],st[j],st[k],d)]); out(cl); added++; return; }
  for(int x=from;x<ord_;x++){ bool ok=true; size_t m=st.size(); for(size_t i=0;i<m&&ok;i++)for(size_t j=i+1;j<m&&ok;j++)for(size_t k=j+1;k<m&&ok;k++) if(!cv4(st[i],st[j],st[k],x)) ok=false; if(!ok) continue; st.push_back(x); rec(x+1); st.pop_back(); if(added>=maxadd) return; } }
int main(int argc,char**argv){ string mode=argv[1]; ifstream sp(argv[2]); string line; vector<array<int,4>> S,Q;
  while(getline(sp,line)){ istringstream is(line); string k; if(!(is>>k)) continue; if(k=="n")is>>N; else if(k=="m")is>>M; else if(k=="K")is>>K; else if(k=="sym")is>>sym; else if(k=="S"||k=="O"){array<int,4>a; is>>a[0]>>a[1]>>a[2]>>a[3]; S.push_back(a);} else if(k=="Q"){array<int,4>a; is>>a[0]>>a[1]>>a[2]>>a[3]; Q.push_back(a);} }
  ord_=3*M; tv.assign(N*N*N,0); fv.assign((size_t)N*N*N*N,0);
  for(int c=N-1;c>=0;c--)for(int b=c-1;b>=0;b--)for(int a=b-1;a>=0;a--){ if(tv[IDX(a,b,c)]) continue; nv++; for(int k=0;k<3;k++){ int u[3]={rot(a,k),rot(b,k),rot(c,k)}; int p=par3(u[0],u[1],u[2]); sort(u,u+3); tv[IDX(u[0],u[1],u[2])]=p*nv; } }
  int ntri=nv;
  for(int a=0;a<ord_;a++)for(int b=a+1;b<ord_;b++)for(int c=b+1;c<ord_;c++)for(int d=c+1;d<ord_;d++){ if(fv[IQ(a,b,c,d)]) continue; nv++; for(int k=0;k<3;k++){ int u[4]={rot(a,k),rot(b,k),rot(c,k),rot(d,k)}; sort(u,u+4); fv[IQ(u[0],u[1],u[2],u[3])]=nv; } }
  if(mode=="base"){ set<vector<int>> seen; auto emit=[&](vector<int> d){ sort(d.begin(),d.end()); d.erase(unique(d.begin(),d.end()),d.end()); for(int x:d) if(binary_search(d.begin(),d.end(),-x)) return; if(seen.insert(d).second) out(d); };
    for(auto&a:S) emit({a[3]*L(a[0],a[1],a[2])});
    for(auto&q:Q){ sort(q.begin(),q.end()); int a=q[0],b=q[1],c=q[2],d=q[3]; int l[4]={L(b,c,d),-L(a,c,d),L(a,b,d),-L(a,b,c)}; for(int m=0;m<16;m++){ if(__builtin_popcount(m)==2) continue; vector<int> cl; for(int i=0;i<4;i++) cl.push_back((m>>i&1)?-l[i]:l[i]); emit(cl);} }
    for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++)for(int d=c+1;d<N;d++){ if(!canon({a,b,c,d})) continue; int l[4]={L(b,c,d),-L(a,c,d),L(a,b,d),-L(a,b,c)}; emit({l[0],l[1],l[2],l[3]}); emit({-l[0],-l[1],-l[2],-l[3]}); if(d<ord_) for(int m=0;m<16;m++){ if(__builtin_popcount(m)!=2) continue; vector<int> cl; for(int i=0;i<4;i++) cl.push_back((m>>i&1)?-l[i]:l[i]); cl.push_back(fv[IQ(a,b,c,d)]); emit(cl);} }
    fprintf(stderr,"%d\n",nv); return 0; }
  if(mode=="seed"){ // label sets ("5 a b c d e" and "K ..." lines) -> all transitivity clauses of the five-sets, polygon clauses of the K-sets
    ifstream f(argv[3]); string ln; set<vector<int>> seen; while(getline(f,ln)){ istringstream is(ln); string k; is>>k; vector<int> v; int x; while(is>>x) v.push_back(x); vector<int> b=v; for(int q=1;q<3;q++){ vector<int> t; for(int y:v) t.push_back(rot(y,q)); sort(t.begin(),t.end()); if(t<b) b=t; } sort(b.begin(),b.end()); if(!seen.insert(b).second) continue;
      if(k=="5"){ for(int i=0;i<5;i++)for(int j=0;j<5;j++){ if(i==j) continue; int t=b[i],s=b[j],r[3],n=0; for(int y=0;y<5;y++) if(y!=i&&y!=j) r[n++]=b[y]; for(int o=0;o<2;o++){ int p=r[0],q=o?r[2]:r[1],w=o?r[1]:r[2]; out({-L(t,s,p),-L(t,s,q),-L(t,s,w),-L(t,p,q),-L(t,q,w),-L(t,w,p)}); } } }
      else { int d=b[K-1]; vector<int> cl; for(int i=0;i<K-1;i++)for(int j=i+1;j<K-1;j++)for(int m=j+1;m<K-1;m++) cl.push_back(-fv[IQ(b[i],b[j],b[m],d)]); out(cl); } } return 0; }
  if(mode=="map"){ for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++) printf("T %d %d %d %d\n",a,b,c,tv[IDX(a,b,c)]); for(int a=0;a<ord_;a++)for(int b=a+1;b<ord_;b++)for(int c=b+1;c<ord_;c++)for(int d=c+1;d<ord_;d++) printf("F %d %d %d %d %d\n",a,b,c,d,fv[IQ(a,b,c,d)]); return 0; }
  val.assign(nv+1,0); maxadd=atol(argv[4]); FILE*f=fopen(argv[3],"r"); char buf[1<<16]; while(fgets(buf,sizeof buf,f)){ if(buf[0]!='v') continue; char*s=buf+1,*e; while(true){ long v=strtol(s,&e,10); if(e==s) break; s=e; if(v&&labs(v)<=nv) val[labs(v)]=v>0?1:-1; } }
  for(int i=1;i<=ntri;i++) if(!val[i]) val[i]=1;
  long tr=0;
  for(int v0=0;v0<N&&added<maxadd;v0++)for(int v1=v0+1;v1<N;v1++)for(int v2=v1+1;v2<N;v2++)for(int v3=v2+1;v3<N;v3++)for(int v4=v3+1;v4<N;v4++){ if(added>=maxadd) break; int V[5]={v0,v1,v2,v3,v4};
    // quick test before the canonical test
    for(int i=0;i<5;i++)for(int j=0;j<5;j++){ if(i==j) continue; int t=V[i],s=V[j],r[3],k=0; for(int x=0;x<5;x++) if(x!=i&&x!=j) r[k++]=V[x];
      if(sg(t,s,r[0])<0||sg(t,s,r[1])<0||sg(t,s,r[2])<0) continue;
      for(int o=0;o<2;o++){ int p=r[0],q=o?r[2]:r[1],w=o?r[1]:r[2]; if(sg(t,p,q)>0&&sg(t,q,w)>0&&sg(t,w,p)>0){ if(!canon({v0,v1,v2,v3,v4})) continue; out({-L(t,s,p),-L(t,s,q),-L(t,s,w),-L(t,p,q),-L(t,q,w),-L(t,w,p)}); added++; tr++; } } } }
  long poly0=added; 
  cq.assign((size_t)N*N*N*N,0); for(int a=0;a<ord_;a++)for(int b=a+1;b<ord_;b++)for(int c=b+1;c<ord_;c++)for(int d=c+1;d<ord_;d++){ int l[4]={sg(b,c,d),-sg(a,c,d),sg(a,b,d),-sg(a,b,c)}; int p=0; for(int i=0;i<4;i++) if(l[i]>0)p++; cq[IQ(a,b,c,d)]=(p==2); }
  maxadd=poly0+atol(argv[4]); rec(0);
  fprintf(stderr,"transitivity %ld polygons %ld\n",tr,added-poly0); return 0; }
