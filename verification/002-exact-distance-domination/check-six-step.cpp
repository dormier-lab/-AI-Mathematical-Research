// Independent reimplementation of the six-step 12-column certificate.
// g++ -std=c++17 -O3 -march=native check-six-step.cpp -o check-six-step
// Assertions must be enabled. No files or original verifier code are read.
#ifdef NDEBUG
#error "Enable assertions"
#endif
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <unordered_map>
#include <set>
#include <utility>
#include <vector>
using namespace std;
using P=pair<int,int>;
using V=vector<int>;
using Missing=bitset<320>;
constexpr int scale=2520, ceiling=510*scale, rep=152*scale;
constexpr int drop=80*scale,bonus=15*scale,rate=94*scale;
P add(P a,P b){return {a.first+b.first,a.second+b.second};}
int distance1(P a,P b) {return abs(a.first-b.first)+abs(a.second-b.second);}
bool sees(P a,P b){int k=distance1(a,b);return k==0||k==3;}
int pop(int x) {return __builtin_popcount(static_cast<unsigned>(x));}
vector<P> T,E;
struct G {
    vector<P> points;
    V raw;
    int x,d,len,horiz,g,r,unit,price;
    int upper=0,one=0;
    bool triple()const{return len==3&&horiz&&d==0;}
    Missing conflicts;
};
vector<G> groups;
V branches[12];
vector<V> stock;
int priceAt(int d) {
    if(d==0) return 152;
    if(d<=5) return 0;
    return d==6?32:d==7?25:d==8?10:d==9?9:16;
}
vector<P> targets;
vector<P> tile[30]; // (mask,cost)
unordered_map<int,int> feeMemo{{0,0}};
int fee(int b){
    auto it=feeMemo.find(b);
    if(it!=feeMemo.end())return it->second;
    int j=__builtin_ctz(b);
    int val=1000000000;
    for(auto [mask,cost]:tile[j])val=min(val,cost+fee(b&~mask));
    assert(val<1000000000);
    feeMemo[b]=val;
    return val;
}
void setup(){
    for(int y=3;y>=1;y--)for(int x=12-y;x>=y-1;x--)targets.push_back({x,y});
    assert(targets.size()==30);
    for(int x=-3;x<=3;x++)for(int y=-3;y<=3;y++){
        P u{x,y};
        if(sees(u,{0,0})) T.push_back(u);
        if(distance1(u,{0,0})==1) E.push_back(u);
    }
    assert(T.size()==13&&E.size()==4);
    // Check both possible contacting endpoints, whether or not present.
    set<P> q{{-1,0},{0,0},{1,0}};
    int options=0;
    for(int j=-4;j<=4;j++)for(int d=0;d<=4;d++){
        P witness{j,d};
        if(!sees({0,1},witness))continue;
        bool legal=true,hit=false;
        for(P z:q){
            if(distance1(witness,z)<=1)legal=false;
            if(sees(witness,z))hit=true;
        }
        if(!legal)continue;
        int need=0;
        for(int s:{-1,1}){
            set<P> others=q;
            others.insert(witness);
            for(int k=6;k<=8;k++)others.emplace(k*s,3);
            int h=0;
            for(P t:T){
                P a=add(t,{5*s,3});
                for(auto z:others)if(sees(a,z)){h++;break;}
            }
            need+=max(0,6-h);
        }
        assert(need<=2&&(!need||hit));
        cout<<"contact "<<j<<" "<<d<<" raw-shortage-price "<<40*need<<"\n";
        ++options;
    }
    assert(options==7);
    // Verify the exact visibility margins, including self-witnesses.
    int ntest=0;
    for(int width=12;width<=24;width++)for(int a=0;a+12<=width;a++)
        for(auto [i,y]:targets){
            int x=a+i;
            if(x<y||x>=width-y)continue;
            for(P offset:T){
                P z=add({x,y},offset);
                if(z.second<0)continue;
                if(z.second<=3){
                    bool visible=false;
                    for(int j=0;j<width;j++)visible|=sees(z,{j,0});
                    assert(visible);
                }else{
                    assert(z.second<=6&&z.first>=a&&z.first<a+12);
                    assert(y>1||z==P(x,4));
                }
                ntest++;
            }
        }
    cout<<"visibility tests "<<ntest<<endl;
    for(int d=6;d>=0;d--) for(int l:{4,3,1}) for(int H=(l==1);H<=1;H++){
        map<P,int> C;

        for(int i=0;i<l;i++){
            P c{i*H,d+i*(1-H)};
            for(P v:T) C[add(c,v)]++;
        }
        int g=0,B=0,total=0;
        if(l==1) g=1+(d<3)+(d==0);
        if(l==3) g=H?max(1,10-3*d):max(1,8-5*d);
        V edge;
        for(auto [z,m]:C){
            if(z.second<0) {B+=m;if(l==4&&m==1)g++;}
            else total+=priceAt(z.second);
            if(!z.second)edge.push_back(z.first);
        }
        int r=184*l+40*(g+B)-total;
        assert(r>=0);
        if(d>3){
            assert(edge.empty()&&scale%l==0);
            for(int x=-8;x<=18;x++){
                int n=0,mask=0,n4=0;
                for(int i=0;i<l;i++){
                    int j=x+i*H,k=d+i*(1-H);
                    if(j>=0&&j<12){++n;n4+=int(k==4);}
                }
                int cost=r*n*(scale/l);
                assert(cost>=111*n4*scale);
                for(int i=0;i<30;i++)if(C.count({targets[i].first-x,targets[i].second}))mask|=1<<i;
                if(mask)assert(n>0&&cost);
                for(int i=0;i<30;i++)if(mask>>i&1)tile[i].emplace_back(mask,cost);
            }
            continue;
        }
        assert(!edge.empty() && scale%edge.size()==0);
        // Wide direct anchor box; do not infer endpoint ranges.
        for(int x=-12;x<=23;x++){
            G p{};
            p.x=x;p.d=d;p.len=l;p.horiz=H;p.g=g;p.r=r;p.unit=scale/int(edge.size());
            for(int y:edge){
                p.raw.push_back(x+y);
                if(0<=x+y&&x+y<12)p.upper|=1<<(x+y);
            }
            if(!p.upper)continue;
            for(int i=0;i<l;i++){
                P c{x+i*H,d+i*(1-H)};
                p.points.push_back(c);
                for(int j=1;j<=10;j++)if(sees({j,1},c))p.one|=1<<(j-1);
            }
            p.price=p.unit*r*pop(p.upper);
            if(p.triple()&&x>=-2&&x<=11)p.price-=drop;
            assert(p.price>=0);
            groups.push_back(p);
        }
    }
    assert(groups.size()==320);
    for(int a=0;a<320;a++){
        auto &p=groups[a];
        for(int j=0;j<12;j++)if(p.upper>>j&1)branches[j].push_back(a);
        for(int b=0;b<320;b++){
            const G &q=groups[b];
            for(P z:p.points)for(P t:q.points)
                if(distance1(z,t)<=int(max(p.len,q.len)>1))p.conflicts.set(b);
        }
    }
    for(auto &row:branches)sort(row.begin(),row.end(),[](int a,int b){
        return pair<int,int>{groups[a].price,a}<pair<int,int>{groups[b].price,b};
    });
}
array<int,13> shortfall;
// Direct multiplicities on an ordinary coordinate chart.
struct Cell {int hits=0; bool selected=false,bar=false,single=false,top=false;};
int evaluate(const V& left,const V& right,int gap){
    const int width=12+gap;
    Cell map[56][20]{};
    auto cell=[&](P z)->Cell&{
        assert(z.first>=-16&&z.first<40&&z.second>=-3&&z.second<17);
        return map[z.first+16][z.second+3];
    };
    auto inside=[&](int x){return 0<=x&&x<width;};
    auto invisibleCenter=[&](P z){
        for(int x=0;x<width;x++)if(sees(z,{x,0}))return !cell(z).selected;
        return false;
    };
    int64_t column[24]{};
    vector<pair<int,int>> joint;
    for(int id:left)joint.push_back({id,0});
    for(int id:right)joint.push_back({id,gap});
    for(auto [id,delta]:joint){
        const auto &p=groups[id];
        for(auto z:p.points){
            z.first+=delta;
            if(cell(z).selected||cell(z).bar)return -1;
            if(p.len!=1)for(P e:E)if(cell(add(z,e)).selected)return -1;
        }
        for(auto z:p.points){
            z.first+=delta;
            cell(z).selected=true;
            cell(z).single=p.len==1;
            for(P t:T)cell(add(t,z)).hits++;
            if(p.len!=1)for(P e:E)cell(add(z,e)).bar=true;
        }
    }
    for(int x=-3;x<=width;x++){
        if(cell({x,0}).single&&cell({x+1,0}).single&&cell({x+2,0}).single
              &&invisibleCenter({x-1,0})&&invisibleCenter({x+3,0})
              &&invisibleCenter({x,1})&&invisibleCenter({x+1,1})&&invisibleCenter({x+2,1}))return -1;
    }
    for(int x=0;x<width;x++)for(int y=1;y<=3;y++)cell({x,y}).top=cell({x,y}).hits>0;
    for(int x=1;x+1<width;x++)if(!cell({x,1}).hits){
        if(cell({x,4}).bar)return -1;
        for(P t:T)cell(add({x,4},t)).hits++;
    }
    int counts[24]{};
    set<int> triples;
    for(auto [id,delta]:joint)if(groups[id].triple())triples.insert(groups[id].x+delta+1);
    for(auto [id,delta]:joint){
        const G& p=groups[id];
        int h=0,inc=0,contact=0;
        bool neighbor=false;
        vector<P> solo,missing;
        for(auto z:p.points){
            z.first+=delta;
            int prior=h;
            for(P t:T){
                P a=add(z,t);
                if(a.second<0||cell(a).hits>1)h++;
                else solo.push_back(a);
            }
            if(p.len==4&&p.horiz&&p.d==3){
                int pos=z.first;
                if((pos==p.x+delta&&triples.count(pos-5))||
                   (pos==p.x+delta+3&&triples.count(pos+5)))contact+=max(0,6-(h-prior));
            }
            for(P e:E){
                P u=add(z,e);
                neighbor=neighbor||cell(u).selected;
                if(u.second>=0&&!cell(u).hits)missing.push_back(u);
            }
        }
        for(P u:missing){
            int least=100;
            for(P v:T){
                P z=add(u,v);
                if(z.second<0||cell(z).bar||invisibleCenter(z))continue;
                int more=0;
                for(auto site:solo)if(sees(z,site))more++;
                least=min(least,more);
            }
            if(least==100)return -1;
            inc=max(inc,least);
        }
        h+=max(inc,contact);
        if(p.len==1){
            if(p.d==0&&neighbor)h=h<=7?h:max(7,h-2);
            else h=h<=7?h-1:h-2;
        }
        int budget=p.r+40*max(0,h-3*p.len-p.g);
        for(int j:p.raw)if(inside(j+delta)){
            counts[j+delta]++;
            column[j+delta]+=int64_t(budget)*p.unit;
        }
    }
    for(int x=0;x<width;x++){
        assert(counts[x]>0);
        column[x]+=rep*(counts[x]-1);
    }
    for(int a=0;a<=gap;a++){
        int need=0;
        for(int i=0;i<30;i++){
            auto [x,y]=targets[i];
            x+=a;
            if(x<y||x>=width-y)continue;
            // Do not remove holes served by forced depth-4 centers:
            // their groups are exactly what the toll must price.
            if(!cell({x,y}).top)need|=1<<i;
        }
        int64_t cost=fee(need);
        for(int j=a;j<a+12;j++)cost+=column[j];
        for(int v:triples)for(int j=a;j<a+12;j++){
            if(abs(v-j)<=1&&counts[j]>1){cost-=drop;break;}
        }
        assert(cost>=0);
        if((a==0||a==gap)&&cost>=ceiling)return -1;
        shortfall[a]=max<int64_t>(0,ceiling-cost);
    }
    return shortfall[0];
}
// Pack only the *unpaid* part of each member's footprint.
// Every other selected group can delete slots from this mask.
using Word=uint64_t;
Word available[320], subtracts[320][320];
void prep(){
    for(int id=0;id<320;id++){
        int bit=0;
        for(auto z:groups[id].points)for(auto delta:T){
            auto u=add(z,delta);
            Word b=Word(1)<<bit++;
            if(u.second<0)continue;
            bool shared=false;
            for(auto t:groups[id].points)if(z!=t&&sees(u,t))shared=true;
            if(shared)continue;
            available[id]|=b;
            for(int k=0;k<320;k++)for(auto t:groups[k].points)if(sees(u,t))subtracts[id][k]|=b;
        }
        assert(bit==13*groups[id].len);
    }
}
V current;
int frequency[4]{};
int64_t evaluated=0,passed=0;
using Slots=array<Word,15>;
V gaps;
void enumerate(int todo, Missing blocked, int base, int one, int end, const Slots& mask, int extra){
    if(!todo){
        evaluated++;
        if(base+extra+scale*111*pop(1023^one)<ceiling){
            passed++;
            int score=evaluate(current,{},0);
            if(score>0){
                int repeat=-12;
                for(int i:current)repeat+=pop(groups[i].upper);
                assert(repeat>=0&&repeat<=3);
                frequency[repeat]++;
                stock.push_back(current);gaps.push_back(score);
            }
        }
        if(base+extra+rep>=ceiling)return;
    }
    auto take=[&](int i,int limit){
        const auto& g=groups[i];
        int b=base+g.price+rep*pop(g.upper&~todo);
        if(b+extra>=ceiling)return;
        Slots m{};
        Word a=available[i];
        auto loss=[](int k,Word w){
            const auto& p=groups[k];
            int h=p.len*13-__builtin_popcountll(w);
            if(p.len==1)h-=1+int(h>=8);
            return 40*p.unit*pop(p.upper)*max(0,h-3*p.len-p.g);
        };
        int v=0,t=0;
        for(int k:current){
            m[t]=mask[t]&~subtracts[k][i];
            v+=loss(k,m[t]);
            if(b+v>=ceiling)return;
            a&=~subtracts[i][k];
            ++t;
        }
        assert(t<15);
        m[t]=a;
        v+=loss(i,a);
        if(b+v>=ceiling)return;
        current.push_back(i);
        enumerate(todo&~g.upper,blocked|g.conflicts,b,one|g.one,limit,m,v);
        current.pop_back();
    };
    if(todo){
        int j=31-__builtin_clz(static_cast<unsigned>(todo));
        for(int i:branches[j])if(!blocked[i]){
            if(base+extra+groups[i].price>=ceiling)break;
            take(i,320);
            blocked.set(i);
        }
    }else{
        for(int i=end-1;i>=0;i--)if(!blocked[i])take(i,i);
    }
}
using Descriptor=array<int,4>;
using Key=vector<Descriptor>;
Key signature(const V& row,int dx,int other,V& remainder){
    Key result;
    for(int id:row){
        const G& p=groups[id];
        bool common=false;
        for(int j:p.raw)if(other<=j+dx&&j+dx<other+12)common=true;
        if(common)result.push_back({p.x+dx,p.d,p.len,p.horiz});
        else remainder.push_back(id);
    }
    sort(result.begin(),result.end());
    return result;
}
struct State {array<int,13> id;int a,b,earn;};
vector<State> states;
vector<array<int,3>> wide;
map<Key,int> lookup;
map<P,int> pairs[13];
void save(int left,int right,int h,const V& tail){
    array<int,13> ids;
    fill(ids.begin(),ids.end(),-1);
    ids[h]=right;ids[0]=left;
    for(int j=1;j<h;++j)if(shortfall[j]){
        Key key;
        auto inspect=[&](int id,int shift){
            auto&p=groups[id];
            for(int x:p.raw)if(x+shift>=j&&x+shift<j+12){
                key.push_back({p.x+shift-j,p.d,p.len,p.horiz});
                break;
            }
        };
        for(int id:stock[left])inspect(id,0);
        for(int id:tail)inspect(id,h);
        sort(key.begin(),key.end());
        auto t=lookup.find(key);
        if(t!=lookup.end())ids[j]=t->second;
    }
    if(h>6)wide.push_back({left,right,h});
    int j=static_cast<int>(pairs[h].size());
    assert(pairs[h].emplace(P{left,right},j).second);
    for(int a=max(0,h-6);a<=min(h,6);a++)if(ids[a]>=0)
        states.push_back({ids,a,h-a,shortfall[a]-bonus*(int(a!=6)+int(h-a!=6))});
}
void generate(){
    for(int i=0;i<int(stock.size());i++) {
        V other;
        auto key=signature(stock[i],0,0,other);
        assert(other.empty()&&lookup.emplace(key,i).second);
        shortfall[0]=gaps[i];
        save(i,i,0,{});
    }
    for(int h=1;h<=12;h++){
        map<Key,vector<pair<int,V>>> records;
        int matched=0,survived=0;
        for(int i=0;i<int(stock.size());i++){
            V omitted;
            auto common=signature(stock[i],h,0,omitted);
            records[common].emplace_back(i,omitted);
        }
        for(int i=0;i<int(stock.size());i++){
            V ignored;
            auto common=signature(stock[i],0,h,ignored);
            auto it=records.find(common);
            if(it==records.end())continue;
            for(const auto &[id,tail]:it->second){
                matched++;
                int score=evaluate(stock[i],tail,h);
                if(score<0)continue;
                survived++;
                save(i,id,h,tail);
            }
        }
        cout<<h<<" "<<matched<<" "<<survived<<endl;
    }
    size_t nseg=0;for(auto& x:pairs)nseg+=x.size();
    cout<<"segments "<<nseg<<endl;
    cout<<"contexts "<<states.size()<<" wide "<<wide.size()<<endl;
}
// Match contacts by (new left radius, old right radius, lists at the
// *absolute* endpoints of the overlap), rather than by a segment number.
// The common overlap must itself be a valid pair, but its interior is free.
// Evaluate the reversed Bellman inequalities, pointing to future rewards.
vector<P> back[7],forth[7];
int midcount[7];
void wire(){
    for(int d=1;d<=6;d++){
        map<array<int,4>,int> mids;
        auto get=[&](int a,int b,int l,int r){
            if(l<0||r<0||!pairs[a+b-d].count({l,r}))return -1;
            return mids.emplace(array<int,4>{a,b,l,r},int(mids.size())).first->second;
        };
        for(int i=0;i<int(states.size());i++){
            auto &[v,a,b,e]=states[i];
            (void)e;
            if(d<=b&&v[a+d]>=0){
                int lo=a+d<=6?a+d:d;
                for(int c=lo;c<=min(a+d,6);c++){
                    int m=get(c,b,v[a+d-c],v[a+b]);
                    if(m>=0)forth[d].emplace_back(i,m);
                }
            }
            if(d<=a&&v[a-d]>=0){
                int lo=b+d<=6?b+d:d;
                for(int c=lo;c<=min(b+d,6);c++){
                    int m=get(a,c,v[0],v[a-d+c]);
                    if(m>=0)back[d].emplace_back(i,m);
                }
            }
        }
        midcount[d]=int(mids.size());
        cout<<"step "<<d<<" forwards "<<forth[d].size()<<" backwards "<<back[d].size()
            <<" middles "<<mids.size()<<endl;
    }
}
int charge(int d){return d*rate-2*bonus*min(6,d-1);}
int id(int i){return states[i].id[states[i].a];}
void certify(){
    const int neg=-1000000000;
    V future(states.size(),0);
    for(int round=1;round<=60;round++){
        V now(states.size(),0),end(stock.size(),neg);
        for(int i=0;i<int(states.size());i++)if(!states[i].a)
            end[id(i)]=max(end[id(i)],future[i]);
        int arbitrary=*max_element(end.begin(),end.end())-charge(13);
        V start(stock.size(),arbitrary);
        for(auto [l,r,d]:wide)start[l]=max(start[l],end[r]-charge(d));
        for(int i=0;i<int(states.size());i++)if(!states[i].b)
            now[i]=max(0,start[id(i)]+states[i].earn);
        for(int d=1;d<=6;d++){
            V mid(midcount[d],neg);
            for(auto [i,m]:back[d])mid[m]=max(mid[m],future[i]);
            for(auto [i,m]:forth[d])now[i]=max(now[i],states[i].earn-charge(d)+mid[m]);
        }
        int peak=*max_element(now.begin(),now.end());
        assert(peak<=900*scale);
        if(now==future){
            cout<<"reverse fixed point: round "<<round<<" peak "<<peak<<" cap "<<900*scale<<endl;
            return;
        }
        future.swap(now);
    }
    assert(false);
}
int main(){
    setup();
    prep();
    enumerate(4095,{},0,0,320,Slots{},0);
    cout<<"single lists "<<evaluated<<" after d4 filter "<<passed<<" kept "<<stock.size()
        <<" by repeats "<<frequency[0]<<" "<<frequency[1]<<" "<<frequency[2]<<" "<<frequency[3]<<endl;
    assert(stock.size()==10740);
    generate();
    wire();
    certify();
    assert((900*scale+ceiling+12*bonus-rate)==1496*scale);
    assert((272*3+416)*9==77*3*48);
    assert((391*3+4*(416*59+1496))*192==35111*12*48);
    cout<<"window price sum >= 416 * starts - 1496\nPASS"<<endl;
}
