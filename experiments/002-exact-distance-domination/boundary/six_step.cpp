// Self-contained integer certificate for the six-step context inequality.
// Build: g++ -std=c++17 -O3 -march=native six_step.cpp -o six_step
// Run:   ./six_step    (no inputs or auxiliary certificates)
// See six_step.md. Uses the first_last.cpp geometry and list recursion.
#include <algorithm>
#include <unordered_map>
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
constexpr int L=12, RAD=6, R=3, N=320, U=2520;
constexpr Price CAP=510*U, DUP=152*U, DROP=80*U;
constexpr Price RATE=94*U, BONUS=15*U;
static_assert(2*RAD==L && R*DUP<CAP && CAP<(R+1)*DUP);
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
    bool triple() const { return s==3 && hor && d==0; }
    // Reserve a possible outgoing discount even before the repeat is known.
    Price base() const {
        return Price(r)*share*__builtin_popcount(mask)
             - DROP*int(triple() && x+1>=-1 && x+1<=L);
    }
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
void register_tile(int s,int hor,int d,int r);
void make_groups() {
    for (int x=X0;x<=X1;++x)
        for (int y=Y0;y<0;++y) exterior.set(at(x,y));
    for (int i=0;i<2*L;++i) deep4[i]=footprint(i,4);
    for (int h=0;h<=L;++h)
        for (int i=0;i<L+h;++i) visible[h]|=footprint(i,0)&~exterior;
    const int f[]={152,0,0,0,0,0,32,25,10,9,16,16,16};
    const int credit3[2][7]={{8,3,1,1,1,1,1},{10,7,4,1,1,1,1}};

    for (int s:{1,3,4}) for (int hor=1;hor>=(s==1?1:0);--hor)
        for(int d=0;d<=6;++d) {
            map<Point,int> mu;

            for (int i=0;i<s;++i) {
                int x=i*hor,y=d+i*(1-hor);
                for (auto [a,b]:stencil) ++mu[{x+a,y+b}];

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
            require(r>=0);
            if (d>=4) {
                require(hits.empty());
                register_tile(s,hor,d,r);
                continue;
            }
            require(1<=hits.size() && hits.size()<=10 && U%hits.size()==0);
            for (int x=-hits.back();x<L-hits.front();++x) {
                auto p=placement(x,d,s,hor,g,r,U/hits.size(),L);
                if (p.mask) {require(p.base()>=0);groups.push_back(p);}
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

// A target mask uses depths 1,2,3 with respective horizontal margins 0,1,2.
// The more conservative margins 1,2,3 apply at the two ends of the full
// known interval. All eligible non-top groups are allowed, even if they clash.
constexpr int BITS=L+(L-2)+(L-4);
static_assert(BITS==30);
struct Tile { int mask,cost; };
array<vector<Tile>,BITS> tariffs;
unordered_map<int,int> memo{{0,0}};

int missing(const Sites& covered) {
    int b=0,t=0;
    for(int y=1;y<=3;y++) for(int j=y-1;j<L-y+1;j++,t++)
        if (!covered[at(j,y)]) b|=1<<t;
    require(t==BITS);
    return b;
}
void register_tile(int s,int hor,int d,int r) {
    require(U%s==0);
    if (d==4) require((hor ? r/s : r)>=111);
    cout<<"non-top "<<d<<" "<<s<<" "<<hor<<" "<<r<<"\n";
    for(int x=-(s-1)*hor;x<L;x++) {
        Sites C;
        int n=0;
        for(int k=0;k<s;k++){
            int i=x+hor*k;
            if(0<=i && i<L) ++n;
            C|=footprint(i,d+(1-hor)*k);
        }
        int b=missing(~C);
        for(int q=b;q;q&=q-1)
            tariffs[__builtin_ctz(q)].push_back({b,(U/s)*r*n});
    }
}
int fee(int b) {
    auto it=memo.find(b);
    if(it!=memo.end()) return it->second;
    int bit=__builtin_ctz(b);
    int v=1000000000;
    for(auto t:tariffs[bit]) if(t.cost<v)
        v=min(v,t.cost+fee(b&~t.mask));
    require(v<1000000000);
    memo.emplace(b,v);
    return v;
}

// Check all possible witnesses of (0,1) beside the triple (-1,0)..(1,0).
// The endpoint at (+/-5,3) of a four-bar facing this triple needs six
// overlap credits. At most one endpoint may need support, and in that
// case an outer target of the triple has a second group.
void contacts() {
    auto q=placement(-1,0,3,1,10,184,U/9,L);
    int count=0;
    for(auto [dx,dy]:stencil) {
        int x=dx,y=1+dy;
        if(y<0 || q.members[at(x,y)] || q.near[at(x,y)]) continue;
        Sites z=footprint(x,y);
        int bad=0;
        for(int dir:{-1,1}) {
            auto p=placement(dir==1?5:-8,3,4,1,0,0,U/4,L);
            int i=(dir==1?0:3);
            Sites marked=(p.individual[i]&(z|q.covered))|p.internal[i];
            bad+=int(marked.count()<6);
        }
        bool rep=z[at(-1,0)] || z[at(0,0)] || z[at(1,0)];
        require(bad<=1 && (!bad || rep));
        ++count;
    }
    require(count==7);
    cout<<"contact witnesses "<<count<<"\n";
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

using Collection=array<const Group*,2*(L+R)>;
array<Price,L+1> shortfall;
// Evaluate every length-L window in the union of two endpoints. For h=0
// only one list is supplied. The two endpoints must actually be low.
bool estimate(const Collection& a,int t,int h,Price base) {
    int width=L+h;
    Sites D,C,bar_near,singles,FC;
    array<int,2*L> cnt{};
    for(int i=0;i<t;i++){
        const auto& p=*a[i];
        if((D&p.members).any() || (bar_near&p.members).any()
           || (p.s>1 && (p.near&D).any())) return false;
        D|=p.members; C|=p.covered;
        if(p.s>1) bar_near|=p.near;
        else if(p.d==0) singles|=p.members;
        for(int q=p.mask;q;q&=q-1) ++cnt[__builtin_ctz(q)];
    }
    // Provisional lower bound for quick rejection ONLY; the final sum
    // uses the group cover fee below, not another charge for these centers.
    Price floor=base;
    for(int j=1;j<width-1;++j) if(!C[at(j,1)]){
        if(bar_near[at(j,4)]) return false;
        if(!h && (floor+=111*U)>=CAP) return false;
        FC|=deep4[j];
    }
    Sites known=C|FC, absent=visible[h]&~D;
    for(int j=-3;j<=width;++j) {
        if(singles[at(j,0)] && singles[at(j+1,0)] && singles[at(j+2,0)] &&
           absent[at(j-1,0)] && absent[at(j+3,0)] &&
           absent[at(j,1)] && absent[at(j+1,1)] && absent[at(j+2,1)])
            return false;
    }
    array<Price,2*L> col{};
    col.fill(-DUP);
    for(int i=0;i<t;++i){
        const auto& p=*a[i];
        Sites other=FC;
        for(int k=0;k<t;++k) if(k!=i) other|=a[k]->covered;
        int raw=partial(p,other);
        int H=strengthen(p,raw,other,known,absent|bar_near);
        if(H<0) return false;
        int extra=max(0,retained(p,H,D)-3*p.s-p.g);
        // Add up the endpoint improvements only to the raw lower bound.
        // Overlap beyond six due to the actual donor is not assumed.
        if(p.s==4 && p.hor && p.d==3){
            int lifted=raw-12;
            for(int k=0;k<t;k++) if(a[k]->triple()){
                int c=a[k]->x+1;
                if(c==p.x-5 || c==p.x+8){
                    int e=(c==p.x-5?0:3);
                    int n=int(((p.individual[e]&other)|p.internal[e]).count());
                    lifted+=max(0,6-n);
                }
            }
            extra=max(extra,lifted);
        }
        if(!h && (floor+=Price(40)*p.share*__builtin_popcount(p.mask)*extra)>=CAP)
            return false;
        Price share=Price(p.r+40*extra)*p.share+DUP;
        for(int q=p.mask;q;q&=q-1) col[__builtin_ctz(q)]+=share;
    }
    for(int i=0;i<=h;++i) {
        int b=missing(C>>(STRIDE*i));
        if(i==0) b&=~(1|(1<<L)|(1<<(2*L-2)));
        if(i==h) b&=~((1<<(L-1))|(1<<(2*L-3))|(1<<(BITS-1)));
        Price price=fee(b);
        for(int j=i;j<i+L;++j){
            require(cnt[j]>0);
            price+=col[j];
        }
        // Deduct a full possible contact transfer once for each triple
        // with a repeated target in its middle three columns in this window.
        for(int k=0;k<t;++k) if(a[k]->triple()){
            int c=a[k]->x+1;
            for(int j=max(i,c-1);j<=min(i+L-1,c+1);j++) if(cnt[j]>1){
                price-=DROP; break;
            }
        }
        require(price>=0);
        shortfall[i]=max(Price(0),CAP-price);
        if((i==0 || i==h) && shortfall[i]==0) return false;
    }
    return true;
}

array<int,L+R> chosen;
vector<List> stock;
vector<Price> gaps;
array<int64_t,R+1> kept{};
int64_t nodes=0,complete=0;

// The incremental lower bound tracks overlap incidences, not sites.
// A bit refers to a particular member and a particular covered site.
using Mark=uint64_t;
constexpr int MAXG=L+R;
using Marks=array<Mark,MAXG>;
array<array<Mark,N>,N> overlaps{};
array<Mark,N> initial{};
array<array<Price,53>,N> penalty{};
void prepare(){
 for(int i=0;i<N;i++){
    auto&p=groups[i];
    int bit=0;
    for(int q=0;q<p.s;q++){
        for(unsigned j=0;j<p.individual[q].size();j++)if(p.individual[q][j]){
            if(p.internal[q][j])initial[i]|=Mark(1)<<bit;
            for(int t=0;t<N;t++)if(groups[t].covered[j])overlaps[i][t]|=Mark(1)<<bit;
            bit++;
        }
    }
    require(bit==13*p.s);
    for(int k=0;k<=52;k++){
        int H=p.s>1?k:max(k-2,min(k-1,6));
        penalty[i][k]=Price(40)*p.share*__builtin_popcount(p.mask)*max(0,H-3*p.s-p.g);
    }
 }
}
Price augment(int i,int t,const Marks&before,Marks&after,Price used){
    Mark v=initial[i];
    for(int a=0;a<t;a++){
        int k=chosen[a];
        v|=overlaps[i][k];
        Mark m=before[a],n=m|overlaps[k][i];after[a]=n;
        if(m!=n){
            used+=penalty[k][__builtin_popcountll(n)]-penalty[k][__builtin_popcountll(m)];
            if(used>=CAP)return used;
        }
    }
    after[t]=v;
    return used+penalty[i][__builtin_popcountll(v)];
}
// Enumerate supplemental groups hitting only repeated targets.
void append(int t,Block blocked,Price base,int first,const Marks& before,Price used) {
    ++complete;
    Collection a{};
    for(int k=0;k<t;++k) a[k]=&groups[chosen[k]];
    if(estimate(a,t,0,base)) {
        int repeats=-L;
        for(int k=0;k<t;++k) repeats+=__builtin_popcount(a[k]->mask);
        require(0<=repeats && repeats<=R);
        ++kept[repeats];
        stock.emplace_back(chosen.begin(),chosen.begin()+t);
        gaps.push_back(shortfall[0]);
    }
    // Even if estimate rejected the current list, an additional group
    // could change its holes and credits. Only monotone bounds prune extensions.
    if (base+used+DUP>=CAP) return;
    for(int i=first;i<N;++i) if(!blocked[i]) {
        const auto& p=groups[i];
        Price v=base+p.base()+DUP*__builtin_popcount(p.mask);
        if(v+used>=CAP) continue;
        require(t<L+R);
        Marks after{}; Price anc=augment(i,t,before,after,used); if(v+anc>=CAP)continue;
        chosen[t]=i;
        append(t+1,blocked|p.blocked,v,i+1,after,anc);
    }
}
void visit(int open,Block blocked,int t,Price base,const Marks&before,Price used) {
    ++nodes;
    if (!open) { append(t,blocked,base,0,before,used); return; }
    int j=__builtin_ctz(open);
    for(int i:choices[j]) if (!blocked[i]) {
        const auto& p=groups[i];
        if (base+used+p.base()>=CAP) break;  // sorted by base only
        Price v=base+p.base()+DUP*__builtin_popcount(p.mask&~open);
        if(v+used<CAP){
            require(t<L+R);
            Marks after{};Price anc=augment(i,t,before,after,used);
            chosen[t]=i;
            if(v+anc<CAP)visit(open&~p.mask,blocked|p.blocked,t+1,v,after,anc);
        }
        // Canonical choice: in the eventual list this was the first
        // still-available placement in choices[j] hitting j.
        blocked.set(i);
    }
}

// A Segment comprises the two extremal low lists and the resulting
// window bounds. A Context designates one of its possible low centers.
struct Segment { int span; array<int,L+1> id{}; };
struct Context { int seg,at; Price reward; };
vector<Segment> segs;
vector<Context> states;
array<map<pair<int,int>,int>,L+1> ids;
map<List,int> dict;

void record(int left,int right,int h,const Collection& a,int t) {
    Segment s{};
    s.span=h;
    require(segs.size()<100000000);
    int index=int(segs.size());
    require(ids[h].emplace(make_pair(left,right),index).second);
    for(int j=0;j<=h;j++) {
        int p=-1;
        if(j==0) p=left;
        else if(j==h) p=right;
        else if(shortfall[j]>0){
            List key;
            for(int i=0;i<t;i++) if((a[i]->mask>>j)&((1<<L)-1))
                key.push_back(a[i]->tag()-j);
            sort(key.begin(),key.end());
            auto it=dict.find(key);
            if(it!=dict.end()) p=it->second;
        }
        s.id[j]=p;
        if(j<=RAD && h-j<=RAD && p>=0){
            Price reward=shortfall[j]-BONUS*((j<RAD)+(h-j<RAD));
            states.push_back({index,j,reward});
        }
    }
    segs.push_back(s);
}
void pair_search() {
    for(int i=0;i<int(stock.size());i++) {
        List key;
        for(int q:stock[i]) key.push_back(groups[q].tag());
        sort(key.begin(),key.end());
        require(dict.emplace(key,i).second);
        shortfall[0]=gaps[i];
        record(i,i,0,Collection{},0);
    }
    cout<<"gap matched survived\n";
    for(int h=1;h<=L;++h) {
        vector<Group> left,right;
        for(const auto& p:groups) {
            left.push_back(placement(p.x,p.d,p.s,p.hor,p.g,p.r,p.share,L+h));
            right.push_back(placement(p.x+h,p.d,p.s,p.hor,p.g,p.r,p.share,L+h));
        }
        map<List,vector<pair<int,List>>> bucket;
        for(int j=0;j<int(stock.size());j++){
            List key,tail;
            for(int i:stock[j]) {
                if(right[i].mask&((1<<L)-1)) key.push_back(right[i].tag());
                else tail.push_back(i);
            }
            sort(key.begin(),key.end());
            bucket[key].emplace_back(j,tail);
        }
        int64_t matched=0,survived=0;
        for(int j=0;j<int(stock.size());j++){
            List key;
            Collection a{};
            int k=0;
            for(int i:stock[j]) {
                if(left[i].mask>>h) key.push_back(left[i].tag());
                a[k++]=&left[i];
            }
            sort(key.begin(),key.end());
            auto found=bucket.find(key);
            if(found==bucket.end()) continue;
            for(const auto& [r,tail]:found->second) {
                ++matched;
                int t=k;
                for(int i:tail) a[t++]=&right[i];
                if(!estimate(a,t,h,0)) continue;
                ++survived;
                record(j,r,h,a,t);
            }
        }
        cout<<h<<" "<<matched<<" "<<survived<<"\n";
    }
}

// Factor the short-gap transitions through a key for the common
// subsegment and the old right radius. The gap is a separate array index.
struct Link { int state,addr; };
array<vector<Link>,RAD+1> outgoing,incoming;
vector<int> right_zero,left_zero;
vector<array<int,3>> wide_arcs;
void wire(){
    require(states.size()<100000000);
    for(int i=0;i<int(states.size());i++){
        const auto& w=states[i];
        const auto& s=segs[w.seg];
        int A=w.at,B=s.span-A;
        if(B==0) right_zero.push_back(i);
        if(A==0) left_zero.push_back(i);
        for(int d=1;d<=B;d++) if(s.id[A+d]>=0){
            for(int a=d;a<=RAD;a++){
                if(A+d<=RAD && a!=A+d) continue;
                int e=A+d-a;
                int l=s.id[e],r=s.id[s.span],h=s.span-e;
                if(l<0) continue;
                auto it=ids[h].find({l,r});
                if(it!=ids[h].end())
                    outgoing[d].push_back({i,it->second*(RAD+1)+B});
            }
        }
        for(int d=1;d<=A;d++) if(s.id[A-d]>=0){
            for(int b=d;b<=RAD;b++){
                if(B+d<=RAD && b!=B+d) continue;
                int e=A-d+b;
                int l=s.id[0],r=s.id[e],h=e;
                if(r<0) continue;
                auto it=ids[h].find({l,r});
                if(it!=ids[h].end())
                    incoming[d].push_back({i,it->second*(RAD+1)+b});
            }
        }
    }
    for(int d=RAD+1;d<=L;d++) for(const auto& item:ids[d])
        wide_arcs.push_back({item.first.first,item.first.second,d});
    cout<<"segments "<<segs.size()<<" contexts "<<states.size()<<"\n";
    for(int d=1;d<=RAD;d++)
        cout<<"links "<<d<<" "<<outgoing[d].size()<<" "<<incoming[d].size()<<"\n";
    cout<<"wide "<<wide_arcs.size()<<"\n";
}
Price cost(int d) {
    return d*RATE-2*BONUS*min(d-1,RAD);
}
int center(int i) {
    const auto& w=states[i];
    return segs[w.seg].id[w.at];
}
void certify(){
    constexpr Price NEG=-1000000000000LL;
    vector<Price> v(states.size()),old;
    vector<Price> best(segs.size()*(RAD+1),NEG);
    for(int step=1;step<=60;step++){
        old=v;
        Price mx=NEG;
        vector<Price> by_left(stock.size(),NEG);
        for(int x:right_zero){
            int i=center(x);
            by_left[i]=max(by_left[i],old[x]+states[x].reward);
            mx=max(mx,by_left[i]);
        }
        // Every larger gap can be relaxed to gap 13 at a smaller cost.
        vector<Price> by_right(stock.size(),mx-cost(L+1));
        for(auto [i,j,d]:wide_arcs) by_right[j]=max(by_right[j],by_left[i]-cost(d));
        for(int y:left_zero) v[y]=max(v[y],by_right[center(y)]);
        for(int d=1;d<=RAD;d++) {
            for(auto [x,j]:outgoing[d]) best[j]=max(best[j],old[x]+states[x].reward);
            for(auto [y,j]:incoming[d]) v[y]=max(v[y],best[j]-cost(d));
            for(auto e:outgoing[d]) best[e.addr]=NEG;
        }
        if(old==v){
            Price upper=*max_element(v.begin(),v.end());
            require(*min_element(v.begin(),v.end())>=0 && upper<=900*U);
            cout<<"fixed potential: rounds "<<step<<" max_scaled "<<upper
                <<" limit_scaled "<<900*U<<"\n";
            return;
        }
    }
    require(false);
}
int main() {
    make_groups();
    contacts();
    prepare();
    cout<<"placements "<<groups.size()<<" scale "<<U<<"\n";
    visit((1<<L)-1,Block{},0,0,Marks{},0);
    cout<<"nodes "<<nodes<<" complete "<<complete<<" kept "<<stock.size()<<"\n";
    cout<<"by repeat count";
    for(auto count:kept) cout<<" "<<count;
    cout<<"\n";
    require(!stock.empty());
    pair_search();
    cout<<"fee masks evaluated "<<memo.size()<<"\n";
    wire();
    certify();
    require(CAP-RATE==416*U);
    require(900*U+CAP+2*RAD*BONUS-RATE==1496*U);
    cout<<"window price sum >= 416 * starts - 1496\n";
    cout<<"square coefficient >= 77/9\nPASS\n";
}
