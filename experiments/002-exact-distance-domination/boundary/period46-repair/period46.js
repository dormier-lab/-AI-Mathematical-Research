// Exact set cover for fixed orientation and period 46. Run with Node.js.
const mod = x => (x % 46 + 46) % 46;
const S = new Set([0, 7, 14, 21]);
const T = [[0, 0]];
for (let i = -3; i <= 3; i++)
  for (let j = -3; j <= 3; j++)
    if (Math.abs(i) + Math.abs(j) === 3) T.push([i, j]);
const popcount = x => {
  let n = 0;
  while (x) { x &= x - 1n; n++; }
  return n;
};
const results = [];
for (const [a, b] of [[1, 7], [7, 1]]) {
  const targets = [];
  for (let d = 0; d < 3; d++) for (let j = 0; j < 46; j++)
    if (!T.some(([u, v]) => d + u >= 0 && S.has(mod(a*(d+u)+b*(j+v)))))
      targets.push([d, j]);
  const cs = [];
  for (let d = 0; d <= 5; d++) for (let j = 0; j < 46; j++) {
    if (S.has(mod(a*d+b*j))) continue;
    let mask = 0n;
    targets.forEach(([i,k],q) => {
      if (T.some(([u,v]) => i+u === d && mod(k+v) === j)) mask |= 1n << BigInt(q);
    });
    if (mask) cs.push({d,j,mask});
  }
  const opts = targets.map((_,q) => cs.filter(c => c.mask & (1n << BigInt(q))));
  const full = (1n << BigInt(targets.length)) - 1n;
  const bad = new Map();
  let nodes = 0;
  const dfs = (todo, k) => {
    nodes++;
    if (!todo) return [];
    if (k <= 0 || (bad.get(todo) ?? -1) >= k) return null;
    let max = 0;
    for (const c of cs) max = Math.max(max, popcount(c.mask & todo));
    if (max*k < popcount(todo)) return null;
    let best = null;
    for (let q = 0; q < opts.length; q++) if (todo & (1n << BigInt(q)))
      if (!best || opts[q].length < best.length) best = opts[q];
    for (const [c] of best.map(c => [c,popcount(c.mask & todo)]).sort((a,b) => b[1]-a[1])) {
      const sol = dfs(todo & ~c.mask,k-1);
      if (sol) return [c,...sol];
    }
    bad.set(todo,k);
    return null;
  };
  const fail = [];
  let found = false;
  for (let k = 0; k <= 10; k++) {
    const n = nodes, sol = dfs(full,k);
    if (sol) {
      if (k !== 10 || sol.reduce((mask,c) => mask | c.mask,0n) !== full)
        throw new Error('Unexpected optimum or invalid witness');
      results.push({a,b,holes:targets.length,witnesses:cs.length,min:k,
        masks:sol.map(c => [c.d,mod(a*c.d+b*c.j)]),fail,nodes:nodes-n});
      found = true; break;
    }
    fail.push([k,nodes-n]);
  }
  if (!found) throw new Error('No cover found');
}
console.log(JSON.stringify(results,null,2));
