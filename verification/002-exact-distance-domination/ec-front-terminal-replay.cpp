// Exact one-sided lifted-label closure for the unconditional rectangle.
// The contour width and slope are fixed below. See EC-LIFT.md.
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
#include <map>
#include <numeric>
using namespace std;

using Mask=unsigned;
constexpr int H=5, R=H+9, A=30;
#ifdef BASELINE
constexpr int N=569,D=11;
#else
constexpr int N=52,D=1;
#endif
constexpr int price[20]={152,0,0,0,0,0,32,25,10,9,16,16,16,16,16,16,16,16,16,16};
constexpr Mask full=(Mask(1)<<H)-1;
int f[1<<R];

array<array<Mask,10>,2> diagonal{};
// Anchor tangent zero. Ten array positions are tangent offsets -3..6;
// the normal coordinate is a mask bit. The group is charged at ph,
// its last hit in the first H rows.
struct Shape {
    array<Mask,10> hits{},one{},cen{},near{};
    int ph=-20,h0=0,r=0,a=0,d,s,o;
    Shape(int O,int S,int X):d(X),s(S),o(O){
        map<pair<int,int>,int> mu;
        for(int i=0;i<s;++i){
            int x=d+(1-o)*i,y=o*i;
            cen[y+3]|=1u<<x;
            near[y+3]|=(2u<<x)|((1u<<x)>>1);
            near[y+2]|=1u<<x;near[y+4]|=1u<<x;
            for(int u=-3;u<=3;++u) for(int v=-3;v<=3;++v)
                if ((!u&&!v)||abs(u)+abs(v)==3) ++mu[{x+u,y+v}];
        }
        int B=0,outone=0,wt=0;
        for(auto entry:mu){
            auto [x,y]=entry.first;
            int k=entry.second;
            if(x<0) {B+=k;outone+=(k==1);h0+=k;continue;}
            if(x<H)ph=max(ph,y);
            assert(x<R);
            hits[y+3]|=1u<<x;
            if(k==1)one[y+3]|=1u<<x;
            else h0+=k;
            wt+=price[x];
        }
        int g=s==1?1+(d<=2)+(d==0) : s==4?outone:
                 o?max(1,10-3*d):max(1,8-5*d);
        r=184*s+40*(B+g)-wt;
        a=3*s+g;
        assert(r>=0&&ph>=0);
    }
    int bonus(int h,bool adj,int diag)const{
        int u=(s>=3?h:max(h-2,min(h-1,6)));
        if(s==1 && d==0 && adj){
            u=max(h-2,min(h,7));
#ifdef BASELINE
            (void)diag;
#else
            u=max(u,min(h,h+diag-2));
#endif
        }
        return 40*max(0,u-a);
    }
};
vector<Shape> sh;
struct Move {int id,j;};
vector<Move> moves[H];
struct State {
    int j=0; // min(current tangent,9)
    // Entry = 64*(anchor tangent minus current tangent + A)+shape.
    vector<int> groups;
    array<int,8> paid{};
    bool operator==(const State& b)const{return j==b.j&&groups==b.groups&&paid==b.paid;}
};
struct Hasher{
size_t operator()(const State& s)const{
    size_t v=s.j;
    for(int q:s.groups)v=v*1000003+q;
    for(int q:s.paid)v=v*1000003+q;
    return v;
}};
unordered_map<State,int,Hasher> vis;
deque<pair<State,int>> todo;
int64_t nodes=0,branches=0,pops=0,skips=0,reopen=0;
int peak=0;
struct Mark {
    array<Mask,40> first{},second{},cen{},barnear{},near{};
    vector<int> groups;
    array<int,10> paid{};
    void add(int j,int id){
        auto &g=sh[id];int i=A+j-3;
        for(int y=0;y<10;++y){
            int k=i+y;
            second[k]|=first[k]&g.hits[y];
            first[k]|=g.hits[y];
            cen[k]|=g.cen[y];
            near[k]|=g.near[y];
            if(g.s>1)barnear[k]|=g.near[y];
        }
        groups.push_back((j+A)*64+id);
    }
};
// Compare complete keys. At an identical key, larger room dominates.
void enter(const State& st,int budget) {
    auto [it, fresh]=vis.emplace(st,budget);
    if(!fresh){
        if(it->second>=budget){++skips;return;}
        ++reopen;
        it->second=budget;
    }
    todo.emplace_back(st,budget);
    peak=max(peak,budget);
    assert(budget>=0 && budget<=100000);
}
// Only the bonus INCREMENT on one old group; its base fee and its old
// bonus are already accounted for. The role of d=0 singleton neighbors
// is assessed separately before and after the inserted group.
int fee(int code,int id,int j,Mark const& m){
    auto &g=sh[id]; auto &q=sh[code%64]; int k=code/64-A;
    if(abs(k-j)>9)return 0;
    int a=q.h0,t=0; int db[2]={}, da[2]={};
    for(int y=0;y<10;++y){
        int z=k-j+y;
        Mask bits=q.one[y]&~m.second[k+A-3+y];
        Mask plus=(z>=0&&z<10?bits&g.hits[z]:0);
        t+=__builtin_popcount(plus);
        if(q.s==1 && q.d==0)for(int v=0;v<2;++v){
            db[v]+=__builtin_popcount(bits&diagonal[v][y]);
            da[v]+=__builtin_popcount(bits&~plus&diagonal[v][y]);
        }
        a+=__builtin_popcount(q.one[y]&m.second[k+A-3+y]);
    }
    bool ad=(q.s==1 && q.d==0 && (m.near[k+A]&1)), newly=ad;
    if(q.s==1&&q.d==0&&k-j+3>=0&&k-j+3<10&&(g.near[k-j+3]&1)) newly=true;
    int increment=q.bonus(a+t,newly,min(da[0],da[1]))-q.bonus(a,ad,min(db[0],db[1]));
    assert(increment>=0);return increment;
}
void step(int J,int b,Mark const& m) {
    ++nodes;
    if((m.first[A]&full)==full){
        State st;
        st.j=min(J+1,9);
        // Shift; keep relative anchor tangents down to -24 inclusive.
        for(int k:m.groups) if(k/64-A>=-23) st.groups.push_back(k-64);
        sort(st.groups.begin(),st.groups.end());
        copy(m.paid.begin()+2,m.paid.end(),st.paid.begin());
        enter(st,b+N-m.paid[1]);
        return;
    }
    int i=__builtin_ctz(full&~m.first[A]);
    for(auto [id,j]:moves[i]){
        ++branches;
        auto& g=sh[id];
        int i0=A+j-3;
        bool ok=true;
        for(int t=2;t<=6;++t) if(g.cen[t]&(m.cen[i0+t]|(g.s==1?m.barnear[i0+t]:m.near[i0+t]))){ok=false;break;}
        if(!ok)continue;
        // cp[0] aggregates all new charges in [0,current]. cp[1..9]
        // are the updated charges in the next nine columns.
        auto cp=m.paid;
        int h=g.h0; int db[2]={};
        for(int y=0;y<10;++y){
            int k=j-3+y;
            Mask bits=g.hits[y]&m.first[i0+y];
            h+=__builtin_popcount(bits&g.one[y]);
            if(g.s==1&&g.d==0)for(int v=0;v<2;++v)
               db[v]+=__builtin_popcount(g.one[y]&~bits&diagonal[v][y]);
            if(k>=-J)cp[max(k,0)]+=D*f[bits];
        }
        assert(j+g.ph>=0);
        cp[j+g.ph]+=D*(g.r+g.bonus(h,m.near[j+A]&1,min(db[0],db[1])));
        if(cp[0]>b)continue;
        for(int code:m.groups) {
            int k=code/64-A;
            if(abs(k-j)>9)continue;
            int t=max(0,k+sh[code%64].ph);
            cp[t]+=D*fee(code,id,j,m);
        }
        int nxt=b-cp[0];
        if(nxt<0)continue;
        for(int t=1;t<=9;++t) {
            nxt+=N-cp[t];
            if(nxt<0){ok=false;break;}
        }
        if(!ok)continue;
        nxt=b-cp[0]; cp[0]=0;
        Mark nm=m;
        nm.paid=cp;
        nm.add(j,id);
        step(J,nxt,nm);
    }
}
int main() {
    for(Mask m=0;m<(1<<R);++m) for(int x=0;x<R;++x)if((m>>x)&1)f[m]+=price[x];
    for(int s:{1,3,4}) for(int o=1;o>=(s==1);--o) for(int x=0;x<H+3;++x) {
        int id=sh.size();assert(id<64);
        sh.emplace_back(o,s,x);
        auto &g=sh.back();
        cout<<"type "<<s<<" "<<o<<" "<<x<<" r "<<g.r<<" h0 "<<g.h0<<" target "<<g.a<<" last "<<g.ph<<endl;
        for(int j=-6;j<=3;++j) for(Mask m=g.hits[3-j]&full;m;m&=m-1) moves[__builtin_ctz(m)].push_back({id,j});
    }
    // The translate of T by (depth 1, tangent +/-1), restricted
    // to nonnegative depths in the ten-column coordinate frame.
    for(int v=0;v<2;++v)for(int a=-1;a<=3;++a)for(int b=-3;b<=3;++b)
       if((a==0&&b==0)||abs(a)+abs(b)==3){
         int y=b+2*v+2;
         if(0<=y && y<10)diagonal[v][y]|=1u<<(a+1);
       }
    // No initially chosen groups; negative relative tangents are allowed.
    enter(State{},N-1);
    while(!todo.empty()){
        auto [s,b]=todo.front();todo.pop_front(); ++pops;
        if(vis.at(s)>b)continue;
        Mark m;
        copy(s.paid.begin(),s.paid.end(),m.paid.begin()+1);
        for(int code:s.groups)m.add(code/64-A,code%64);
        step(s.j,b,m);
    }
    int terminal_deficit=0;
    for(const auto &[st,b]:vis){
        int candidate=b+1-N;
        for(int charge:st.paid) candidate-=charge;
        terminal_deficit=max(terminal_deficit,candidate);
    }
    cout<<"maximum terminal deficit "<<terminal_deficit<<endl;
    cout<<"rows "<<H<<" charged "<<R<<" num "<<N<<" denom "<<D
        <<" nodes "<<nodes<<" branches "<<branches<<" max room "<<peak
        <<" states "<<vis.size()<<" pops "<<pops<<" skipped "<<skips
        <<" reopen "<<reopen<<endl;
}
