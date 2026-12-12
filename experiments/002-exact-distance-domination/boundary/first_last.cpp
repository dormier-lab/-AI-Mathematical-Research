// An integer certificate for the first/last low-window inequality.
// Build: g++ -std=c++17 -O3 -march=native first_last.cpp -o first_last
// Run:   ./first_last
// No input, external solver, randomness, or auxiliary binary data.
// See first_last.md for the accounting and the completeness argument.
#include <algorithm>
#include <array>
#include <bitset>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <stdexcept>
#include <utility>
#include <vector>
using namespace std;

using Price = int64_t;
constexpr int L = 12, K = 13, N = 320, U = 2520;
constexpr Price CAP = 416*U, DUP = 152*U;
static_assert(K==L+1 && 2*DUP<CAP && CAP<3*DUP);
using Point = pair<int,int>;
using List = vector<int>;
using Block = bitset<N>;

void require(bool ok) {
    if (!ok) throw logic_error("certificate check failed");
}
const array<Point,4> unit_steps{{{-1,0},{1,0},{0,-1},{0,1}}};
const vector<Point> stencil = [](){
    vector<Point> v{{0,0}};
    for (int x=-3; x<=3; ++x)
        for (int y=-3; y<=3; ++y)
            if (abs(x)+abs(y)==3) v.emplace_back(x,y);
    require(v.size()==13);
    return v;
}();

// Site indices are injective, not reduced modulo a period.
constexpr int X0=-14, X1=37, Y0=-3, Y1=13, STRIDE=Y1-Y0+1;
using Sites = bitset<(X1-X0+1)*STRIDE>;
int at(int x,int y) {
    require(X0<=x && x<=X1 && Y0<=y && y<=Y1);
    return (x-X0)*STRIDE+(y-Y0);
}
Sites footprint(int x,int y) {
    Sites a;
    for (auto [dx,dy]:stencil) a.set(at(x+dx,y+dy));
    return a;
}
Sites exterior;
array<Sites,2*L> deep4;
array<Sites,L+1> visible;

// Horizontal flag is true also for singletons. The anchor is (x,d).
struct Group {
    int x,d,s,hor,g,r;
    int mask,share;  // top hits in the working interval; U / full hit count
    Sites members,near,covered;
    array<Sites,4> individual,internal;
    Block blocked;
    int tag() const {
        // Unique for all generated (d,s,hor,x), since 0 <= x-X0 < 100.
        return ((d*5+s)*2+hor)*100+(x-X0);
    }
    Price base() const { return Price(r)*share*__builtin_popcount(mask); }
};
vector<Group> groups;
array<vector<int>,L> choices;

Group placement(int x,int d,int s,int hor,int g,int r,int share,int width) {
    Group p{};
    p.x=x; p.d=d; p.s=s; p.hor=hor; p.g=g; p.r=r; p.share=share;
    for (int a=0;a<s;++a) {
        int i=x+a*hor,j=d+a*(1-hor);
        p.members.set(at(i,j));
        for (auto [u,v]:unit_steps) p.near.set(at(i+u,j+v));
        p.individual[a]=footprint(i,j);
        p.covered|=p.individual[a];
    }
    for (int a=0;a<s;++a) {
        Sites h=exterior;
        for (int b=0;b<s;++b) if (a!=b) h|=p.individual[b];
        p.internal[a]=h&p.individual[a];
    }
    for (int i=0;i<width;++i) if(p.covered[at(i,0)]) p.mask|=1<<i;
    return p;
}
void make_groups() {
    for (int x=X0;x<=X1;++x)
        for (int y=Y0;y<0;++y) exterior.set(at(x,y));
    for (int i=0;i<2*L;++i) deep4[i]=footprint(i,4);
    for (int h=0;h<=L;++h)
        for (int i=0;i<L+h;++i) visible[h]|=footprint(i,0)&~exterior;
    const int f[]={152,0,0,0,0,0,32,25,10,9,16,16,16};
    const int credit3[2][7]={{8,3,1,1,1,1,1},{10,7,4,1,1,1,1}};
    const int toll[]={0,0,0,0,111,72,21};
    for (int s:{1,3,4}) for (int hor=1;hor>=(s==1?1:0);--hor)
        for(int d=0;d<=6;++d) {
            map<Point,int> mu;
            int reserve=0;
            for (int i=0;i<s;++i) {
                int x=i*hor,y=d+i*(1-hor);
                for (auto [a,b]:stencil) ++mu[{x+a,y+b}];
                if (d>=4 && y<=6) reserve+=toll[y];
            }
            int B=0,one=0,sum=0;
            vector<int> hits;
            for(auto [z,count]:mu) {
                auto [x,y]=z;
                if (y<0) {B+=count; one+=(count==1);}
                else {require(y<=12);sum+=f[y];}
                if (y==0) hits.push_back(x);
            }
            int g=s==1 ? 1+(d<=2)+(d==0) : (s==3 ? credit3[hor][d]:one);
            int r=184*s+40*(B+g)-sum;
            require(r>=reserve);
            if (d>=4) {
                require(hits.empty());
                cout<<"reserve "<<d<<" "<<s<<" "<<hor<<" "<<r<<" "<<reserve<<"\n";
                continue;
            }
            require(1<=hits.size() && hits.size()<=10 && U%hits.size()==0);
            for (int x=-hits.back();x<L-hits.front();++x) {
                auto p=placement(x,d,s,hor,g,r,U/hits.size(),L);
                if (p.mask) groups.push_back(p);
            }
        }
    require(groups.size()==N);
    for (int i=0;i<N;++i) {
        auto& p=groups[i];
        for (int j=0;j<N;++j) {
            auto& q=groups[j];
            if ((p.members&q.members).any() ||
                ((p.s>1||q.s>1)&&(p.near&q.members).any())) p.blocked.set(j);
        }
        for (int j=0;j<L;++j) if (p.mask>>j&1) choices[j].push_back(i);
    }
    for(auto& row:choices) stable_sort(row.begin(),row.end(),
        [](int a,int b){return groups[a].base()<groups[b].base();});
}

// Window-internal uncovered targets at depths two and three.
// Every omitted witness for them is non-top, in the same window, depth 4..6.
constexpr int N2=L-4, N3=L-6, NM=1<<(N2+N3);
array<int,NM> fee;
int holes(const Sites& covered) {
    int b=0;
    for (int j=2;j<L-2;++j) if (!covered[at(j,2)]) b|=1<<(j-2);
    for (int j=3;j<L-3;++j) if (!covered[at(j,3)]) b|=1<<(j-3+N2);
    return b;
}
void make_fees() {
    vector<pair<int,int>> options;
    for (int x=0;x<L;++x) for(int d=4;d<=6;++d) {
        int b=holes(~footprint(x,d));
        if (b) options.emplace_back(b,d==4?111:d==5?72:21);
    }
    for (int b=1;b<NM;++b) {
        int best=100000;
        for (auto [m,v]:options) if (m&(b&-b)) best=min(best,v+fee[b&~m]);
        require(best<100000);
        fee[b]=best;
    }
}

// Partial H* for one whole group, using exterior, internal overlaps,
// and union of the footprints of all the known other centers.
int partial(const Group& p,const Sites& other) {
    int value=0;
    for (int a=0;a<p.s;++a)
        value+=int(((other&p.individual[a])|p.internal[a]).count());
    return value;
}

// Strengthen by one compulsory witness at a time; take a maximum,
// never a sum, of the resulting lower bounds. Negative means impossible.
int strengthen(const Group& p,int H,const Sites& other,
               const Sites& covered,const Sites& forbidden) {
    for (int i=0;i<p.s;++i) {
        int x=p.x+i*p.hor, y=p.d+i*(1-p.hor);
        for (auto [dx,dy]:unit_steps) {
            int u=x+dx,v=y+dy;
            if (v<0 || covered[at(u,v)]) continue;
            int mini=1000;
            for (auto [a,b]:stencil) {
                if (v+b<0 || forbidden[at(u+a,v+b)]) continue;
                mini=min(mini,partial(p,other|footprint(u+a,v+b)));
                if (mini<=H) break;
            }
            if (mini==1000) return -1;
            H=max(H,mini);
        }
    }
    return H;
}
int retained(const Group& p,int H,const Sites& D) {
    if (p.s>1) return H;
    if (p.d==0 && (p.near&D).any()) return max(H-2,min(H,7));
    return max(H-2,min(H-1,6));
}

using Collection=array<const Group*,2*(L+2)>;
// h=0: a necessary shortfall estimate for one window, base includes
// all r-shares and repeat charges. h>0: a joint bound on the positive
// shortfall between the two low endpoints, inclusive, recomputed from
// all the physical groups. Negative returns discard a case.
Price estimate(const Collection& a,int t,int h,Price base) {
    int width=L+h;
    Sites D,C,bar_near,singles,FC;
    for (int i=0;i<t;++i) {
        const auto& p=*a[i];
        if (h>0 && ((D&p.members).any() || (bar_near&p.members).any() ||
                    (p.s>1 && (p.near&D).any()))) return -1;
        D|=p.members; C|=p.covered;
        if (p.s>1) bar_near|=p.near;
        else if(p.d==0) singles|=p.members;
    }
    array<Price,2*L> col{};
    if (h>0) col.fill(-DUP);
    for (int j=1;j<width-1;++j) if (!C[at(j,1)]) {
        if (bar_near[at(j,4)]) return -1;
        if (h==0) {
            base+=111*U;
            if (base>=CAP) return -1;
        } else col[j]+=111*U;
        FC|=deep4[j];
    }
    Sites known=C|FC;
    if (h==0) {
        base+=U*fee[holes(known)];
        if (base>=CAP) return -1;
    }
    Sites absent=visible[h]&~D;
    for (int j=-3;j<=width;++j) {
        if (singles[at(j,0)] && singles[at(j+1,0)] && singles[at(j+2,0)] &&
            absent[at(j-1,0)] && absent[at(j+3,0)] &&
            absent[at(j,1)] && absent[at(j+1,1)] && absent[at(j+2,1)])
            return -1;
    }
    for (int i=0;i<t;++i) {
        const auto& p=*a[i];
        Sites other=FC;
        for(int k=0;k<t;++k) if(k!=i) other|=a[k]->covered;
        int H=partial(p,other);
        if(h>0) {
            H=strengthen(p,H,other,known,absent|bar_near);
            if (H<0) return -1;
        }
        int extra=max(0,retained(p,H,D)-3*p.s-p.g);
        if(h==0) {
            base+=Price(40)*p.share*__builtin_popcount(p.mask)*extra;
            if (base>=CAP) return -1;
        } else {
            Price share=Price(p.r+40*extra)*p.share+DUP;
            for(int b=p.mask;b;b&=b-1) col[__builtin_ctz(b)]+=share;
        }
    }
    if (h==0) return CAP-base;
    Price loss=0;
    for (int i=0;i<=h;++i) {
        Price price=U*fee[holes(known>>(STRIDE*i))];
        for (int j=i;j<i+L;++j) {
            require(col[j]>=0);
            price+=col[j];
        }
        if ((i==0 || i==h) && price>=CAP) return -1;
        loss+=max(Price(0),CAP-price);
    }
    return loss;
}

array<int,L+2> chosen;
vector<List> stock;
array<int64_t,3> kept{};
int64_t nodes=0,complete=0;
Price peak=0;

// A full covering list can contain groups hitting ONLY repeated
// columns. Append all such remaining groups in increasing index order.
void append(int t,Block blocked,Price base,int first) {
    ++complete;
    Collection a{};
    for(int k=0;k<t;++k) a[k]=&groups[chosen[k]];
    Price loss=estimate(a,t,0,base);
    if (loss>0) {
        int repeats=-L;
        for(int k=0;k<t;++k) repeats+=__builtin_popcount(a[k]->mask);
        require(0<=repeats && repeats<=2);
        ++kept[repeats];
        stock.emplace_back(chosen.begin(),chosen.begin()+t);
        peak=max(peak,loss);
    }
    // Even if estimate rejected the current list, an additional group
    // could change its holes and credits. Only the base can prune here.
    if (base+DUP>=CAP) return;
    for(int i=first;i<N;++i) if(!blocked[i]) {
        const auto& p=groups[i];
        Price v=base+p.base()+DUP*__builtin_popcount(p.mask);
        if(v>=CAP) continue;
        require(t<L+2);
        chosen[t]=i;
        append(t+1,blocked|p.blocked,v,i+1);
    }
}
void visit(int open,Block blocked,int t,Price base) {
    ++nodes;
    if (!open) { append(t,blocked,base,0); return; }
    int j=__builtin_ctz(open);
    for(int i:choices[j]) if (!blocked[i]) {
        const auto& p=groups[i];
        if (base+p.base()>=CAP) break;  // sorted by base only
        Price v=base+p.base()+DUP*__builtin_popcount(p.mask&~open);
        if(v<CAP) {
            require(t<L+2);
            chosen[t]=i;
            visit(open&~p.mask,blocked|p.blocked,t+1,v);
        }
        // Canonical choice: in the eventual list this was the first
        // still-available placement in choices[j] hitting j.
        blocked.set(i);
    }
}

// Cross-index by the set of whole groups hitting both endpoints.
// At h=L this can be nonempty even though the windows are disjoint.
void pair_search() {
    for(int h=1;h<=L;++h) {
        vector<Group> left,right;
        for (const auto& p:groups) {
            left.push_back(placement(p.x,p.d,p.s,p.hor,p.g,p.r,p.share,L+h));
            right.push_back(placement(p.x+h,p.d,p.s,p.hor,p.g,p.r,p.share,L+h));
        }
        map<List,vector<List>> bucket;
        for(const auto& row:stock) {
            List key,tail;
            for(int i:row) {
                if (right[i].mask&((1<<L)-1)) key.push_back(right[i].tag());
                else tail.push_back(i);
            }
            sort(key.begin(),key.end());
            bucket[key].push_back(tail);
        }
        int64_t matched=0,survived=0;
        Price best=0;
        for(const auto& row:stock) {
            List key;
            Collection a{};
            int k=0;
            for(int i:row) {
                if(left[i].mask>>h) key.push_back(left[i].tag());
                a[k++]=&left[i];
            }
            sort(key.begin(),key.end());
            auto found=bucket.find(key);
            if(found==bucket.end()) continue;
            for(const auto& tail:found->second) {
                ++matched;
                int t=k;
                for(int i:tail) a[t++]=&right[i];
                Price loss=estimate(a,t,h,0);
                if (loss<0) continue;
                ++survived;
                best=max(best,loss);
            }
        }
        peak=max(peak,best);
        cout<<h<<" "<<matched<<" "<<survived<<" "<<best<<"\n";
    }
}
int main() {
    make_groups();
    make_fees();
    cout<<"placements "<<groups.size()<<" fee masks "<<NM<<" scale "<<U<<"\n";
    visit((1<<L)-1,Block{},0,0);
    cout<<"nodes "<<nodes<<" complete "<<complete<<" kept "<<stock.size()<<"\n";
    cout<<"kept by repeat count "<<kept[0]<<" "<<kept[1]<<" "<<kept[2]<<"\n";
    cout<<"single-start peak (scaled) "<<peak<<"\n";
    cout<<"gap matched survived peak_scaled\n";
    pair_search();
    cout<<"overall peak (scaled) "<<peak<<"\n";
    require(peak==1034*U);
    require(K*CAP-peak==4374*U);
    cout<<"sum of prices of 13 windows >= 4374\n";
    cout<<"square coefficient >= 2497/312\nPASS\n";
}

