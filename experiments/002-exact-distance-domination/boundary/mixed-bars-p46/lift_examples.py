"""Sharp finite-front obstacles, not half-plane constructions."""
from collections import Counter

offsets = {(0, 0)} | {(u, v) for u in range(-3,4) for v in range(-3,4)
                      if abs(u)+abs(v)==3}
assert len(offsets)==13

def verify(h, p, num, den, anchors, missing):
    assert 46*den % p == 0
    cells, hits = set(), Counter()
    for x, y in anchors:
        centers = {(x,(y+a)%p) for a in range(4)}
        assert x>=0 and len(centers)==4 and cells.isdisjoint(centers)
        cells.update(centers)
        union = {(u+dx,(v+dy)%p) for u,v in centers for dx,dy in offsets}
        assert len(union)==46
        hits.update(union)
    assert all(hits[x,y] for x in range(h+1) for y in range(p))
    assert {y for y in range(p) if not hits[h+1,y]}==set(missing)
    ext = sum(k for (x,y),k in hits.items() if x<0)
    extra = sum(k-1 for (x,y),k in hits.items() if x>=0)
    assert all(k==1 for (x,y),k in hits.items() if x>=h)
    assert den*7*(ext+extra)==(9*den+num)*p
    print('H',h,'period',p,'V bars',len(anchors),'centers',len(cells),
          'exterior',ext,'repeats',extra,'W',ext+extra,'lift',46*den,
          'first holes',[(h+1,y) for y in missing])

verify(9,26,51,13,[(0,13),(6,13),(3,20),(10,19),(7,0),(0,1),(3,6),(10,7)],
       (14,15))
verify(12,52,109,26,[(0,51),(7,0),(14,1),(3,6),(10,7),(0,13),(6,13),
                     (13,14),(3,20),(9,20),(0,27),(6,27),(13,26),(10,33),
                     (3,34),(7,40),(0,41),(14,39),(11,46),(4,47)],
       (21,22))
