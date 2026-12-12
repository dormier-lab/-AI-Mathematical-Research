#!/usr/bin/env python3
"""Read-only syntactic path witnesses in a Lean 4 JSON-lines term export.

Usage: python3 trace-proof-paths.py Solution.export
An edge A -> B means that a constant B occurs explicitly in the body of
declaration A. We descend into application operands, lambda bodies, projected
terms, and let values/bodies, not binder types or declaration statements.
This is not a kernel check or a test of logical necessity. BFS returns one
shortest path per goal in exactly this graph. No Lean process is started.
"""
from array import array
from collections import deque
import hashlib
import json
from pathlib import Path
import sys

ROOT = 'wishpool_solution'
BOARD = 'Sahbi.Crossing.Board.'
CROSS = 'Sahbi.Crossing.'
WITNESSES = [
    'target_bridge', 'Sahbi.Assembly.all_grids', 'Sahbi.one_row', 'Sahbi.one_column',
    'Sahbi.goal_of_upper', 'Sahbi.grid_normal_form', 'Sahbi.grid_unique_reduction',
    'Sahbi.bound_diss', 'Sahbi.oriented_diss', 'Sahbi.periodic_count',
    CROSS+'upper_of_even', CROSS+'core_le_zero', CROSS+'Tile.route', CROSS+'Tile.capacity', CROSS+'cap_missing_row',
    CROSS+'cap_missing_col', CROSS+'odd_goal_of_budgets', CROSS+'board_alternative',
    CROSS+'incompatible', CROSS+'Traversal.realize', CROSS+'not_both', CROSS+'meet',
    BOARD+'dichotomy', BOARD+'no_four_alternative', BOARD+'degree_four',
    BOARD+'boundary_payment', BOARD+'boundary_long', BOARD+'boundary_long_rev',
    BOARD+'mate_adjacent', BOARD+'quota', BOARD+'signed_identity',
    BOARD+'paid_request', BOARD+'conflict',
]


def read_export(path):
    names = {0: ()}
    expr1, expr2 = array('i'), array('i')
    value = {}
    kinds = {}
    digest = hashlib.sha256()
    with path.open('rb') as src:
        for i, line in enumerate(src):
            digest.update(line)
            rec = json.loads(line)
            if i == 0:
                header = rec['meta']
                if header['format']['version'] != '3.1.0':
                    raise ValueError('This reader expects lean4export format 3.1.0')
            elif 'in' in rec:
                if 'str' in rec:
                    elem = rec['str']
                    atom = elem['str']
                else:
                    elem = rec['num']
                    atom = elem['i']
                names[rec['in']] = names[elem['pre']] + (atom,)
            elif 'ie' in rec:
                if rec['ie'] != len(expr1):
                    raise ValueError('Unexpected expression numbering')
                x = y = -1
                if 'const' in rec:
                    # Negative integers below -1 encode constant names.
                    x = -2 - rec['const']['name']
                elif 'app' in rec:
                    x, y = rec['app']['fn'], rec['app']['arg']
                elif 'lam' in rec:
                    x = rec['lam']['body']
                elif 'letE' in rec:
                    x, y = rec['letE']['value'], rec['letE']['body']
                elif 'proj' in rec:
                    x = rec['proj']['struct']
                elif not {'forallE','sort','bvar','natVal','strVal'}.intersection(rec):
                    raise ValueError(f'Unrecognized expression: {rec.keys()}')
                expr1.append(x)
                expr2.append(y)
            else:
                for kind in ('thm','def','opaque'):
                    if kind in rec:
                        decl = rec[kind]
                        value[decl['name']] = decl['value']
                        kinds[decl['name']] = kind
    return header, digest.hexdigest(), names, expr1, expr2, value, kinds


def trace(path):
    hdr, sha, names, e1, e2, values, kinds = read_export(path)
    print('lean4export:', hdr['exporter']['version'], 'Lean:', hdr['lean']['version'])
    print('SHA256:', sha)
    print('Scope: explicit constant references in value terms only, not a kernel check.')
    by_name = {parts: i for i, parts in names.items() if i in values}
    def label(i):
        return '.'.join(str(p) if isinstance(p,int) or '.' not in p else
                        '«'+p+'»' for p in names[i])
    def refs(start):
        seen, found = set(), set()
        todo = [start]
        while todo:
            idx = todo.pop()
            if idx == -1 or idx in seen:
                continue
            seen.add(idx)
            if idx < -1:
                if -2-idx in values:
                    found.add(-2-idx)
            else:
                todo.extend((e1[idx],e2[idx]))
        return found
    root = by_name[tuple(ROOT.split('.'))]
    if kinds[root] != 'thm':
        raise ValueError('Root is not an exported theorem')
    parent = {root: None}
    todo = deque([root])
    missing = {tuple(goal.split('.')) for goal in WITNESSES}
    while todo and missing:
        here = todo.popleft()
        for other in sorted(refs(values[here])):
            if other not in parent:
                parent[other] = here
                todo.append(other)
                missing.discard(names[other])
    for goal in WITNESSES:
        seq = []
        dest = by_name.get(tuple(goal.split('.')))
        if dest not in parent:
            print('NOT TRACED:',goal)
            continue
        while dest is not None:
            seq.append(label(dest))
            dest = parent[dest]
        print(f'{len(seq)-1:2d} edges: ' + ' -> '.join(reversed(seq)))
    if missing:
        raise ValueError(f'{len(missing)} selected witnesses not traced')
    print(f'Located {len(WITNESSES)} requested paths.')


if __name__ == '__main__':
    trace(Path(sys.argv[1]))
