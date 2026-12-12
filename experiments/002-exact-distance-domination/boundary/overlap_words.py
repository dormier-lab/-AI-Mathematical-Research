"""Shortfall of 13 overlapping twelve-column prices.
Run python3 -B overlap_words.py. No solver or external input.
See overlap_words.md for the proof, pricing and finite-to-global step.
"""
from collections import Counter
from fractions import Fraction
from adjacent_windows import L, UNIT, CAP, VISIBLE, require, cover, low_blocks
from depth5_adjacent import check_reserve

K = 13
require(L==12 and CAP==256*UNIT)


def low_words(G,low):
    words = {}
    counts = Counter()
    for initial,ids in low:
        D = set().union(*(G[i].P for i in ids))
        C = set().union(*(G[i].C for i in ids))
        singles = {G[i].x for i in ids if len(G[i].P)==1 and G[i].d==0}
        # A run of three cannot be an entire component of "singleton" groups.
        if any({x+1,x+2}<=singles and
               {(x-1,0),(x+3,0),(x,1),(x+1,1),(x+2,1)}<=VISIBLE-D
               for x in singles):
            counts['closed triple']+=1
            continue
        # The same compulsory centers earning 111 in the old lower price.
        D4 = {(x,4) for x in range(1,L-1) if (x,1) not in C}
        # No d2 hit from known centers plus D4? One further non-top
        # center in layer 4 or 5 is needed (one charge for the window).
        remaining = {(x,2) for x in range(2,L-2)} - C - cover(D4)
        price = initial + 72*UNIT*bool(remaining)
        if price>=CAP:
            counts['extra charge']+=1
            continue
        w = [None]*L
        for i in ids:
            g = G[i]
            for j in range(L):
                if (g.mask>>j)&1:
                    require(w[j] is None,'unhandled repeated column',ids)
                    w[j]=(len(g.P),g.horizontal,g.d,g.x-j)
        require(None not in w)
        w=tuple(w)
        words[w] = max(words.get(w,0),CAP-price)
        counts['retained']+=1
    print('local refinement',sorted(counts.items()),'words',len(words))
    return words


def shortfall(words):
    # At start i, record the largest total deficit of a compatible
    # increasing chain of low words whose last one is w.
    W=list(words)
    gain=[words[w] for w in W]
    dp=[]
    for i in range(K):
        before=[0]*len(W)
        for t in range(i):
            d=i-t
            # Consecutive low occurrences separated by d share L-d labels.
            # For d==L the common string is empty and no equality is needed.
            require(1<=d<=L)
            maxima={}
            for w,v in zip(W,dp[t]):
                suffix=w[d:]
                maxima[suffix]=max(maxima.get(suffix,0),v)
            for k,w in enumerate(W):
                prefix=w[:L-d]
                before[k]=max(before[k],maxima.get(prefix,0))
        dp.append([a+b for a,b in zip(before,gain)])
    M=max(max(row) for row in dp)
    print('maximum deficits ending at successive starts:',
          [str(Fraction(max(row),UNIT)) for row in dp])
    require(3*M==832*UNIT,M)
    return M


def relaxed_example(words,M):
    # Period-13 type B front: d0 triple at 0..2; d3 four-bar at 6..9.
    # This tests the WORD RELAXATION ONLY. It does not assert an extension.
    def label(j):
        if 6<=j%13<=9:
            return (4,True,3,6-j%13)
        return (3,True,0,3-(j+3)%13)
    deficit=[words.get(tuple(label(x+i) for i in range(L)),0) for x in range(K)]
    print('type B deficits over the 13 starts:',
          [str(Fraction(z,UNIT)) for z in deficit])
    require(sum(deficit)==M)


def main(G,low):
    check_reserve()
    words=low_words(G,low)
    M=shortfall(words)
    relaxed_example(words,M)
    bound=Fraction(K*CAP-M,UNIT)
    print('sum of 13 windows >=',bound,'per column >=',bound/(K*L))
    print('square coefficient',4*(68+bound/(K*L))/48)
    print('PASS')


if __name__ == '__main__':
    main(*low_blocks())

