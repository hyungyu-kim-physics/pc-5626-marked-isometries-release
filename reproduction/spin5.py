"""Restricted rank-two gauge test over spins in eighths. No manuscript imports."""
from itertools import product as P
def gf(a,b):return (a&b).bit_count()%2
def test(H,chi,s,alt):
    a,b,c=H
    def B(i,j):return gf(i,2*(j&1)+(j>>1)) if alt else gf(i,j)
    def q(t,x):return (sum(t[i] for i in range(s) if x>>i&1)+4*(alt and x==3))%8
    def invariant(state):
        v,w,t=state
        phase=(chi%2*v+(chi>>1)*w+2*b*(chi==3))%8
        g=(4*(t==(4,4)) if alt else sum(1 if y==2 else -1 for y in t))%8
        return ((v%4,w%4) if alt or s==0 else (), (phase+g)%8)
    def move(state):
        v,w,t=state
        yield v,w,t[::-1]
        if alt:yield v,w,(t[0],q(t,3))
        for i,j in [(1,0),(0,1)]:
            yield (v+4*i*(1+(chi&1)))%8,(w+4*j*(1+(chi>>1)))%8,t
        yield (v+4*(chi>>1))%8,(w+4*(chi&1))%8,t
        for u in range(1,1<<s):
            for i in range(2):
                t2=tuple((y+4*(chi>>i&1)*B(u,1<<k))%8 for k,y in enumerate(t))
                yield (v+(i==0)*q(t,u))%8,(w+(i==1)*q(t,u))%8,t2
    states=set(P(range(a,8,2),range(c,8,2),P((0,4) if alt else (2,6),repeat=s)))
    keys=set(); n=len(states)
    while states:
        x=states.pop(); todo=[x]; k=invariant(x)
        assert k not in keys
        keys.add(k)
        while todo:
            for y in move(todo.pop()):
                assert invariant(y)==k
                if y in states:
                    states.remove(y); todo.append(y)
    return n,len(keys)
counts=[]
for H in P(range(2),repeat=3):
    a,b,c=H
    for chi in range(4):
        if gf(chi,a+2*b)!=a or gf(chi,b+2*c)!=c:continue
        for s,alt in [(0,False),(1,False),(2,False),(2,True)]:
            counts.append(test(H,chi,s,alt))
print('admissible parameter sets',len(counts),'states',sum(t[0] for t in counts),'gauge orbits',sum(t[1] for t in counts))
