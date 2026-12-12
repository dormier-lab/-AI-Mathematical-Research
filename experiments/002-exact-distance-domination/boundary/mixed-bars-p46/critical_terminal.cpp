// Verify both rotated integer terminals. No exclusions beyond the listed
// stocks, prefix prices and true group waste. No cache or node limits.
// g++ -O3 -march=native -std=c++17 -Wall -Wextra -pedantic critical_terminal.cpp -o critical_terminal
// ./critical_terminal < critical_prices.txt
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

using Mask=uint32_t;
using Cost=int64_t;
constexpr int P=46,H=9,T=18,R=27;
constexpr Mask front=(Mask(1)<<H)-1;
constexpr Mask both=(Mask(1)<<T)-1;
int mod(int j){return (j%P+P)%P;}

struct Place {
    int t; // 0 bar, 1 singleton
    int outside=0,last;
    Cost value=0,loss=0;
    array<Mask,P> hits{};
    array<Cost,P> prefix{};
    vector<int> columns;
};
struct Move {Cost base;int id;};
struct Test {
    int r,w,e,orient,slope,shift=0;
    Cost a[44][P]{}, A=0,cap[2]{},budget=0;
    Cost weights[P][3][1<<H]{};
    int left[2]{};
    vector<Place> items;
    vector<Move> choices[H][P];
    vector<int> deep[T][P];
    array<Mask,P> seen{};
    array<Cost,P> paid{};
    int64_t nodes=0,branches=0,extensions=0,total=0,total_ext=0;
    explicit Test(int count) : r(count),w(r==7?38:34),
        e(w+(r==7?6:3)),orient(r==7),slope(r==7?-7:13) {
        int i,j;cin>>i>>j;
        assert(cin && i==r && j==w && (r==7 || r==9));
        assert(R<=w-3 && e<=44);
        for (int x=0;x<e;++x) for (int y=0;y<P;++y) {
            cin>>a[x][y];assert(cin && 0<=a[x][y] && a[x][y]<=1048576);
            A+=a[x][y];
        }
    }
    Cost weight(int j,Mask m) const {
        return weights[j][0][m&front]+weights[j][1][(m>>H)&front]+weights[j][2][m>>(2*H)];
    }
    Place place(int o,int d,int j) const {
        Place b;
        b.t=(o==2);
        // Rightmost tangent of the full footprint, before projection.
        b.last=mod(j+(o==0?6:3));
        set<pair<int,int>> points;
        for (int h=0;h<(o==2?1:4);++h)
            for (int u=-3;u<=3;++u) for (int v=-3;v<=3;++v)
                if ((!u && !v) || abs(u)+abs(v)==3) {
                    int x=d+(o==1?h:0)+u,y=mod(j+(o==0?h:0)+v);
                    points.emplace(x,y);
                }
        assert(points.size()==(o==2?13:46));
        for (auto [x,y]:points) {
            if (x<0) {++b.outside;continue;}
            if (x<e) b.value+=a[x][mod(y+shift)];
            if (x<R) b.hits[y]|=Mask(1)<<x;
            else assert(d>=T+3);
        }
        return b;
    }
    // Require coverage of rows 9 to 17. Drop all *prefix* constraints
    // now, but retain the total price budget and full waste budget.
    bool extend(Cost bill,int waste) {
        ++extensions;
        int j=0;
        while (j<P && (seen[j]&both)==both) ++j;
        if (j==P) return true;
        int i=__builtin_ctz(both&~seen[j]);
        assert(i>=H && i<T);
        for (int id:deep[i][j]) {
            const auto& b=items[id];
            if (!left[b.t] || bill+b.loss>budget || b.outside>waste) continue;
            Cost carry=bill+b.loss;
            int rem=waste-b.outside;
            for (int y:b.columns) {
                Mask overlap=b.hits[y]&seen[y];
                carry+=weight(y,overlap);
                rem-=__builtin_popcount(overlap);
            }
            if (carry>budget || rem<0) continue;
            Mask backup[10];int k=0;
            for (int y:b.columns) {
                backup[k++]=seen[y];seen[y]|=b.hits[y];
            }
            --left[b.t];
            if (extend(carry,rem)) return true;
            ++left[b.t];
            k=0;
            for (int y:b.columns) seen[y]=backup[k++];
        }
        return false;
    }
    bool search(int j,Cost bill,int waste) {
        ++nodes;
        while (j<P && (seen[j]&front)==front) {
            ++j;
            if (j<P) bill+=paid[j];
        }
        if (j==P) return extend(bill,waste);
        int i=__builtin_ctz(front&~seen[j]);
        Cost room=(j+1)*budget/P-bill;
        for (auto [base,id]:choices[i][j]) {
            if (base>room) break;
            ++branches;
            const auto& b=items[id];
            if (!left[b.t]) continue;
            Cost lower=b.prefix[j]+(b.last<=j?b.loss:0)+weight(j,b.hits[j]&seen[j]);
            if (lower>room) continue;
            Mask backup[10];int k=0;
            Cost extra=0;
            int rem=waste-b.outside;
            for (int y:b.columns) {
                backup[k++]=seen[y];
                Mask overlap=b.hits[y]&seen[y];
                rem-=__builtin_popcount(overlap);
                Cost inc=weight(y,overlap)+(b.last==y?b.loss:0);
                if (y<=j) extra+=inc;
                paid[y]+=inc;
                seen[y]|=b.hits[y];
            }
            bool ok=(extra<=room && rem>=0);
            if (ok) {
                Cost sum=0;
                for (int y=0;y<P;++y) {
                    sum+=paid[y];
                    if (sum*P>budget*(y+1)) {ok=false;break;}
                }
            }
            if (ok) {
                --left[b.t];
                if (search(j,bill+extra,rem)) return true;
                ++left[b.t];
            }
            k=0;
            for (int y:b.columns) {
                seen[y]=backup[k++];
                paid[y]-=weight(y,b.hits[y]&seen[y])+(b.last==y?b.loss:0);
            }
        }
        return false;
    }
    void verify() {
        // Compute caps and check the prescribed tail at phase zero.
        for (int d=w;d<e+3;++d) assert(place(orient,d,slope*d).value==0);
        for (int o=0;o<3;++o) for (int d=0;d<e+3;++d)
            for (int j=0;j<P;++j) {
                auto b=place(o,d,j);
                cap[b.t]=max(cap[b.t],b.value);
            }
        left[0]=w+(r==7?2:0);left[1]=r;
        budget=left[0]*cap[0]+left[1]*cap[1]-A;
        assert(budget>=0);
        cout<<"r "<<r<<" w "<<w<<" sum "<<A<<" caps "
            <<cap[0]<<" "<<cap[1]<<" room "<<budget<<endl;
        for (shift=0;shift<P;++shift) {
            nodes=branches=extensions=0;
            items.clear();
            for (auto& row:choices) for (auto& v:row) v.clear();
            for (auto& row:deep) for (auto& v:row) v.clear();
            for (int y=0;y<P;++y) for (int k=0;k<3;++k)
                for (Mask m=1;m<=front;++m)
                    weights[y][k][m]=weights[y][k][m&(m-1)]+a[H*k+__builtin_ctz(m)][mod(y+shift)];
            for (int d=w;d<e+3;++d) assert(place(orient,d,slope*d-shift).value==0);
            for (int o=0;o<3;++o) for (int d=0;d<T+3;++d)
                for (int j=0;j<P;++j) {
                    auto b=place(o,d,j);
                    int id=int(items.size());
                    b.loss=cap[b.t]-b.value;
                    assert(b.loss>=0);
                    Cost prev=0;
                    for (int y=0;y<P;++y) {
                        b.prefix[y]=prev;
                        prev+=weight(y,b.hits[y]&front);
                        if (b.hits[y] || y==b.last) b.columns.push_back(y);
                        for (Mask m=b.hits[y]&both;m;m&=m-1) {
                            int i=__builtin_ctz(m);
                            deep[i][y].push_back(id);
                            if (i>=H) continue;
                            Cost base=b.prefix[y]+(b.last<=y?b.loss:0)
                                +weight(y,b.hits[y]&((Mask(1)<<i)-1));
                            choices[i][y].push_back({base,id});
                        }
                    }
                    assert(b.columns.size()<=10);
                    items.push_back(move(b));
                }
            for (auto& row:choices) for (auto& v:row)
                stable_sort(v.begin(),v.end(),[](Move b,Move c){return b.base<c.base;});
            assert(!search(0,0,r==7?114:117));
            for (int y=0;y<P;++y) assert(!seen[y] && !paid[y]);
            assert(left[0]==w+(r==7?2:0) && left[1]==r);
            total+=nodes;total_ext+=extensions;
            cout<<"shift "<<shift<<" nodes "<<nodes<<" branches "<<branches
                <<" extensions "<<extensions<<" NO COVER"<<endl;
        }
        cout<<"total nodes "<<total<<" extensions "<<total_ext<<endl;
    }
};
int main(){
    for (int r:{7,9}) {Test t(r);t.verify();}
    cin>>ws;assert(cin.eof());
    cout<<"PASS"<<endl;
}
