// own check of geometry.txt: (1) every clause is decoded and proved by a semantic test; (2) evaluated on up to 512 maps at once.
// usage: geo geometry.txt maps.bin from to   (byte range split; a line belongs to the part where it starts)
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <cstdint>
#include <vector>
#include <array>
#include <map>
#include <set>
#include <string>
#include <algorithm>
#include <random>
using namespace std;
typedef uint64_t V __attribute__((vector_size(64)));
#define DIE(...) {fprintf(stderr,__VA_ARGS__);fprintf(stderr,"\n");exit(1);}
int ST[70][4]; unsigned cell[70]; int hh[70],ww[70]; unsigned DR[70][70],DP[70][70];
int bit(int a,int b){return (a-1)*4+(b-1);}
enum{BEF,CAP,CUP,ORI,SEL,CK,UK,CEV,UEV,NONE};
struct Var{unsigned char t=NONE,a=0,b=0,c=0,k=0;};
vector<Var> var; int C5idx[70][70][70]; int CEi[70][70]; const int S0=988541,NV=1647026;
int trip(int i,int j,int k){static int T[70][70][70];static bool ok=false;if(!ok){int n=0;for(int a=0;a<70;a++)for(int b=a+1;b<70;b++)for(int c=b+1;c<70;c++)T[a][b][c]=n++;ok=true;}return T[i][j][k];}
int pairn(int i,int j){return i*70-i*(i+1)/2+j-i-1;}
int maxc(unsigned D,int co){int m=0;for(int a=1;a<=4;a++)for(int b=1;b<=4;b++)if(D>>bit(a,b)&1)m=max(m,co?b:a);return m;}
int minc(unsigned D,int co){int m=9;for(int a=1;a<=4;a++)for(int b=1;b<=4;b++)if(D>>bit(a,b)&1)m=min(m,co?b:a);return m;}
void init(){
  vector<array<int,5>> v; for(int a=0;a<5;a++)for(int b=0;b<=a;b++)for(int c=0;c<=b;c++)for(int d=0;d<=c;d++)v.push_back({a+b+c+d,a,b,c,d});
  sort(v.begin(),v.end()); if(v.size()!=70)DIE("states");
  for(int s=0;s<70;s++){cell[s]=0;for(int i=0;i<4;i++){ST[s][i]=v[s][i+1];for(int j=1;j<=ST[s][i];j++)cell[s]|=1u<<bit(i+1,j);if(ST[s][i])ww[s]=i+1;}hh[s]=ST[s][0];}
  for(int s=0;s<70;s++)for(int t=0;t<70;t++){DP[s][t]=cell[t]&~cell[s];DR[s][t]=0;for(int a=1;a<=ww[s]+1&&a<=4;a++)for(int b=1;b<=hh[s]+1&&b<=4;b++)DR[s][t]|=DP[s][t]&(1u<<bit(a,b));}
  var.resize(NV+1);
  for(int i=0;i<70;i++)for(int j=i+1;j<70;j++){int p=7*pairn(i,j);Var x;x.a=i;x.b=j;x.t=BEF;var[p+1]=x;for(int k=2;k<=4;k++){x.k=k;x.t=CAP;var[p+k]=x;x.t=CUP;var[p+3+k]=x;}}
  for(int i=0;i<70;i++)for(int j=i+1;j<70;j++)for(int k=j+1;k<70;k++){Var x;x.t=ORI;x.a=i;x.b=j;x.c=k;var[16905+1+trip(i,j,k)]=x;}
  for(int s=0;s<70;s++){Var x;x.t=SEL;x.a=s;var[S0+s]=x;}
  int top=S0+69;
  for(int a=0;a<70;a++)for(int b=0;b<70;b++)for(int c=0;c<70;c++){C5idx[a][b][c]=0;if(a==b||b==c||a==c||!DR[a][b]||!DR[b][c]||!DR[a][c])continue;
    C5idx[a][b][c]=top+1; for(int k=3;k<=5;k++){Var x;x.a=a;x.b=b;x.c=c;x.k=k;x.t=CK;var[++top]=x;x.t=UK;var[++top]=x;}}
  for(int p=0;p<70;p++)for(int u=0;u<70;u++)for(int q=0;q<70;q++)if(C5idx[p][u][q]&&!CEi[p][q]){CEi[p][q]=top+1;Var x;x.a=p;x.b=q;x.t=CEV;var[++top]=x;x.t=UEV;var[++top]=x;}
  if(top!=NV)DIE("top %d",top);
}
// ---- maps
int NM=0; vector<V> val; vector<V> dummy; V selm[70]; 
void setb(int v,int m,bool b){uint64_t*w=(uint64_t*)&val[v];if(b)w[m>>6]|=1ull<<(m&63);else w[m>>6]&=~(1ull<<(m&63));}
vector<vector<int>> mstates; 
void load(const char*fn){
  FILE*f=fopen(fn,"rb"); if(!f)DIE("maps"); mt19937_64 rng(12345); val.resize(NV+1); for(auto&x:val)for(int i=0;i<8;i++)((uint64_t*)&x)[i]=rng();
  int n; while(fread(&n,4,1,f)==1){ if(NM==512)DIE("too many maps"); vector<unsigned char> c(n*n*n); if(fread(c.data(),1,c.size(),f)!=c.size())DIE("read");
    auto cup=[&](int i,int j,int k){return c[(i*n+j)*n+k]!=0;};
    vector<vector<int>> a(n,vector<int>(n,0)),b=a; vector<unsigned> I(n,0); vector<int> st(n); set<int> seen;
    for(int v=0;v<n;v++){for(int u=0;u<v;u++){int x=2,y=2;for(int t=0;t<u;t++)if(cup(t,u,v))y=max(y,b[t][u]+1);else x=max(x,a[t][u]+1);a[u][v]=x;b[u][v]=y;if(x>5||y>5)DIE("map %d has a 6-chain",NM);
        for(int i=1;i<x;i++)for(int j=1;j<y;j++)I[v]|=1u<<bit(i,j);}
      int s=0;while(s<70&&cell[s]!=I[v])s++;if(s==70)DIE("state not in list");st[v]=s;if(!seen.insert(s).second)DIE("two points same state");}
    if(n>=2&&(st[0]!=0||st[1]!=1))DIE("first states");
    int m=NM++; mstates.push_back(st); for(int s=0;s<70;s++)setb(S0+s,m,seen.count(s));
    for(int u=0;u<n;u++)for(int v=u+1;v<n;v++){int i=min(st[u],st[v]),j=max(st[u],st[v]),p=7*pairn(i,j);setb(p+1,m,st[u]<st[v]);for(int k=2;k<=4;k++){setb(p+k,m,a[u][v]-1>=k);setb(p+3+k,m,b[u][v]-1>=k);}
      if(!(DR[st[u]][st[v]]>>bit(a[u][v]-1,b[u][v]-1)&1))DIE("label outside domain");}
    vector<unsigned char> ce(n*n,0),ue(n*n,0);
    for(int x=0;x<n;x++)for(int y=0;y<n;y++)if(x!=y){int e=CEi[st[x]][st[y]];if(e){setb(e,m,0);setb(e+1,m,0);}for(int z=0;z<n;z++)if(z!=x&&z!=y){int id=C5idx[st[x]][st[y]][st[z]];if(id)for(int k=0;k<6;k++)setb(id+k,m,0);}} // false unless chronological
    // chains from start s: K[k][b][c]
    for(int s=0;s<n;s++){ vector<unsigned char> C(3*n*n,0),U(3*n*n,0);
      for(int x=s+1;x<n;x++)for(int y=x+1;y<n;y++)(cup(s,x,y)?U:C)[x*n+y]=1;
      for(int k=1;k<3;k++)for(int x=s+1;x<n;x++)for(int y=x+1;y<n;y++)for(int z=y+1;z<n;z++){if(C[((k-1)*n+x)*n+y]&&!cup(x,y,z))C[(k*n+y)*n+z]=1;if(U[((k-1)*n+x)*n+y]&&cup(x,y,z))U[(k*n+y)*n+z]=1;}
      for(int x=s+1;x<n;x++)for(int y=x+1;y<n;y++){int id=C5idx[st[s]][st[x]][st[y]];if(!id)DIE("no chain variable");for(int k=0;k<3;k++){setb(id+2*k,m,C[(k*n+x)*n+y]);setb(id+2*k+1,m,U[(k*n+x)*n+y]);}ce[s*n+y]|=C[(2*n+x)*n+y];ue[s*n+y]|=U[(2*n+x)*n+y];}
      for(int y=s+2;y<n;y++){int e=CEi[st[s]][st[y]];if(e){setb(e,m,ce[s*n+y]);setb(e+1,m,ue[s*n+y]);}if(ce[s*n+y]&&ue[s*n+y])DIE("8-gon in map %d",m);}}
    // orientations in state order
    for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)for(int z=y+1;z<n;z++){int s[3]={st[x],st[y],st[z]};bool odd=((s[0]>s[1])+(s[0]>s[2])+(s[1]>s[2]))&1;sort(s,s+3);setb(16906+trip(s[0],s[1],s[2]),m,cup(x,y,z)!=odd);}
  } fclose(f);
}
// ---- semantic test
long long cnt[16],viol=0,nonvac[16],pairsN=0; const char*nm[16]={"pair impossible","label outside domain","orientation forced","threshold monotone","transitive order","growth/ceiling","C3/U3 start","not CE and UE","C5->CE,U5->UE","four-point rule","chain step","?","?","?","?","?"};
static const int P3[6][3]={{0,1,2},{0,2,1},{1,0,2},{1,2,0},{2,0,1},{2,1,0}};
bool triple_sem(vector<int>&L,vector<int>&G,bool plain,bool useDom){ // L non-selector literals over states G (2 or 3): true in every order / colour / labels allowed?
  int n=G.size(); auto&D=plain?DP:DR; int np=n==2?2:6;
  for(int o=0;o<np;o++){int q[3]; if(n==2){q[0]=G[o];q[1]=G[1-o];}else for(int i=0;i<3;i++)q[i]=G[P3[o][i]];
    int pos[70];for(int i=0;i<n;i++)pos[q[i]]=i; bool sat=false; vector<int> rest;
    for(int l:L){Var&x=var[abs(l)];if(x.t==BEF){bool t=pos[x.a]<pos[x.b];if((l>0)==t)sat=true;}else rest.push_back(l);} if(sat)continue;
    if(useDom&&(!D[q[0]][q[1]]||(n==3&&(!D[q[1]][q[2]]||!D[q[0]][q[2]]))))continue;
    unsigned full=0xffff; unsigned d01=useDom?D[q[0]][q[1]]:full,d12=n==3?(useDom?D[q[1]][q[2]]:full):1u,d02=n==3?(useDom?D[q[0]][q[2]]:full):1u; bool m01=false,m12=false,m02=false;
    for(int l:rest){Var&x=var[abs(l)];if(x.t==CAP||x.t==CUP){int lo=min(pos[x.a],pos[x.b]),hi=max(pos[x.a],pos[x.b]);if(lo==0&&hi==1)m01=true;else if(lo==1)m12=true;else m02=true;}}
    for(int col=0;col<(n==3?2:1);col++)for(int e=0;e<16;e++)if(d01>>e&1)for(int f=0;f<16;f++)if(d12>>f&1){
      if(n==3){if(col==0&&!(f/4>e/4))continue;if(col==1&&!(f%4>e%4))continue;}
      for(int g=0;g<16;g++)if(d02>>g&1){bool ok=false;
        for(int l:rest){Var&x=var[abs(l)];bool t;if(x.t==ORI){int s0=pos[x.a],s1=pos[x.b],s2=pos[x.c];bool odd=((s0>s1)+(s0>s2)+(s1>s2))&1;t=(col==1)!=odd;}
          else{int lo=min(pos[x.a],pos[x.b]),hi=max(pos[x.a],pos[x.b]);int z=(lo==0&&hi==1)?e:lo==1?f:g;t=(x.t==CAP?z/4+1:z%4+1)>=x.k;} if((l>0)==t){ok=true;break;}}
        if(!ok)return false; if(!m02)break;}
    }}
  return true;
}
int classify(vector<int>&c){
  vector<int> L,G; for(int l:c){int v=abs(l);if(v>NV||var[v].t==NONE)DIE("unknown variable %d",l);if(var[v].t==SEL){if(l>0)return -1;G.push_back(var[v].a);}else L.push_back(l);}
  bool in[70]={0};for(int s:G)in[s]=true; int nt[10]={0};
  for(int l:L){Var&x=var[abs(l)];nt[x.t]++;if(!in[x.a]||!in[x.b])return -2;if((x.t==ORI||x.t==CK||x.t==UK)&&!in[x.c])return -2;}
  sort(G.begin(),G.end());if(adjacent_find(G.begin(),G.end())!=G.end())return -3;
  int nch=nt[CK]+nt[UK]+nt[CEV]+nt[UEV],nge=nt[CAP]+nt[CUP],n=G.size();
  if(!nch&&n<=3){ // only pair- and triple-level variables
    int f=nt[ORI]==1&&!nt[BEF]&&!nge?2:nt[BEF]==1&&!nge&&!nt[ORI]?0:nt[BEF]==1&&nge&&!nt[ORI]?1:!nt[BEF]&&nge&&!nt[ORI]?3:nt[BEF]==3&&!nge&&!nt[ORI]?4:nt[BEF]==2&&nt[ORI]==1&&nge?5:-4; if(f<0)return -4;
    if(f==2&&!triple_sem(L,G,true,true))pairsN++;   // counts forced-orientation clauses that need the refined domains
    return triple_sem(L,G,false,f<=2)?f:-5; }
  // chronological edges u->v from "not (u before v)" literals
  vector<pair<int,int>> E; vector<int> O,X; for(int l:L){Var&x=var[abs(l)];if(x.t==BEF)E.push_back(l<0?make_pair((int)x.a,(int)x.b):make_pair((int)x.b,(int)x.a));else if(x.t==ORI)O.push_back(l);else X.push_back(l);}
  if(!nch&&n==4&&E.size()==3&&O.size()==4&&L.size()==7){ int nx[70],in2[70];memset(nx,-1,sizeof nx);memset(in2,0,sizeof in2);for(auto&e:E){if(nx[e.first]>=0)return -6;nx[e.first]=e.second;in2[e.second]++;}
    int s=-1;for(int g:G)if(!in2[g])s=s<0?g:-9;if(s<0)return -6;int q[4],i=0;for(int x=s;x>=0&&i<4;x=nx[x])q[i++]=x;if(i!=4)return -6;int pos[70];for(i=0;i<4;i++)pos[q[i]]=i;
    int sg[4]={-1,-1,-1,-1}; // the chronological sign pattern this clause refuses: abc,abd,acd,bcd = missing point 3,2,1,0
    for(int l:O){Var&x=var[abs(l)];int a=pos[x.a],b=pos[x.b],d=pos[x.c];bool odd=((a>b)+(a>d)+(b>d))&1;int miss=6-a-b-d;int refused=(l<0);sg[3-miss]=refused^odd;}
    for(i=0;i<4;i++)if(sg[i]<0)return -7; return (sg[0]!=sg[1])+(sg[1]!=sg[2])+(sg[2]!=sg[3])>=2?9:-8; }
  auto osign=[&](int l,int a,int b,int c0){Var&x=var[abs(l)];int pos[70];memset(pos,-1,sizeof pos);pos[a]=0;pos[b]=1;pos[c0]=2;int s0=pos[x.a],s1=pos[x.b],s2=pos[x.c];if(s0<0||s1<0||s2<0)return 9;bool odd=((s0>s1)+(s0>s2)+(s1>s2))&1;return ((l>0)!=odd)?1:-1;}; // +1: literal says a,b,c positive
  if(X.size()==1&&E.size()==2&&O.size()==1&&L.size()==4&&n==3){Var&x=var[abs(X[0])];if(X[0]<0||x.k!=3)return -9;int a=x.a,b=x.b,d=x.c;auto e1=make_pair(a,b),e2=make_pair(b,d);if(!((E[0]==e1&&E[1]==e2)||(E[0]==e2&&E[1]==e1)))return -9;
    int s=osign(O[0],a,b,d);return s==(x.t==CK?1:-1)?6:-9;} // cap: orientation positive or C3
  if(X.size()==2&&L.size()==2&&n==2&&nt[CEV]==1&&nt[UEV]==1){Var&x=var[abs(X[0])],&y=var[abs(X[1])];return X[0]<0&&X[1]<0&&x.a==y.a&&x.b==y.b?7:-10;}
  if(X.size()==2&&L.size()==2&&n==3){int p=X[0],q=X[1];if(p>0)swap(p,q);if(!(p<0&&q>0))return -11;Var&x=var[-p],&y=var[q];return ((x.t==CK&&y.t==CEV)||(x.t==UK&&y.t==UEV))&&x.k==5&&x.a==y.a&&x.c==y.b?8:-11;}
  if(X.size()==2&&E.size()==1&&O.size()==1&&L.size()==4&&n==4){int p=X[0],q=X[1];if(p>0)swap(p,q);if(!(p<0&&q>0))return -12;Var&x=var[-p],&y=var[q];if(x.t!=y.t||y.k!=x.k+1||x.a!=y.a||y.b!=x.c||E[0]!=make_pair((int)x.c,(int)y.c))return -12;
    int s=osign(O[0],x.b,x.c,y.c);return s==(x.t==CK?1:-1)?10:-12;}
  return -13;
}
int main(int ac,char**av){
  init(); load(av[2]); long long from=atoll(av[3]),to=atoll(av[4]); FILE*f=fopen(av[1],"rb"); 
  long long p=from; if(from){fseeko(f,from-1,SEEK_SET);int ch;while((ch=getc_unlocked(f))!='\n'&&ch!=EOF)p++; } // start at the first line that starts at >= from
  long long lines=0; vector<int> c; V all; for(int i=0;i<8;i++)((uint64_t*)&all)[i]=~0ull; int tailm=512-NM; 
  while(p<to){ c.clear(); int ch; bool end=false;
    while(true){ch=getc_unlocked(f);p++;if(ch==EOF)DIE("eof inside clause");if(ch==' ')continue;if(ch=='\n'){if(!end)DIE("no 0");break;}if(end)DIE("after 0");bool ng=ch=='-';if(ng){ch=getc_unlocked(f);p++;}int v=0,nd=0;while(ch>='0'&&ch<='9'){v=v*10+ch-'0';nd++;ch=getc_unlocked(f);p++;}if(!nd)DIE("bad char %d",ch);ungetc(ch,f);p--;if(v==0)end=true;else c.push_back(ng?-v:v);}
    lines++; int k=classify(c); if(k<0){printf("UNPROVED %d:",k);for(int l:c)printf(" %d",l);puts("");if(++viol>20)return 1;continue;} cnt[k]++;
    V t={0},g=all; for(int l:c){V x=val[abs(l)];t|=l>0?x:~x;if(abs(l)>=S0&&abs(l)<S0+70)g&=x;}
    bool bad=false,nv=false; for(int i=0;i<8;i++){uint64_t m=(i+1)*64<=NM?~0ull:i*64>=NM?0:((1ull<<(NM-i*64))-1);if(~((uint64_t*)&t)[i]&m)bad=true;if(((uint64_t*)&g)[i]&m)nv=true;}
    if(nv)nonvac[k]++; if(bad){printf("FALSE ON A MAP:");for(int l:c)printf(" %d",l);puts("");if(++viol>20)return 1;}
  }
  printf("maps %d lines %lld viol %lld forcedNeedRefined %lld |",NM,lines,viol,pairsN); for(int i=0;i<11;i++)printf(" [%s] %lld used-by-a-map %lld;",nm[i],cnt[i],nonvac[i]); puts("");
}
