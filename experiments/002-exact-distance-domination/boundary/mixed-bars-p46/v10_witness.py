"""Verify the explicit parallel-tail width-three witness. No solver."""
P = 46
T = {(0,0)} | {(u,v) for u in range(-3,4) for v in range(-3,4)
               if abs(u)+abs(v)==3}
anchors = [(0,0),(1,13),(1,19),(1,33),(2,26)]
anchors += [(d,13*d%P) for d in range(3,10)]
singles = {(2,8),(2,9)}
groups = [{(d,(y+i)%P) for i in range(4)} for d,y in anchors]
D = set.union(singles,*groups)
assert len(D)==2+4*len(groups)
C = {(d+x,(y+w)%P) for d,y in D for x,w in T}
assert all((d,y) in C for d in range(6) for y in range(P))
assert {(d,y) for d,y in D if d>=3} == {
    (d,(13*d+i)%P) for d in range(3,10) for i in range(4)}
K = sum(d<3 for d,y in D)
assert K==22
print('PASS: V width 3, 5 near bars, 2 singletons, K=22, excess=10.')
