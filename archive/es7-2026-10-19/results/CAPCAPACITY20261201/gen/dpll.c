// Search for a small case tree: Grassmann-Pluecker propagation (rank 3, with rotation), leaves are contradictions or convex heptagons.
// input file: n, rot[0..n-1], nO (index of centre or -1), m facts (i j k meaning chi(i,j,k)>0)
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#define MAXN 31
static int n, rot_[MAXN], cen; static int tid[MAXN][MAXN][MAXN]; static int NT; static int TI[4600],TJ[4600],TK[4600];
static signed char par[MAXN][MAXN][MAXN]; // parity of (i,j,k) w.r.t. sorted
typedef struct { int a[6]; signed char s[6]; } Rel; // chi-values of 6 triples: pairs (0,5),(1,4),(2,3); sign products
static Rel *rels; static int NR; static int **occ; static int *nocc;
static signed char val[4600]; static int trail[4600], tl; static int rty[4600], rid[4600]; static int crt, crid; static int RX[800000][5]; static int rotT[4600]; static signed char rotS[4600];
static unsigned int posm[MAXN][MAXN]; // bitmask w: chi(i,j,w)>0
static int conflict;
static void setmask(int t,int v,int on){ int i=TI[t],j=TJ[t],k=TK[t]; int p[3]; if(v>0){p[0]=i;p[1]=j;p[2]=k;} else {p[0]=i;p[1]=k;p[2]=j;}
  for(int r=0;r<3;r++){ int a=p[r],b=p[(r+1)%3],c=p[(r+2)%3]; if(on) posm[a][b]|=1u<<c; else posm[a][b]&=~(1u<<c);} }
static int assignr(int t,int v,int ty,int id){ if(val[t]){ if(val[t]!=v){conflict=1;crt=ty;crid=id;return 0;} return 1;} val[t]=v; rty[t]=ty; rid[t]=id; trail[tl++]=t; setmask(t,v,1); return 1; }
static int assign(int t,int v){ return assignr(t,v,0,t); }
static inline int prop_rel(Rel*r){
  int v[6]; int unk=-1,cnt=0; for(int q=0;q<6;q++){ v[q]=val[r->a[q]]*r->s[q]; if(!v[q]){unk=q;cnt++;} }
  if(cnt>1) return 1;
  int T1=v[0]*v[5], T2=-v[1]*v[4], T3=v[2]*v[3];
  if(cnt==0){ if(T1==T2&&T2==T3){conflict=1;crt=2;crid=(int)(r-rels);return 0;} return 1; }
  int u,other; int need=0;
  if(unk==0||unk==5){ if(T2==T3){ need=-T2; other=(unk==0)?v[5]:v[0]; } else return 1; }
  else if(unk==1||unk==4){ if(T1==T3){ need=-T1; other=-((unk==1)?v[4]:v[1]); } else return 1; }
  else { if(T1==T2){ need=-T1; other=(unk==2)?v[3]:v[2]; } else return 1; }
  u=need*other; // value of v[unk]
  return assignr(r->a[unk],u*r->s[unk],2,(int)(r-rels));
}
static int qh;
static int propagate(void){ while(qh<tl){ int t=trail[qh++]; int t2=rotT[t]; if(!assignr(t2,val[t]*rotS[t],1,t)) return 0;
    for(int x=0;x<nocc[t];x++) if(!prop_rel(&rels[occ[t][x]])) return 0; } return 1; }
static int hv[8];
static int hrec(int d,unsigned cand){ if(d==7) return 1; while(cand){ int w=__builtin_ctz(cand); cand&=cand-1; unsigned c2=cand; // order matters, so recompute
    unsigned full=~0u; (void)full; hv[d]=w; unsigned c=~0u; for(int i=0;i<d&&c;i++) for(int j=i+1;j<=d;j++) c&=posm[hv[i]][hv[j]]; if(d<1) c=~0u; if(__builtin_popcount(c)+d+1>=7 || d+1==7) if(hrec(d+1,c)) return 1; (void)c2; } return 0; }
static int find_hept(void){ // v0 smallest index
  for(int a=0;a<n;a++) for(int b=0;b<n;b++) if(b!=a){ unsigned c=posm[a][b]; unsigned mask=~((1u<<(a+1))-1); if(b<a) continue; hv[0]=a;hv[1]=b; unsigned cc=c&mask; 
      // extend
      int stack=0;(void)stack; 
      // recursion from depth 2
      int ok=0; unsigned cand=cc; while(cand){ int w=__builtin_ctz(cand); cand&=cand-1; hv[2]=w; unsigned c3=posm[a][b]&posm[a][w]&posm[b][w]&mask; if(__builtin_popcount(c3)<4) continue; ok=0; 
        // depth 3..6
        unsigned cst[8]; int d=3; cst[3]=c3; unsigned it[8]; it[3]=c3; while(d>=3){ if(!it[d]){ d--; continue;} int z=__builtin_ctz(it[d]); it[d]&=it[d]-1; hv[d]=z; if(d==6){ ok=1; break;} unsigned nc=cst[d]; for(int i=0;i<d;i++) nc&=posm[hv[i]][z]; if(__builtin_popcount(nc)>=6-d){ d++; cst[d]=nc; it[d]=nc; } }
        if(ok) return 1; } }
  return 0; }
static void undo(int to){ while(tl>to){ int t=trail[--tl]; setmask(t,val[t],0); val[t]=0; } qh=to; conflict=0; }
static int try_(int t,int v,int *hep){ *hep=0; int save=tl; conflict=0; if(!assign(t,v)||!propagate()) return 0; if(find_hept()){*hep=1; return 0;} (void)save; return 1; }
static void pfact(FILE*o,int t){ int i=TI[t],j=TJ[t],k=TK[t]; if(val[t]<0){int z=j;j=k;k=z;} fprintf(o,"F %d %d %d ",i,j,k); if(rty[t]==0) fprintf(o,"D\n"); else if(rty[t]==1) fprintf(o,"T %d %d %d\n",TI[rid[t]],TJ[rid[t]],TK[rid[t]]); else fprintf(o,"R %d %d %d %d %d\n",RX[rid[t]][0],RX[rid[t]][1],RX[rid[t]][2],RX[rid[t]][3],RX[rid[t]][4]); }
static void pconf(FILE*o,int hep){ if(hep){ fprintf(o,"H"); for(int i=0;i<7;i++) fprintf(o," %d",hv[i]); fprintf(o,"\n"); } else if(crt==1) fprintf(o,"CT %d %d %d\n",TI[crid],TJ[crid],TK[crid]); else fprintf(o,"CR %d %d %d %d %d\n",RX[crid][0],RX[crid][1],RX[crid][2],RX[crid][3],RX[crid][4]); }
static long nodes,leaves; static double t0,limit; static FILE*out;
static double now(void){ struct timespec ts; clock_gettime(CLOCK_MONOTONIC,&ts); return ts.tv_sec+1e-9*ts.tv_nsec; }
static int maxd; static int allowed[4600];
static void leafblock(int t,int v){ int h; int s=tl; int ok=try_(t,v,&h); fprintf(out,"LEAF\n"); for(int q=s;q<tl;q++) pfact(out,trail[q]); if(ok) fprintf(out,"ERR\n"); else pconf(out,h); fprintf(out,"E\n"); undo(s); }
static void stepblock(int t,int v){ int h; int s=tl; try_(t,v,&h); fprintf(out,"STEP\n"); for(int q=s;q<tl;q++) pfact(out,trail[q]); fprintf(out,"E\n"); }
static int dfs(int depth){ nodes++; if(depth>maxd) maxd=depth; if(now()-t0>limit) return -1;
  // failed literal probing and choice
  int best=-1; double bs=-1; int base=tl; 
  for(;;){ best=-1; bs=-1; int forced=0; 
    for(int t=0;t<NT;t++) if(!val[t]&&allowed[t]){ // representative of rotation class
      int h1,h2; int s=tl; int ok1=try_(t,1,&h1); int g1=tl-s; undo(s); int ok2=try_(t,-1,&h2); int g2=tl-s; undo(s);
      if(!ok1&&!ok2){ // both fail: leaf pair
        fprintf(out,"B %d %d %d\n",TI[t],TJ[t],TK[t]); leafblock(t,1); leafblock(t,-1); leaves+=2; return 1; }
      if(!ok1||!ok2){ // forced
        int v=ok1?1:-1; fprintf(out,"%c %d %d %d\n",ok1?'P':'M',TI[t],TJ[t],TK[t]); leaves++; leafblock(t,-v); stepblock(t,v); forced=1; if(now()-t0>limit) return -1; }
      else { double sc=(double)g1*g2; if(sc>bs){bs=sc;best=t;} } }
    if(!forced) break; }
  if(best<0){ fprintf(out,"OPEN\n"); return 0; }
  fprintf(out,"B %d %d %d\n",TI[best],TJ[best],TK[best]); (void)base;
  int s=tl; { stepblock(best,1); int r=dfs(depth+1); if(r!=1) return r; } undo(s);
  { stepblock(best,-1); int r=dfs(depth+1); if(r!=1) return r; } undo(s);
  return 1; }
int main(int argc,char**argv){ FILE*f=fopen(argv[1],"r"); limit=atof(argv[2]); out=fopen(argv[3],"w"); t0=now(); int m; if(fscanf(f,"%d",&n)!=1) return 2; for(int i=0;i<n;i++) if(fscanf(f,"%d",&rot_[i])!=1) return 2; if(fscanf(f,"%d %d",&cen,&m)!=2) return 2;
  for(int i=0;i<n;i++) for(int j=i+1;j<n;j++) for(int k=j+1;k<n;k++){ TI[NT]=i;TJ[NT]=j;TK[NT]=k; int p[3]={i,j,k}; int P[6][3]={{0,1,2},{1,2,0},{2,0,1},{0,2,1},{2,1,0},{1,0,2}}; for(int q=0;q<6;q++){ int a=p[P[q][0]],b=p[P[q][1]],c=p[P[q][2]]; tid[a][b][c]=NT; par[a][b][c]=q<3?1:-1; } NT++; }
  for(int t=0;t<NT;t++){ int a=rot_[TI[t]],b=rot_[TJ[t]],c=rot_[TK[t]]; if(a==b||b==c||a==c){ rotT[t]=t; rotS[t]=1; } else { rotT[t]=tid[a][b][c]; rotS[t]=par[a][b][c]; } }
  rels=malloc(sizeof(Rel)*800000); nocc=calloc(NT,sizeof(int)); int cap=0; for(int pass=0;pass<2;pass++){ NR=0; if(pass){ occ=malloc(sizeof(int*)*NT); for(int t=0;t<NT;t++){ occ[t]=malloc(sizeof(int)*nocc[t]); nocc[t]=0; } }
    for(int x=0;x<n;x++) for(int p=0;p<n;p++) if(p!=x) for(int q=p+1;q<n;q++) if(q!=x) for(int r=q+1;r<n;r++) if(r!=x) for(int s=r+1;s<n;s++) if(s!=x){ Rel R; int o[4]={p,q,r,s}; int pr[6][2]={{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}}; for(int e=0;e<6;e++){ int u=o[pr[e][0]],v=o[pr[e][1]]; R.a[e]=tid[x][u][v]; R.s[e]=par[x][u][v]; if(pass) occ[R.a[e]][nocc[R.a[e]]++]=NR; else nocc[R.a[e]]++; } if(pass){ rels[NR]=R; RX[NR][0]=x;RX[NR][1]=p;RX[NR][2]=q;RX[NR][3]=r;RX[NR][4]=s;} NR++; } }
  (void)cap;
  for(int i=0;i<m;i++){ int a,b,c; if(fscanf(f,"%d %d %d",&a,&b,&c)!=3) return 2; if(!assign(tid[a][b][c],par[a][b][c])){ printf("immediate conflict in facts\n"); return 0; } }
  if(!propagate()){ printf("closure contradiction\n"); return 0; }
  if(find_hept()){ fprintf(out,"BASE\n"); for(int q=0;q<tl;q++) pfact(out,trail[q]); fprintf(out,"E\nLEAF\n"); pconf(out,1); fprintf(out,"E\n"); fclose(out); printf("closure heptagon"); for(int i=0;i<7;i++) printf(" %d",hv[i]); printf("\n"); return 0; }
  fprintf(out,"BASE\n"); for(int q=0;q<tl;q++) pfact(out,trail[q]); fprintf(out,"E\n");
  int unk=0; for(int t=0;t<NT;t++){ allowed[t]=0; if(!val[t]){ unk++; if(TI[t]!=cen&&TJ[t]!=cen&&TK[t]!=cen){ int t1=rotT[t],t2=rotT[t1]; if(t<=t1&&t<=t2) allowed[t]=1; } } }
  int al=0; for(int t=0;t<NT;t++) al+=allowed[t]; printf("triples %d known %d unknown %d branch classes %d\n",NT,tl,unk,al); fflush(stdout);
  int r=dfs(0); printf("result %d nodes %ld leaves %ld maxdepth %d time %.1f\n",r,nodes,leaves,maxd,now()-t0); fclose(out); return 0; }
