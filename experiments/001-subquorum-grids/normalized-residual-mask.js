'use strict';
// Exact finite check of the auxiliary two-positive-residual hypothesis.
// Tested only on the fixed small cases below; Number bit masks are exact there.
for(const [m,n] of [[3,3],[3,5],[5,5]]) {
const N=m*n, adj=[], H=(1<<n)-1|((1<<n)-1)<<(N-n);let V=0;
for(let u=0;u<N;u++){const i=Math.floor(u/n),j=u%n;let a=0;if(i)a|=1<<(u-n);if(i+1<m)a|=1<<(u+n);if(j)a|=1<<(u-1);if(j+1<n)a|=1<<(u+1);adj.push(a);if(!j||j===n-1)V|=1<<u;}
const pop=new Uint8Array(1<<13);for(let i=1;i<pop.length;i++)pop[i]=pop[i>>1]+(i&1);
const count=x=>pop[x&8191]+pop[x>>>13], total=(1<<N)-1, q0=Date.now();
let valid=0, cand=0, w=0;
function match(S){if(!S)return true;const k=S&-S,i=31-Math.clz32(k);let bs=adj[i]&(S^k);while(bs){const l=bs&-bs;bs^=l;if(match(S^k^l))return true;}return false;}
S:for(let S=0;S<=total;S++){let P=0;
for(let r=S;r;){let b=r&-r;r^=b;const d=count(S&adj[31-Math.clz32(b)]);if(d===2||d===4)continue S;if(d===3)P|=b;}
if(count(P)&1)continue;
valid++;const T=S^P,B=total^S,D=count(T)-count(B);if(2*D-count(T&H)+count(B&H)<=0||2*D-count(T&V)+count(B&V)<=0)continue;
cand++;
if(match(P)){w=S;break;}
}
console.log(JSON.stringify({m,n,valid,cand,w,ms:Date.now()-q0}));
}
