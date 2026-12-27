"""Separate depth-five oracle for rank two in characteristic two.

Oracle arithmetic uses x + y*pi with x modulo u^3 and y modulo u^2.
Only the comparison step loads the rational-function implementation.
"""
from itertools import product
from pathlib import Path
from runpy import run_path

def pm(a,b):
    return (a*(b&1)) ^ ((a<<1)*((b>>1)&1)) ^ ((a<<2)*((b>>2)&1))

def times(a,b):
    x,y=a&7,a>>3
    r,s=b&7,b>>3
    # pi^2 = u + u*pi
    z=pm(y,s)<<1
    return ((pm(x,r)^z)&7) | (((pm(x,s)^pm(y,r)^z)&3)<<3)

T=[[times(a,b) for b in range(32)] for a in range(32)]
B=[a^((a>>3)<<1) for a in range(32)]
for a,b in product(range(32),repeat=2):
    assert B[B[a]]==a and T[B[a]][B[b]]==B[T[a][b]]
assert T[8][B[8]]==2 and T[8][8]==18 and T[8][4]==0

def models(one,U,p,q):
    # Each pair has identical global determinant and Smith factors by design.
    zero=one+one
    V=one+U
    def diag(a,b):
        return (a,zero,zero,b)
    def hyp(a):
        return (zero,a,a,zero)
    yield '0,4',diag(one,U**2*V),diag(V,U**2)
    yield '0,4 self',diag(one,U**2),diag(one,U**2)
    yield '2,4',diag(U,U**2*V),diag(U*V,U**2)
    yield '2,4 self',diag(U,U**2),diag(U,U**2)
    yield '4,4',diag(U**2,U**2),hyp(U**2)
    yield '4,4 self',hyp(U**2),hyp(U**2)
    yield '3,3',(zero,U*p,U*q,zero),(zero,U*p,U*q,U**2)
    yield '3,3 self',(zero,U*p,U*q,zero),(zero,U*p,U*q,zero)
    yield '3,3 anisotropic',(U**2,U*p,U*q,U**2),(U**2,U*p,U*q,U**2)
    yield '2,4 nonadapted',diag(U,U**2),(U,U*p,U*q,zero)
    yield '0,4 nonadapted',diag(one,U**2),(one,U,U,zero)

class Ring(int):
    def __add__(self,b):return Ring(int(self)^int(b))
    def __mul__(self,b):return Ring(T[self][b])
    def __pow__(self,n):
        assert n==2
        return self*self

def oracle(H,G,R,prec=5):
    # R is row major. All 256 lifts of each column are eligible.
    mask={5:31,4:27}[prec]
    def pair(x,y):
        return T[B[x[0]]][T[G[0]][y[0]]^T[G[1]][y[1]]] ^ T[B[x[1]]][T[G[2]][y[0]]^T[G[3]][y[1]]]
    def columns(i):
        return [x for x in product(range(R[i],32,2),range(R[i+2],32,2)) if ((pair(x,x)^H[3*i])&mask)==0]
    a,b=columns(0),columns(1)
    return any(((pair(x,y)^H[1])&mask)==0 for x in a for y in b)

def run():
    residues=[r for r in product(range(2),repeat=4) if r[0]*r[3]!=r[1]*r[2]]
    tests=[]
    for label,h,g in models(*map(Ring,[1,2,8,B[8]])):
        ok=[r for r in residues if oracle(h,g,r)]
        if label in ('3,3','4,4'):
            assert all(oracle(h,g,r,4) for r in residues)
            assert not any(r[1]==0 for r in ok) if label=='3,3' else not ok
        tests.append((label,ok))
    impl=run_path(str(Path(__file__).with_name('decide.py')))
    K,U,p,bar,decide=[impl[k] for k in ('K','u','pi','bar','decide')]
    def matrix(a):
        return [list(a[:2]),list(a[2:])]
    for (label,ok),(name,h,g) in zip(tests,models(K.one,U,p,bar(p)),strict=True):
        assert label==name
        for r in residues:
            actual=decide(matrix(h),matrix(g),allowed=lambda m:m==matrix(r))
            assert actual==(matrix(r) if r in ok else None),(label,r,ok,actual)
        print(label,len(ok),'of',len(residues),'lift')
    print(len(tests)*len(residues),'comparisons,',sum(len(x) for _,x in tests),'positive, no discrepancy')

if __name__=='__main__':
    run()
