// Integer max-plus strip verifier for the representative-pair relaxation Omega.
// See Ma--Sahbi--Zhang, arXiv:2609.25128v4, Lemma 2.4 and Theorem 7.4.
// Independent implementation: merge T0 with completed P after its right neighbor.
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <utility>
#include <cassert>
using std::size_t;
using std::max;
using score = std::uint16_t; // value + 1, with 0 for an unreachable state
using Vec = std::vector<score>;
enum State { E=0, U=1, D=2, V=3, Z=4, R=5 };
// E: empty; U: occupied, permits its only future neighbor or is a completed P;
// D: saturated singleton; V: P awaiting below; Z: fresh singleton; R: P awaiting right.
inline score plus(score x, int w) {return x ? score(x+w) : 0;}
void step(Vec const& from, Vec& to, bool first, bool last) {
    // Drop the oldest frontier digit (up), retain a middle word,
//    finalize the previous newest (left), append a new exposed cell.
    const size_t middle = from.size()/24;
    for (size_t j=0; j<middle; ++j) {
        const auto a=from.data()+6*j, b=a+6*middle, c=b+6*middle, d=c+6*middle;
        for (int l=0; l<4; ++l) {
            // Output left digit l. If occupied immediately to the right,
            // a Z changes to D, a D forbids that occupancy, and R becomes U.
            const int k=(!first && l==D)?Z:l;
            score* q=to.data()+24*j+6*l;
            q[E]=max(a[l],max(b[l],c[l]));
            if(!first && l==U) q[E]=max(q[E],max(a[Z],max(b[Z],c[Z])));
            score partner=d[k]; // above promised; left may not also promise
            if(!first && l==U) partner=max(partner,max(a[R],b[R]));
            q[U]=plus(partner,1);
            q[V]=plus(max(a[k],b[k]),1);
            q[R]=last ? 0 : q[V];
            // Choose a singleton iff at most one occupied processed neighbor.
            bool left_occupied=!first && l!=E;
            q[D]=plus(left_occupied?a[k]:b[k],2);
            q[Z]=left_occupied?0:plus(a[k],2);
            if(last) {q[U]=max(q[U],q[Z]); q[Z]=0;}
        }
    }
}
int A(int m,int n){return ((m+1)/2)*((2*n+2)/3)+(m/2)*(n/3);}
int F(int m,int n){return max(A(m,n),A(n,m));}
int main(int argc,char** argv){
    if(argc!=3){std::fprintf(stderr,"usage: strip width checkpoint\n");return 2;}
    const int w=std::atoi(argv[1]), h=std::atoi(argv[2]);
    const int p=(w%2)?3:2, gain=(w%2)?3*w+1:2*w;
    if(w<2||w>14||h<1||h>100){std::fprintf(stderr,"requires 2<=width<=14, 1<=checkpoint<=100\n");return 2;}
    const size_t N=6*(size_t(1)<<(2*(w-1)));
    Vec f(N),g(N),checkpoint; f[0]=1;
    for(int n=1;n<=h+p;++n){
        for(int x=0;x<w;++x){step(f,g,x==0,x==w-1);f.swap(g);}
        size_t live=0; score best=0;
        for(size_t j=0;j<N/6;++j){
            const auto v=f.data()+6*j;
            for(int z=0;z<4;z++) live+=v[z]!=0;
            if((j & (j>>1) & size_t(0x55555555))==0) best=max(best,max(v[E],max(v[U],v[D])));
        }
        std::printf("width=%d n=%d live=%zu terminal=%d target=%d\n",w,n,live,int(best)-1,2*F(w,n));
        std::fflush(stdout);
        if(int(best)-1!=2*F(w,n))return 1;
        if(n==h)checkpoint=f;
    }
    for(size_t i=0;i<N;++i)if(plus(checkpoint[i],gain)!=f[i]){
        std::printf("FAIL: index=%zu initial=%u final=%u gain=%d\n",i,unsigned(checkpoint[i]),unsigned(f[i]),gain);return 1;
    }
    // For odd w and n>=w+4, A(w,n)>=A(n,w): 2A(w,n)-wn>=n/3,
    // 2A(n,w)-wn<=(w+4)/3. For even w the correction depends only on n mod 2.
    for(int n=h;n<w+4;++n)if(2*F(w,n+p)-2*F(w,n)!=gain)return 1;
    std::printf("PASS: width=%d base=%d period=%d gain=%d entries=%zu\n",w,h,p,gain,N);
}
