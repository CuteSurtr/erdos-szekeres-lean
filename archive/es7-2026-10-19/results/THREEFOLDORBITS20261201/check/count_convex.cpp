// count_convex FILE: first line "n K", then n integer points.  Counts the K-subsets in convex position by
// enumeration (a subset is extended only while it stays in convex position), in exact 128-bit arithmetic.
#include <cstdio>
#include <vector>
#include <algorithm>
typedef __int128 I; typedef long long L;
static int n,K; static std::vector<L> X,Y; static std::vector<signed char> S; // sign of (i,j,k)
static int sg(int i,int j,int k){ return S[(i*n+j)*n+k]; }
static unsigned long long cnt[16];
static bool conv4(int a,int b,int c,int d){ // a,b,c,d distinct: in convex position iff no point in the triangle of the others
  int s1=sg(a,b,c),s2=sg(a,b,d),s3=sg(a,c,d),s4=sg(b,c,d); int p[4]={s4,-s3,s2,-s1}; int k=0; for(int i=0;i<4;i++) if(p[i]>0)k++; return k==2; }
static void rec(std::vector<int>&st,int from){
  if((int)st.size()==K){ return; }
  for(int x=from;x<n;x++){
    bool ok=true; size_t m=st.size();
    for(size_t i=0;i<m&&ok;i++)for(size_t j=i+1;j<m&&ok;j++)for(size_t k=j+1;k<m&&ok;k++) if(!conv4(st[i],st[j],st[k],x)) ok=false;
    if(!ok) continue; st.push_back(x); cnt[st.size()]++; rec(st,x+1); st.pop_back(); } }
int main(int c,char**v){ FILE*f=fopen(v[1],"r"); if(fscanf(f,"%d %d",&n,&K)!=2) return 2; X.resize(n);Y.resize(n); for(int i=0;i<n;i++) if(fscanf(f,"%lld %lld",&X[i],&Y[i])!=2) return 2;
  S.assign((size_t)n*n*n,0); int zero=0; for(int i=0;i<n;i++)for(int j=0;j<n;j++)for(int k=0;k<n;k++){ if(i==j||j==k||i==k) continue; I d=(I)(X[j]-X[i])*(Y[k]-Y[i])-(I)(Y[j]-Y[i])*(X[k]-X[i]); if(d==0) zero++; S[(i*n+j)*n+k]=d>0?1:d<0?-1:0; }
  std::vector<int> st; rec(st,0); printf("%s n=%d K=%d collinear=%d",v[1],n,K,zero); for(int i=4;i<=K;i++) printf(" convex%d=%llu",i,cnt[i]); printf(" %s\n",(zero==0&&cnt[K]==0)?"NO_CONVEX_K":"HAS_CONVEX_K_OR_DEGENERATE"); }
