// Independent five-row straight-edge transfer. No input files.
// Build: g++ -std=c++17 -O3 -march=native check-ec-lift.cpp -o check-ec-lift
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
bool improve;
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
void setup(){
    for(int y=-3;y<=3;y++)for(int x=-3;x<=3;x++)
        if(sees({y,x},{0,0}))T.emplace_back(y,x);
    assert(T.size()==13);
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
        int h=0;
        for(auto [y,x]:t.centers)for(auto [u,v]:T)
            h+=int(x+v<0||site[j+y+u].individuals[x+v]>=2);
        int kept=h;
        if(t.centers.size()==1){
            if(t.d==0&&(site[j].adjacent&1)){
                // Without payment retain h. With payment, full raw
                // credit is >=9, and >= either admissible diagonal union.
                int bound=9;
                if(improve){
                    int best=99;
                    for(int sign:{-1,1}){
                        int hh=0;
                        for(auto [u,v]:T)
                            hh+=int(v<0||site[j+u].individuals[v]>=2||sees({u,v},{sign,1}));
                        best=min(best,hh);
                    }
                    bound=max(bound,best);
                }
                kept=min(h,max(h,bound)-2);
            }else kept=min(h-1,max(h,8)-2);
        }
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
void run(bool strong){
    improve=strong;
    N=strong?52:569;
    D=strong?1:11;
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
    assert(table.size()==(strong?300765:365190));
    assert(peak==(strong?685:7494));
}
int main(){
    setup();
    run(true);
    run(false);
    cout<<"PASS"<<endl;
}
