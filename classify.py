"""Find sufficient certificates for an arm-decorated forest.

This is an untrusted reader of finite input graphs, separate from the Lean proof.
Input JSON: {"arms": [[2,2],[1,1],[2,2]], "edges": [[0,1],[1,2]]}
"""
import argparse
import json
from itertools import combinations
from pathlib import Path


def forest(arms, edges):
    if not isinstance(arms,list) or not arms or not isinstance(edges,list):
        raise ValueError("expected a nonempty list of arm lists and a list of edges")
    for row in arms:
        if not isinstance(row,list) or any(type(a) is not int or a < 0 for a in row):
            raise ValueError("each arm length must be a nonnegative integer")
    a={i:set() for i in range(len(arms))}
    for e in edges:
        if not isinstance(e,list) or len(e)!=2 or any(type(u) is not int or u not in a for u in e):
            raise ValueError("every edge needs two valid integer indices")
        u,v=e
        if u==v or u in a[v]:
            raise ValueError("the base must be simple")
        a[u].add(v)
        a[v].add(u)
    rest=set(a)
    while rest:
        keep={u for u in rest if len(a[u] & rest)>=2}
        if keep==rest:
            raise ValueError("this reader only handles forest bases")
        rest=keep
    return a


def decorated(base, arms):
    a={u:set(v) for u,v in base.items()}
    for u,row in enumerate(arms):
        for length in row:
            t=u
            for _ in range(length):
                x=len(a)
                a[t].update([x,x+1])
                a[x]={t,x+1}
                a[x+1]={t,x}
                t=x+1
    return a


def inside(a,subset):
    return sorted([u,v] for u in subset for v in a[u]&subset if u<v)


def layers(a,r):
    tri={u:{v for v in a[u] if a[u]&a[v]} for u in a}
    hubs=set()
    for u,row in a.items():
        blades=[{v,w} for v,w in combinations(row,2) if w in a[v]]
        if blades and not set.intersection(*blades):
            hubs.add(u)
    live=old=hubs
    out=[sorted(live)]
    for _ in range(1,r):
        old={u for u in old if len(tri[u]&old)>=2}
        seeds={u for u in hubs if len(tri[u]&live)>=2}
        live=hubs
        while True:
            nxt={u for u in live if u in seeds or len(a[u]&live)>=2}
            if nxt==live:
                break
            live=nxt
        out.append(sorted(live))
    return out, inside(a,live), inside(a,old)


def read(data):
    if not isinstance(data,dict) or set(data)!={"arms","edges"}:
        raise ValueError("expected an object with arms and edges")
    arms=data["arms"]
    base=forest(arms,data["edges"])
    r=max((max(row,default=0) for row in arms),default=0)
    if not r:
        return {"certificate":None,"reason":"no positive arm"}
    a=decorated(base,arms)
    levels,pairs,old=layers(a,r)
    active={u for u,row in enumerate(arms) if r in row}
    while True:
        bigger=active.union(*(base[u] for u in active))
        if bigger==active:
            break
        active=bigger
    twin={u for u,row in enumerate(arms) if row.count(r)>=2}
    weak={u for u in active if sum(l>0 for l in arms[u])<2}
    unsupported={u for u in active-twin if len(base[u]&active)<2}
    top=inside(base,active)
    cert=None
    d=None
    if r>=2 and twin and not weak and not unsupported:
        cert="classify"
        d=2*r+1+int(len(top)>=2)
    elif len(pairs)>=2:
        cert="evenExact"
        d=2*r+2
    return dict(vertices=len(a), depth=r, active=sorted(active), twin=sorted(twin),
                missing_positive_pair=sorted(weak), unsupported=sorted(unsupported),
                active_edges=top, levels=levels, old_edges=old, final_edges=pairs,
                certificate=cert, exponent=f"{d+1}/{d}" if cert else None)


def regression():
    def solve(arms,edges):
        return read(dict(arms=arms,edges=edges))
    count=0
    for q in range(1,11):
        for r in range(2,10):
            for t in range(r+1):
                test=solve([[r,r,t,t] if i in (0,q-1) else [1,1] for i in range(q)],
                          [[i,i+1] for i in range(q-1)])
                d=2*r+1+int(q>2)
                if test['exponent']!=f"{d+1}/{d}" or test['levels'][-1]!=list(range(q)):
                    raise ValueError(test)
                count+=1
    cases=[
        ([[2,2]]*3+[[1,1]]*3,[[0,1],[3,4],[4,5]],"classify","6/5"),
        ([[2,2]]*4,[[0,1],[2,3]],"classify","7/6"),
        ([[2,2],[1,1],[1,1],[1,1]],[[0,1],[1,2],[2,3]],None,None),
        ([[2,2],[1,1],[2,2],[]],[[0,1],[1,2],[1,3]],"evenExact","7/6"),
        ([[1,1]]*3,[[0,1],[1,2]],"evenExact","5/4"),
    ]
    for arms,edges,cert,rate in cases:
        got=solve(arms,edges)
        if (got["certificate"],got["exponent"])!=(cert,rate):
            raise ValueError(got)
    invalid=[([[1]],[[0,0]]),([[1],[1]],[[0,1],[1,0]]),([[],[],[]],[[0,1],[1,2],[2,0]]),
             ([[-1]],[]),([[True]],[]),([[1]],[[0,1]])]
    for arms,edges in invalid:
        try:
            solve(arms,edges)
        except ValueError:
            continue
        raise ValueError("accepted invalid input")
    return {"path_cases":count,"other_cases":len(cases),"input_rejections":len(invalid)}


if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("input",type=Path,nargs="?",help="one finite profile in JSON")
    args=cli.parse_args()
    try:
        result=read(json.loads(args.input.read_text("utf-8-sig"))) if args.input else regression()
    except (ValueError,OSError) as exc:
        cli.error(str(exc))
    print(json.dumps(result,indent=2))
