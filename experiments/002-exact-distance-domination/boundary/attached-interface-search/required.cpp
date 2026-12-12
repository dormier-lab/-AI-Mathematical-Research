// Discovery only. All claims use separate exact integer witness verification.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <cstdlib>
using namespace std;
constexpr int MAX=16384;
uint64_t state=42;
int rnd(int n){
    assert(n>0);
    state^=state<<13;state^=state>>7;state^=state<<17;
    return (state>>16)%n;
}
int w,N,V,K,orient,j0,width,loop,style;
vector<int> nt[MAX], nc[MAX],seed;
int cover[MAX],we[MAX],last[MAX],missing[MAX],Cm,mi[MAX];
int pool[MAX],sz,pi[MAX],loss[MAX],gain[MAX],owner[MAX];
void add(int a){
    assert(pi[a]<0); pi[a]=sz;pool[sz++]=a;
    for(int u:nt[a]){
        if(cover[u]==0){
            loss[a]+=we[u];
            for(int j:nc[u])gain[j]-=we[u];
            int b=missing[--Cm];missing[mi[u]]=b;mi[b]=mi[u];
        }
        else if(cover[u]==1)loss[owner[u]]-=we[u];
        owner[u]^=a;cover[u]++;
    }
}
void drop(int a){
    assert(pi[a]>=0);int b=pool[--sz];pool[pi[a]]=b;pi[b]=pi[a];pi[a]=-1;
    for(int u:nt[a]){
        cover[u]--; owner[u]^=a;
        if(!cover[u]){
            loss[a]-=we[u]; for(int j:nc[u])gain[j]+=we[u];
            mi[u]=Cm;missing[Cm++]=u;
        }
        else if(cover[u]==1)loss[owner[u]]+=we[u];
    }
}
int mod(int x){return (x%46+46)%46;}
bool standard(int a,int x,int y,int t=0,int mode=0){
    if(x<0)return false;
    int A=abs(a),b=(a>0?1:-1)*(8-A);
    int r=mod(A*x+b*y-t);
    if(mode==1 && x<3){
        int j=mod((r-A*x)*(A==1?33:1));
        if(A==1){
            if(x==0)return j<=3;
            if(x==1)return (j>=13&&j<=16)||(j>=19&&j<=22)||(j>=33&&j<=36);
            if(x==2)return j==8||j==9||(j>=26&&j<=29);
        }else{
            if(x==0)return j==0||(j>=13&&j<=15)||(j>=21&&j<=23)||j==39;
            if(x==1)return j==0||j==6||j==7||j==14||j==25||(j>=30&&j<=33)||j==39;
            if(x==2)return j==0||j==6||j==7||j==39;
        }
    }
    if(r==0||r==7||r==14||r==21)return true;
    if(mode==1)return false;
    if(A==1){
        if(x==0)return r==2||r==8||r==9||r==15;
        if(x==1)return r==3||r==9||r==10||r==16;
        if(x==2)return r==12||r==19;
    }else{
        if(x==0)return r==13||r==15||r==22||r==23||r==32||r==39;
        if(x==1)return r==32||r==37||r==39;
        if(x==3)return r==28;
    }
    return false;
}
int tx[MAX],ty[MAX];bool pin[MAX],base[MAX];
int mark,hook;
bool barred[MAX];
void make(){
    N=w*width;V=0;seed.clear();fill(barred,barred+N,false);
    assert(w>=4&&width>=8&&(!loop||width%46==0)&&(w+3)*(width+6)<MAX);
    for(int i=0;i<MAX;i++){nt[i].clear();nc[i].clear();pin[i]=false;}
    if(mark>0)pin[mark-1]=true;
    if(mark<0)barred[-mark-1]=true;
    if(hook>0)pin[hook-1]=true;
    if(hook<0)barred[-hook-1]=true;
    for(int i=0;i<w+3;i++)for(int j=loop?0:-3;j<width+(loop?0:3);j++){
        vector<int>neigh;bool hit=false;
        for(int u=-3;u<=3;u++)for(int v=-3;v<=3;v++){
            if(abs(u)+abs(v)!=3 && (u||v))continue;
            int x=i+u,y=j+v;
            if(loop)y=(y+width)%width;
            if(x>=0&&y>=0&&x<w&&y<width){
                if(!barred[x*width+y])neigh.push_back(x*width+y);
            }
            else if(standard(orient,x,y+j0,0,style))hit=true;
        }
        if(!hit){
            if(neigh.empty()){K=-1;return;}
            tx[V]=i;ty[V]=j;
            nc[V]=neigh;
            for(int z:neigh)nt[z].push_back(V);
            if(neigh.size()==1)pin[neigh[0]]=true;
            V++;
        }
    }
    for(int z=0;z<N;z++){
        base[z]=standard(orient,z/width,j0+z%width,0,style);
        if(base[z])seed.push_back(z);
        if(pin[z]&&barred[z]){K=-1;return;}
    }
    K=seed.size()-1;
    if(loop)assert(K==(4*w+10)*(width/46)-1);
    assert(K>=5);
}
void init(int q){
    Cm=V;sz=0;
    for(int i=0;i<max(N,V);i++){
        pi[i]=-1;last[i]=-100000;we[i]=1; cover[i]=owner[i]=loss[i]=0;gain[i]=nt[i].size();mi[i]=missing[i]=i;
    }
    if(q%3==0){
        for(int z=0;z<N;z++)if(!barred[z]&&(base[z]||pin[z]))add(z);
    }else{
        int alt=orient,t=0;
        if(q%6==1)t=(rnd(2)?7:-7);
        if(q%6==2)t=(rnd(2)?1:-1);
        if(q%6==4)alt=(8-orient)*(rnd(2)?1:-1),t=rnd(46);
        if(q%6==5)alt=-orient,t=rnd(46);
        int d=3+rnd(w-2),start=rnd(width/3+1),end=width-rnd(width/3+1);
        int rough=rnd(3),other=rnd(2);
        for(int z=0;z<N;z++){
            int i=z/width,j=z%width;
            int b=d;
            if(rough==1)b=min(b,3+min(j-start,end-1-j));
            if(rough==2)b=max(3,d-(j-start)/5);
            bool change=i<b&&j>=start&&j<end;
            if(!barred[z]&&(pin[z]||(change?standard(alt,i,j0+j,t,other):base[z])))add(z);
        }
    }
    int h=rnd(3);
    while(sz>K-h){
        int z=rnd(sz);
        if(q%2==0){
            for(int k=0;k<8;k++){int b=rnd(sz);if(!pin[pool[b]]&&loss[pool[b]]<loss[pool[z]])z=b;}
        }
        if(!pin[pool[z]])drop(pool[z]);
    }
}
int record,deep,newcount,firstbad,secondbad;
vector<int> bestset;
void save(){
    if(Cm>record||sz>K)return;
    int changed=0,depth=-1;
    for(int z:seed)if(pi[z]<0)changed++,depth=max(depth,z/width);
    if(Cm==record && make_pair(depth,changed)<=make_pair(deep,newcount))return;
    record=Cm;deep=depth;newcount=changed;bestset.assign(pool,pool+sz);
    firstbad=Cm?tx[missing[0]]:-1;secondbad=Cm?ty[missing[0]]:-1;
}
int bonus[MAX];
bool seek(int tries,int iterations){
    for(int restart=0;restart<tries;restart++){
        init(restart);
        int period=1+rnd(15),mode=rnd(7),block=2+rnd(7);
        for(int iter=0;iter<iterations;iter++){
            if(Cm<=record)save();
            if(!Cm && sz<=K)return true;
            int v=missing[rnd(Cm)],a=-1,b=-1,best=-1000000,tie=0;
            if(sz==K&&mode<=1){
                for(int j:nc[v]){
                    for(int u:nt[j])if(cover[u]==1)bonus[owner[u]]+=we[u];
                    for(int i=0;i<sz;i++){
                        int k=pool[i];if(pin[k])continue;
                        int val=gain[j]-loss[k]+bonus[k]-(iter-last[k]<=block?10000:0)-(iter-last[j]<=2?10000:0);
                        if(val>best){best=val;a=j;b=k;tie=1;}
                        else if(val==best&&rnd(++tie)==0){a=j;b=k;}
                    }
                    for(int u:nt[j])if(cover[u]==1)bonus[owner[u]]=0;
                }
                add(a);drop(b);
            }else{
                for(int j:nc[v]){
                    int val=gain[j]-(iter-last[j]<=2?10000:0);
                    if(val>best){best=val;a=j;tie=1;}
                    else if(val==best&&rnd(++tie)==0){a=j;}
                }
                add(a);
                if(sz>K){
                    best=-1000000;tie=0;
                    for(int i=0;i<sz;i++){
                        int k=pool[i];if(k==a||pin[k])continue;
                        int val=-loss[k]-(iter-last[k]<=block?10000:0);
                        if(val>best){best=val;b=k;tie=1;}
                        else if(val==best&&rnd(++tie)==0)b=k;
                    }
                    drop(b);
                }
            }
            last[a]=iter;if(b>=0)last[b]=iter;
            if(iter%period==0)for(int i=0;i<Cm;i++){
                int u=missing[i];we[u]++;
                for(int j:nc[u])gain[j]++;
            }
            if(iter%350==349 && Cm>=6 && mode>=2){
                for(int h=0;h<3;h++){int z=pool[rnd(sz)]; if(!pin[z])drop(z);}
            }
        }
    }
    return false;
}
int main(int argc,char **argv){
    assert(argc==4);
    state=stoull(argv[1]);int tries=stoi(argv[2]),iterations=stoi(argv[3]);
    while(cin>>orient>>w>>width>>loop>>j0>>style>>mark>>hook){
        make();if(K<0){cout<<"blocked"<<endl;continue;}record=999;deep=-1;newcount=0;bestset.clear();
        bool found=seek(tries,iterations);
        cout<<orient<<" "<<w<<" "<<width<<" "<<loop<<" "<<j0<<" "<<style<<" "<<K<<" "<<record<<" "<<deep<<" "<<newcount<<" "<<firstbad<<" "<<secondbad;
        for(int z:bestset)cout<<" "<<z;
        cout<<endl;
        if(found)break;
    }
}
