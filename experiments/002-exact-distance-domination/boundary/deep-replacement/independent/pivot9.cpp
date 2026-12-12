// Exact conditional boundary certificate. See README. C++17, assertions required.
#ifdef NDEBUG
#error Enable assertions
#endif
#include <algorithm>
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
    vector<pair<M,M>> implications;
    vector<M> outside, future;
    M reduce(M m) const{
        for(auto [trigger,drop]:implications) if(m&trigger) m&=~drop;
        return m;
    }
    bool defer(M m) const{
        for(M mask:outside) if(!(m&mask)) return true;
        return false;
    }
};
vector<Event> build(int a,int w){
    const int P=46*w,b=8-a;
    vector<Event> es(P);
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
    // Sites forced by a singleton are charged explicitly, not made free.
    vector<List> live;
    for(auto &X:targets){
        bool done=false;
        for(int t:X) done |= es[mod(t,P)].forced;
        if(!done) live.push_back(X);
    }
    // Colour modulo-period target life intervals; no shared bit at any instant.
    const int r=live.size();
    vector<M> bit(r);
    List order(r); iota(order.begin(),order.end(),0);
    bool ok=false;
    for(int cut=0;cut<P&&!ok;cut+=w){
        stable_sort(order.begin(),order.end(),[&](int i,int j){
            return mod(live[i][0]-cut,P)<mod(live[j][0]-cut,P);
        });
        vector<M> used(P,0);
        ok=true;
        for(int k:order){
            auto &X=live[k]; M u=0;
            for(int t=X.front();t<=X.back();t++) u|=used[mod(t,P)];
            M z=(u+1)&~u;
            if(!z){ ok=false;break; }
            bit[k]=z;
            for(int t=X.front();t<=X.back();t++) used[mod(t,P)]|=z;
        }
    }
    assert(ok);
    for(int k=0;k<r;k++){
        auto &X=live[k]; M z=bit[k];
        es[mod(X.front(),P)].start |= z;
        es[mod(X.back(),P)].last |= z;
        for(int t:X) es[mod(t,P)].hit |= z;
    }
    for(int i=0;i<P;i++){
        auto &e=es[i];
        if(e.forced) assert(e.hit==0);
        vector<pair<M,List>> rem;
        M check=0;
        for(int k=0;k<r;k++){
            auto &X=live[k];
            const int now=X.front()+mod(i-X.front(),P);
            if(now>X.back()) continue;
            assert(!(check&bit[k]));check|=bit[k];
            if(now==X.back()) continue;
            List Y;
            for(int t:X) if(t>now) Y.push_back(t-now);
            rem.emplace_back(bit[k],Y);
        }
        assert((e.hit&check)==e.hit);
        // Unmet x implies unmet-clause y is redundant if remaining X subset Y.
        for(auto &[x,X]:rem){
            M drop=0;
            for(auto &[y,Y]:rem)
                if( (X.size()<Y.size() || (X.size()==Y.size() && x<y)) &&
                    includes(Y.begin(),Y.end(),X.begin(),X.end())) drop|=y;
            if(drop) e.implications.emplace_back(x,drop);
        }
        // If a later site hits every current benefit, use that site instead.
        vector<M> later(7*w+1,0);
        for(auto &[x,X]:rem) for(int delta:X) {
            assert(delta<=7*w); later[delta]|=x;
        }
        sort(later.begin(),later.end(),greater<M>());
        for(M x:later) if(x){
            e.future.push_back(x);
            x &= e.hit;
            if(!x) continue;
            bool redundant=false;
            for(M other:e.outside) if(!(other&x)) redundant=true;
            if(!redundant) e.outside.push_back(e.hit&~x);
        }
    }
    return es;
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
            assert(data.size()<16000000); data.emplace_back(x,c); idx[i]=data.size();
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
    auto es=build(a,w);
    // Whole-map trimming preserves additive equivariance but is not min-plus linear.
    Map dp,nxt;
    dp.relax(0,0);
    int total=0;
    for(int k=1;k<=6;k++){
        Map old=dp;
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
        int step=dp.data[0].second;
        for(auto [x,c]:dp.data) step=min(step,c);
        total+=step;
        for(auto &entry:dp.data) entry.second-=step;
        bool stable=dp.same(old);
        cout<<"a="<<a<<" w="<<w<<" pass="<<k<<" total="<<total<<" step="<<step
            <<" keys="<<dp.data.size()<<" peak="<<peak<<" stable="<<stable<<endl;
        if(stable){ assert(step==4*w+10);return; }
    }
    assert(false);
}
int main(int argc,char **argv){
    assert(argc>1);
    for(int j=1;j<argc;j++){
        int w=stoi(argv[j]);assert(3<=w&&w<=9);
        for(int a:{1,7}) run(a,w);
    }
}


