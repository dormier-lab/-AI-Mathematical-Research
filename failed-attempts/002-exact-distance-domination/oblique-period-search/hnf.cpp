// Exhaustive search for doubly periodic exact-distance-3 dominating sets.
// C++17; g++ -O3 -std=c++17 -march=native hnf.cpp -o hnf
// Usage: ./hnf MAX_CENTRES [MIN_CENTRES] . No RNG or numerical solver.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <utility>
#include <vector>
using namespace std;
constexpr int MAX=256;
using Bits=bitset<MAX>;
using P=pair<int,int>;
vector<P> ring, disk;
struct Problem {
    int a,b,c,n,m,k;
    Bits U, tile[MAX];
    vector<int> inv[MAX];
    vector<int> ans;
    uint64_t nodes=0;
    int id(int x,int y) const {
        int y1=(y%c+c)%c;
        int x1=x-b*((y-y1)/c);
        return y1*a+(x1%a+a)%a;
    }
    void setup(int A,int B,int C,int M){
        a=A;b=B;c=C;m=M;n=a*c; U.reset();
        for(int i=0;i<n;++i){
            U.set(i); tile[i].reset();inv[i].clear();
            for(auto [x,y]:ring) tile[i].set(id(i%a+x,i/a+y));
        }
        k=tile[0].count();
        for(int i=0;i<n;++i) {
            assert((int)tile[i].count()==k);
            for(auto j=tile[i]._Find_first();j<MAX;j=tile[i]._Find_next(j))
                inv[i].push_back((int)j);
        }
    }
    bool search(Bits need,Bits avail,int rem){
        nodes++;
        const int amt=need.count();
        if(!amt)return true;
        if(!rem || amt>rem*k)return false;
        int limit=amt-(rem-1)*k;
        if(limit<1)limit=1;
        // Every completion has a centre covering at least ceil(amt/rem)
        // remaining targets; more generally the sum of its gains dominates amt.
        int gain[MAX],count[14]={},allowed=0;
        for(auto i=avail._Find_first();i<MAX;i=avail._Find_next(i)){
            gain[i]=(need&tile[i]).count();
            if(gain[i]<limit)avail.reset(i);
            else {count[gain[i]]++;allowed++;}
        }
        int upper=0;
        for(int d=k,r=rem;d>=limit&&r;--d) {
            int num=min(r,count[d]); upper+=num*d; r-=num;
        }
        if(upper<amt)return false;
        int best=14,idx=-1;
        for(auto j=need._Find_first();j<MAX;j=need._Find_next(j)){
            int q=(avail&tile[j]).count(); // T=-T
            if(!q)return false;
            if(q<best){best=q;idx=(int)j;}
        }
        int piv[13];int size=0;
        for(int i:inv[idx])if(avail[i])piv[size++]=i;
        for(int l=0;l<size;++l){
            int p=l;for(int u=l+1;u<size;u++)if(gain[piv[u]]>gain[piv[p]])p=u;
            swap(piv[l],piv[p]);
            int i=piv[l];avail.reset(i);ans.push_back(i);
            if(search(need&~tile[i],avail,rem-1))return true;
            ans.pop_back();
        }
        return false;
    }
    bool attempt(int kind){
        if(k*m<n)return false;
        // Translate so the centre of low credit is 0; rotate/reflect its
        // exceptional neighbour to the listed orientation. All HNFs are tried.
        const vector<vector<P>> initial={
            {{0,0},{1,0},{-1,0},{0,1},{0,-1}},
            {{0,0},{2,0},{1,0}},
            {{0,0},{4,0},{-1,0},{0,1},{0,-1}},
            {{0,0},{3,1},{-1,0},{0,-1}}
        };
        Bits avail=U, need=U;
        for(auto [x,y]:disk){
            int d=abs(x)+abs(y);
            if(!kind && d!=2 && d!=4)continue;
            if(kind && P{x,y}==initial[kind][1])continue;
            avail.reset(id(x,y));
        }
        ans.clear();
        for(auto [x,y]:initial[kind]){
            int i=id(x,y);
            if(!avail[i])return false;
            if(find(ans.begin(),ans.end(),i)==ans.end())ans.push_back(i);
        }
        for(int i:ans){avail.reset(i);need&=~tile[i];}
        if((int)ans.size()>m)return false;
        return search(need,avail,m-(int)ans.size());
    }
};
int main(int argc,char**argv){
    int hi=argc>1?atoi(argv[1]):10,lo=argc>2?atoi(argv[2]):1;
    if(lo<1 || hi<lo || hi>MAX/12)return 2;
    for(int x=-6;x<=6;x++)for(int y=-6;y<=6;y++){
        int d=abs(x)+abs(y);
        if(d==0||d==3)ring.emplace_back(x,y);
        if(d==2||d==3||d==4||d==6)disk.emplace_back(x,y);
    }
    cout<<"centres indices HNFs tried_k_ge_12 nodes_case0 case1 case2 case3"<<endl;
    Problem p;
    for(int m=lo;m<=hi;m++){
        uint64_t tot=0,large=0,nodes[4]={};
        for(int n=23*m/2+1;n<=12*m;n++){
            for(int a=1;a<=n;a++)if(n%a==0)for(int b=0;b<a;b++){
                ++tot;p.setup(a,b,n/a,m);
                if(p.k<12)continue;
                ++large;
                for(int l=0;l<4;l++){
                    p.nodes=0;
                    if(p.attempt(l)){
                        cout<<"FOUND: "<<n<<" "<<a<<" "<<b<<" "<<n/a<<" "<<l;
                        Bits sum;
                        for(int i:p.ans){cout<<" ("<<i%a<<","<<i/a<<")";sum|=p.tile[i];}
                        cout<<endl;
                        assert(sum==p.U);
                        return 1;
                    }
                    nodes[l]+=p.nodes;
                }
            }
        }
        cout<<m<<" "<<12*m-23*m/2<<" "<<tot<<" "<<large;
        for(auto q:nodes)cout<<" "<<q;
        cout<<endl;
    }
    cout<<"No sub-2/23 periodic cover in the stated range."<<endl;
}
