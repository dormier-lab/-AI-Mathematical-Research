// Integer max-plus strip verifier via normalized shared decision diagrams.
// Methods: representative pairs and vector translation, Ma--Sahbi--Zhang,
// arXiv:2609.25128v4, Lemma 2.4 and Theorem 7.4. No imported data.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <unordered_map>
#include <vector>
#include <cassert>
#include <limits>
#include <stdexcept>
using namespace std;
enum { E, U, D, V, Z, R };
constexpr int neg = -1000000000;
struct Ref {
    int id=0, bias=0; // 0 is absent, 1 is the scalar zero, higher ids are interned tuples
    bool operator==(const Ref& b)const{return id==b.id&&bias==b.bias;}
    Ref shift(int i)const{return {id,id?bias+i:0};}
};
template<size_t N> using A = array<Ref,N>;
struct Hash {
    template<size_t N> size_t operator()(const A<N>& k)const {
        uint64_t h=0x9e3779b97f4a7c15ull;
        for(auto v:k){uint64_t t=(uint64_t(v.id)<<32)|uint32_t(v.bias);
            h^=t+0x9e3779b97f4a7c15ull+(h<<6)+(h>>2);}
        return h;
    }
};
template<size_t N> int normalize(A<N>& a) {
    int m=neg;
    for(Ref x:a)if(x.id)m=max(m,x.bias);
    if(m!=neg)for(Ref& x:a)x=x.shift(-m);
    return m;
}
struct Node {A<6> sons{}; uint64_t live=0; int best=neg;};
struct Store {
    vector<Node> nodes{Node{},Node{{},1,0}};
    unordered_map<A<6>,int,Hash> canon;
    unordered_map<A<4>,Ref,Hash> memo[3]; // first, interior, last
    Ref child(Ref v,int digit) const {return nodes[v.id].sons[digit].shift(v.bias);}
    Ref join(A<6> v) {
        const int c=normalize(v);
        if(c==neg)return {};
        auto ins=canon.emplace(v,int(nodes.size()));
        if(ins.second){
            Node z; z.sons=v;
            for(int i=0;i<6;i++)if(v[i].id){
                const Node& n=nodes[v[i].id];
                z.live+=n.live;
                if(i!=V && i!=R && n.best!=neg)z.best=max(z.best,n.best+v[i].bias);
            }
            nodes.push_back(z);
        }
        return {ins.first->second,c};
    }
    // Four upper symbols and the newest (left) symbol are the only local input.
    Ref leaf(const A<4>& a,int kind){
        const bool first=kind==0, last=kind==2;
        array<A<6>,4> out{};
        for(int u=E;u<=V;u++)for(int s=E;s<=R;s++){
            Ref old=child(a[u],s);
            if(!old.id) continue;
            assert(old.id==1 && (!first || s<=V));
            int left=first?E:s;
            int force=(u==V)+(left==R);
            auto relax=[&](int l,int x,int inc){
                if(last && x==Z)x=U;
                Ref& slot=out[l][x];
                if(!slot.id || slot.bias<old.bias+inc)slot=old.shift(inc);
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
        A<6> v{};
        for(int i=0;i<4;i++)v[i]=join(out[i]);
        return join(v);
    }
    // Each call is pointwise over all middle words. Normalize before memoization.
    Ref transfer(A<4> a,int depth,int kind){
        int c=normalize(a);
        if(c==neg)return {};
        auto it=memo[kind].find(a);
        if(it!=memo[kind].end())return it->second.shift(c);
        Ref z;
        if(!depth)z=leaf(a,kind);
        else {
            A<6> v{};
            for(int x=0;x<4;x++){
                A<4> b{};
                for(int u=0;u<4;u++)b[u]=child(a[u],x);
                v[x]=transfer(b,depth-1,kind);
            }
            z=join(v);
        }
        memo[kind].emplace(a,z);
        return z.shift(c);
    }
    Ref cell(Ref root,int w,int kind){
        A<4> v{};
        for(int u=0;u<4;u++)v[u]=child(root,u);
        return transfer(v,w-2,kind);
    }
    size_t cache() const{return memo[0].size()+memo[1].size()+memo[2].size();}
};
// Garbage collection is a semantic identity: copy each still-referenced
// normalized node once in child-before-parent order. A retained shape may be
// renumbered, but the live roots are all re-interned in the same store.
Ref copyroot(Ref r, const Store& old, Store& next, vector<int>& rename) {
    if(r.id<=1)return r;
    if(!rename[r.id]){
        auto v=old.nodes[r.id].sons;
        for(auto& child:v)child=copyroot(child,old,next,rename);
        Ref p=next.join(v);
        if(p.bias!=0)throw std::logic_error("noncanonical source node");
        rename[r.id]=p.id;
    }
    return {rename[r.id],r.bias};
}
void collect(Store& s,vector<Ref>& history,int p){
    for(auto& cache:s.memo)cache.clear();
    s.canon.clear();
    Store next;
    vector<int> rename(s.nodes.size());
    for(int j=max(0,int(history.size())-p);j<int(history.size());j++)
        history[j]=copyroot(history[j],s,next,rename);
    s=std::move(next);
}
int f2(int w,int n){
    auto d=[](int t){return t-2*(t/3);};
    return w*n+max((w%2)*d(n),(n%2)*d(w));
}
int main(int argc,char**argv){
    if(argc!=3){fprintf(stderr,"usage: dag WIDTH MAX_HEIGHT\n");return 2;}
    int w=atoi(argv[1]), h=atoi(argv[2]);
    if(w<2||w>32||h<2||h>200)return 2;
    const int p=w%2?3:2, gain=p*w+(w%2);
    Store s;
    Ref root{1,0};
    for(int i=0;i<w;i++){A<6> v{};v[E]=root;root=s.join(v);}
    vector<Ref> history{root};
    for(int n=1;n<=h;n++){
        for(int i=0;i<w;i++){
            root=s.cell(root,w,!i?0:(i+1==w?2:1));
            if(s.nodes.size()>7500000){
                history.push_back(root);
                collect(s,history,p+1);
                root=history.back();
                history.pop_back();
            }
        }
        history.push_back(root);
        const auto& t=s.nodes[root.id];
        printf("width=%d n=%d live=%llu terminal=%d target=%d nodes=%zu memo=%zu root=%d bias=%d\n",w,n,(unsigned long long)t.live,t.best+root.bias,f2(w,n),s.nodes.size(),s.cache(),root.id,root.bias);
        fflush(stdout);
        if(t.best+root.bias!=f2(w,n))return 1;
        if(n>p && history[n-p].shift(gain)==root){
            for(int j=n-p;j<w+4;j++)if(f2(w,j+p)-f2(w,j)!=gain)return 1;
            printf("PASS width=%d base=%d period=%d gain=%d\n",w,n-p,p,gain);
            return 0;
        }
    }
    fprintf(stderr,"No complete-vector certificate by n=%d\n",h);return 1;
}
