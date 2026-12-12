#!/usr/bin/env python3
"""Check the integer boundary certificate. Python 3, no dependencies.

Usage: python3 four_bar_weights.py
Rectangles with both sizes between 20 and 30 include every relevant
local placement in any larger rectangle, by the accompanying proof.
"""
from itertools import product

SIDE = (35, 0, 0, 0, 0, 0, 11, 6, 0, 3)
CORNER = (
    (79,29,13,15,27,37,31,29,30,35),
    (29,17,5,0,0,0,6,5,0,0),
    (13,5,0,0,0,0,0,0,0,0),
    (15,0,0,0,0,0,0,0,0,0),
    (27,0,0,0,0,0,7,0,0,0),
    (37,0,0,0,0,0,4,2,0,0),
    (31,6,0,0,7,4,14,9,6,5),
    (29,5,0,0,0,2,9,10,8,3),
    (30,0,0,0,0,0,6,8,4,0),
    (35,0,0,0,0,0,5,3,0,0),
)
T = {(x,y) for x,y in product(range(-3,4), repeat=2)
     if abs(x)+abs(y) in (0,3)}

def weight(x, y, m, n):
    i, j = min(x,m-1-x), min(y,n-1-y)
    if max(i,j) < 10:
        return CORNER[i][j]
    return SIDE[min(i,j)] if min(i,j)<10 else 4

def check(m, n, verbose=True):
    assert m >= 20 and n >= 20
    weights = {(x,y):weight(x,y,m,n) for x,y in product(range(m),range(n))}
    assert min(weights.values()) >= 0
    assert sum(weights.values()) == 4*m*n + 30*(m+n) + 144
    if verbose:
        print(f"rectangle: {m} x {n}; weight sum: {sum(weights.values())}")
    summaries = []
    for name, group in (
        ("singleton", ((0,0),)),
        ("horizontal", tuple((x,0) for x in range(4))),
        ("vertical", tuple((0,y) for y in range(4))),
    ):
        width = 1+max(x for x,y in group)
        height = 1+max(y for x,y in group)
        incidences = [(u+x,v+y) for u,v in group for x,y in T]
        union = set(incidences)
        assert len(union) == (13 if len(group) == 1 else 46)
        minimum, count, tight = None, 0, 0
        for i,j in product(range(m+1-width),range(n+1-height)):
            mass = sum(weights.get((i+x,j+y),0) for x,y in union)
            lost = sum((i+x,j+y) not in weights for x,y in incidences)
            slack = 4*len(union)+18*lost-mass
            if slack < 0:
                raise ValueError((name,i,j,slack,mass,lost))
            minimum = slack if minimum is None else min(minimum,slack)
            count += 1
            tight += int(slack == 0)
        summaries.append((name,count,minimum,tight))
        if verbose:
            print(f"{name}: placements={count}, minimum slack={minimum}, tight={tight}")
    return summaries

if __name__ == "__main__":
    assert len(T) == 13
    assert len(SIDE) == len(CORNER) == 10
    assert sum(SIDE) == 55 and sum(map(sum,CORNER)) == 736
    assert all(len(row) == 10 for row in CORNER)
    assert all(CORNER[i][j] == CORNER[j][i] for i,j in product(range(10),repeat=2))
    records = [check(m,n,False) for m,n in product(range(20,31),repeat=2)]
    print(f"rectangles: {len(records)}; each side in [20,30]")
    for shape in zip(*records):
        name = shape[0][0]
        count = sum(x[1] for x in shape)
        minimum = min(x[2] for x in shape)
        tight = sum(x[3] for x in shape)
        print(f"{name}: placements={count}, minimum slack={minimum}, tight={tight}")
    print("PASS")
