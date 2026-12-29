// inc3 = inc2 (pilot) with one change: the process ends with fflush and _exit, because the destructor order crashed after a model. inc3 TOP START TAIL POOL DIR SECONDS (FULL.bin from env FULL): when a model violates fewer than 1,000 clauses of POOL, up to 4,000 violated clauses of FULL (all geometry clauses, A3/full.py) are added per round; exit 10 = a model of FULL.
// inc TOP START TAIL POOL DIR SECONDS: lazy loop in ONE CaDiCaL 2.1.3 solver (library): solve; a model adds the clauses of POOL that it violates and the search goes on with all learned clauses.
// UNSAT: trims the recorded derivation backwards from the empty clause and writes DIR/trim.cnf (used original clauses, renumbered 1..k) and DIR/trim.lrat (text LRAT). Untrusted: cake_lpr checks them.
// exit 20 = UNSAT, 10 = a model satisfies the whole pool (DIR/model), 0 = time limit (open).
#include <cadical.hpp>
#include <cadical/tracer.hpp>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <ctime>
#include <string>
#include <vector>
#include <unordered_map>
#include <algorithm>
#include <sys/mman.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>
using namespace std; typedef uint64_t u64;
static double cpu(){return (double)clock()/CLOCKS_PER_SEC;}
struct T:CaDiCaL::Tracer{ FILE*f; u64 pos=0; vector<u64> did,off; vector<u64> oid; vector<u64> ost{0}; vector<int> olit; u64 empty=0; unordered_map<u64,int> dummy; static inline void pv(FILE*f,u64&pos,u64 x){while(x>127){putc_unlocked((x&127)|128,f);x>>=7;pos++;}putc_unlocked(x,f);pos++;}
 void add_original_clause(u64 id,bool,const vector<int>&c,bool restored) override { if(restored)return; oid.push_back(id); olit.insert(olit.end(),c.begin(),c.end()); ost.push_back(olit.size()); if(c.empty()&&!empty)empty=id; }
 void add_derived_clause(u64 id,bool,const vector<int>&c,const vector<u64>&a) override { if(empty)return; did.push_back(id); off.push_back(pos); pv(f,pos,c.size()); for(int l:c)pv(f,pos,l>0?2ull*l:-2ll*l+1); pv(f,pos,a.size()); for(u64 x:a)pv(f,pos,id-x); if(c.empty())empty=id; } };
struct Q:CaDiCaL::Terminator{ double lim; bool terminate() override {return cpu()>lim;} };
static void rd(const char*n,vector<int>&v){ FILE*f=fopen(n,"r"); if(!f){perror(n);exit(2);} int c; while((c=getc_unlocked(f))!=EOF){ if(c=='-'||(c>='0'&&c<='9')){ bool m=c=='-'; if(m)c=getc_unlocked(f); int x=0; while(c>='0'&&c<='9'){x=x*10+c-'0';c=getc_unlocked(f);} v.push_back(m?-x:x);} } fclose(f); }
int main(int n,char**v){ int top=atoi(v[1]); string D=v[5]; double lim=atof(v[6]); vector<int> S,P; rd(v[2],S); rd(v[3],S); rd(v[4],P); CaDiCaL::Solver s; s.configure("unsat"); for(int i=7;i<n;i++){ char*e=strchr(v[i],'='); *e=0; if(!s.set(v[i],atoi(e+1))){fprintf(stderr,"bad option %s\n",v[i]);return 2;} } T t; t.f=fopen((D+"/raw.bin").c_str(),"w"); setvbuf(t.f,0,_IOFBF,1<<22); s.connect_proof_tracer(&t,true); Q q; q.lim=lim; s.connect_terminator(&q); s.reserve(top);
 for(int l:S)s.add(l); printf("CaDiCaL %s, start clauses %zu\n",s.version(),t.oid.size()); fflush(stdout); vector<signed char> val(top+1); int r; double t0=cpu(); int k=0; long tot=0; const char*fn=getenv("FULL"); if(!fn){fputs("FULL not set\n",stderr);return 2;} int ff=open(fn,O_RDONLY); struct stat fs; if(ff<0||fstat(ff,&fs)){perror(fn);return 2;} const int*F=(const int*)mmap(0,fs.st_size,PROT_READ,MAP_SHARED,ff,0); size_t nF=fs.st_size/4; if(F==MAP_FAILED||F[nF-1]){fputs("bad FULL\n",stderr);return 2;}
 for(;;){ r=s.solve(); k++; double c=cpu(); printf("round %d result %d after %.1f s (this round %.1f s), derived clauses %zu\n",k,r,c,c-t0,t.did.size()); fflush(stdout); t0=c; if(r!=10)break; for(int i=1;i<=top;i++)val[i]=s.val(i)>0; long a=0; auto scan=[&](const int*P,size_t n,long cap){ long a=0; size_t i=0; while(i<n&&a<cap){ size_t j=i; bool ok=false; while(P[j]){int l=P[j];if(l>0?val[l]:!val[-l])ok=true;j++;} if(!ok){ for(size_t h=i;h<=j;h++)s.add(P[h]); a++; } i=j+1; } return a; }; a=scan(P.data(),P.size(),1l<<60); if(a<1000){ long b=scan(F,nF,4000); if(b)printf("full %ld: ",b); a+=b; } tot+=a; printf("added %ld (sum %ld)\n",a,tot); fflush(stdout); if(!a){ FILE*g=fopen((D+"/model").c_str(),"w"); for(int i=1;i<=top;i++)if(val[i])fprintf(g,"%d\n",i); fclose(g); break; } }
 { FILE*g=fopen((D+"/added.cl").c_str(),"w"); size_t m0=0; m0=count(S.begin(),S.end(),0); for(size_t i=m0;i<t.oid.size();i++){ for(u64 j=t.ost[i];j<t.ost[i+1];j++)fprintf(g,"%d ",t.olit[j]); fputs("0\n",g);} fclose(g); }
 s.statistics(); fflush(stdout); fclose(t.f); if(r!=20||!t.empty){ s.disconnect_proof_tracer(&t); unlink((D+"/raw.bin").c_str()); printf("RESULT %d rounds %d derived %zu cpu %.1f\n",r,k,t.did.size(),cpu()); fflush(0); _exit(r==20?3:r); } s.disconnect_proof_tracer(&t); double ts=cpu();
 // trim
 int fd=open((D+"/raw.bin").c_str(),O_RDONLY); struct stat sb; fstat(fd,&sb); const unsigned char*M=(const unsigned char*)mmap(0,sb.st_size,PROT_READ,MAP_PRIVATE,fd,0); auto gv=[&](const unsigned char*&p){u64 x=0;int h=0;while(*p&128){x|=(u64)(*p++&127)<<h;h+=7;}x|=(u64)*p++<<h;return x;};
 u64 mx=t.empty+1; vector<bool> mk(mx+1); mk[t.empty]=true; u64 nd=0,no=0; for(size_t i=t.did.size();i-->0;) if(mk[t.did[i]]){ nd++; const unsigned char*p=M+t.off[i]; u64 c=gv(p); while(c--)gv(p); u64 a=gv(p); while(a--)mk[t.did[i]-gv(p)]=true; }
 vector<uint32_t> nid(mx+1,0); uint32_t z=0; for(u64 id:t.oid)if(id<=mx&&mk[id])no++; FILE*g=fopen((D+"/trim.cnf").c_str(),"w"); fprintf(g,"p cnf %d %lu\n",s.vars(),(unsigned long)no); for(size_t i=0;i<t.oid.size();i++)if(t.oid[i]<=mx&&mk[t.oid[i]]){ if(nid[t.oid[i]]){fprintf(stderr,"double id\n");return 3;} nid[t.oid[i]]=++z; for(u64 j=t.ost[i];j<t.ost[i+1];j++)fprintf(g,"%d ",t.olit[j]); fputs("0\n",g);} fclose(g);
 g=fopen((D+"/trim.lrat").c_str(),"w"); setvbuf(g,0,_IOFBF,1<<22); auto pn=[&](long x){char b[24];int h=0; if(x<0){putc_unlocked('-',g);x=-x;} do b[h++]='0'+x%10; while(x/=10); while(h)putc_unlocked(b[--h],g); putc_unlocked(' ',g);};
 for(size_t i=0;i<t.did.size();i++)if(mk[t.did[i]]){ nid[t.did[i]]=++z; pn(z); const unsigned char*p=M+t.off[i]; u64 c=gv(p); while(c--){u64 x=gv(p); pn(x&1?-(long)(x>>1):(long)(x>>1));} pn(0); u64 a=gv(p); while(a--){ u64 h=nid[t.did[i]-gv(p)]; if(!h){fprintf(stderr,"missing id\n");return 3;} pn(h);} fputs("0\n",g); } fclose(g);
 printf("trim: raw %lu bytes, derived kept %lu, originals kept %lu, %.1f s\n",(unsigned long)sb.st_size,(unsigned long)nd,(unsigned long)no,cpu()-ts); unlink((D+"/raw.bin").c_str()); printf("RESULT 20 rounds %d derived %zu cpu %.1f\n",k,t.did.size(),ts); fflush(0); _exit(20); }
