"""Exact characteristic-two tests. Integer bit i is the pi^i coefficient."""
from itertools import product
from functools import lru_cache
def xor(seq):
    z=0
    for v in seq:z^=v
    return z
def mul(a,b):
    s=0
    while b:
        if b&1:s^=a
        b>>=1
        a<<=1
    return s&mask
def power(a,n):
    z=1
    while n:
        if n&1:z=mul(z,a)
        a=mul(a,a);n>>=1
    return z
def inv(a):
    assert a&1
    return power(a,(1<<N.bit_length())-1)
def setup(n):
    global N,mask,bars,u
    N=n; mask=(1<<n)-1
    bars=[power(mul(2,inv(3)),i) for i in range(n)]
    bar.cache_clear()
    u=2^bar(2)
@lru_cache(None)
def bar(a):return xor(bars[i] for i in range(a.bit_length()) if a>>i&1)
def det(A):return mul(A[0],A[3])^mul(A[1],A[2])
def adj(A):a,b,c,d=A;return (d,b,c,a)
def star(A):a,b,c,d=A;return tuple(map(bar,(a,c,b,d)))
def mm(A,B):return tuple(mul(A[i],B[j])^mul(A[i+1],B[j+2]) for i in (0,2) for j in (0,1))
def gram(H,X):return mm(star(X),mm(H,X))
def sc(z,A):return tuple(mul(z,a) for a in A)
def add(A,B):return tuple(a^b for a,b in zip(A,B))
def val(A):return min([(x&-x).bit_length()-1 for x in A if x]+[N])
I=(1,0,0,1);J=(0,1,1,0)
setup(4)
# All binary Hermitian residues at depth 4 with genuinely fixed diagonal lifts.
forms=list(product((0,1,u,u^1),range(16),(0,1,u,u^1)))
forms=[(x,y,bar(y),z) for x,y,z in forms]
actions=[X for X in product(range(16),repeat=4) if det(X)&1]
print("depth, binary Gram orbits among truncations including singular")
for n in range(1,5):
    cut=lambda H:tuple(x&((1<<n)-1) for x in H)
    left=set(map(cut,forms));count=0
    while left:
        H=next(iter(left));left.difference_update(cut(gram(H,X)) for X in actions);count+=1
    print(n,count)
print("truncated kernel sizes and determinant sets (can include nonliftable jets)")
for H in (I,J,(0,2,bar(2),0),(1,0,0,u)):
    for n in range(4):
        S=[det(X) for X in actions if val(add(X,I))>=n and gram(H,X)==H]
        print(H,n,len(S),sorted(set(S)))
# Sharp lower examples
for b in range(1,6):
    setup(2*b+4)
    for A,B,k in [(sc(power(u,b),I),sc(power(u,b),J),2*b),
                  (sc(power(u,b),(0,2,bar(2),0)),sc(power(u,b),(0,2,bar(2),u)),2*b+2)]:
        assert val(add(A,B))==k and det(A)==det(B)
    # only the reduced valuations are used here; recompute determinants without truncating away their first terms
    setup(4*b+6)
    for A,B in [(I,J),((0,2,bar(2),0),(0,2,bar(2),u))]:
        assert det(sc(power(u,b),A))==det(sc(power(u,b),B))!=0
# Use scaled H=u^a H0 with unimodular H0 to avoid loss in division.
setup(96)
for a in (0,1,4,9):
    H0=(1,2,bar(2),1)
    k=a+3
    E=(1,3,bar(3),1^u)
    G0=add(H0,sc(power(u,k-a),E))
    depths=[]
    while 2*k<N:
        D=sc(inv(det(G0)),adj(G0))
        assert mm(G0,D)==I and D==star(D)
        Y=(mul(3,E[0]),mul(u,E[1]),0,mul(3,E[3]))
        assert add(star(Y),Y)==sc(u,E)
        P=add(I,sc(power(u,k-a-1),mm(D,Y)))
        assert det(P)&1 and val(add(I,P))>=4
        G0=gram(G0,P)
        E=mm(mm(star(Y),D),Y)
        k=2*k-a-2
        assert add(G0,H0)==sc(power(u,k-a),E)
        depths.append(val(sc(power(u,a),add(G0,H0))))
    print("Newton a",a,"observed pi depths capped at 96",depths)
# Exact character sums in Z[zeta_8] for rank-one states.
for h,s in product(range(2),range(5)):
    n=2**s
    pc=int.bit_count
    def invariant(st):
        c,m,w=st;vec=[0]*4
        for x,y,z in product(range(2),range(2),range(n)):
            k=(x*m+4*y*(c+x)+2*pc(z)-4*pc(z&w))%8
            vec[k%4]+=1 if k<4 else -1
        return c,0 if s else m%4,tuple(vec)
    todo=set(product(range(h,2),range(h,8,2),range(n)))
    total=len(todo);keys=set()
    while todo:
        q=[todo.pop()];key=invariant(q[0]);assert key not in keys;keys.add(key)
        while q:
            c,m,w=q.pop()
            T=[(c,(m+4*d*(1+c)+2*pc(z)-4*pc(z&w))%8,w^(c*z)) for z,d in product(range(n),range(2))]
            T.extend((c,m,z) for z in range(n) if pc(z)==pc(w))
            if s==4 and w in (0,15):T.append((c,m,15-w))
            for state in T:
                assert invariant(state)==key
                if state in todo:todo.remove(state);q.append(state)
    print("spin",h,s,total,len(keys))
