// Independent reimplementation of the first/last 12-column certificate.
// g++ -std=c++17 -O3 -march=native check-first-last.cpp -o check-first-last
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
#include <utility>
#include <vector>
using namespace std;
using P=pair<int,int>;
using V=vector<int>;
using Missing=bitset<320>;
constexpr int scale=2520, ceiling=416*scale, rep=152*scale;
int fee[16384], forced[1024], rates[7]={0,0,0,0,111,72,21};
P add(P a,P b){return {a.first+b.first,a.second+b.second};}
int distance1(P a,P b) {return abs(a.first-b.first)+abs(a.second-b.second);}
bool sees(P a,P b){int k=distance1(a,b);return k==0||k==3;}
int pop(int x) {return __builtin_popcount(static_cast<unsigned>(x));}
vector<P> T,E;
struct G {
    vector<P> points;
    V raw;
    int x,d,len,horiz,g,r,unit,price;
    int upper=0,one=0,below=0;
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
// Different target encoding: six depth-three positions come first.
int holes(P c){
    int m=0;
    for(int j=3;j<=8;j++) if(sees({j,3},c)) m|=1<<(j-3);
    for(int j=2;j<=9;j++) if(sees({j,2},c)) m|=1<<(j+4);
    return m;
}
void setup() {
    for(int x=-3;x<=3;x++)for(int y=-3;y<=3;y++){
        P u{x,y};
        if(sees(u,{0,0})) T.push_back(u);
        if(distance1(u,{0,0})==1) E.push_back(u);
    }
    assert(T.size()==13&&E.size()==4);
    // Process centers one at a time instead of selecting a target first.
    fill(fee+1,fee+16384,100000);
    for(int d=6;d>=4;d--)for(int x=0;x<12;x++){
        int hit=holes({x,d});
        for(int m=16383;m>0;m--)fee[m]=min(fee[m],fee[m&~hit]+rates[d]);
    }
    assert(fee[16383]<100000);
    for(int m=0;m<1024;m++)for(int j=0;j<10;j++)
        if(m>>j&1)forced[m]|=holes({1+j,4});
    for(int d=6;d>=0;d--) for(int l:{4,3,1}) for(int H=(l==1);H<=1;H++){
        map<P,int> C;
        int minimum=0;
        for(int i=0;i<l;i++){
            P c{i*H,d+i*(1-H)};
            if(d>=4&&c.second<=6) minimum+=rates[c.second];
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
        assert(r>=minimum);
        if(d>3)continue;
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
                p.below|=holes(c);
                for(int j=1;j<=10;j++)if(sees({j,1},c))p.one|=1<<(j-1);
            }
            p.price=p.unit*r*pop(p.upper);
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
// Direct multiplicities on an ordinary coordinate chart.
struct Cell {int hits=0; bool selected=false,bar=false,single=false;};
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
    for(int x=1;x+1<width;x++)if(!cell({x,1}).hits){
        if(cell({x,4}).bar)return -1;
        column[x]+=111*scale;
        for(P t:T)cell(add({x,4},t)).hits++;
    }
    int counts[24]{};
    for(auto [id,delta]:joint){
        const G& p=groups[id];
        int h=0,inc=0;
        bool neighbor=false;
        vector<P> solo,missing;
        for(auto z:p.points){
            z.first+=delta;
            for(P t:T){
                P a=add(z,t);
                if(a.second<0||cell(a).hits>1)h++;
                else solo.push_back(a);
            }
            for(P e:E){
                P u=add(z,e);
                neighbor=neighbor||cell(u).selected;
                if(gap&&u.second>=0&&!cell(u).hits)missing.push_back(u);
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
        h+=inc;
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
    int answer=0;
    for(int a=0;a<=gap;a++){
        int holesLeft=0;
        for(int j=3;j<=8;j++)if(!cell({j+a,3}).hits)holesLeft|=1<<(j-3);
        for(int j=2;j<=9;j++)if(!cell({j+a,2}).hits)holesLeft|=1<<(j+4);
        int64_t cost=fee[holesLeft]*scale;
        for(int j=0;j<12;j++)cost+=column[a+j];
        if((a==0||a==gap)&&cost>=ceiling)return -1;
        if(cost<ceiling)answer+=ceiling-int(cost);
    }
    return answer;
}
V current;
int best=0,frequency[3]{};
int64_t evaluated=0,passed=0;
void enumerate(int todo, Missing blocked, int base, int one, int below, int end){
    if(!todo){
        evaluated++;
        int need=1023^one;
        if(base+scale*(111*pop(need)+fee[16383^(below|forced[need])])<ceiling){
            passed++;
            int score=evaluate(current,{},0);
            if(score>0){
                best=max(best,score);
                int repeat=-12;
                for(int i:current)repeat+=pop(groups[i].upper);
                assert(repeat>=0&&repeat<=2);
                frequency[repeat]++;
                stock.push_back(current);
            }
        }
        if(base+rep>=ceiling)return;
        // Descending id for fully redundant groups.
        for(int i=end-1;i>=0;i--)if(!blocked[i]){
            const G& p=groups[i];
            int b=base+p.price+rep*pop(p.upper);
            if(b>=ceiling)continue;
            current.push_back(i);
            enumerate(0,blocked|p.conflicts,b,one|p.one,below|p.below,i);
            current.pop_back();
        }
        return;
    }
    // Rightmost uncovered point, unlike the source verifier.
    int j=31-__builtin_clz(static_cast<unsigned>(todo));
    for(int i:branches[j])if(!blocked[i]){
        const G& p=groups[i];
        if(base+p.price>=ceiling)break;
        int b=base+p.price+rep*pop(p.upper&~todo);
        if(b<ceiling){
            current.push_back(i);
            enumerate(todo&~p.upper,blocked|p.conflicts,b,one|p.one,below|p.below,320);
            current.pop_back();
        }
        blocked.set(i);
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
int main(){
    setup();
    enumerate(4095,{},0,0,0,320);
    cout<<"single lists "<<evaluated<<" after fee "<<passed<<" kept "<<stock.size()
        <<" by repeats "<<frequency[0]<<" "<<frequency[1]<<" "<<frequency[2]
        <<" peak "<<best<<endl;
    assert(stock.size()==5594&&best==669760);
    for(int h=1;h<=12;h++){
        map<Key,vector<V>> records;
        int matched=0,survived=0,peak=0;
        for(auto &row:stock){
            V omitted;
            auto common=signature(row,h,0,omitted);
            records[common].push_back(omitted);
        }
        for(auto &row:stock){
            V ignored;
            auto common=signature(row,0,h,ignored);
            auto it=records.find(common);
            if(it==records.end())continue;
            for(auto& tail:it->second){
                matched++;
                int score=evaluate(row,tail,h);
                if(score<0)continue;
                survived++;
                peak=max(peak,score);
            }
        }
        cout<<h<<" "<<matched<<" "<<survived<<" "<<peak<<endl;
        best=max(best,peak);
    }
    assert(best==1034*scale);
    cout<<"loss "<<best/scale<<" residual "<<13*416-best/scale<<" PASS"<<endl;
}

