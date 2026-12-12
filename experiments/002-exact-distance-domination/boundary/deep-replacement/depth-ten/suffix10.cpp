// Exact conditional boundary certificate. See README. C++17, assertions required.
#ifdef NDEBUG
#error Enable assertions
#endif
#include <algorithm>
#include <map>
#include <array>
#include <string>
#include <functional>
#include <cstdlib>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <utility>
#include <vector>
using namespace std;
using M = uint64_t;
using List = vector<int>;
int mod(int x,int n){ return (x%n+n)%n; }
bool in_bulk(int z){ z=mod(z,46); return z==0||z==7||z==14||z==21; }
bool within(int u,int v){ int r=abs(u)+abs(v); return r==0||r==3; }
struct Event {
    M start=0, hit=0, last=0;
    bool forced=false;
    vector<pair<M,M>> merges, implications;
    vector<M> outside, future;
    M reduce(M m) const{
        for(auto [oldbit,newbit]:merges) if(m&oldbit) m=(m&~oldbit)|newbit;
        for(auto [trigger,drop]:implications) if(m&trigger) m&=~drop;
        return m;
    }
    bool defer(M m) const{
        for(M mask:outside) if(!(m&mask)) return true;
        return false;
    }
};
struct Period {
    vector<Event> es;
    M alive=0;
    array<array<M,256>,8> table{};
    int max_keys=0;
    M rename(M m) const{
        assert((m&~alive)==0);
        M z=0;
        for(int i=0;i<8;i++) {z|=table[i][m&255];m>>=8;}
        return z;
    }
};
Period build(int a,int w){
    const int P=46*w,b=8-a;
    Period z;
    z.es.resize(P);
    auto& es=z.es;
    vector<List> targets;
    for(int j=0;j<46;j++) for(int d=0;d<w+3;d++){
        bool frozen=false;
        List X;
        for(int v=-3;v<=3;v++) for(int u=-3;u<=3;u++) if(within(u,v)){
            int e=d+u;
            if(e>=w) frozen |= in_bulk(a*e+b*(j+v));
            if(e>=0&&e<w) X.push_back((j+v)*w+e);
        }
        if(frozen) continue;
        assert(!X.empty() && is_sorted(X.begin(),X.end()) && X.back()-X[0]<P);
        if(X.size()==1) es[mod(X[0],P)].forced=true;
        targets.push_back(X);
    }
    // Normalize each clause so its first candidate is in [0,P).
    // If its previous copy crosses time 0, install the live suffix label.
    vector<vector<List>> starts(P);
    map<List,M> active;
    for(List x:targets){
        bool done=false;
        for(int t:x) done |= es[mod(t,P)].forced;
        if(done) continue;
        int shift=mod(x.front(),P)-x.front();
        for(int& t:x)t+=shift;
        starts[x.front()].push_back(x);
        List suffix;
        for(int t:x)if(t>=P)suffix.push_back(t-P);
        if(!suffix.empty())active.emplace(suffix,0);
    }
    auto assign=[&](map<List,M>& cur){
        M used=0;
        for(const auto &[x,v]:cur) if(v) {
            assert(!(used&v) && (v&(v-1))==0);
            used|=v;
        }
        z.max_keys=max(z.max_keys,int(cur.size()));
        assert(cur.size()<=64);
        for(auto& [x,v]:cur) if(!v){
            v=(used+1)&~used;
            assert(v); used|=v;
        }
    };
    assign(active);
    const auto initial=active;
    for(int i=0;i<P;i++){
        auto &e=es[i];
        for(const auto& x:starts[i])active.emplace(x,0);
        assign(active);
        for(const auto& x:starts[i]) e.start|=active.at(x);
        map<List,M> next;
        vector<M> shared(7*w+1,0), future(7*w+1,0);
        for(const auto& [x,v]:active){
            assert(!x.empty() && x.front()>=i && x.back()-i<=7*w);
            bool hit=(x.front()==i);
            if(hit) e.hit|=v;
            if(hit && x.size()==1){e.last|=v;continue;}
            List y(x.begin()+int(hit),x.end());
            if(hit)for(int t:y)shared[t-i]|=v;
            auto [it,inserted]=next.emplace(y,v);
            if(!inserted)e.merges.emplace_back(v,it->second);
        }
        if(e.forced) assert(e.hit==0);
        assert((e.start&~e.hit)==0 && (e.last&~e.hit)==0);
        for(const auto& [X,x]:next){
            for(int t:X)future[t-i]|=x;
            M drop=0;
            for(const auto& [Y,y]:next)
                if(X.size()<Y.size() && includes(Y.begin(),Y.end(),X.begin(),X.end()))drop|=y;
            if(drop)e.implications.emplace_back(x,drop);
        }
        sort(future.begin(),future.end(),greater<M>());
        for(M g:future) if(g)e.future.push_back(g);
        sort(shared.begin(),shared.end(),greater<M>());
        for(M x:shared) if(x){
            bool redundant=false;
            for(M other:e.outside) if(!(other&x))redundant=true;
            if(!redundant)e.outside.push_back(e.hit&~x);
        }
        active=move(next);
    }
    // A permutation of live bits identifies equal future lists across the cut.
    assert(active.size()==initial.size());
    M used=0;
    for(const auto& [x,v]:active){
        List y=x;
        for(int& t:y)t-=P;
        M dest=initial.at(y);
        assert(!(z.alive&v) && !(used&dest));z.alive|=v;used|=dest;
        for(int i=0;i<8;i++)for(int j=1;j<256;j++) if((M(j)<<(8*i))&v)
            z.table[i][j]|=dest;
    }
    for(const auto& [x,v]:active){
        List y=x;for(int& t:y)t-=P;
        assert(z.rename(v)==initial.at(y));
    }
    return z;
}
// Exact sparse min map. Index 0 denotes an unused hash slot.
struct Map {
    vector<pair<M,int>> data;
    vector<uint32_t> idx=vector<uint32_t>(16);
    size_t locate(M x) const{
        M h=x;
        h^=h>>30;h*=0xbf58476d1ce4e5b9ULL;
        h^=h>>27;h*=0x94d049bb133111ebULL;h^=h>>31;
        size_t mask=idx.size()-1, i=h&mask;
        while(idx[i]&&data[idx[i]-1].first!=x) i=(i+1)&mask;
        return i;
    }
    void clear(){
        data.clear(); fill(idx.begin(),idx.end(),0);
    }
    void relax(M x,int c){
        if(2*data.size()>=idx.size()){
            idx.assign(2*idx.size(),0);
            for(size_t j=0;j<data.size();j++) idx[locate(data[j].first)]=j+1;
        }
        size_t i=locate(x);
        if(!idx[i]){
            assert(data.size()<32000000); data.emplace_back(x,c); idx[i]=data.size();
        }else{
            int &v=data[idx[i]-1].second;
            if(c<v) v=c;
        }
    }
    bool same(const Map &o) const{
        if(data.size()!=o.data.size()) return false;
        for(auto [x,c]:data){
            size_t i=o.locate(x);
            if(!o.idx[i]||o.data[o.idx[i]-1].second!=c) return false;
        }
        return true;
    }
};

struct Pivot {
    int cost; M mask;
    vector<M> groups;
    Pivot(int c,M u,const Event &e):cost(c),mask(u){
        while(u){
            M best=0;
            for(M hit:e.future) if(__builtin_popcountll(hit&u)>__builtin_popcountll(best)) best=hit&u;
            assert(best);groups.push_back(best); u&=~best;
        }
    }
    bool covers(int other,M v) const{
        if(cost>other || (cost==other && mask>=v)) return false;
        int budget=other-cost;
        for(M g:groups) if((g&~v)&&--budget<0) return false;
        return true;
    }
};
void trim(Map &m,const Event &e){
    if(m.data.size()<32)return;
    const int L=6;
    
    int least=m.data[0].second;
    for(auto [x,c]:m.data) least=min(least,c);
    vector<pair<int,M>> best(L,{100000,0});
    for(auto [x,c]:m.data) if(c<least+L){
        int score=__builtin_popcountll(x);
        auto &p=best[c-least]; p=min(p,make_pair(score,x));
    }
    vector<Pivot> piv;
    for(int i=0;i<L;i++) if(best[i].first!=100000)piv.emplace_back(i+least,best[i].second,e);
    size_t sz=0;
    for(auto [x,c]:m.data){
        bool drop=false;
        for(auto &p:piv) if(p.covers(c,x)) {drop=true;break;}
        if(!drop) m.data[sz++]={x,c};
    }
    m.data.resize(sz);
    fill(m.idx.begin(),m.idx.end(),0);
    for(size_t j=0;j<m.data.size();j++) m.idx[m.locate(m.data[j].first)]=j+1;
}
void run(int a,int w){
    auto period=build(a,w);
    auto& es=period.es;
    // Whole-map trimming preserves additive equivariance but is not min-plus linear.
    Map dp,nxt;
    dp.relax(0,0);
    int total=0;
    for(int k=1;k<=6;k++){
        Map old; for(auto [m,c]:dp.data)old.relax(m,c);
        size_t peak=0;
        for(auto &e:es){
            if(e.forced){for(auto &entry:dp.data) entry.second++;continue;}
            if(e.hit==0) continue;
            nxt.clear();
            for(auto [x,c]:dp.data){
                M m=x|e.start;
                if(!(m&e.last)){
                    nxt.relax(e.reduce(m),c);
                    if(!(m&e.hit)||e.defer(m)) continue;
                }
                nxt.relax(e.reduce(m&~e.hit),c+1);
            }
            trim(nxt,e);swap(nxt,dp); peak=max(peak,dp.data.size());
        }
        assert(!dp.data.empty());
        for(auto& [mask,c]:dp.data)mask=period.rename(mask);
        fill(dp.idx.begin(),dp.idx.end(),0);
        for(size_t j=0;j<dp.data.size();j++){
            auto i=dp.locate(dp.data[j].first);assert(!dp.idx[i]);dp.idx[i]=j+1;
        }
        int step=dp.data[0].second;
        for(auto [x,c]:dp.data) step=min(step,c);
        total+=step;
        for(auto &entry:dp.data) entry.second-=step;
        bool stable=dp.same(old);
        cout<<"a="<<a<<" w="<<w<<" pass="<<k<<" total="<<total<<" step="<<step
            <<" live="<<period.max_keys<<" keys="<<dp.data.size()<<" peak="<<peak<<" stable="<<stable<<endl;
        if(stable){ assert(step==4*w+10);return; }
    }
    assert(false);
}
int main(int argc,char **argv){
    assert(argc==3);
    int w=stoi(argv[1]),a=stoi(argv[2]);
    assert(3<=w&&w<=10 && (a==1 || a==7));
    run(a,w);
}


