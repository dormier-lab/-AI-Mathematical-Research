// Last missing standard bar at (0,0). Recenter depths and tangential coordinates.
// g++ -O3 -march=native -std=c++17 -Wall -Wextra -pedantic critical_wall.cpp -o critical_wall
#ifdef NDEBUG
#error Enable assertions
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;

using Mask=uint64_t;
constexpr int P=46, R=66;
constexpr Mask full=(Mask(1)<<P)-1;
int mod(int j){return (j%P+P)%P;}
int orient,slope,L;
int standard(int x){return mod(slope*x);}
struct Item {
    int x,y,o,flag=0,lo=R,hi=-1; // 0 V, 1 H, 2 singleton
    array<Mask,R> rows{};
    Item(int g,int depth,int tangent,int type)
      : x(depth),y(tangent),o(type) {
        // Forbid the shifted-standard regroupings and the quartet.
        if (o==orient && x==orient && y==1-orient) flag=1;
        if (o==orient && x==-orient && y==mod(orient-1)) flag=2;
        if (o==2 && x==0 && y==0) flag=4;
        if (o==2 && x==3*orient && y==3*(1-orient)) flag=8;
        if (o==2 && x==orient && y==1-orient) flag=16;
        if (o==2 && x==2*orient && y==2*(1-orient)) flag=32;
        for (int h=0;h<(o==2?1:4);++h)
            for (int u=-3;u<=3;++u) for (int v=-3;v<=3;++v)
                if ((!u && !v) || abs(u)+abs(v)==3) {
                    int i=x+(o==1?h:0)+u+g;
                    if (i<0 || i>g+15) continue;
                    rows[i]|=Mask(1)<<mod(y+(o==0?h:0)+v);
                    lo=min(lo,i);hi=max(hi,i);
                }
    }
};
struct Test {
    int g,budget,singles;
    array<Mask,R> seen{};
    vector<Item> pool;
    struct Move {int fee,id;};
    vector<Move> at[R][P];
    vector<int> path;
    int64_t nodes=0,branches=0,cuts=0;
    Test(int gap,int bound,int count)
        :g(gap),budget(bound),singles(count) {
        assert(g+15<R);
        // All deeper standard groups through anchor 18, enough
        // for overlaps through relative depth 15.
        for (int x=1;x<=18;++x) {
            Item b(g,x,standard(x),orient);
            for (int i=b.lo;i<=b.hi;++i) {
                assert(!(seen[i]&b.rows[i]));
                seen[i]|=b.rows[i];
            }
        }
        // Every possible witness group for targets in [-g,L].
        for (int o=0;o<(singles?3:2);++o)
            for (int x=-g-6;x<=L+3;++x) for (int j=0;j<P;++j) {
                if (o==orient && x>=0 && j==standard(x)) continue;
                Item b(g,x,j,o);
                // At a hole in row i every deeper row is complete.
                int fee=0;
                for (int i=g+15;i>=0;--i) {
                    if (i<=g+L)
                        for (Mask m=b.rows[i]&~seen[i];m;m&=m-1)
                            at[i][__builtin_ctzll(m)].push_back({fee,int(pool.size())});
                    fee+=__builtin_popcountll(b.rows[i]);
                }
                pool.push_back(b);
            }
        for (int i=g+L+1;i<=g+15;++i) assert(seen[i]==full);
        for (auto& row:at) for (auto& list:row)
            stable_sort(list.begin(),list.end(),[](Move a,Move b){return a.fee<b.fee;});
    }
    bool replaceable(int k) const {
        // k+1 removable bars, possibly replacing one or two by quartets.
        if (k<L+2 || k>=int(path.size())) return false;
        int free=0,sc=0,phase[P]{},best=0;
        for (int id:path) {
            const auto& b=pool[id];
            if (b.o==2) { if (b.x>=L+3-k) ++sc;continue; }
            if (b.x>=L+3-k) ++free;
            else if (b.o==orient && -k<=b.x && b.x<0)
                best=max(best,++phase[mod(b.y-slope*b.x)]);
        }
        return free+best+sc/4>=k+1;
    }
    bool search(int i,int room,int left,int flags) {
        ++nodes;
        while (i>=0 && seen[i]==full) {
            if (replaceable(g-i-L)) {++cuts;return false;}
            --i;
        }
        if (i<0) {
            for (int k=g-L+1;k<=g+6;++k)
                if (replaceable(k)) {++cuts;return false;}
            return true;
        }
        int j=63-__builtin_clzll(full^seen[i]);
        for (auto [fee,id]:at[i][j]) {
            if (fee>room) break;
            ++branches;
            const auto& b=pool[id];
            int s=left-(b.o==2),bits=flags|b.flag;
            if (s<0 || (bits&5)==5 || (bits&10)==10 || (bits&60)==60) continue;
            int rem=room-fee;
            for (int z=b.lo;z<=i && rem>=0;++z)
                rem-=__builtin_popcountll(b.rows[z]&seen[z]);
            if (rem<0) continue;
            Mask backup[R];
            for (int z=b.lo;z<=i;++z) {
                backup[z]=seen[z];seen[z]|=b.rows[z];
            }
            path.push_back(id);
            if (search(i,rem,s,bits)) return true;
            path.pop_back();
            for (int z=b.lo;z<=i;++z) seen[z]=backup[z];
        }
        return false;
    }
    void verify() {
        assert(!search(g+L,budget,singles,0));
        cout<<"VH"[orient]<<" g "<<g<<" budget "<<budget<<" single "<<singles
            <<" nodes "<<nodes<<" branches "<<branches
            <<" surgeries "<<cuts<<" NO CANONICAL COVER"<<endl;
    }
};
int main(){
    orient=1;slope=-7;L=6;
    Test(28,34,7).verify();
    orient=0;slope=13;L=3;
    Test(24,38,9).verify();
    cout<<"PASS"<<endl;
}
