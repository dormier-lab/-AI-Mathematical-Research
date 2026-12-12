"""One-exception wall test on the 46-cylinder. Python 3, assertions required."""
P=46
T={(0,0)} | {(u,v) for u in range(-3,4) for v in range(-3,4) if abs(u)+abs(v)==3}
F={o:{(x+j*(o=='H'),y+j*(o=='V')) for x,y in T for j in range(1 if o=='S' else 4)} for o in 'VHS'}
assert [len(F[o]) for o in 'VHS']==[46,46,13]

def check(tail,g,budget,allow_single):
    # Recenter the deepest missing standard anchor at (0,0).
    # All charges restricted to x>=-g; all covering obligations here
    # are in -g<=x<=L. Bits use actual x and periodic y only.
    L=max(i for i,j in F[tail])
    slope=13 if tail=='V' else -7
    def footprint(o,d,j):
        return sum(1 << (P*(d+a+g)+(j+b)%P) for a,b in F[o] if d+a>=-g)
    full=(1<<(P*(g+L+1)))-1
    deep=0
    for i in range(1,L+13):
        B=footprint(tail,i,slope*i)
        assert not deep&B
        deep|=B
    assert not footprint(tail,0,0)&deep
    initial=full&~deep
    choices=[[] for _ in range(full.bit_length())]
    placements=0
    # A missing V plus a singleton next to a V shifted by one can be
    # repartitioned. Forbid only the two specific pairs in the proof.
    flags={('V',0,1):1,('V',0,45):2,('S',0,0):4,('S',0,3):8} if allow_single else {}
    for o in ('VHS' if allow_single else 'VH'):
        for d in range(-g-6,L+4):
            for j in range(P):
                if o==tail and d>=0 and j==slope*d%P:continue
                B=footprint(o,d,j)
                hits=B&initial
                if not hits:continue
                placements+=1
                item=(B,int(o=='S'),flags.get((o,d,j),0))
                while hits:
                    i=hits.bit_length()-1
                    choices[i].append(item)
                    hits^=1<<i
    nodes=branches=0
    def search(holes,seen,room,singles,flag):
        nonlocal nodes,branches
        nodes+=1
        if not holes:return True
        for B,s,mark in choices[holes.bit_length()-1]:
            branches+=1
            if s>singles:continue
            bits=flag|mark
            if bits&5==5 or bits&10==10:continue
            rem=room-(B&seen).bit_count()
            if rem>=0 and search(holes&~B,seen|B,rem,singles-s,bits):return True
        return False
    assert not search(initial,deep,budget,int(allow_single),0)
    print(tail,'g',g,'budget',budget,'single',int(allow_single),
          'targets',initial.bit_count(),'placements',placements,
          'nodes',nodes,'branches',branches,'NO COVER')

check('V',9,22,True)
check('V',22,45,False)
check('H',13,22,False)
print('PASS')
