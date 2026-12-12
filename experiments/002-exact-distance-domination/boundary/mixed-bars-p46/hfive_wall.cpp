// Last missing H at (0,0). Recenter depths and tangential coordinates.
// g++ -O3 -march=native -std=c++17 -Wall -Wextra -pedantic hfive_wall.cpp -o hfive_wall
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
int standard(int x){return mod(-7*x);}
struct Item {
    int x,y,o,flag=0,lo=R,hi=-1; // 0 V, 1 H, 2 singleton
    array<Mask,R> rows{};
    Item(int g,int depth,int tangent,int type)
      : x(depth),y(tangent),o(type) {
        if (o==1 && y==0 && x== 1) flag=1;
        if (o==1 && y==0 && x==-1) flag=2;
        if (o==2 && y==0 && x== 0) flag=4;
        if (o==2 && y==0 && x== 3) flag=8;
        if (o==2 && y==0 && x== 1) flag=16;
        if (o==2 && y==0 && x== 2) flag=32;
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
    vector<int> at[R][P],path;
    int64_t nodes=0,branches=0,cuts=0;
    Test(int gap,int bound,int count)
        :g(gap),budget(bound),singles(count) {
        assert(g+15<R);
        // All deeper standard H groups through anchor 18, enough
        // for overlaps through relative depth 15.
        for (int x=1;x<=18;++x) {
            Item b(g,x,standard(x),1);
            for (int i=b.lo;i<=b.hi;++i) {
                assert(!(seen[i]&b.rows[i]));
                seen[i]|=b.rows[i];
            }
        }
        // Every possible witness group for targets in [-g,6].
        for (int o=0;o<(singles?3:2);++o)
            for (int x=-g-6;x<=9;++x) for (int j=0;j<P;++j) {
                if (o==1 && x>=0 && j==standard(x)) continue;
                Item b(g,x,j,o);
                for (int i=0;i<=g+6;++i)
                    for (Mask m=b.rows[i]&~seen[i];m;m&=m-1)
                        at[i][__builtin_ctzll(m)].push_back(int(pool.size()));
                pool.push_back(b);
            }
    }
    bool replaceable() const {
        // Remove k+1 chosen bars and one standard H at each depth
        // >=1. Restart the H tail at -k with a common shifted phase.
        for (int k=8;k<=g+6;++k) {
            int free=0,phase[P]{},best=0;
            for (int id:path) {
                const auto& b=pool[id];
                if (b.o==2) continue;
                if (b.x>=9-k) ++free;
                else if (b.o==1 && -k<=b.x && b.x<0)
                    best=max(best,++phase[mod(b.y+7*b.x)]);
            }
            if (free+best>=k+1) return true;
        }
        return false;
    }
    bool search(int i,int room,int left,int flags) {
        ++nodes;
        while (i>=0 && seen[i]==full) --i;
        if (i<0) {
            if (replaceable()) {++cuts;return false;}
            return true;
        }
        int j=63-__builtin_clzll(full^seen[i]);
        for (int id:at[i][j]) {
            ++branches;
            const auto& b=pool[id];
            int s=left-(b.o==2),bits=flags|b.flag;
            if (s<0 || (bits&5)==5 || (bits&10)==10 || (bits&60)==60) continue;
            int rem=room;
            for (int z=b.lo;z<=b.hi && rem>=0;++z)
                rem-=__builtin_popcountll(b.rows[z]&seen[z]);
            if (rem<0) continue;
            Mask backup[R];
            for (int z=b.lo;z<=b.hi;++z) {
                backup[z]=seen[z];seen[z]|=b.rows[z];
            }
            path.push_back(id);
            if (search(i,rem,s,bits)) return true;
            path.pop_back();
            for (int z=b.lo;z<=b.hi;++z) seen[z]=backup[z];
        }
        return false;
    }
    void verify() {
        assert(!search(g+6,budget,singles,0));
        cout<<"g "<<g<<" budget "<<budget<<" single "<<singles
            <<" nodes "<<nodes<<" branches "<<branches
            <<" surgeries "<<cuts<<" NO CANONICAL COVER"<<endl;
    }
};
int main(){
    Test(16,6,5).verify();
    Test(38,29,3).verify();
    Test(38,39,2).verify();
    Test(38,54,1).verify();
    cout<<"PASS"<<endl;
}
