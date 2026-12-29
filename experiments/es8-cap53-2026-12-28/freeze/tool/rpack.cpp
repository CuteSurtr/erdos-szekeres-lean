// rpack: lossless store for trimmed text LRAT proofs whose clauses are the resolvents of their hints (RUP chains of CaDiCaL).
//   rpack c trim.cnf trim.lrat out.rp     rpack d trim.cnf out.rp > canon.lrat
// The canonical proof (= the output of d, the file that cake_lpr must accept) has the same clauses, ids and hint order; literals are sorted by variable, and every clause is deleted
// right after its last use. Literals are not stored: they are recomputed by resolution. Clauses that are not the resolvent are stored in full. Nothing here is trusted: check the output of d with cake_lpr.
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <cstring>
#include <vector>
#include <algorithm>
using namespace std; typedef long long ll; typedef uint32_t u32; typedef uint64_t u64;
static bool ENC; static FILE*io; static u32 x1=0,x2=0xffffffffu,xx=0;
struct M{uint16_t a=32768,b=32768;};
static inline int bit(M&m,int y=0){ u32 p=((u32)m.a+m.b)>>1; if(p<64)p=64; if(p>65472)p=65472; u32 mid=x1+(u32)(((u64)(x2-x1)*p)>>16); if(!ENC)y=xx<=mid; if(y)x2=mid; else x1=mid+1;
 if(y){m.a+=(65535-m.a)>>4;m.b+=(65535-m.b)>>7;}else{m.a-=m.a>>4;m.b-=m.b>>7;}
 while(((x1^x2)>>24)==0){ if(ENC)putc_unlocked(x2>>24,io); else xx=(xx<<8)|(getc_unlocked(io)&255); x1<<=8; x2=(x2<<8)|255; } return y; }
static M mf[4096][32], mg[64][64], mt[64][64][8], ms[4096], mraw;
static u64 num(int c,u64 v=0){ int n=0; if(ENC){while((v>>n)>1)n++;} int i=0; while(bit(mg[c][i],i<n))i++; n=i; u64 r=1; for(int k=n-1;k>=0;k--){ int y=(v>>k)&1; if(n-1-k<3) y=bit(mt[c][n][(r&((1<<(n-1-k))-1))|(1<<(n-1-k))],y); else {M q; y=bit(q,y);} r=r*2+y; } return r; } // v>=1
static vector<int> pool; static vector<u64> st; static vector<char> mk; static vector<int> cur; static vector<u32> s1,ls; static vector<u32> r0,r1; struct E2{u32 k,v;}; static vector<E2> s2(1<<24);
static inline int ix(int l){return l>0?2*l:-2*l+1;}
static inline int clash(u32 h,int&p){ int c=0; for(u64 i=st[h];i<st[h+1];i++) if(mk[ix(-pool[i])]){c++;p=pool[i];} return c; }
static inline void add(u32 h,int piv){ if(piv)mk[ix(-piv)]=0; for(u64 i=st[h];i<st[h+1];i++){int l=pool[i]; if(l!=piv&&!mk[ix(l)]){mk[ix(l)]=1;cur.push_back(l);}} if(cur.size()>64+4*0){ size_t j=0; bool dup=cur.size()>200; if(dup){ for(size_t i=0;i<cur.size();i++) if(mk[ix(cur[i])]==1){mk[ix(cur[i])]=2;cur[j++]=cur[i];} cur.resize(j); for(int l:cur)mk[ix(l)]=1; } } }
int main(int a,char**v){ ENC=v[1][0]=='c'; FILE*f=fopen(v[2],"r"); int nv,nc; if(!f||fscanf(f,"p cnf %d %d",&nv,&nc)!=2)return 1; st={0,0}; { int x; for(int i=0;i<nc;i++){while(fscanf(f,"%d",&x)==1&&x)pool.push_back(x); st.push_back(pool.size());} } fclose(f);
 mk.assign(2*nv+2,0); r0.assign(2*nv+2,0); r1=r0; s1.assign(nc+1,0); vector<u32> H; vector<u64> hs{0}; vector<vector<int>> dummy; vector<u32> h; vector<int> c; ll n=0; u32 lastconf=0; static char buf[1<<22];
 vector<char> full; FILE*in=0; if(ENC){in=fopen(v[3],"r"); io=fopen(v[4],"w"); setvbuf(in,buf,_IOFBF,sizeof buf);} else {io=fopen(v[3],"r"); for(int i=0;i<4;i++)xx=(xx<<8)|(getc(io)&255);}
 int hist=0; ll nfull=0; ll cnt[6]={0};
 for(;;){ h.clear(); c.clear(); bool good=true; u32 id=nc+1+n;
  if(ENC){ for(;;){ int ch=getc_unlocked(in); if(ch==EOF){id=0;break;} ll x=0; while(ch>='0'&&ch<='9'){x=x*10+ch-'0';ch=getc_unlocked(in);} while(ch==' ')ch=getc_unlocked(in); if(ch=='d'){while(ch!='\n'&&ch!=EOF)ch=getc_unlocked(in); continue;}
     if(x!=id){fprintf(stderr,"id gap %lld %u\n",x,id);return 2;} int z=0; while(ch!='\n'&&ch!=EOF){ bool ng=ch=='-'; if(ng)ch=getc_unlocked(in); ll y=0; while(ch>='0'&&ch<='9'){y=y*10+ch-'0';ch=getc_unlocked(in);} while(ch==' ')ch=getc_unlocked(in); if(!y){z++;continue;} if(ng)y=-y; if(!z)c.push_back(y); else {h.push_back(y);if(y<=0){fprintf(stderr,"RAT hint\n");return 3;}} } break; }
   bit(mraw,id!=0); if(!id)break;
   sort(c.begin(),c.end(),[](int p,int q){return abs(p)<abs(q);});
   cur.clear(); if(h.empty())good=false; else { add(h.back(),0); for(int k=(int)h.size()-2;k>=0;k--){int p=0; if(clash(h[k],p)!=1){good=false;break;} add(h[k],p);} size_t m=0; for(int l:cur)if(mk[ix(l)]==1){mk[ix(l)]=2;m++;} if(good){ size_t q=0; for(int l:c)q+=mk[ix(l)]==2; good=(m==c.size()&&q==m);} for(int l:cur)mk[ix(l)]=0; }
   bit(ms[0],good); }
  else { if(!bit(mraw))break; good=bit(ms[0]); }
  if(!good){ nfull++; u64 k=num(20,h.size()+1)-1; u64 m=num(21,c.size()+1)-1; h.resize(k);c.resize(m); for(auto&x:h)x=num(22,(u64)x+1)-1; for(auto&x:c){u64 z=num(23,(u64)(x>0?2ll*x:-2ll*x+1)); x=z&1?-(int)(z>>1):(int)(z>>1);} }
  else { size_t K=h.size(),j=K; cur.clear(); u32 p1=0,p2=0; if(!ENC)h.clear(); vector<u32>&R=h; vector<u32> rev; 
   // first (last hint = conflict clause)
   { u32 t=ENC?h[K-1]:0; u32 g=lastconf<ls.size()?ls[lastconf]:0; bool hit=g&&bit(ms[1],t==g); if(hit)t=g; else { bool o=bit(ms[2],t<=(u32)nc); if(o)t=num(1,t); else t=id-num(2,id-t); } if(ls.size()<=max(lastconf,t))ls.resize(max(lastconf,t)+1000000,0); ls[lastconf]=t; lastconf=t; add(t,0); rev.push_back(t); p1=t; }
   for(;;){ u32 t=0; if(ENC){t=rev.size()<K?h[K-1-rev.size()]:0;} // 0 = stop
    u32 hh=(p1*0x9E3779B1u^p2*0x85EBCA6Bu); E2&e=s2[hh>>8]; u32 chk=hh*31+p2; u32 cand[2]={0xffffffffu,0xffffffffu}; int nca=0; if(e.k==chk&&e.v)cand[nca++]=e.v-1; else hist=(hist*2)&0xff; bool two=nca>0; if(s1[p1]){u32 q=s1[p1]-1; if(!nca||q!=cand[0])cand[nca++]=q;}
    bool done=false; int piv=0; for(int i=0;i<nca&&!done;i++){ int p=0; if(cand[i]&&clash(cand[i],p)!=1)continue; bool ty=two&&i==0; done=bit(mf[(ty?1:2)*1024+(hist&0xff)][min((int)rev.size()/2,15)+(cand[i]?0:16)],t==cand[i]); if(ENC)cnt[ty?0:1]+=done; hist=(hist*2+done)&0xff; if(done){t=cand[i];piv=p;} }
    if(!done){ int cs=0; bool stop=bit(ms[64+min((int)rev.size(),200)],t==0); if(stop)t=0; else { int p=0; if(ENC)clash(t,p); int rk=0,L=0; // pivot literal, most recent first
       for(int q=(int)cur.size()-1;q>=0;q--){ int l=cur[q]; if(mk[ix(l)]!=1)continue; mk[ix(l)]=3; if(!L){ bool known=r0[ix(-l)]!=0; bool y=bit(mf[3*1024+min(rk,63)*2+known][min(cs,31)],l==-p); rk++; if(y)L=l; } } for(int l:cur)if(mk[ix(l)]==3)mk[ix(l)]=1;
       if(!L){fprintf(stderr,"no pivot\n");return 4;} piv=-L; int z=ix(piv); bool g=r0[z]&&bit(ms[300+(r0[z]<=(u32)nc)],t==r0[z]); if(g){t=r0[z];if(ENC)cnt[2]++;} else { g=r1[z]&&bit(ms[302+(r1[z]<=(u32)nc)],t==r1[z]); if(g){t=r1[z];if(ENC)cnt[3]++;} else { if(ENC)cnt[4]++; bool o=bit(ms[310],t<=(u32)nc); if(o)t=num(3,t); else t=id-num(4,id-t); } } } }
    s1[p1]=t+1; e.k=chk; e.v=t+1; if(!t)break; { int z=ix(piv); if(r0[z]!=t){r1[z]=r0[z];r0[z]=t;} } add(t,piv); rev.push_back(t); p2=p1; p1=t; }
   if(!ENC){ h.assign(rev.rbegin(),rev.rend()); } c.clear(); for(int l:cur)if(mk[ix(l)]==1){mk[ix(l)]=0;c.push_back(l);} sort(c.begin(),c.end(),[](int p,int q){return abs(p)<abs(q);}); }
  for(int l:c)pool.push_back(l); st.push_back(pool.size()); s1.push_back(0); n++; if(!ENC){H.insert(H.end(),h.begin(),h.end()); hs.push_back(H.size());}
 }
 if(ENC){ for(int i=0;i<4;i++){putc(x1>>24,io);x1<<=8;} fclose(io); fprintf(stderr,"clauses %lld, stored in full %lld; hints by 2-context %lld, 1-context %lld, reason %lld, second reason %lld, explicit %lld\n",n,nfull,cnt[0],cnt[1],cnt[2],cnt[3],cnt[4]); return 0; }
 vector<u32> last(nc+1+n,0); for(ll i=0;i<n;i++)for(u64 j=hs[i];j<hs[i+1];j++)last[H[j]]=i+1; setvbuf(stdout,buf,_IOFBF,sizeof buf); vector<u32> dl;
 auto pn=[&](ll x){char b[24];int k=0; if(x<0){putchar_unlocked('-');x=-x;} do b[k++]='0'+x%10; while(x/=10); while(k)putchar_unlocked(b[--k]);};
 for(ll i=0;i<n;i++){ u32 id=nc+1+i; pn(id); for(u64 j=st[id];j<st[id+1];j++){putchar_unlocked(' ');pn(pool[j]);} fputs_unlocked(" 0",stdout); dl.clear(); for(u64 j=hs[i];j<hs[i+1];j++){putchar_unlocked(' ');pn(H[j]); if(last[H[j]]==i+1){dl.push_back(H[j]);last[H[j]]=0;}} fputs_unlocked(" 0\n",stdout); if(!dl.empty()&&i+1<n){ pn(id); fputs_unlocked(" d",stdout); for(u32 x:dl){putchar_unlocked(' ');pn(x);} fputs_unlocked(" 0\n",stdout);} }
}
