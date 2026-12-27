"""Exact shadows of norm-one units via coboundaries in F2[[q]][pi], pi²=q+q^r*pi.

This enumerates reductions of actual norm-one elements. It does not equate the
finite norm kernel with the reduction of the true unitary group.
"""
from itertools import product

m=6
mask=(1<<m)-1

def poly(a,b):
    c=0
    while a:
        if a&1: c^=b
        a>>=1
        b<<=1
    return c&mask

def val(z):
    if z==0: return m
    return (z&-z).bit_length()-1

def depth(z): return min(2*val(z[0]^1),2*val(z[1])+1)
for r in (1,2,3,4):
    def mul(x,y):
        a,b=x
        c,d=y
        bd=poly(b,d)
        return (poly(a,c)^((bd<<1)&mask),poly(a,d)^poly(b,c)^((bd<<r)&mask))
    def bar(x):
        a,b=x
        return (a^((b<<r)&mask),b)
    def quotient(x):
        norm=mul(x,bar(x))
        assert norm[1]==0 and norm[0]&1
        # Inverse in B/(q^6) by exactly solving six binary digits
        inv=1
        for j in range(1,m): inv ^= poly(norm[0],inv)&(1<<j)
        z=mul(mul(x,x),(inv,0))
        assert mul(z,bar(z))==(1,0)
        return z
    odd=(1,1<<(r-1))
    assert depth(odd)==2*r-1 and mul(odd,bar(odd))==(1,0)
    us=[(depth(x),quotient(x)) for x in product(range(1,1<<m,2),range(1<<m))]
    images={y for _,y in us}
    full=images|{mul(y,odd) for y in images}
    for n in range(1,2*m+1):
        exact={z for z in full if depth(z)>=min(2*m,n+2*r-1)}
        deeper={y for a,y in us if a>=n}
        assert deeper==exact,(r,n)
    print('delta',2*r,'units',len(us),'image',len(images),'full',len(full),'levels',sorted({depth(z) for z in full if z!=(1,0)}),'PASS n=1..12')
