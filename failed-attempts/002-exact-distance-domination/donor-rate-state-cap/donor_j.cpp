// Staged eight-row EC transfer with the singleton donor menu.
// See DONOR-DEEP.md; branching and cache comparisons are exact.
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
using Bits=uint64_t;
using Entry=uint64_t;
constexpr int H=8, R=H+9, A=32;
int N=64, D=1, init=9, req=160, usej=1;
constexpr int price[20]={152,0,0,0,0,0,32,25,10,9,16,16,16,16,16,16,16,16,16,16};
int f[1<<R];

const vector<pair<int,int>> off=[](){
    vector<pair<int,int>> r{{0,0}};
    for(int u=-3;u<=3;++u)for(int v=-3;v<=3;++v)if(abs(u)+abs(v)==3)r.emplace_back(u,v);
    return r;
}();
struct Shape {
    array<Mask,10> hits{},one{},cen{},near{},possible{};
    vector<pair<int,int>> single;
    int ph=-20,last=-20,h0=0,r=0,a=0,d,s,o;
    int paid[2][1<<13]{};
    Shape(int O,int S,int X):d(X),s(S),o(O){
        map<pair<int,int>,int> mu;
        for(int i=0;i<s;++i){
            int x=d+(1-o)*i,y=o*i;
            cen[y+3]|=1u<<x;
            near[y+3]|=(2u<<x)|((1u<<x)>>1);
            near[y+2]|=1u<<x;near[y+4]|=1u<<x;
            for(auto [u,v]:off){
                ++mu[{x+u,y+v}];
                if(s!=4 && x>=2 && u!=0 && v!=0 && x+u>=0)
                    possible[y+v+3]|=1u<<(x+u);
            }
        }
        int B=0,outone=0,wt=0;
        for(auto entry:mu){
            auto [x,y]=entry.first;
            int k=entry.second;
            if(x<0) {B+=k;outone+=(k==1);h0+=k;continue;}
            // Shallow groups retain their original first-five-row last
            // column. Deeper groups are priced at their anchor.
            if(d<=7 && x<5)ph=max(ph,y);
            if(d>7)ph=0;
            last=max(last,y);
            assert(x<R && k<=2);
            hits[y+3]|=1u<<x;
            if(k==1){one[y+3]|=1u<<x;single.emplace_back(x,y);}
            else h0+=k;
            wt+=price[x];
        }
        int g=s==1?1+(d<=2)+(d==0) : s==4?outone:
                 o?max(1,10-3*d):max(1,8-5*d);
        r=184*s+40*(B+g)-wt;
        a=3*s+g;
        assert(r>=0&&ph>=0&&single.size()<=46);
        if(s==1)prepare();
    }
    // For a singleton retain the whole budget menu: no payment, one
    // or two distinct bent-request diagonals, or one or two opposite
    // requesting three-bars (only if an isolated donor is possible).
    void prepare(){
        auto contact=[&](int x,int y){
            Mask bits=0;int i=0;
            for(auto [u,v]:single){
                if((u==x&&v==y)||abs(u-x)+abs(v-y)==3)bits|=1u<<i;
                ++i;
            }return bits;
        };
        vector<Mask> diag;
        for(int u:{-1,1})for(int v:{-1,1})if(d+u>=0)diag.push_back(contact(d+u,v));
        vector<pair<int,Mask>> iso;
        for(int u=-1;u<=1;++u)for(int v=-1;v<=1;++v)if(abs(u)+abs(v)==1){
            if(d+4*u-abs(v)<0)continue;
            Mask b=0;
            for(int i=-1;i<=1;++i)b|=contact(d+4*u+i*v,4*v+i*u);
            iso.emplace_back(u+2*v,b); // axial direction label +1,-1,+2,-2
        }
        for(Mask m=0;m<(1u<<single.size());++m)for(int adj=0;adj<2;++adj){
            auto score=[&](Mask b){return h0+__builtin_popcount(m|b);};
            int h=score(0),v=h;
            for(size_t i=0;i<diag.size();++i){
                v=min(v,max(6,score(diag[i]))-1);
                for(size_t j=0;j<i;++j)v=min(v,max(8,score(diag[i]|diag[j]))-2);
            }
            if(!adj)for(auto [k,b]:iso){
                v=min(v,score(b)-1);
                for(auto [l,c]:iso)if(k==-l)v=min(v,max(8,score(b|c))-2);
            }
            int u=max(h-2,min(h-1,6));
            if(d==0&&adj)u=max(h-2,min(h,7));
            paid[adj][m]=40*max(0,max(u,v)-a);
        }
    }
    int bonus(Bits shared,bool adj)const{
        if(s==1)return paid[adj][shared];
        return 40*max(0,h0+__builtin_popcountll(shared)-a);
    }
};
vector<Shape> sh;
struct Delta {Bits old,now;bool conflict,adjacent;};
Delta table[64][64][19]{};
void interactions(){
    // At separation t mark which singly hit physical sites of the
    // first shape are hit by the second and vice versa.
    auto intersect=[](const Shape& g, const Shape& q, int j){
        Bits ret=0;int i=0;
        for(auto [x,y]:g.single){
            int t=y-j+3;
            if(t>=0&&t<10&&(q.hits[t]>>x&1))ret|=Bits(1)<<i;
            ++i;
        }return ret;
    };
    for(int i=0;i<int(sh.size());++i)for(int j=0;j<int(sh.size());++j)for(int t=-9;t<=9;++t){
        auto &p=sh[i];auto &q=sh[j];auto &m=table[i][j][9+t];
        m.old=intersect(p,q,t);
        m.now=intersect(q,p,-t);
        for(int y=0;y<10;++y)if(y-t>=0&&y-t<10){
            if(p.cen[y]&q.cen[y-t])m.conflict=true;
            if(p.cen[y]&q.near[y-t])m.adjacent=true;
        }
        if((p.s!=1||q.s!=1)&&m.adjacent)m.conflict=true;
    }
}
// A live entry has 6 shape bits, 6 tangent bits, one neighbor bit
// and at most 46 bits for singly hit sites now also hit by others.
int pos(Entry a){return int((a>>6)&63)-A;}
int num(Entry a){return int(a&63);}
bool isadj(Entry a){return (a>>12)&1;}
Bits mask(Entry a){return a>>13;}
Entry encode(int i,int p,bool b,Bits m){
    assert(i>=0 && i<64 && p+A>=0 && p+A<64 && m<(Bits(1)<<46));
    return Entry(i)+Entry(p+A)*64+Entry(b)*4096+(m<<13);
}
struct Move{int i,j;};
vector<Move> moves[H];
struct State {
    int j=0;
    vector<Entry> groups; // sorted; actual entries, not fingerprints
    array<int,8> paid{};  // scaled pending columns +1 through +8
    bool operator==(const State& b)const{return j==b.j&&groups==b.groups&&paid==b.paid;}
};
struct Hasher{
size_t operator()(const State& s)const{
    size_t v=s.j;
    for(Entry q:s.groups)v=v*1000003+q;
    for(int q:s.paid)v=v*1000003+q;
    return v;
}};
unordered_map<State,int,Hasher> vis;
deque<pair<State,int>> todo;
int64_t nodes=0,branches=0,pops=0,skips=0,reopen=0;
int peak=0;
struct Mark {
    array<Mask,48> occupied{}, two{}, three{}, four{}, possible{};
    vector<Entry> groups;
    array<int,10> paid{};
    void add(Entry e){
        const auto &g=sh[num(e)];int i=A+pos(e)-3;
        for(int y=0;y<10;++y) {
            int z=i+y; Mask c=g.hits[y],d=c&~g.one[y];
            four[z]|=(three[z]&c)|(two[z]&d);
            three[z]|=(two[z]&c)|(occupied[z]&d);
            two[z]|=(occupied[z]&c)|d;
            occupied[z]|=c;
            possible[z]|=g.possible[y];
        }
        groups.push_back(e);
    }
};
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
    if(vis.size()>1600000 || peak>1300 || nodes>5000000) {
        cout<<"ABORT "<<vis.size()<<" "<<peak<<" "<<nodes<<" "<<st.j<<endl;exit(2);
    }
}
void step(int J,int b,Mark const& m) {
    ++nodes;
    // Start with just rows 0..4; only at index >=9 add 5 and 7.
    Mask need=(1u<<5)-1;
    if(J>=init)need|=req;
    Mask holes=need&~m.occupied[A];
    if(!holes){
        State st;
        st.j=min(J+1,max(init,9));
        // After the shift, keep groups with a last hit at least -9.
        // Retired contacts with still-live groups remain in their masks.
        for(auto k:m.groups) if(pos(k)+sh[num(k)].last>=-8) st.groups.push_back(k-64);
        sort(st.groups.begin(),st.groups.end());
        copy(m.paid.begin()+2,m.paid.end(),st.paid.begin());
        enter(st,b+N-m.paid[1]);
        return;
    }
    int i=__builtin_ctz(holes);
    for(auto [id,j]:moves[i]){
        ++branches;
        auto& g=sh[id];
        int i0=A+j-3;
        // Slot zero combines new charges due by the current column;
        // the other slots hold future charges, already scaled by D.
        auto cp=m.paid;
        assert(j+g.ph>=-J && j+g.ph<=9);
        int terminal=max(0,j+g.ph);
        cp[terminal]+=D*g.r;
        if(cp[0]>b)continue;
        for(int y=0;y<10;++y){
            int k=j-3+y;
            if(k>=-J){
                int z=i0+y;
                Mask c=g.hits[y],d=c&~g.one[y];
                int val=f[c&m.occupied[z]];
                if(usej && c){
                    Mask old3=m.three[z]&~m.four[z]&c;
                    Mask new3=(m.two[z]&~m.three[z]&g.one[y])|(m.occupied[z]&~m.two[z]&d);
                    int jp=__builtin_popcount(m.two[z]&c)+__builtin_popcount(m.occupied[z]&d)
                         +__builtin_popcount(old3&m.possible[z])-__builtin_popcount(new3&(m.possible[z]|g.possible[y]));
                    assert(jp>=0);val+=40*jp;
                }
                cp[max(k,0)]+=D*val;
            }
        }
        if(cp[0]>b)continue;
        bool ok=true,adj=false;
        Bits shares=0;
        Entry updated[216];
        int l=0;
        for(Entry e:m.groups){
            int z=j-pos(e);
            if(abs(z)<=9){
                int k=num(e);
                auto &q=sh[k];auto& u=table[k][id][z+9];
                if(u.conflict){ok=false;break;}
                adj|=u.adjacent;shares|=u.now;
                auto ee=e|(u.old<<13)|(Entry(u.adjacent)<<12);
                if(ee!=e){
                    // Pay only the change in the old group's bonus.
                    int incr=q.bonus(mask(ee),isadj(ee))-q.bonus(mask(e),isadj(e));
                    assert(incr>=0);
                    cp[max(0,pos(e)+q.ph)]+=D*incr;
                    e=ee;
                }
            }
            assert(l<216);updated[l++]=e;
        }
        if(!ok)continue;
        cp[terminal]+=D*g.bonus(shares,adj);
        int nxt=b-cp[0];
        if(nxt<0)continue;
        for(int t=1;t<=9;++t) {
            nxt+=N-cp[t];
            if(nxt<0){ok=false;break;}
        }
        if(!ok)continue;
        nxt=b-cp[0]; cp[0]=0;
        Mark nm;
        nm.groups.assign(updated,updated+l);nm.paid=cp;
        nm.occupied=m.occupied;nm.two=m.two;nm.three=m.three;nm.four=m.four;nm.possible=m.possible;
        Entry ne=encode(id,j,adj,shares);
        nm.add(ne);
        step(J,nxt,nm);
    }
}
int main(int argc,char **argv) {
    N=atoi(argv[1]);init=atoi(argv[2]);req=atoi(argv[3]);usej=atoi(argv[4]);assert(init>=9);
    for(Mask m=0;m<(1<<R);++m)for(int x=0;x<R;++x)if((m>>x)&1)f[m]+=price[x];
    for(int s:{1,3,4})for(int o=1;o>=(s==1);--o)for(int x=0;x<H+3;++x) {
        int id=sh.size();assert(id<64);
        sh.emplace_back(o,s,x);
        auto &g=sh.back();
        cout<<"type "<<s<<" "<<o<<" "<<x<<" r "<<g.r<<" h0 "<<g.h0<<" target "<<g.a<<" last "<<g.ph<<endl;
        for(int j=-6;j<=3;++j)for(Mask m=g.hits[3-j]&((Mask(1)<<H)-1);m;m&=m-1)moves[__builtin_ctz(m)].push_back({id,j});
    }
    interactions();
    // No chosen groups initially; crossing placements remain eligible.
    enter(State{},N-1);
    while(!todo.empty()){
        auto [s,b]=todo.front();todo.pop_front(); ++pops;
        if(vis.at(s)>b)continue;
        Mark m;
        copy(s.paid.begin(),s.paid.end(),m.paid.begin()+1);
        for(Entry e:s.groups)m.add(e);
        step(s.j,b,m);
    }
    // Paid right margin: only a readout, never used for pruning.
    int net=0;
    for (const auto& entry:vis) {
        const auto& p=entry.first.paid;
        net=max(net,entry.second+1-N-accumulate(p.begin(),p.end(),0));
    }
    cout<<"terminal net "<<net<<endl;
    cout<<"net "<<net<<" rows "<<H<<" charged "<<R<<" num "<<N<<" denom "<<D
        <<" nodes "<<nodes<<" branches "<<branches<<" max room "<<peak
        <<" states "<<vis.size()<<" pops "<<pops<<" skipped "<<skips
        <<" reopen "<<reopen<<endl;
}
