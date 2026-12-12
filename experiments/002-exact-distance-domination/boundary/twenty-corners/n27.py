"""Direct replacement for the only exception to the 90 bound.
Use with twenty.py; verification uses Python 3 standard library only.
"""
# Two independent discovery methods. Bit 27*x+y means a selected center.
TABU = 0x2040800408104081020810204122000820000000000000081040010208106041020c182041000008200000000000000810400102081020410204082040000008000000002000020410404082081810492300080040010000380060
LOCAL_MILP = 0x2001e00400000084000010b801e01000000000000000780f800000000000001e000000001f000000078000000007800000000000000801e000200001f4000000b8000000007800000000000000011e005e20000804000800801c00
if not __debug__:
    raise RuntimeError("Enable assertions")
for name,m in [("weighted search",TABU),("local repair",LOCAL_MILP)]:
    assert 0<=m<1<<729
    D={(x,y) for x in range(27) for y in range(27) if m>>(27*x+y)&1}
    assert len(D)==82
    assert all((x,y) in D or any(abs(x-i)+abs(y-j)==3 for i,j in D)
               for x in range(27) for y in range(27))
    assert 2*27**2+20*27-23*len(D)==112
    print(name+": n=27 centers=82 margin=112")

