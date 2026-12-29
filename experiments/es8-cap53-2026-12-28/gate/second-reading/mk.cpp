// makes maps.bin: given maps, their 4 symmetric images, random sub-maps, random greedy real point sets of the class
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <random>
#include <algorithm>
using namespace std; typedef vector<vector<vector<char>>> Mp; mt19937_64 rng(777);
Mp mkm(int n){return Mp(n,vector<vector<char>>(n,vector<char>(n,0)));}
bool inK(const Mp&c){int n=c.size();vector<vector<int>>a(n,vector<int>(n,2)),b=a;
 for(int v=0;v<n;v++)for(int u=0;u<v;u++)for(int t=0;t<u;t++){if(c[t][u][v])b[u][v]=max(b[u][v],b[t][u]+1);else a[u][v]=max(a[u][v],a[t][u]+1);if(a[u][v]>5||b[u][v]>5)return false;}
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)for(int l=k+1;l<n;l++)if((c[i][j][k]!=c[i][j][l])+(c[i][j][l]!=c[i][k][l])+(c[i][k][l]!=c[j][k][l])>1)return false;
 for(int s=0;s<n;s++){vector<vector<int>>A(n,vector<int>(n,0)),B=A;vector<int>x(n,0),y(n,0);for(int v=s+1;v<n;v++)for(int u=s+1;u<v;u++){if(c[s][u][v]){B[u][v]=3;}else A[u][v]=3;for(int t=s+1;t<u;t++){if(c[t][u][v]){if(B[t][u])B[u][v]=max(B[u][v],B[t][u]+1);}else if(A[t][u])A[u][v]=max(A[u][v],A[t][u]+1);}x[v]=max(x[v],A[u][v]);y[v]=max(y[v],B[u][v]);}
  for(int v=0;v<n;v++)if(x[v]>=3&&y[v]>=3&&x[v]+y[v]-2>=8)return false;} return true;}
void wr(FILE*f,const Mp&c){int n=c.size();fwrite(&n,4,1,f);for(auto&p:c)for(auto&q:p)fwrite(q.data(),1,n,f);}
int main(int ac,char**av){FILE*o=fopen(av[1],"wb");vector<Mp> B;
 for(int i=2;i<ac;i++){FILE*f=fopen(av[i],"rb");int n;if(fread(&n,4,1,f)!=1)return 1;Mp c=mkm(n);for(int a=0;a<n;a++)for(int b=0;b<n;b++)if((int)fread(c[a][b].data(),1,n,f)!=n)return 1;fclose(f);
  for(int s=0;s<4;s++){Mp d=mkm(n);for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int e=b+1;e<n;e++)d[a][b][e]=((s&2)?c[n-1-e][n-1-b][n-1-a]:c[a][b][e])^(s&1);if(!inK(d)){printf("%s sym %d not in class\n",av[i],s);return 1;}B.push_back(d);wr(o,d);}}
 int tot=B.size(); printf("base maps with images %d, all in the class\n",tot);
 vector<int> sz; while(tot<412){Mp&c=B[rng()%B.size()];double p=0.15+0.84*(rng()%1000)/1000;vector<int>k;for(int i=0;i<(int)c.size();i++)if((rng()%100000)/1e5<p)k.push_back(i);int n=k.size();if(n<3)continue;Mp d=mkm(n);for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int e=b+1;e<n;e++)d[a][b][e]=c[k[a]][k[b]][k[e]];wr(o,d);tot++;}
 while(tot<512){int R=1<<20;vector<pair<long,long>>P;for(int t=0;t<250&&P.size()<30;t++){pair<long,long>q;if(P.size()<3||rng()%2){q={(long)(rng()%R),(long)(rng()%R)};}else{auto z=P[rng()%P.size()];int r=1<<(6+rng()%14);q={z.first+(long)(rng()%(2*r))-r,z.second+(long)(rng()%(2*r))-r};}
   auto Q=P;Q.push_back(q);sort(Q.begin(),Q.end());int n=Q.size();bool ok=true;for(int i=0;i+1<n;i++)if(Q[i].first==Q[i+1].first)ok=false;Mp d=mkm(n);for(int a=0;a<n&&ok;a++)for(int b=a+1;b<n;b++)for(int e=b+1;e<n;e++){long D=(Q[b].first-Q[a].first)*(Q[e].second-Q[a].second)-(Q[b].second-Q[a].second)*(Q[e].first-Q[a].first);if(!D)ok=false;d[a][b][e]=D>0;}
   if(ok&&inK(d))P=Q;}
  int n=P.size();Mp d=mkm(n);for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int e=b+1;e<n;e++)d[a][b][e]=(P[b].first-P[a].first)*(P[e].second-P[a].second)-(P[b].second-P[a].second)*(P[e].first-P[a].first)>0;wr(o,d);sz.push_back(n);tot++;}
 sort(sz.begin(),sz.end());printf("real random sets: sizes %d..%d median %d; total maps %d\n",sz[0],sz.back(),sz[sz.size()/2],tot);}
