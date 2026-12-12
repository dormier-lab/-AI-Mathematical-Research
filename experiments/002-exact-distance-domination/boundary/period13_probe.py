"""A period-13 low-price front, not a half-plane solution. Python 3."""
from itertools import product
from fractions import Fraction


def shape(t):
    front = {(x,0) for x in (0,1,2)}
    if t=='A':
        front |= {(7,2),(8,2)}
    elif t=='B':
        front |= {(x,3) for x in (6,7,8,9)}
    else:
        raise ValueError(t)
    return front


def hits(site, D):
    x,y = site
    return any(abs(x-i)+abs(y-j) in (0,3) for i,j in D)


def check():
    for left,mid,right in product('AB',repeat=3):
        F = {(x+13*k,d) for k,t in zip((-1,0,1),(left,mid,right))
             for x,d in shape(t)}
        gaps = [x for x in range(13) if not hits((x,1),F)]
        need = [1,7,8] if mid=='A' else [1]
        if gaps!=need:
            raise ValueError(left,mid,right,gaps)
        D = F|{(x+13*k,4) for k,t in zip((-1,0,1),(left,mid,right))
               for x in ([1,7,8] if t=='A' else [1])}
        holes = [[x for x in range(13) if not hits((x,y),D)] for y in range(5)]
        M = sum(0<=x<13 for x,d in D)
        if any(holes[:3]) or M!=8 or (mid=='B' and holes[3]):
            raise ValueError(left,mid,right,holes,M)
        print(left+mid+right, 'forced',gaps,'selected',M,'uncovered at depths 0..4',holes)
    # CHARGE values for the exact five-layer front; modifications in layers
    # zero through four are not allowed in this particular comparison.
    for t,b in [('A',3),('B',1)]:
        print(t,'five-layer count',8,'threshold',Fraction(30*13,46),
              'mandatory edge charge per 13 columns >=',184+111*b)
    print('PASS: front only; no infinite extension asserted')


if __name__ == '__main__':
    check()

