"""Independent F2-residue versus exact finite-ring search on Jordan examples.
All examples have d<=2, so the comparison uses precision three. No entry
divisibility or lift equations are imposed on the brute-force search.
"""
from itertools import product, permutations
from functools import lru_cache
def xor(it):
    z=0
    for x in it:z^=x
    return z
def p(a,b):
    return xor(a<<i for i in range(6) if (b>>i)&1)&63
mul=[[p(a,b) for b in range(64)] for a in range(64)]
def pw(a,i):
    return 1 if i==0 else p(a,pw(a,i-1))
pi=2
bar=[xor(pw(62,i) for i in range(6) if (a>>i)&1) for a in range(64)]
u=pi^bar[pi]
def det(A):
    z=0
    for pr in permutations(range(len(A))):
        b=1
        for i,j in enumerate(pr): b=mul[b][A[i][j]]
        z^=b
    return z
def ip(H,x,y):
    z=0
    for xi,row in zip(x,H):
        if xi:
            t=0
            for a,b in zip(row,y):t^=mul[a][b]
            z^=mul[bar[xi]][t]
    return z
def blocks(s):
    return {a:tuple(i for i,x in enumerate(s) if x==a) for a in sorted(set(s))}
def part(M,I):
    return tuple(tuple(M[i][j] for j in I) for i in I)
def valid(R,s):
    return all(det(part(R,I)) for I in blocks(s).values()) and all(not R[i][j] for i,j in product(range(len(s)),repeat=2) if s[i]>s[j])
# R and C below are stored as lists of columns.
def criterion(H,G,s,R):
    S=blocks(s)
    C=[list(c) for c in R]
    for j,J in S.items():
        for i in sorted((i for i in S if i<j),reverse=True):
            I=S[i]
            for b in J:
                for v in product((0,1),repeat=len(I)):
                    for a,x in zip(I,v):C[b][a]=x<<(j-i)
                    if all(ip(G,C[a],C[b])%(2<<j)==0 for a in I):break
                else: raise AssertionError('leading system must be solvable')
    for j,J in S.items():
        M=tuple(tuple(ip(G,C[a],C[b]) for b in J) for a in J)
        N=part(H,J)
        if any((x^y)%(2<<j) for r,t in zip(M,N) for x,y in zip(r,t)):return False
        if j%2:
            if any((M[i][i]^N[i][i])%(4<<j) for i in range(len(J))):return False
        else:
            # divide by common u^(j/2), then compare unit determinants mod pi^3.
            # comparison after a common pi^j divisor gives the same congruence.
            norm=lambda B:det([[x>>j for x in row] for row in B])&7
            if norm(M)!=norm(N):return False
    return True

@lru_cache(None)
def candidates(H,c,target):
    # Brute lift candidates with identical Hx and the same residue are
    # interchangeable in every pairing by Hermitian symmetry.
    distinct={}
    for x in product(*(range(v,8,2) for v in c)):
        if ip(H,x,x)%8==target%8:
            image=tuple(xor(mul[a][b] for a,b in zip(row,x))%8 for row in H)
            distinct[image]=x
    return list(distinct.values())
@lru_cache(500000)
def inner(H,x,y):
    return ip(H,x,y)%8
def brute(H,G,R):
    n=len(R)
    L=[candidates(G,c,H[i][i]) for i,c in enumerate(R)]
    if any(not x for x in L):return False
    def backtrack(options):
        if not options:return True
        i=min(options,key=lambda j:len(options[j]))
        for x in options[i]:
            rem={}
            for j,V in options.items():
                if i==j:continue
                W=[y for y in V if inner(G,x,y)==H[i][j]%8]
                if not W:break
                rem[j]=W
            else:
                if backtrack(rem):return True
        return False
    return backtrack(dict(enumerate(L)))

def assemble(seq):
    H=[]
    n=sum(map(len,seq))
    for M in seq:
        k=len(H)
        for row in M:H.append((0,)*k+row+(0,)*(n-k-len(M)))
    return tuple(H)
def line(j,t):return ((p(pw(u,j//2),1^(u*t)),),)
def odd(a,b):return ((a*u,pi),(bar[pi],b*u))
def base(j):return [line(j,0),line(j,1)]
A=base(0); B=[odd(x,y) for x,y in product(range(2),repeat=2)]; C=base(2)
E=[((0,1),(1,0)),((1,0),(0,1)),((1^u,0),(0,1^u)),((1,1),(1,0))]
def run(s,choices):
    n=len(s)
    maps=[r for r in product(list(product((0,1),repeat=n)),repeat=n) if valid(r,s)]
    cases=[assemble(seq) for seq in product(*choices)]
    pairs=tested=hits=0
    for H,G in product(cases,repeat=2):
        # Equal determinant classes in F*/N(E*), including a common power of u.
        assert all(j*len(I)+3<=6 for j,I in blocks(s).items())
        # for sum(s)=4 use product of normalized individual determinants
        def norm(M):
            z=1
            for j,I in blocks(s).items():
                T=part(M,I)
                z=mul[z][det(T)>>(j*len(I))]
            return z%8
        if norm(H)!=norm(G):continue
        pairs+=1
        for r in maps:
            a=criterion(H,G,s,r)
            b=brute(H,G,r)
            assert a==b,(s,H,G,r,a,b)
            tested+=1;hits+=a
    print(s,'pairs',pairs,'tested',tested,'positive',hits,'negative',tested-hits,flush=True)
    inner.cache_clear()
    candidates.cache_clear()
if __name__=='__main__':
    run((0,2),(A,C))
    run((0,1,1),(A,B))
    run((1,1,2),(B,C))
    run((0,0,2),(E,C))
    run((0,1,1,2),(A,B,C))
