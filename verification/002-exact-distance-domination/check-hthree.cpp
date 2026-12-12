// Independent terminal search for HTHREE, plus direct geometry checks.
// g++ -std=c++17 -O3 -march=native check-hthree.cpp -o check-hthree
// ./check-hthree < hthree_prices.txt
#ifdef NDEBUG
#error Enable assertions
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <utility>
#include <vector>
using namespace std;
using P=pair<int,int>;
using Int=int64_t;
constexpr int period=46;
int residue(int y){return (y%period+period)%period;}
enum Kind {H,V,S};
array<vector<P>,3> support;
vector<P> centers(int kind){
    vector<P> result;
    for(int i=0;i<(kind==S?1:4);i++)result.push_back({kind==H?i:0,kind==V?i:0});
    return result;
}
void geometry(){
    // Invert the construction: test a point in the full bounding box
    // directly for membership by distance to one of the selected points.
    for(int k:{H,V,S}) {
        auto body=centers(k);
        for(int x=-3;x<=6;x++)for(int y=-3;y<=6;y++){
            for(auto [i,j]:body) {
                int d=abs(i-x)+abs(j-y);
                if(d==0||d==3){support[k].push_back({x,y});break;}
            }
        }
        assert(support[k].size()==(k==S?13:46));
    }
    int flux=0;
    set<int> all;
    for(auto [i,j]:support[H]){flux+=i;all.insert(residue(7*i+j));}
    assert(flux==69&&all.size()==46);
    // For every k and phase, scan a full 46 layers starting at 6-k:
    // this consists entirely of targets served by the new tail.
    int tests=0;
    for(auto [g,w] : vector<P>{{16,25},{38,53},{50,65}}){
        for(int k=8;k<=g+6;k++){
            assert(w-k>=3);
            for(auto [i,j]:support[H]){
                (void)j;
                assert(-k-1+i<6-k);
                assert(1+i>=6-k);
            }
            for(int o:{H,V})for(auto [i,j]:support[o]){
                (void)j;
                assert(9-k+i>=6-k);
            }
            for(int h=0;h<period;h++){
                bool covered[46][46]{};
                for(int d=-k;d<=6-k+45+3;d++)for(auto [i,j]:support[H]){
                    int row=d+i-(6-k);
                    if(row<0||row>=46)continue;
                    int col=residue(h-7*d+j);
                    assert(!covered[row][col]);
                    covered[row][col]=true;
                }
                for(auto& row:covered)for(bool v:row)assert(v);
                tests++;
            }
        }
    }
    cout<<"H offsets, residue count, flux, replacement (g,k,h) tests "
        <<support[H].size()<<" "<<all.size()<<" "<<flux<<" "<<tests<<endl;
}
struct Action{
    int kind;
    Int charge=0;
    vector<int> sites;
};
struct Search{
    static constexpr int tested=6*period;
    int w=0;
    vector<Int> weight;
    vector<int> multiplicity;
    vector<Action> all;
    array<vector<int>,tested> ans;
    int stock[3]{};
    Int limit[3]{};
    Int nodes=0;
    int deepest=-1;
    // Tangential direction is reversed inside each target row.
    int target(int n){return period*(n/period)+period-1-(n%period);}
    bool dfs(int index,Int room){
        ++nodes;
        while(index<tested&&multiplicity[target(index)])index++;
        if(index==tested)return true;
        deepest=max(deepest,index/period);
        for(int id:ans[target(index)]){
            auto& action=all[id];
            if(action.charge>room)break;
            if(!stock[action.kind])continue;
            Int next=room-action.charge;
            for(int p:action.sites)
                if(multiplicity[p]&&(next-=weight[p])<0)break;
            if(next<0)continue;
            for(int p:action.sites) multiplicity[p]++;
            stock[action.kind]--;
            if(dfs(index+1,next))return true;
            stock[action.kind]++;
            for(int p:action.sites) multiplicity[p]--;
        }
        return false;
    }
    void run(int I){
        int header;cin>>header>>w;
        const int widths[4]={25,25,53,65};assert(cin&&header==I&&w==widths[I]);
        weight.resize((w+6)*period); multiplicity.resize(weight.size());
        for(Int& z:weight){cin>>z;assert(cin&&z>=0&&z<=1048576);}
        stock[0]=w+3;stock[1]=I;stock[2]=3-I;
        for(int k:{H,V,S})for(int y=0;y<period;y++)for(int x=0;x<=w+10;x++) {
            Action a;
            a.kind=k!=S?0:x<12?1:2;
            bool touches=false;
            for(auto [i,j]:support[k]){
                int d=x+i;
                if(d<0||d>=w+6)continue;
                int p=period*d+residue(y+j);
                a.charge+=weight[p];
                if(weight[p]||p<tested)a.sites.push_back(p);
                touches=touches||p<tested;
            }
            if(k==H&&x>=w&&residue(7*x+y)==0)assert(!a.charge&&!touches);
            limit[a.kind]=max(limit[a.kind],a.charge);
            if(touches)all.push_back(move(a));
        }
        Int total=accumulate(weight.begin(),weight.end(),Int(0));
        Int room=-total;
        for(int i=0;i<3;i++)room+=stock[i]*limit[i];
        cout<<"I "<<I<<" w "<<w<<" sum "<<total<<" caps "<<limit[0]<<" "
            <<limit[1]<<" "<<limit[2]<<" room "<<room;
        if(room<0){cout<<" DIRECT"<<endl;return;}
        for(size_t id=0;id<all.size();id++){
            auto& a=all[id];
            // Reinterpret charge as cap less the full standalone bill.
            a.charge=limit[a.kind]-a.charge;
            for(int p:a.sites)if(p<tested)ans[p].push_back(int(id));
        }
        for(auto& row:ans)sort(row.begin(),row.end(),[&](int a,int b){
            return all[a].charge<all[b].charge;
        });
        assert(!dfs(0,room));
        cout<<" reversed nodes "<<nodes<<" deepest "<<deepest<<" NO COVER"<<endl;
    }
};
int main(){
    geometry();
    for(int i=0;i<4;i++)Search{}.run(i);
    cin>>ws;assert(cin.eof());
    cout<<"PASS"<<endl;
}

