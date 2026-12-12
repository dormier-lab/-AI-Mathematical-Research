"""Direct checks of periodic and localized side near-witnesses; no solver."""
from collections import Counter
import sys
if not __debug__:
    raise RuntimeError("Enable assertions")
T={(0,0)}|{(u,v) for u in range(-3,4) for v in range(-3,4) if abs(u)+abs(v)==3}
S={0,7,14,21}
EXTRA={1:[{2,8,9,15},{3,9,10,16},{12,19},set()],
       7:[{13,15,22,23,32,39},{32,37,39},set(),{28}]}
WITNESS={
    # Entries are j mod 46, by depth 0,1,2. NOT residues of ad+bj.
    1: [{0,1,2,3}, {13,14,15,16,19,20,21,22,33,34,35,36},
        {8,9,26,27,28,29}],
    7: [{0,13,14,15,21,22,23,39}, {0,6,7,14,25,30,31,32,33,39},
        {0,6,7,39}]
}


def bulk(a,x,y):
    return x>=0 and (a*x+(8-a)*y)%46 in S

def start(a,x,y,style):
    if x<0:return False
    if style==1 and x<3:return y%46 in WITNESS[a][x]
    return bulk(a,x,y) or style==0 and x<4 and (a*x+(8-a)*y)%46 in EXTRA[a][x]

def replay(row):
    a,w,l,loop,j0,style,k,record,depth,changed,hx,hy,*sites=map(int,row.split())
    p=l if loop else 138
    assert p%46==0 and (loop or l+6<=p)
    assert a in (1,7) and w>=4 and 0<=style<=1
    assert len(set(sites))==len(sites)<=k and all(0<=z<w*l for z in sites)
    initial={(x,y) for x in range(w) for y in range(p) if start(a,x,y,style)}
    D={(x,y) for x,y in initial if (y-j0)%p>=l}
    D.update((z//l,(j0+z%l)%p) for z in sites)
    assert len(initial)==(4*w+10)*(p//46)
    assert len(D)<=len(initial)-1
    assert len(initial-D)==changed and max(x for x,y in initial-D)==depth
    # From depth w+3 on, the entire footprint lies in the pure tail.
    assert all(any((r+a*u+(8-a)*v)%46 in S for u,v in T) for r in range(46))
    def selected(x,y):return (x,y%p) in D if x<w else bulk(a,x,y)
    holes={(x,y) for x in range(w+3) for y in range(p)
           if not any(selected(x+u,y+v) for u,v in T)}
    assert len(holes)==record
    assert not holes or (hx,(hy+j0)%p) in holes
    return (a,w,l,loop,j0,style,p,initial,D,holes)

def check_blocked(job):
    a,w,l,loop,j0,style,mark,hook=job
    p=l if loop else 138
    assert mark<0
    z=-mark-1
    def select(x,y):
        if x<0:return False
        j=(y-j0)%p
        if x<w and j<l:return x*l+j!=z
        return start(a,x,y,style)
    assert any(not any(select(x+u,y+v) for u,v in T)
               for x in range(w+3) for y in range(p))

def main(path):
    counts=Counter();q=Counter();removed={1:-1,7:-1};added={1:-1,7:-1}
    blocked=0
    with open(path[:-4]+".in") as src:
        jobs=[list(map(int,line.split())) for line in src]
    with open(path) as src:
        lines=src.readlines()
    assert len(lines)==len(jobs)
    for i,(job,row) in enumerate(zip(jobs,lines),1):
            if row.strip()=="blocked":
                check_blocked(job)
                blocked+=1
                continue
            a,w,l,loop,j0,style,p,old,D,holes=replay(row)
            assert job[:6]==[a,w,l,loop,j0,style]
            for z in job[6:]:
                if not z:continue
                h=abs(z)-1
                assert ((h//l,(h%l+j0)%p) in D)==(z>0)
            counts[a,len(holes)]+=1
            if len(holes)==1:
                x,y=next(iter(holes));q[a,x,y%46]+=1
                removed[a]=max(removed[a],max(x for x,y in old-D))
                added[a]=max(added[a],max((x for x,y in D-old),default=-1))
            if not holes:
                print("VALID",i,"p",p,"width",w,"size",len(D),sorted(D))
    print(path,"jobs",len(jobs),"blocked",blocked)
    print(path,"counts (orientation, holes)",sorted(counts.items()))
    print("lone holes (orientation,x,y mod 46)",sorted(q.items()))
    print("lone holes: deepest deletion",removed,"deepest addition",added)

if __name__=="__main__":
    for path in sys.argv[1:]:
        main(path)

