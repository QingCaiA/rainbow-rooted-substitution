"""Structural regressions only. No threshold is estimated by sampling."""
import argparse
import json
from itertools import combinations
from pathlib import Path

def path(q, r, t=0):
    # Numbers 0,...,q-1 are base vertices. Every triangle adds two fresh vertices.
    adj = {i: set() for i in range(q)}
    def link(i, j):
        adj[i].add(j)
        adj[j].add(i)
    for i in range(1, q):
        link(i-1, i)
    for i in range(q):
        for h in ([r, r, t, t] if i in (0, q-1) else [1, 1]):
            v = i
            for _ in range(h):
                j = len(adj)
                adj[j], adj[j+1] = set(), set()
                link(v, j)
                link(v, j+1)
                link(j, j+1)
                v = j+1
    return adj

def edges(adj, s):
    return sum(1 for v in s for u in adj[v] & s if u < v)

def check(q, r, t):
    a = path(q, r, t)
    tri = {u:{v for v in a[u] if a[u] & a[v]} for u in a}
    hubs = set()
    for u in a:
        pairs = [{v,w} for v,w in combinations(a[u],2) if v in a[w]]
        if pairs and not set.intersection(*pairs):
            hubs.add(u)
    old = live = hubs
    for _ in range(r-1):
        old = {u for u in old if len(tri[u] & old) >= 2}
        seeds = {u for u in hubs if len(tri[u] & live) >= 2}
        live = hubs
        while True:
            rest = {u for u in live if u in seeds or len(a[u] & live) >= 2}
            if rest == live:
                break
            live = rest
    assert old == {0, q-1} and live == set(range(q))
    return dict(q=q, r=r, t=t, vertices=len(a), original_edges=edges(a,old),
                new_edges=edges(a,live), denominator=2*r+1+int(q>2))

def combine(a,b):
    if a[0] != b[0]:
        return max(a,b)
    return a[0], min(2,a[1]+b[1])

def verify():
    cases = [check(q,r,t) for q in range(1,11) for r in range(2,10) for t in range(r+1)]
    assert check(3,2,0)['vertices']==23
    states = [(r,c) for r in range(2,9) for c in range(3)]
    triples = 0
    for a in states:
        for b in states:
            for c in states:
                left = combine(combine(a,b),c)
                top = max(i for i,_ in (a,b,c))
                assert left == combine(a,combine(b,c)) == (top,min(2,sum(j for i,j in (a,b,c) if i==top)))
                triples += 1
    return {'path_tests': len(cases), 'merge_tests': triples,
            'sample': [check(*p) for p in [(2,2,0),(3,2,0),(8,2,0),(5,4,3),(5,6,1)]]}

if __name__ == '__main__':
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument('--record', action='store_true')
    cli.add_argument('--path', type=int, nargs=3, metavar=('Q','R','T'))
    opt = cli.parse_args()
    if opt.path:
        q,r,t=opt.path
        if q<1 or r<2 or not 0<=t<=r:
            cli.error('require q >= 1, r >= 2, 0 <= t <= r')
        print(json.dumps(check(q,r,t)))
    else:
        if not __debug__:
            raise SystemExit('run without Python optimizations')
        result = json.dumps(verify(),indent=2)+'\n'
        p = Path(__file__).parent/'verification/examples.json'
        if opt.record:
            p.write_bytes(result.encode())
        if p.read_bytes() != result.encode():
            raise SystemExit('changed regression result')
        print(result,end='')
