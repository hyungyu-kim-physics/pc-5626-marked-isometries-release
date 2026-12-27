"""Independent exact coboundary enumeration mod pi^m in F2[pi].
Every enumerated unit lifts to a unit, so w/bar(w) lifts to norm one.
The test uses the parametrization U1 = <t> U2, also proved in Section 2.
"""
from math import comb
for m in range(1,15):
    mask=(1<<m)-1
    def mul(a,b):
        c=0
        while b:
            if b&1:c^=a
            a<<=1
            b>>=1
        return c & mask
    def inv(a):
        assert a&1
        x=1
        for i in range(1,m):
            if mul(x,a)&(1<<i): x^=1<<i
        return x
    def bar(a):
        b=a&1
        for i in range(1,m):
            if a&(1<<i):
                b^=sum((comb(j-1,i-1)%2)<<j for j in range(i,m))
        return b
    u2={mul(w,inv(bar(w))) for w in range(1,mask+1,2)}
    tp={1}
    z=3&mask
    while z!=1:
        tp.add(z)
        z=mul(z,3)
    u1=u2|{mul(x,3) for x in u2}
    assert all(mul(x,bar(x))==1 for x in u1)
    assert tp<=u1
    expected=1<<((m>1)+(m-1)//2-(m-1).bit_length())
    assert len(u1)==expected*len(tp)
    print(m,len(u1),len(tp),expected)
