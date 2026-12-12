#!/usr/bin/env node
'use strict';

// Exact doubled-score integer DP for the degree-four representative model.
// Frontier codes: 0 empty; 1,2 singleton with 0,1 occupied neighbors;
// 3,4 matched with no/yes empty-neighbor witness;
// 5,6 the same with a pending right match; 7,8 with pending down match.
function exact(height, width) {
  if (!Number.isSafeInteger(height) || !Number.isSafeInteger(width) ||
      height < 1 || width < 1 || width > 16 || height > Math.floor(Number.MAX_SAFE_INTEGER/(2*width))) {
    throw new Error('positive integer dimensions and frontier width at most 16 required');
  }
  const base = 9, digit = Array.from({length:width}, (_, i) => base ** i);
  let dp = new Map([[0, 0]]), peak = 1;
  for (let i=0; i<height; i++) for (let j=0; j<width; j++) {
    const next = new Map(), p = digit[j], a = j ? digit[j-1] : 0;
    for (const [state,score] of dp) {
      const up = Math.floor(state/p)%base, left = j ? Math.floor(state/a)%base : 0;
      const incoming = Number(up===7||up===8)+Number(left===5||left===6);
      if (incoming>1 || up===5 || up===6) continue;
      for (let kind=incoming?2:0; kind<=(incoming?2:3); kind++) {
        // With no incoming match, kinds 2,3 promise right/down respectively.
        if ((!incoming && kind===2 && j===width-1) || (kind===3 && i===height-1)) continue;
        const alive = kind!==0;
        if (alive && (up===2 || left===2 || up===3 || up===7)) continue;
        let upd=left;
        if (alive && left===1) upd=2;
        if (!alive && left>=3 && left%2===1) upd=left+1;
        if (left===5 || left===6) upd=left-2;
        const border = i===0 || i===height-1 || j===0 || j===width-1;
        let c=0;
        if (kind===1) {
          const d=Number(up!==0)+Number(left!==0);
          if (d>1) continue;
          c=1+d;
        } else if (kind>=2) {
          const empty=border || up===0 || left===0;
          c=(incoming?3:kind===2?5:7)+Number(empty);
        }
        const key=state+(j?(upd-left)*a:0)+(c-up)*p;
        const score2=score+(kind===1?2:kind>=2?1:0);
        if (score2>(next.get(key)??-1)) next.set(key,score2);
      }
    }
    dp=next;
    peak=Math.max(peak,dp.size);
  }
  let best=-1;
  for (const v of dp.values()) best=Math.max(best,v);
  return {value:best/2,peak};
}

function target(m,n) {
  const oriented=(a,b)=>Math.ceil(a/2)*Math.ceil(2*b/3)+Math.floor(a/2)*Math.floor(b/3);
  return Math.max(oriented(m,n),oriented(n,m));
}

if (typeof module !== 'undefined') {
  module.exports={exact,target};
  if (require.main===module) {
    if (process.argv.length!==4) throw new Error('Usage: node exact-frontier.js ROWS COLS');
    const [m,n]=process.argv.slice(2).map(Number);
    const result=exact(Math.max(m,n),Math.min(m,n));
    console.log(JSON.stringify({m,n,...result,target:target(m,n)}));
  }
}
