"""Check images of actual norm-one units as jets over F_2, not approximate norm kernels."""
from math import ceil, log2

def mul(a,b):
    z=0
    while b:
        if b & 1: z^=a
        b>>=1
        a<<=1
    return z & MASK

def power(a,n):
    r=1
    while n:
        if n & 1: r=mul(r,a)
        a=mul(a,a)
        n>>=1
    return r

def inverse(a):
    assert a&1
    return power(a,2**ceil(log2(m))-1)

def bar(a):
    return sum_xor(powers[i] for i in range(m) if a>>i & 1)

def sum_xor(seq):
    v=0
    for a in seq:v^=a
    return v

print("m |U1/Um| |<t>| obstruction-index")
for m in range(1,15):
    MASK=(1<<m)-1
    t=3&MASK
    pibar=mul(2,inverse(t))
    powers=[power(pibar,i) for i in range(m)]
    units={mul(w,inverse(bar(w))) for w in range(1,1<<m,2)}
    # Hilbert 90: arbitrary E* is a unit times a power of pi, and pi/bar pi=t
    full=units|{mul(t,z) for z in units}
    T={power(t,i) for i in range(2*m)}
    assert T<=full
    assert all(mul(z,bar(z))==1 for z in full)
    assert len(full)==2**(int(m>1)+(m-1)//2)
    assert len(T)==2**ceil(log2(m))
    assert len(full)//len(T)==2**(int(m>1)+(m-1)//2-ceil(log2(m)))
    print(m,len(full),len(T),len(full)//len(T))
    if m>=7:
        w=33&MASK
        z=mul(w,inverse(bar(w)))
        assert z&127==65 and z not in T
