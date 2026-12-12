// Verify two integer terminals and a dual-deficit branching certificate.
// g++ -O3 -std=c++17 -Wall -Wextra -pedantic hnine_fixed.cpp -o hnine_fixed
// ./hnine_fixed < hthree_prices.txt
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
constexpr int P=46, R=71, tested=9;
constexpr Mask full=(Mask(1)<<P)-1;
int mod(int y){return (y%P+P)%P;}

struct Place {
    int t; // 0 bar, 1 singleton
    int lo=R, hi=-1;
    int64_t bill=0, loss=0;
    array<Mask,R> rows{};
};

struct Test {
    int r,w,e;
    int64_t a[R][P]{}, A=0, cap[2]{};
    int left[2]{};
    array<Mask,R> seen{};
    vector<Place> items;
    vector<int> choices[tested][P];
    int64_t nodes=0,branches=0;
    int max_depth=-1;
    explicit Test(int i,int width) : r(i),w(width),e(width+6) {
        assert((r==6 || r==9) && tested<=w-3 && e<=R);
        // The width-53 table from hthree_prices.txt is read by main.
    }
    void read(int64_t (&weights)[59][46]) {
        for (int x=0;x<e;++x) for (int y=0;y<P;++y) {
            a[x][y]=weights[x][y];assert( 0<=a[x][y] && a[x][y]<=1048576);
            A+=a[x][y];
        }
        left[0]=w+(r==6?2:1);left[1]=r;
    }
    Place place(int o,int d,int j) const {
        // 0 = V, 1 = H, 2 = singleton. Clip only zero-weight rows.
        Place b;
        b.t=(o==2);
        for (int h=0;h<(o==2?1:4);++h)
            for (int u=-3;u<=3;++u) for (int v=-3;v<=3;++v)
                if ((!u && !v) || abs(u)+abs(v)==3) {
                    int x=d+(o==1?h:0)+u,y=mod(j+(o==0?h:0)+v);
                    if (x<0 || x>=e) continue;
                    if (!(b.rows[x]>>y&1)) b.bill+=a[x][y];
                    b.rows[x]|=Mask(1)<<y;
                    b.lo=min(b.lo,x);b.hi=max(b.hi,x);
                }
        return b;
    }
    bool search(int64_t room) {
        ++nodes;
        Mask holes=0;
        for (int i=0;i<tested;++i) holes|=full^seen[i];
        if (!holes) return true;
        int y=__builtin_ctzll(holes),x=0;
        while ((seen[x]>>y)&1) ++x;
        max_depth=max(max_depth,x);
        for (int id:choices[x][y]) {
            ++branches;
            const auto& b=items[id];
            if (!left[b.t] || room<b.loss) continue;
            int64_t rem=room-b.loss;
            for (int i=b.lo;i<=b.hi && rem>=0;++i)
                for (Mask m=b.rows[i]&seen[i];m;m&=m-1)
                    rem-=a[i][__builtin_ctzll(m)];
            if (rem<0) continue;
            Mask backup[R];
            for (int i=b.lo;i<=b.hi;++i) {
                backup[i]=seen[i];seen[i]|=b.rows[i];
            }
            --left[b.t];
            if (search(rem)) return true;
            ++left[b.t];
            for (int i=b.lo;i<=b.hi;++i) seen[i]=backup[i];
        }
        return false;
    }
    void verify() {
        for (int d=w;d<e+3;++d) assert(place(1,d,-7*d).bill==0);
        for (int o=0;o<3;++o) for (int d=0;d<e+3;++d)
            for (int j=0;j<P;++j) {
                Place b=place(o,d,j);
                cap[b.t]=max(cap[b.t],b.bill);
                if (b.lo<tested) items.push_back(b);
            }
        int64_t room=-A;
        for (int t=0;t<2;++t) room+=cap[t]*left[t];
        cout<<"r "<<r<<" w "<<w<<" sum "<<A<<" caps "
            <<cap[0]<<" "<<cap[1]<<" room "<<room;
        if (room<0) { cout<<" DIRECT"<<endl;return; }
        for (size_t j=0;j<items.size();++j) {
            auto& b=items[j];
            b.loss=cap[b.t]-b.bill;
            assert(b.loss>=0);
            if (!left[b.t] || b.loss>room) continue;
            for (int x=b.lo;x<=b.hi && x<tested;++x)
                for (Mask m=b.rows[x];m;m&=m-1)
                    choices[x][__builtin_ctzll(m)].push_back(int(j));
        }
        assert(!search(room));
        cout<<" max depth "<<max_depth<<" nodes "<<nodes
            <<" branches "<<branches<<" NO COVER"<<endl;
    }
};
int main(){
    int64_t weights[59][46]{};
    for (int k=0;k<=2;++k) {
        int i,w;cin>>i>>w;
        assert(cin && i==k && w==(k==2?53:25));
        for (int x=0;x<w+6;++x) for (int y=0;y<46;++y) {
            cin>>weights[x][y];assert(cin);
        }
    }
    for (int r:{6,9}) {
        Test t(r,53);
        t.read(weights);
        t.verify();
    }
    cout<<"PASS"<<endl;
}
