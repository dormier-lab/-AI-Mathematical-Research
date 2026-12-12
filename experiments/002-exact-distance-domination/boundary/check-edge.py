"""Independent check of the five-column edge charge; Python 3, no imports from the proof."""
from collections import Counter
from itertools import product
from fractions import Fraction


def d(a, b):
    return abs(a[0]-b[0])+abs(a[1]-b[1])


def hits(a, b):
    return d(a,b) in (0,3)


def neighbors(a):
    x,y = a
    return {(x-1,y),(x+1,y),(x,y-1),(x,y+1)}


def targets(a):
    x,y = a
    return {(i,j) for i in range(x-3,x+4) for j in range(y-3,y+4)
            if hits((i,j),a)}


def credits(a, centers):
    return sum(t[1]<0 or any(c!=a and hits(t,c) for c in centers)
               for t in targets(a))


def witnesses(q):
    return {t for t in targets(q)-{q} if t[1]>=0}


origin=(0,0)
single=[credits(origin,{origin,c}) for q in neighbors(origin)
        if q[1]>=0 for c in witnesses(q)]
diag=[credits(origin,{origin,c}) for c in [(-1,1),(1,1)]]
assert min(single)>=6 and min(diag)>=9
print('depth zero: witness cases/minimum, diagonal cases/minimum:',
      len(single),min(single),len(diag),min(diag))

# Recompute the published endpoint test from the missing neighbors,
# rather than from the displacement list.
a=(0,2)
forced={a,(-1,2),(3,2)}
choices=[witnesses(q)-{(-2,2)} for q in neighbors(a)-forced]
hist=Counter(credits(a,forced | set(w)) for w in product(*choices))
assert min(hist)>=6 and sum(hist.values())==880
print('endpoint from neighbor spheres:',sorted(hist.items()))

# Every center covering a target in the unmarked window is part of
# one of the chosen A or B groups. Other centers may be arbitrary.
window={(x,0) for x in range(-2,3)}
visible=set().union(*(targets(t) for t in window))
options=[{(x,2)} for x in range(-3,4)]+[
         {(x+i,3) for i in range(4)} for x in range(-5,3)]
foot=[set().union(*(targets(c) for c in group)) & window
      for group in options]
assert all(foot)

def covers(needs, chosen):
    if not needs:
        yield [options[i] for i in chosen]
        return
    first=min(needs)
    for i,subset in enumerate(foot):
        if first not in subset or not subset<=needs:
            continue
        if any((len(options[i])>1 or len(options[j])>1) and
               any(d(u,v)<=1 for u in options[i] for v in options[j])
               for j in chosen):
            continue
        yield from covers(needs-subset,chosen+[i])

def check_window(groups):
    selected=set().union(*groups)
    for bar in groups:
        if len(bar)==4 and sum(credits(c,selected) for c in bar)>=13:
            return 'nonpaying four-bar surplus'
    absent = visible-selected
    for a in selected:
        if a[1]!=2:
            continue
        # Find a pair with all their other neighbors excluded. Then
        # neither can be an isolated donor or make a bent payment.
        fixed=neighbors(a)&selected
        if len(fixed)!=1:
            continue
        b=next(iter(fixed))
        if not (neighbors(a)|neighbors(b))-{a,b}<=absent:
            continue
        choices=[witnesses(q)-absent for q in neighbors(a)-{b}]
        assert all(choices)
        if all(credits(a,selected|set(w))>=6 for w in product(*choices)):
            return 'nonpaying A surplus'
    raise AssertionError(groups)


windows=Counter(check_window(groups) for groups in covers(window,[]))
assert sum(windows.values())>0
print('all relaxed five-column covers:',sorted(windows.items()))

# Recover the table from absolute-coordinate group placements.
side=(152,0,0,0,0,0,32,25,10,9,16,16)
assert sum(side)-16*len(side)==68
rates=[]
for size in (1,3,4):
    for normal in range(1+(size>1)):
        line=[]
        for depth in range(4):
            group={(i*(1-normal),depth+i*normal) for i in range(size)}
            cnt=Counter(t for c in group for t in targets(c))
            outside=sum(k for (x,y),k in cnt.items() if y<0)
            if size==1:
                g=(3,2,2,1)[depth]
            elif size==3:
                g=((10,7,4,1),(8,3,1,1))[normal][depth]
            else:
                g=sum(k==1 for (x,y),k in cnt.items() if y<0)
            slack=184*size+40*(outside+g)-sum(side[y] for x,y in cnt if y>=0)
            length=len({j for x,y in cnt if y==0 for j in range(x-2,x+3)})
            cheap=(size==1 and depth==2) or (size==4 and not normal and depth==3)
            assert (slack==0)==cheap
            rates.append(Fraction(40 if cheap else slack,length))
            line.append((slack,length))
        print('size and normal:',size,normal,line)
assert min(rates+[Fraction(side[0],5)])==Fraction(48,11)
square=4*(68+min(rates))/48
assert square==Fraction(199,33)
print('minimum rate and square coefficient:',min(rates),square)
print('PASS')

