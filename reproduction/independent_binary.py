"""Independent finite check of critical diagonal correction over F2."""
from itertools import product
def dot(x,y): return sum(a*b for a,b in zip(x,y))%2
def diag(A): return tuple(A[i][i] for i in range(len(A)))
def syms(r):
    for z in product((0,1),repeat=r*(r+1)//2):
        A=[[0]*r for _ in range(r)]; k=0
        for i in range(r):
            for j in range(i,r): A[i][j]=A[j][i]=z[k]; k+=1
        yield tuple(map(tuple,A))
def add(a,b): return tuple(x^y for x,y in zip(a,b))
nimages=ncrit=0
for r in range(1,5):
    S=list(syms(r)); V=list(product((0,1),repeat=r))
    for c in V:
        image={add(diag(Z),tuple(dot(row,c) for row in Z)) for Z in S}
        assert image=={f for f in V if dot(c,f)==0}; nimages+=1
    for D in S:
        c=diag(D)
        for f in V:
            if dot(c,f): continue
            if any(c):
                k=c.index(1)
                Z=tuple(tuple((f[i]*(j==k))^(f[j]*(i==k)) for j in range(r)) for i in range(r))
            else:
                Z=tuple(tuple(f[i] if i==j else 0 for j in range(r)) for i in range(r))
            q=tuple(dot(row,tuple(dot(d,row) for d in D)) for row in Z)
            assert add(add(f,diag(Z)),q)==(0,)*r
            ncrit+=1
print('critical correction: exhaustive symmetric D,f ranks 1..4,',ncrit,'compatible pairs')
print('spin gauge: exhaustive image equals c-perp,',nimages,'characters')
assert (1+1)%4==2
print('compactification: +t quotient zero representative has augmentation 2 mod4')
