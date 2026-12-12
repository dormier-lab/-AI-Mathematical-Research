// Exact integer label closure for the lifted strip. No circular buffer,
// node cap, numerical optimizer, or hash-only state comparison.
#ifdef NDEBUG
#error Enable assertions
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <utility>
#include <vector>
#include <unordered_map>
#include <deque>
using namespace std;

using Mask=unsigned;
// Compile once with -DHIGH=9 and once with -DHIGH=12.
constexpr int H=HIGH,R=H+1;
static_assert(H==9 || H==12);
constexpr int NUM=(H==9?51:109), DEN=(H==9?13:26);
constexpr int price[20]={27,3,0,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7};
constexpr Mask full=(Mask(1)<<H)-1;
int weight[1<<R];

struct Place {
    array<Mask,19> hits{};
    int first=19,last=0,fee=0,pos=0;
    Place(int o,int d,int j){
        set<pair<int,int>> points;
        for (int h=0;h<(o==2?1:4);++h)
            for (int u=-3;u<=3;++u) for (int v=-3;v<=3;++v)
                if ((!u && !v) || abs(u)+abs(v)==3) {
                    int x=d+(o==1?h:0)+u,y=j+(o==0?h:0)+v;
                    if (x<R) points.emplace(x,y);
                }
        int p=-20,r=(o==2?4:0);
        for (auto [x,y]:points) {
            if(x<H){p=max(p,y);r+=7;}
            if (x<0) continue;
            assert(y>=-9&&y<=9);
            hits[y+9]|=Mask(1)<<x;
            first=min(first,y+9);last=max(last,y+9);
            if(x<H)r-=price[x];
        }
        assert(r>=0);
        fee=r*DEN;pos=p;
    }
};
struct Move {int id,base;};
vector<Place> pool;
vector<Move> choices[H][10];
struct State {
    // Indices 0..17 mean offsets -9..8; a new action may reach +9.
    array<Mask,18> seen;
    // Future column charges at offsets 1..8, scaled by DEN.
    array<int,8> paid;
    int j; // min(current column,9)
    bool operator==(const State& b)const{return j==b.j&&seen==b.seen&&paid==b.paid;}
};
struct Hasher{
size_t operator()(const State& s)const{
    size_t v=s.j;
    for(auto m:s.seen)v=v*1000003+m;
    for(int q:s.paid)v=v*1000003+q;
    return v;
}};
unordered_map<State,int,Hasher> vis;
deque<pair<State,int>> todo;
int64_t nodes=0,branches=0,pops=0,skips=0,reopen=0;
int peak=0;
void enter(const State& st,int budget) {
    auto [it, fresh]=vis.emplace(st,budget);
    // A larger room dominates at an identical structural state.
    if(!fresh){
        if(it->second>=budget){++skips;return;}
        ++reopen;
        it->second=budget;
    }
    todo.emplace_back(st,budget);
    peak=max(peak,budget);
    assert(budget>=0 && budget<=100000);
}
void solve(int j,int b,array<Mask,19>& seen,array<int,10>& paid) {
    ++nodes;
    if((seen[9]&full)==full){
        State st;
        st.j=min(j+1,9);
        copy(seen.begin()+1,seen.end(),st.seen.begin());
        copy(paid.begin()+2,paid.end(),st.paid.begin());
        enter(st,b+NUM-paid[1]);
        return;
    }
    int i=__builtin_ctz(full&~seen[9]);
    for(auto [id,base]:choices[i][j]){
        if(base>b)break;
        ++branches;
        const auto& g=pool[id];
        // Sum all new payments in [0,current] before testing future debt.
        int delta=(g.pos==0?g.fee:0)+weight[g.hits[9]&seen[9]];
        int l=max(g.first,9-j);
        for(int t=l;t<9;++t)delta+=weight[g.hits[t]&seen[t]];
        if(delta>b) continue;
        int nxt=b-delta;
        auto cp=paid;
        if(g.pos>0)cp[g.pos]+=g.fee;
        for(int t=10;t<=g.last;++t)cp[t-9]+=weight[g.hits[t]&seen[t]];
        bool ok=true;
        // All scaled prefix budgets, current+1 through current+9.
        for(int t=1;t<=9;++t) {
            nxt+=NUM-cp[t];
            if(nxt<0){ok=false;break;}
        }
        if(!ok)continue;
        auto cm=seen;
        for(int t=l;t<=g.last;++t)cm[t]|=g.hits[t];
        solve(j,b-delta,cm,cp);
    }
}
int main() {
    cout<<"num "<<NUM<<" den "<<DEN<<"\n";
    for (Mask m=0;m<(1<<R);++m) for (int x=0;x<R;++x)
        if ((m>>x)&1) weight[m]+=DEN*(x<H?price[x]:7);
    assert(weight[full]==(7*H+9)*DEN);
    for (int o=0;o<3;++o) {
        cout<<"VHS"[o]<<" residuals ";
        for (int d=0;d<H+3;++d) for (int k=(o? -3:-6);k<=3;++k) {
            int id=int(pool.size());
            Place g(o,d,k);
            if(!k)cout<<(g.fee/DEN)<<(d==H+2?'\n':' ');
            for (Mask m=g.hits[9]&full;m;m&=m-1) {
                int i=__builtin_ctz(m);
                assert(g.pos>=0);
                for(int j=0;j<=9;++j){
                    int base=(g.pos==0?g.fee:0)+weight[g.hits[9]&((Mask(1)<<i)-1)];
                    for(int t=9-j;t<9;++t)base+=weight[g.hits[t]&full];
                    choices[i][j].push_back({id,base});
                }
            }
            pool.push_back(g);
        }
    }
    for (auto& row:choices) for (auto& v:row)
        stable_sort(v.begin(),v.end(),[](Move a,Move b){return a.base<b.base;});
    // Strict prefix bound: at column zero, at most NUM-1.
    enter(State{},NUM-1);
    while(!todo.empty()){
        auto [s,b]=todo.front();todo.pop_front(); ++pops;
        if(vis.at(s)>b)continue; // a stronger queued label supersedes this one
        array<Mask,19> seen{};
        array<int,10> paid{};
        copy(s.seen.begin(),s.seen.end(),seen.begin());
        copy(s.paid.begin(),s.paid.end(),paid.begin()+1);
        solve(s.j,b,seen,paid);
    }
    cout<<"rows "<<H<<" charged "<<R<<" placements "<<pool.size()
        <<" nodes "<<nodes<<" branches "<<branches<<" max room "<<peak
        <<" states "<<vis.size()<<" pops "<<pops<<" skipped "<<skips
        <<" reopen "<<reopen<<endl;
}
