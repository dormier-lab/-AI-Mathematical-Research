// Integer certificate for one physical side, with mixed bars and discounted singleton bounds.
// g++ -std=c++17 -O3 -Wall -Wextra -pedantic vfour_front.cpp -o vfour_front
#ifdef NDEBUG
#error Enable assertions
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <set>
#include <utility>
#include <vector>
using namespace std;

constexpr int t = 9;
constexpr int scale = 46, bonus = 83;
constexpr int price = scale*t + bonus;
using Profile = array<uint8_t,t>; // first uncovered tangent coordinate minus y, plus 4
using Label = pair<int,Profile>; // scaled cost, profile
using Labels = vector<Label>;

struct Action {
    bool vertical; // V = parallel to the boundary, H = perpendicular
    int d, cost = 0;
    array<int,t> lo{}, hi{}; // actual row interval [lo-4, hi-5], empty if lo>=hi

    Action(int kind, int depth) : vertical(kind==1), d(depth) {
        const bool v=vertical, singleton=(kind==2);
        // Construct the exact footprint at scan time y=0 from 13 true offsets.
        set<pair<int,int>> F;
        for (int j=0; j<(singleton ? 1 : 4); ++j) {
            int x = d + (v ? 0 : j), y = v ? j-1 : 0;
            for (int i=-3; i<=3; ++i) for (int k=-3; k<=3; ++k)
                if ((!i && !k) || abs(i)+abs(k)==3) F.emplace(x+i,y+k);
        }
        assert(F.size()==(singleton ? 13 : 46));
        for (auto [x,y]:F) if (x<t) cost+=scale;
        if (singleton) {
            cost+=(d==0 || d==4 ? 23 : 14)*scale;
            // Deliberate relaxation only: give more coverage FOR FREE.
            for (int i=-3;i<=3;++i) for (int k=-3;k<=3;++k)
                if (abs(i)+abs(k)<=3) F.emplace(d+i,k);
            assert(F.size()==25);
        }
        for (auto [x,y] : F) if (x<t) {
            if (x>=0) {
                if (lo[x]==hi[x]) lo[x]=hi[x]=y+4;
                assert(y+4==hi[x]); // a contiguous interval, in sorted order
                ++hi[x];
            }
        }
        for (int x=0; x<t; ++x) if (lo[x]<hi[x]) {
            assert(0<=lo[x] && hi[x]<=10);
            assert(lo[x]+hi[x]==9+int(v)); // center y or y+1/2
            assert((lo[x]==0)==(v && x==d));
        }
    }

    void step(const Label& z, Labels& next) const {
        auto [c,g]=z;
        // g[d]==0: no later bar can cover this target once V at depth d passes.
        if (!(vertical && d<t && g[d]==0)) next.push_back(z);
        bool contact=false;
        for (int x=0; x<t; ++x) if (lo[x]<hi[x]) {
            if (lo[x]<=g[x] && g[x]<hi[x]) contact=true;
            if (lo[x]<=g[x] && g[x]<hi[x]) g[x]=uint8_t(hi[x]);
        }
        if (contact) next.emplace_back(c+cost,g);
    }
};

// Trie used only to ask whether a previously inserted profile is
// componentwise >= the query. Integer comparisons, no hashes.
struct Trie {
    struct Node { array<int,11> child{}; };
    vector<Node> nodes{1};
    void insert(const Profile& g) {
        int i=0;
        for (int v:g) {
            assert(0<=v && v<=10);
            if (!nodes[i].child[v]) {
                assert(nodes.size()<10000000);
                nodes[i].child[v]=int(nodes.size());
                nodes.emplace_back();
            }
            i=nodes[i].child[v];
        }
    }
    bool dominates(const Profile& g, int i=0, int x=0) const {
        if (x==t) return true;
        for (int v=10; v>=g[x]; --v) {
            int child=nodes[i].child[v];
            if (child && dominates(g,child,x+1)) return true;
        }
        return false;
    }
};

Labels pareto(Labels input) {
    // All witnesses of dominance (lower cost, or tied and larger profile)
    // occur before the element that they can eliminate.
    sort(input.begin(),input.end(),[](const Label& a,const Label& b){
        return a.first<b.first || (a.first==b.first && a.second>b.second);
    });
    Trie u;
    Labels out;
    for (const auto& z:input) if (!u.dominates(z.second)) {
        u.insert(z.second);
        out.push_back(z);
    }
    return out;
}

Labels column(Labels f, const vector<Action>& actions) {
    for (const auto& a:actions) {
        Labels next;
        for (const auto& z:f) a.step(z,next);
        f=pareto(move(next));
    }
    for (auto& [c,g]:f) {
        c-=price;
        for (auto& v:g) {
            assert(v>=1 && v<=10);
            --v;
        }
    }
    return f;
}

// One distinguished true singleton at (depth,0), or a pair there and
// at (partner,gap). Release hits as unit intervals at their OWN midpoints.
// cost is the bill of the first mark; tested pairs have equal bills.
struct Marked {
    int depth, cost=0, gap, partner;
    explicit Marked(int d,int j=0,int z=-1) : depth(d),gap(j),partner(z) {
        for (int x=d-3; x<=d+3 && x<t; ++x)
            for (int y=-3; y<=3; ++y) if ((!y && x==depth)||abs(x-depth)+abs(y)==3) cost+=scale;
    }
    bool hit(int x, int y) const {
        return (!y && x==depth) || abs(x-depth)+abs(y)==3 || (partner>=0 && ((y==gap && x==partner) || abs(x-partner)+abs(y-gap)==3));
    }
    void release(Labels& f, int y) const {
        for (auto& z:f) for (int x=0; x<t; ++x) {
            auto& g=z.second[x];
            if (g==4 && hit(x,y)) ++g;
            assert(g<=9);
        }
    }
    Labels block(Labels f, const vector<Action>& actions) const {
        for (int y=-3; y<=3+gap; ++y) {
            release(f,y);
            for (const auto& a:actions) {
                Labels next;
                for (const auto& z:f) a.step(z,next);

                f=pareto(move(next));
            }
            for (auto& [c,g]:f) {
                c-=price;
                for (auto& v:g) { assert(1<=v && v<=10); --v; }
            }
        }
        for (const auto& z:f) for (int v:z.second) assert(v<=9);
        return f;
    }
};

int main() {
    vector<Action> actions;
    // Nondecreasing tangential midpoint. Every bar hitting rows 0,...,8.
    for (int kind:{0,2,1}) for (int d=0; d<t+3; ++d)
        actions.emplace_back(kind,d);
    Profile full{}; full.fill(9);
    const Label initial={0,full};
    Labels P={initial};
    int it=0;
    for (; it<100; ++it) {
        Labels next=column(P,actions);
        next.insert(next.end(),P.begin(),P.end());
        next=pareto(move(next));
        if (it%10==0 || next==P)
            cout<<"round "<<it+1<<" labels "<<next.size()<<'\n';
        if (next==P) break;
        P=move(next);
    }
    assert(it<100 && !P.empty());

    // Verify closure once more without using the trie's final membership test.
    // The local Pareto reductions inside column are justified in the proof.
    assert(any_of(P.begin(),P.end(),[&](const Label& a){
        return a.first<=0 && a.second==full;
    }));
    auto Q=column(P,actions);
    for (const auto& [cost,g]:Q) {
        bool ok=false;
        for (const auto& [c,h]:P) {
            if (c>cost) break;
            bool larger=true;
            for (int x=0;x<t;++x) if (h[x]<g[x]) { larger=false;break; }
            if (larger) { ok=true;break; }
        }
        assert(ok);
    }
    cout<<"potential size "<<P.size()<<" min "<<P.front().first
        <<" max "<<P.back().first<<" checked successors "<<Q.size()<<'\n';
    for (int d=0;d<12;++d) for(int z:{-1,4}) for(int j=0;j<=6;++j) {
        if ((z<0&&j!=0)||(z>=0&&d!=0)) continue;
        const Marked special(d,j,z);
        if(z>=0) assert(special.cost==Marked(z).cost);
        const auto F=special.block(P,actions);
        int delta=numeric_limits<int>::min();
        for (const auto& [c,g]:F) {
            bool found=false;
            for (const auto& [c0,h]:P) {
                bool ok=true;
                for (int x=0; x<t; ++x) if (h[x]<g[x]) { ok=false;break; }
                if (ok) { found=true; delta=max(delta,c0-c); break; }
            }
            assert(found);
        }
        cout<<"depth "<<d<<" partner "<<z<<" gap "<<j<<" labels "<<F.size()<<" delta "<<delta
            <<" first bill "<<special.cost<<" extra "<<delta-special.cost*(z>=0?2:1)<<endl;
        assert(delta<=(z>=0?2*special.cost:special.cost+6*scale));


    }
    cout<<"PASS: 14/23 tariffs; any one <= 6, cross-depth (0,4) pair <= 0.\n";
}
