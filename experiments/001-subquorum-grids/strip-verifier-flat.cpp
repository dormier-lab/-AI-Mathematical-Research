// Packed normalized DAG, no garbage collection. All comparisons are exact.
// Based on the Omega relaxation and strip translation of Ma--Sahbi--Zhang,
// arXiv:2609.25128v4, Lemma 2.4 and Theorem 7.4.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <memory>
#include <stdexcept>
#include <unordered_map>
#include <vector>
using namespace std;
using Id=uint32_t;
using Key=array<Id,4>;
constexpr Id leaf_limit=65536;
constexpr int neg=-1000000000;
enum { E,U,D,V,Z,R };
struct Ref {
    Id id=0; int val=0;
    Ref shift(int d)const{return {id,id?val+d:0};}
};
using Four=array<Ref,4>;
using Six=array<Ref,6>;
struct Memo { Key key; Id id; int delta; int kind; };
inline uint64_t mix(const Key& k) {
    uint64_t x=(uint64_t(k[0])<<32)|k[1], y=(uint64_t(k[2])<<32)|k[3];
    x=(x^0xe7037ed1a0b428dbull)*0xa0761d6478bd642full;
    y=(y^0x8ebc6af09c88c6e3ull)*0x589965cc75374cc3ull;
    x^=(y+(x>>27)); x*=0x9e3779b97f4a7c15ull; return x^(x>>31);
}
inline Id pack(Ref x,int m){
    if(!x.id)return 0;
    if(m<x.val||m-x.val>31||x.id>=(1u<<27))throw logic_error("edge out of range");
    return (x.id<<5)|Id(m-x.val);
}
inline Ref unpack(Id k,int base){return k?Ref{k>>5,base-int(k&31u)}:Ref{};}
struct Tree {
    const Id size, mask, memoMask;
    unique_ptr<Key[]> node;
    vector<Id> slot;
    unique_ptr<Memo[]> memo;
    vector<array<Id,6>> leaf{array<Id,6>{},array<Id,6>{}};
    unordered_map<uint64_t,Id> leafTable;
    Id next=leaf_limit;
    Tree(int bits,int mbits):size(1u<<bits), mask(size-1),memoMask((1u<<mbits)-1),
        node(new Key[size]), slot(size),memo(new Memo[memoMask+1]()){}
    inline Ref child(Ref v,int d)const{
        if(!v.id)return {};
        if(v.id<leaf_limit)return unpack(leaf[v.id][d],v.val);
        return unpack(node[v.id][d],v.val);
    }
    inline Ref join(const Four& a) {
        int m=neg;
        for(auto x:a)if(x.id)m=max(m,x.val);
        if(m==neg)return {};
        Key k;
        for(int i=0;i<4;i++)k[i]=pack(a[i],m);
        Id s=mix(k)&mask;
        while(slot[s]){
            Id id=slot[s];
            if(node[id]==k)return {id,m};
            s=(s+1)&mask;
        }
        if(next>=size)throw logic_error("node table full");
        slot[s]=next;node[next]=k;return {next++,m};
    }
    Ref terminalNode(const Six& a) {
        int m=neg;
        for(auto x:a)if(x.id)m=max(m,x.val);
        if(m==neg)return {};
        array<Id,6> k;uint64_t code=0;
        for(int i=0;i<6;i++) {
            if(a[i].id>1)throw logic_error("not a scalar");
            k[i]=pack(a[i],m); code=(code<<6)|k[i];
        }
        auto p=leafTable.emplace(code,Id(leaf.size()));
        if(p.second) {
            if(leaf.size()>=leaf_limit)throw logic_error("leaf table full");
            leaf.push_back(k);
        }
        return {p.first->second,m};
    }
    Ref local(const Four& a,int kind) {
        const bool first=kind==0,last=kind==2;
        array<Six,4> out{};
        for(int u=0;u<4;u++)for(int s=0;s<6;s++){
            Ref old=child(a[u],s);
            if(!old.id)continue;
            if(old.id!=1||(first&&s>V))throw logic_error("invalid input");
            int left=first?E:s, force=(u==V)+(left==R);
            auto relax=[&](int l,int x,int inc){
                if(last && x==Z)x=U;
                Ref& slot=out[l][x];
                if(!slot.id || slot.val<old.val+inc)slot=old.shift(inc);
            };
            if(!force)relax(left==Z?U:s,E,0);
            if(u==D || left==D || force==2)continue;
            int l=left==Z?D:(left==R?U:s);
            if(force)relax(l,U,1);
            else{
                relax(l,V,1);if(!last)relax(l,R,1);
                int nbr=(u!=E)+(left!=E);
                if(nbr<=1)relax(l,nbr?D:Z,2);
            }
        }
        Four v{}; for(int i=0;i<4;i++)v[i]=terminalNode(out[i]);
        return join(v);
    }
    Ref combine(const Four& a,int depth,int kind){
        int m=neg;
        for(Ref x:a)if(x.id)m=max(m,x.val);
        if(m==neg)return {};
        Key key;
        for(int u=0;u<4;u++)key[u]=pack(a[u],m);
        Id slotIndex=(mix(key)+kind*0x9e3779b9u)&memoMask;
        Memo& t=memo[slotIndex];
        if(t.kind==kind&&t.key==key)return t.id?Ref{t.id,t.delta+m}:Ref{};
        Ref r;
        if(!depth)r=local(a,kind);
        else{
            Four z;
            for(int i=0;i<4;i++){
                Four b;
                for(int u=0;u<4;u++)b[u]=child(a[u],i);
                z[i]=combine(b,depth-1,kind);
            }
            r=join(z);
        }
        t=Memo{key,r.id,r.val-m,kind};
        return r;
    }
    Ref cell(Ref root,int w,int kind){
        Four a;
        for(int u=0;u<4;u++)a[u]=child(root,u);
        return combine(a,w-2,kind);
    }
    // Output observation; the full-vector comparison uses shape ids instead.
    struct Read {uint64_t live=0;int best=neg;};
    unordered_map<Id,Read> readCache;
    Read read(Id id){
        if(!id)return {};
        if(id==1)return {1,0};
        auto it=readCache.find(id);
        if(it!=readCache.end())return it->second;
        Read r;
        for(int i=0;i<(id<leaf_limit?6:4);i++){
            Ref z=child({id,0},i);
            if(!z.id)continue;
            Read t=read(z.id);
            r.live+=t.live;
            if(i!=V && i!=R && t.best!=neg)r.best=max(r.best,t.best+z.val);
        }
        readCache.emplace(id,r);return r;
    }
};
int f2(int w,int n){
    auto d=[](int t){return t-2*(t/3);};
    return w*n+max((w%2)*d(n),(n%2)*d(w));
}
int main(int argc,char**argv){
    if(argc!=5){fprintf(stderr,"usage: flat WIDTH HEIGHT_LIMIT NODE_BITS CACHE_BITS\n");return 2;}
    int w=atoi(argv[1]), h=atoi(argv[2]),bits=atoi(argv[3]),mbits=atoi(argv[4]);
    if(w<2||w>24||h<2||h>200||bits<17||bits>27||mbits<8||mbits>25)return 2;
    const int p=w%2?3:2, gain=p*w+(w%2);
    Tree t(bits,mbits);
    Ref root{1,0};
    Six v{};v[E]=root;root=t.terminalNode(v);
    for(int i=1;i<w;i++){Four z{};z[E]=root;root=t.join(z);}
    vector<Ref> history{root};
    for(int n=1;n<=h;n++){
        for(int i=0;i<w;i++)root=t.cell(root,w,!i?0:(i+1==w?2:1));
        history.push_back(root);
        t.readCache.clear();
        const auto z=t.read(root.id);
        printf("width=%d n=%d live=%llu terminal=%d target=%d nodes=%u root=%u bias=%d\n",w,n,(unsigned long long)z.live,z.best+root.val,f2(w,n),t.next-leaf_limit,root.id,root.val);
        fflush(stdout);
        if(z.best+root.val!=f2(w,n))return 1;
        if(n>p && history[n-p].id==root.id && history[n-p].val+gain==root.val){
            for(int j=n-p;j<w+4;j++)if(f2(w,j+p)-f2(w,j)!=gain)return 1;
            printf("PASS width=%d base=%d period=%d gain=%d\n",w,n-p,p,gain);
            return 0;
        }
    }
    fprintf(stderr,"No complete-vector certificate by n=%d\n",h);return 1;
}
