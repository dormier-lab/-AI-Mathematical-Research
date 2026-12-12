#!/usr/bin/env python3
"""UNVERIFIED candidate refinement. Integer checker for 22 <= m,n <= 30.

Uses the finite stability bound L <= 3(G-B) and an additional edge
inequality suggested by the independent literature route.

For a side indexed x=0,...,s-1 let A_j(x)=1_D(x,j), k_t the number
of closed footprints containing (t,0) on its extended line, and
E_t=k_t-1_{0<=t<s}.  Then
  A_2(x) <= A_1(x)+A_4(x)+E_{x-1}+E_{x+1}.
Indeed, if (x,2) is selected but (x,1),(x,4) are not, a witness for
(x,1) lies at offsets (+-2,0), (+-3,1), (+-2,2), (+-1,3) relative
to (x,0). Each overlaps (x,2)'s footprint at (x-1,0) or (x+1,0).
Multiply this inequality by lambda(x)>=0 and rearrange, summing over
all sides, to obtain sum_{D} q >= bonus as defined below.

The local test is sum_{C_P in R} f + sum_{u in P} q(u)
 <= 40 |C_P| + 180 B_P for every singleton or straight four-bar P.
Therefore 40N+406(m+n)-716 <= 460M+60L+180B <=40N+200G,
so G >= (203/100)(m+n)-179/50. Same reduction to 30 as before:
f depends only on depths below 10, q on depths below 10 since
lambda is constant at depth >=6 and its shifts have size <=4.
"""
from itertools import product

S = {(x,y) for x,y in product(range(-3,4),repeat=2) if abs(x)+abs(y) in (0,3)}
boxes = [[(0,0)], [(i,0) for i in range(4)], [(0,i) for i in range(4)]]
shapes = [({(x+a,y+b) for a,b in box for x,y in S},box) for box in boxes]
p = [120,0,0,0,0,4,30,122,23,0]
A = 152
L = [0,75,0,0,151,152]
matrix = [
 [584,289,22,0,252,99,129,113,100,120],
 [289,102,80,0,0,0,0,15,0,0],
 [22,80,0,0,0,0,0,0,0,0],
 [0,0,0,0,0,0,0,0,0,0],
 [252,0,0,0,0,0,0,0,0,0],
 [99,0,0,0,0,0,26,15,0,0],
 [129,0,0,0,0,26,25,77,0,0],
 [113,15,0,0,0,15,77,170,75,97],
 [100,0,0,0,0,0,0,75,8,15],
 [120,0,0,0,0,0,0,97,15,0],
]

def check(m,n):
 def f(i,j):
  i,j=sorted([min(i,m-1-i),min(j,n-1-j)])
  if j<10:return matrix[i][j]
  return p[i] if i<10 else 40
 def edge(t,w):
  d=min(t,w-1-t)
  if d<0:return 0
  return L[d] if d<6 else A
 def subsidy(x,d,w):
  if d>4:return 0
  return sum(edge(x+dx+o,w)for dx,dy in S if dy==-d for o in [-1,1])+((d in [1,4])-(d==2))*edge(x,w)
 w={(i,j):f(i,j)for i,j in product(range(m),range(n))}
 q={(i,j):subsidy(i,j,m)+subsidy(i,n-1-j,m)+subsidy(j,i,n)+subsidy(j,m-1-i,n) for i,j in w}
 bonus=sum(2*sum(edge(x,t)*((x>0)+(x<t-1))for x in range(t))for t in [m,n])
 assert sum(w.values())+bonus==40*m*n+406*(m+n)-716,(m,n,sum(w.values())+bonus-40*m*n-406*(m+n))
 for tile,box in shapes:
  if len(box)==3:continue
  for i,j in product(range(m-max(x for x,y in box)),range(n-max(y for x,y in box))):
   cost=sum(w.get((i+x,j+y),0)for x,y in tile)+sum(q[(i+x,j+y)]for x,y in box)
   b=sum((i+x+s,j+y+t) not in w for x,y in S for s,t in box)
   cap=40*len(tile)+180*b
   assert cost<=cap,(m,n,i,j,cost,cap)
for m,n in product(range(22,31),repeat=2):check(m,n)
print("PASS: 81 rectangles, both dimensions in [22,30], all placements.")
