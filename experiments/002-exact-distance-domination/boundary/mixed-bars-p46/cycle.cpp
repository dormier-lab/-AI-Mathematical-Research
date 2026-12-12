// Verify the nine-row residual bound for period 46, any number of singles.
// g++ -O3 -march=native -std=c++17 -Wall -Wextra -pedantic cycle.cpp -o cycle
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
using namespace std;

using Mask=unsigned;
constexpr int P=46,H=9,cap=168;
constexpr int price[H]={27,3,0,7,7,7,7,7,7};
constexpr Mask full=(Mask(1)<<H)-1;
int mod(int y){return (y%P+P)%P;}
int weight[1<<H];

struct Place {
    array<Mask,P> hits{};
    array<int,P> residual{},prefix{};
    vector<int> columns;
    Place(int o,int d,int j) {
        // Form the footprint at tangent 0 BEFORE projecting modulo P.
        set<pair<int,int>> points;
        for (int h=0;h<(o==2?1:4);++h)
            for (int u=-3;u<=3;++u) for (int v=-3;v<=3;++v)
                if ((!u && !v) || abs(u)+abs(v)==3) {
                    int x=d+(o==1?h:0)+u,y=(o==0?h:0)+v;
                    if (x<H) points.emplace(x,y);
                }
        int last=-10,r=(o==2?4:0);
        for (auto [x,y]:points) {
            last=max(last,y);
            r+=7;
            if (x<0) continue;
            hits[mod(j+y)]|=Mask(1)<<x;
            r-=price[x];
        }
        assert(-3<=last && last<=6 && r>=0);
        residual[mod(j+last)]=r;
        int sum=0;
        for (int y=0;y<P;++y) {
            prefix[y]=sum;
            sum+=residual[y]+weight[hits[y]];
            // Keep zero-weight physical hits as well.
            if (hits[y] || residual[y]) columns.push_back(y);
        }
        assert(columns.size()<=10);
        if (!j) cout<<r<<(d==H+2?'\n':' ');
    }
};
struct Move {int id,base;};
vector<Place> pool;
vector<Move> choices[H][P];
array<Mask,P> seen{};
array<int,P> paid{};
int64_t nodes=0,branches=0;
int furthest=0;
bool search(int j,int bill) {
    ++nodes;
    // bill is the current total charge in columns 0 through j.
    while (j<P && seen[j]==full) {
        ++j;
        if (j<P) bill+=paid[j];
    }
    if (j==P) return true;
    furthest=max(furthest,j);
    int i=__builtin_ctz(full^seen[j]);
    int room=(j+1)*cap/P-bill;
    for (auto [id,base]:choices[i][j]) {
        if (base>room) break;
        ++branches;
        const auto& b=pool[id];
        int delta=b.prefix[j]+b.residual[j]+weight[b.hits[j]&seen[j]];
        if (delta>room) continue;
        Mask backup[10];
        int k=0;
        for (int y:b.columns) {
            backup[k++]=seen[y];
            paid[y]+=b.residual[y]+weight[b.hits[y]&seen[y]];
            seen[y]|=b.hits[y];
        }
        int sum=0;
        bool ok=true;
        for (int y=0;y<P;++y) {
            sum+=paid[y];
            if (sum*P>cap*(y+1)) {ok=false;break;}
        }
        if (ok && search(j,bill+delta)) return true;
        k=0;
        for (int y:b.columns) {
            seen[y]=backup[k++];
            paid[y]-=b.residual[y]+weight[b.hits[y]&seen[y]];
        }
    }
    return false;
}
int main() {
    for (Mask m=0;m<=full;++m) for (int x=0;x<H;++x)
        if ((m>>x)&1) weight[m]+=price[x];
    assert(weight[full]==72);
    for (int o=0;o<3;++o) {
        cout<<"VHS"[o]<<" residuals ";
        for (int d=0;d<H+3;++d) for (int j=0;j<P;++j) {
            int id=int(pool.size());
            Place b(o,d,j);
            for (int y:b.columns) for (Mask m=b.hits[y];m;m&=m-1) {
                int i=__builtin_ctz(m);
                int base=b.prefix[y]+b.residual[y]+weight[b.hits[y]&((Mask(1)<<i)-1)];
                choices[i][y].push_back({id,base});
            }
            pool.push_back(b);
        }
    }
    for (auto& row:choices) for (auto& v:row)
        stable_sort(v.begin(),v.end(),[](Move a,Move b){return a.base<b.base;});
    assert(!search(0,0));
    cout<<"period "<<P<<" rows "<<H<<" cap "<<cap<<" placements "<<pool.size()
        <<" nodes "<<nodes<<" branches "<<branches<<" furthest "<<furthest
        <<" NO COVER\nPASS\n";
}
