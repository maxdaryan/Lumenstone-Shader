"""Rebuild the periodic void-and-cluster ranks in native/lumen.metal (standard Python)."""
from pathlib import Path
from math import exp
from random import Random

N = 32
count = N * N
mask = [False] * count
density = [0.] * count
kernel = [(x,y,exp(-(x*x+y*y)/(2*1.5**2))) for y in range(-7,8) for x in range(-7,8)]

def set_point(i, on):
    mask[i] = on
    for x,y,v in kernel:
        density[((i//N+y)%N)*N+(i+x)%N] += v if on else -v

def cluster():
    return max((i for i in range(count) if mask[i]),key=density.__getitem__)

def void():
    return min((i for i in range(count) if not mask[i]),key=density.__getitem__)

points = count//10
for i in Random(4123).sample(range(count),points):
    set_point(i,True)
for _ in range(count*4):
    old=cluster()
    set_point(old,False)
    new=void()
    set_point(new,True)
    if new==old: break
rank=[-1]*count
initial=mask[:],density[:]
for k in reversed(range(points)):
    i=cluster()
    set_point(i,False)
    rank[i]=k
mask,density=initial
for k in range(points,count):
    i=void()
    set_point(i,True)
    rank[i]=k
assert sorted(rank)==list(range(count))
path=Path(__file__).resolve().parents[1]/'native/lumen.metal'
pre,rest=path.read_text().split('// BEGIN BLUE RANKS\n')
_,post=rest.split('// END BLUE RANKS')
rows=['    '+','.join(map(str,rank[i:i+N]))+',' for i in range(0,count,N)]
path.write_text(pre+'// BEGIN BLUE RANKS\n'+'\n'.join(rows)+'\n// END BLUE RANKS'+post)
