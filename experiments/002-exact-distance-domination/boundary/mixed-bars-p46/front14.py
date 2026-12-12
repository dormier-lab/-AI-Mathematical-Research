"""Nine physical side rows, fourteen consecutive columns. No search cache."""
P=14
H=9
T={(0,0)}|{(u,v) for u in range(-3,4) for v in range(-3,4) if abs(u)+abs(v)==3}
F={o:{(u+h*(o=='H'),v+h*(o=='V')) for h in range(1 if o=='S' else 4) for u,v in T}
   for o in 'VHS'}
assert [len(F[o]) for o in 'VHS']==[46,46,13]
order=sorted(((x,y) for x in range(H) for y in range(P)),key=lambda a:(a[0],abs(2*a[1]-P+1)))
bit={q:1<<i for i,q in enumerate(order)}
full=(1<<(P*H))-1
def offer(o,d,j):
    Z={(d+u,j+v) for u,v in F[o] if d+u<H and 0<=j+v<P}
    return sum(bit.get(q,0) for q in Z),sum(x<0 for x,y in Z)
choices=[[] for q in order]
placements=0
for o in 'VHS':
    for d in range(H+3):
        for j in range(-6,P+3):
            M,C=offer(o,d,j)
            if M:placements+=1
            for i,q in enumerate(order):
                if M&bit[q]:
                    choices[i].append((M,C))
nodes=branches=0
def search(holes,room):
    global nodes,branches
    nodes+=1
    if not holes:return True
    i=(holes&-holes).bit_length()-1
    for M,C in choices[i]:
        branches+=1
        left=room-C-(M&~holes).bit_count()
        if left>=0 and search(holes&~M,left):return True
    return False
assert not search(full,16)
print('targets',len(order),'placements',placements,'cap 16 nodes',nodes,'branches',branches,'NO COVER')
example=[('V',1,3),('H',2,10),('V',0,15),('V',0,-6),('S',4,-1),('S',5,-1),
         ('V',4,-6),('V',8,3),('V',5,-6),('V',8,14)]
seen=total=0
for q in example:
    M,C=offer(*q)
    seen|=M
    total+=C+M.bit_count()
assert seen==full and total-H*P==17
print('unconstrained local optimum',total-H*P,'at 46 lower bound',(17*46+P-1)//P)
print('PASS')
