"""Exterior-tariff certificate, 9 physical rows by 14 columns. No search cache."""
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
scale=7
prices={
    ('V',0): [30, 46, 50, 61, 66, 71, 82, 86, 102, 132, 104, 104, 104, 132, 102, 86, 82, 71, 66, 61, 50, 46, 30],
    ('V',1): [72, 26, 15, 22, 44, 33, 45, 33, 94, 51, 38, 35, 38, 50, 94, 33, 45, 33, 44, 22, 15, 26, 72],
    ('V',2): [8, 0, 3, 40, 13, 8, 38, 35, 16, 14, 16, 10, 16, 14, 16, 35, 38, 8, 13, 40, 3, 0, 8],
    ('H',0): [19, 52, 19, 38, 24, 54, 55, 38, 67, 75, 75, 67, 38, 55, 54, 24, 38, 19, 52, 19],
    ('H',1): [3, 1, 13, 35, 21, 18, 21, 26, 23, 35, 35, 23, 26, 21, 18, 21, 35, 13, 1, 3],
    ('H',2): [3, 0, 0, 9, 14, 2, 9, 3, 4, 5, 5, 4, 3, 9, 2, 14, 9, 0, 0, 3],
    ('S',0): [30, 27, 11, 24, 15, 13, 53, 16, 33, 23, 23, 33, 16, 53, 13, 15, 24, 11, 27, 30],
    ('S',1): [26, 21, 37, 8, 13, 10, 7, 8, 8, 9, 9, 8, 8, 7, 10, 13, 8, 37, 21, 26],
    ('S',2): [6, 12, 10, 3, 3, 2, 2, 3, 4, 5, 5, 4, 3, 2, 2, 2, 2, 10, 12, 6],
}
choices=[[] for q in order]
placements=0
def tariff(o,d,j):
    if d>2:return 0
    return prices[o,d][j+(6 if o=='V' else 3)]
for o in 'VHS':
    js=range(-6 if o=='V' else -3,P+3)
    for d in range(H+3):
        e=sum(d+u<0 for u,v in F[o])
        if d<3:
            assert len(prices[o,d])==len(js)
            assert all(type(z)==int and z>=0 for z in prices[o,d])
        C=sum(tariff(o,d,j) for j in js)
        assert C==scale*P*e
        if d<3:print(o,d,'outside',e,'roles',len(js),'total',C)
        for j in js:
            M,_=offer(o,d,j)
            c=tariff(o,d,j)
            if M:placements+=1
            for i,q in enumerate(order):
                if M&bit[q]:
                    choices[i].append((M,c,(o,d,j)))
for v in choices:v.sort(key=lambda t:(t[1],-t[0].bit_count()))
nodes=branches=0
path=[]
def search(holes,room):
    global nodes,branches
    nodes+=1
    if not holes:return True
    i=(holes&-holes).bit_length()-1
    for M,c,q in choices[i]:
        if c>room:break
        branches+=1
        left=room-c-scale*(M&~holes).bit_count()
        if left<0:continue
        path.append(q)
        if search(holes&~M,left):return True
        path.pop()
    return False
assert not search(full,131)
print('targets',len(order),'placements',placements,'cap 131 nodes',nodes,'branches',branches,'NO COVER')
assert search(full,132)
print('witness',*path)
seen=total=0
for q in path:
    M,_=offer(*q)
    seen|=M
    total+=tariff(*q)+scale*M.bit_count()
assert seen==full and total-scale*H*P==132
print('local tariff optimum',total-scale*H*P,'at 46 lower bound',(132*46+scale*P-1)//(scale*P))
print('PASS')
