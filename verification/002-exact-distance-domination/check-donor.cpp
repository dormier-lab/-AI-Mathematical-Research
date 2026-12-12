// Independent five-row transfer with all donor tests. No input files.
// Build: g++ -std=c++17 -O3 -march=native check-donor.cpp -o check-donor
// The state carries no pending bills. All charge profiles are recomputed
// from the retained group list and explicit individual multiplicities.
#ifdef NDEBUG
#error Enable assertions
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <deque>
#include <iostream>
#include <map>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
using P=pair<int,int>;  // tangent, depth
using Bag=vector<unsigned short>;
using Profile=array<int,10>;
constexpr int origin=27;
int N,D;

int price(int d){
    if(d==0)return 152;
    if(d<=5)return 0;
    return d==6?32:d==7?25:d==8?10:d==9?9:16;
}
int norm(P u,P v){return abs(u.first-v.first)+abs(u.second-v.second);}
bool sees(P u,P v){int d=norm(u,v);return d==0||d==3;}
struct Template{
    vector<P> centers,physical; // each physical site appears once
    int label=-9,d,r,reserve;
};
vector<Template> shapes;
Bag options[5];
vector<P> T;
int id(int q){return q%40;}
int tangent(int q){return q/40-24;}
int encode(int i,int j){assert(i>=0&&i<40&&j>=-24&&j<=3);return 40*(j+24)+i;}
// The index m describes the marked sites in all 13 donor slots
// (including the exterior), not a subset of nonnegative-depth hits.
int retention[8][2][1<<13]{};
void donor_templates(){
    struct Reason {unsigned marks; int lower, out; bool isolated;};
    for(int d=0;d<8;d++){
        auto seen_by=[&](P z){
            unsigned bits=0;
            for(int i=0;i<13;i++)if(sees(T[i],z))bits|=1u<<i;
            return bits;
        };
        unsigned boundary=0;
        for(int i=0;i<13;i++)if(d+T[i].second<0)boundary|=1u<<i;
        vector<Reason> why{{0,0,0,false}};
        vector<P> diag;
        for(int x:{-1,1})for(int y:{-1,1})if(y>=-d)diag.emplace_back(x,y);
        for(auto u:diag){
            why.push_back({seen_by(u),6,1,false});
            for(auto v:diag)if(u<v)why.push_back({seen_by(u)|seen_by(v),8,2,false});
        }
        // A three-bar that requests credit must be perpendicular to
        // the vector from this isolated donor to its middle.
        map<P,unsigned> possible;
        for(int axis:{0,1})for(int sign:{-1,1}){
            P middle=axis?P{0,4*sign}:P{4*sign,0};
            bool valid=true;
            unsigned group=0;
            for(int i=-1;i<=1;i++){
                P z=middle;
                if(axis)z.first+=i;else z.second+=i;
                if(z.second < -d)valid=false;
                group|=seen_by(z);
            }
            if(valid){
                why.push_back({group,0,1,true});
                possible.emplace(middle,group);
            }
        }
        for(auto [u,bits]:possible)if(u>P{0,0}){
            auto it=possible.find({-u.first,-u.second});
            if(it!=possible.end())why.push_back({bits|it->second,8,2,true});
        }
        int count=0;
        for(unsigned m=0;m<8192;m++)if((m&boundary)==boundary){
            count++;
            int h=__builtin_popcount(m);
            for(int adj:{0,1}){
                int v=13;
                for(auto w:why)if(!adj||!w.isolated){
                    int raw=__builtin_popcount(m|w.marks);
                    v=min(v,max(raw,w.lower)-w.out);
                }
                int old=(d==0&&adj)?min(h,max(9,h)-2):min(h-1,max(8,h)-2);
                retention[d][adj][m]=max(v,old);
            }
        }
        for(unsigned m=0;m<8192;m++)if((m&boundary)==boundary){
            assert(retention[d][0][m]<=retention[d][1][m]);
            for(int bit=0;bit<13;bit++)for(int adj:{0,1})
                assert(retention[d][adj][m]<=retention[d][adj][m|(1u<<bit)]);
        }
        cout<<"depth "<<d<<" augmented alternatives "<<why.size()<<" exposure masks "<<count<<endl;
    }
}
void setup(){
    for(int y=-3;y<=3;y++)for(int x=-3;x<=3;x++)
        if(sees({y,x},{0,0}))T.emplace_back(y,x);
    assert(T.size()==13);
    donor_templates();
    for(int d=7;d>=0;d--)for(int s:{4,3,1})for(int a=0;a<=(s!=1);a++){
        Template t;
        t.d=d;
        for(int i=0;i<s;i++)t.centers.emplace_back(i*a,d+i*(1-a));
        int exterior=0,single=0,wt=0;
        for(int y=-3;y<=6;y++)for(int x=-3;x<=13;x++){
            int count=0;
            for(P c:t.centers)count+=sees({y,x},c);
            if(!count)continue;
            if(x<0){
                exterior+=count;
                single+=(count==1);
            }else{
                wt+=price(x);
                t.physical.emplace_back(y,x);
                if(x<5)t.label=max(t.label,y);
            }
        }
        int g=0;
        if(s==1)g=1+(d<3)+(d==0);
        if(s==3)g=a?max(1,10-3*d):max(1,8-5*d);
        if(s==4)g=single;
        t.reserve=3*s+g;
        t.r=184*s+40*(exterior+g)-wt;
        assert(t.r>=0&&t.label>=0);
        int i=int(shapes.size());
        for(auto [y,x]:t.physical)if(x<5)options[x].push_back(encode(i,-y));
        shapes.push_back(t);
    }
    assert(shapes.size()==40);
    cout<<"shapes "<<shapes.size()<<" options";
    for(auto &row:options)cout<<" "<<row.size();
    cout<<endl;
}
// Directly count individuals and groups, not pairs or overlap bits.
struct Board{
    struct Col{
        int individuals[14]{},groups[14]{};
        unsigned taken=0,blocked=0,adjacent=0;
    } site[37]{};
    bool legal(int code)const{
        int j=origin+tangent(code);
        auto&t=shapes[id(code)];
        for(auto [y,x]:t.centers){
            const auto& c=site[j+y];
            unsigned ban=c.taken|(t.centers.size()==1?c.blocked:c.adjacent);
            if((ban>>x)&1)return false;
        }
        return true;
    }
    void add(int code){
        int j=origin+tangent(code);
        auto&t=shapes[id(code)];
        for(auto [y,x]:t.physical)site[j+y].groups[x]++;
        for(auto [y,x]:t.centers){
            site[j+y].taken|=1u<<x;
            for(int dy=-1;dy<=1;dy++){
                unsigned m=dy?(1u<<x):((2u<<x)|((1u<<x)>>1));
                auto& c=site[j+y+dy];c.adjacent|=m;
                if(t.centers.size()>1)c.blocked|=m;
            }
            for(auto [u,v]:T)if(x+v>=0)site[j+y+u].individuals[x+v]++;
        }
    }
    int bonus(int code)const{
        auto&t=shapes[id(code)];
        int j=origin+tangent(code);
        int kept=0;
        if(t.centers.size()==1){
            unsigned m=0;
            for(int i=0;i<13;i++){
                auto [y,x]=T[i];x+=t.d;
                if(x<0||site[j+y].individuals[x]>=2)m|=1u<<i;
            }
            int adj=(site[j].adjacent>>t.d)&1;
            kept=retention[t.d][adj][m];
        }else for(auto [y,x]:t.centers)for(auto [u,v]:T)
            kept+=int(x+v<0||site[j+y+u].individuals[x+v]>=2);
        return 40*max(0,kept-t.reserve);
    }
};
// Prefix through offset t, t=0,...,9. Negative-label groups have
// already been selected to witness a nonnegative suffix column.
Profile profile(const Bag& bag,const Board& q,int age){
    Profile c{};
    for(int code:bag){
        auto&t=shapes[id(code)];
        int label=max(0,tangent(code)+t.label);
        assert(label<=9);
        c[label]+=D*(t.r+q.bonus(code));
    }
    for(int y=-age;y<=9;y++)for(int x=0;x<14;x++){
        int n=q.site[origin+y].groups[x];
        if(n>1)c[max(y,0)]+=D*price(x)*(n-1);
    }
    for(int i=1;i<=9;i++)c[i]+=c[i-1];
    return c;
}
struct Key{
    Bag bag;
    int age;
    bool operator==(const Key& k)const{return age==k.age&&bag==k.bag;}
};
struct Hash{
    size_t operator()(const Key& k)const{
        size_t z=k.age;
        for(auto i:k.bag)z=31*z+i;
        return z;
    }
};
unordered_map<Key,int,Hash> table;
deque<pair<Key,int>> todo;
int peak=0,net=0;
int64_t scanned=0,calls=0;
void offer(Key k,int b){
    auto [iter,fresh]=table.emplace(k,b);
    if(!fresh){
        if(b<=iter->second)return;
        iter->second=b;
    }
    assert(b>=0&&b<=100000);
    peak=max(peak,b);
    todo.emplace_back(move(k),b);
}
void extend(int age,int capital,Bag& bag,const Board& before,const Profile& prev){
    ++calls;
    Profile free;
    for(int t=0;t<=9;t++){
        free[t]=capital+t*N-prev[t];
        assert(free[t]>=0);
    }
    int x=0;
    while(x<5&&before.site[origin].groups[x])x++;
    if(x==5){
        Key next{{},min(age+1,9)};
        for(int i:bag)if(tangent(i)>-24)next.bag.push_back(i-40);
        sort(next.bag.begin(),next.bag.end());
        offer(move(next),free[1]);
        return;
    }
    for(int code:options[x]){
        auto&t=shapes[id(code)];
        int j=tangent(code),label=j+t.label;
        assert(label>=0&&label<=9);
        if(D*t.r>free[label]||!before.legal(code))continue;
        // Only quick lower tests: new static fee, repeated hits, and
        // new-group bonus. No use of incremental fees on old groups.
        Profile inc{};
        inc[label]=D*t.r;
        for(auto [y,d]:t.physical)if(y+j>=-age&&before.site[origin+y+j].groups[d])
            inc[max(y+j,0)]+=D*price(d);
        bool good=true;
        for(int q=0;q<10;q++){
            if(q)inc[q]+=inc[q-1];
            if(inc[q]>free[q]){good=false;break;}
        }
        if(!good)continue;
        Board after=before;
        after.add(code);
        if(inc[label]+D*after.bonus(code)>free[label])continue;
        bag.push_back(code);
        // Full before-and-after recomputation also accounts for
        // retroactive increases on all old groups, at their own labels.
        auto now=profile(bag,after,age);
        for(int q=0;q<10;q++){
            assert(now[q]>=prev[q]);
            if(now[q]>capital+N*q){good=false;break;}
        }
        if(good)extend(age,capital,bag,after,now);
        bag.pop_back();
    }
}
// Project only after the complete uncompressed closure. A still-live
// anchor is at least -15, so all previous contacts affecting its
// singly-hit sites are present in our retained interval [-24,2].
// We do not use this projection for any pruning.
void projection(){
    using Enc=uint64_t;
    map<vector<Enc>,int> projected;
    int64_t total=0,square=0;
    for(const auto &[k,b]:table){
        Board board;
        for(int i:k.bag)board.add(i);
        auto p=profile(k.bag,board,k.age);
        vector<Enc> key{Enc(k.age)};
        for(int i=1;i<=8;i++)key.push_back(p[i]-p[i-1]);
        for(int code:k.bag){
            auto& g=shapes[id(code)];
            int j=tangent(code);
            if(j+g.physical.back().first < -9)continue;
            assert(j>=-15);
            Enc mask=0;int slot=0;
            for(auto [y,x]:g.physical){
                int own=0;
                for(auto z:g.centers)own+=sees(z,{y,x});
                if(own!=1)continue;
                if(board.site[origin+j+y].groups[x]>=2)mask|=Enc(1)<<slot;
                ++slot;
            }
            assert(slot<=46);
            bool neighbor=g.centers.size()==1&&((board.site[origin+j].adjacent>>g.d)&1);
            key.push_back((mask<<14)|(Enc(neighbor)<<13)|Enc(code));
        }
        // k.bag is already sorted by the immutable relative group code.
        auto& value=projected[key];
        value=max(value,b);
    }
    for(const auto& item:projected){
        int64_t b=item.second;
        total+=b;
        square+=b*b;
    }
    cout<<"projected keys "<<projected.size()<<" room sum "<<total<<" room squares "<<square<<endl;
    assert(projected.size()==99454&&total==82855439&&square==98197090971LL);
}
// Test the period-15 obstruction by lifting nearby copies on the
// integer line, not reducing target coordinates in the credit table.
void obstruction(){
    vector<P> family; // shape id, tangent anchor
    auto put=[&](int d,int len,int y){
        for(int i=0;i<40;i++){
            auto& g=shapes[i];
            if(g.d==d&&int(g.centers.size())==len&&g.centers.back().second==d){
                family.emplace_back(i,y);return;
            }
        }
        assert(false);
    };
    put(2,4,3);put(0,3,11);put(4,1,12);
    for(int y:{0,9,12})put(6,1,y);
    auto local=[&](int pivot){
        Board q;
        for(auto [i,z]:family)for(int k:{-15,0,15}){
            int offset=z+k-pivot;
            if(abs(offset)>9)continue;
            int code=encode(i,offset-9);
            assert(q.legal(code));
            q.add(code);
        }
        return q;
    };
    int groups=0,dups=0;
    for(auto [i,y]:family)groups+=shapes[i].r+local(y).bonus(encode(i,-9));
    vector<int> holes;
    for(int y=0;y<15;y++){
        auto q=local(y);
        for(int x=0;x<14;x++){
            int n=q.site[origin-9].groups[x];
            if(x<5)assert(n);
            if(x==5&&!n)holes.push_back(y);
            dups+=price(x)*max(n-1,0);
        }
    }
    assert(groups==730&&dups==128&&(holes==vector<int>{0,1,8,9,12}));
    assert((groups+dups)*5==286*15);
    cout<<"period 15 group bill "<<groups<<" repeats "<<dups<<" total "<<groups+dups<<endl;
}
void run(){
    N=286;
    D=5;
    peak=net=0;scanned=calls=0;
    table.clear();
    offer({{},0},N-1);
    while(!todo.empty()){
        auto [key,b]=move(todo.front());todo.pop_front();
        if(table.at(key)!=b)continue;
        scanned++;
        Board board;
        for(int i:key.bag)board.add(i);
        auto p=profile(key.bag,board,key.age);
        assert(p[9]==p[8]);
        net=max(net,b+1-N-(p[8]-p[0]));
        extend(key.age,b+p[0],key.bag,board,p);
    }
    cout<<"N "<<N<<" D "<<D<<" keys "<<table.size()<<" expansions "<<scanned
        <<" calls "<<calls<<" peak "<<peak<<" net deficit "<<net<<endl;
    assert(table.size()==141593&&peak==3871&&net==1802);

}
int main(){
    setup();
    obstruction();
    run();
    projection();
    cout<<"PASS"<<endl;
}
