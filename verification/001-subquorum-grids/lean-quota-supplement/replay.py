#!/usr/bin/env python3
"""Offline replay of the optional local quota supplement, not a submission tool."""
import argparse
from datetime import datetime, timezone
from hashlib import sha256
import os
from pathlib import Path
import re
import subprocess as sp
import tempfile
import time

HERE = Path(__file__).resolve().parent
LEAN = 'eb6cafb7290e8bd5f2937522d8d804f58f02bafc'
MATHLIB = '56a005855ea17e0b0958f73ec801ae140b0a1679'
AXIOMS = {'propext', 'Classical.choice', 'Quot.sound'}
AUDIT = ['AuditExact', 'AuditFaceQuota', 'AuditLadderQuota']

def require(ok, msg):
    if not ok:
        raise RuntimeError(msg)

def source_tree(modules):
    sources = {}
    def visit(name):
        require(re.fullmatch(r'(?:Sahbi\.)?[A-Za-z0-9_]+', name), name)
        rel = Path(*name.split('.')).with_suffix('.lean')
        if rel in sources:
            return
        files = [q / rel for q in (HERE, modules) if (q / rel).is_file()]
        require(len(files) == 1, f'Expected exactly one source file for {rel}')
        raw = files[0].read_bytes()
        content = raw.decode('utf-8')
        require(not re.search(r'\b(sorry|sorryAx|admit|axiom|unsafe|native_decide|run_tac)\b', content), name)
        for mod in re.findall(r'^import\s+(\S+)$', content, re.M):
            require(mod.startswith(('Mathlib.', 'Sahbi.')), mod)
            if mod.startswith('Sahbi.'):
                visit(mod)
        sources[rel] = raw
    for name in AUDIT:
        visit(name)
    return sources

def replay(paths, lean, mathlib):
    env = os.environ.copy()
    env['PATH'] = str(lean) + os.pathsep + env['PATH']
    env['LEAN_NUM_THREADS'] = '1'
    start = time.monotonic()
    print(datetime.now(timezone.utc).isoformat(), 'optional supplement only', flush=True)
    require(sp.check_output(['git', '-C', mathlib, 'rev-parse', 'HEAD'], text=True).strip() == MATHLIB,
            'Wrong mathlib commit')
    print('mathlib', MATHLIB, flush=True)
    with tempfile.TemporaryDirectory(prefix='quota-replay-') as name:
        work = Path(name)
        (work / 'Sahbi').mkdir()
        dirs = [mathlib] + sorted((mathlib / '.lake/packages').glob('*'))
        env['LEAN_PATH'] = os.pathsep.join(map(str, [work] + [q / '.lake/build/lib/lean' for q in dirs]))
        def call(program, *args):
            run = sp.run([str(lean / program), *map(str, args)], cwd=work, env=env,
                         text=True, stdout=sp.PIPE, stderr=sp.STDOUT)
            print(run.stdout, end='', flush=True)
            run.check_returncode()
            return run.stdout
        require(LEAN in call('lean', '--version'), 'Wrong Lean commit')
        modules = set()
        audits = 0
        for rel, raw in paths.items():
            (work / rel).write_bytes(raw)
            print(sha256(raw).hexdigest(), str(rel), flush=True)
            out = call('lean', '-o', rel.with_suffix('.olean'), rel)
            if rel.parts[0] == 'Sahbi':
                modules.add('Sahbi.' + rel.stem)
            else:
                report = re.findall(r"^'([^']+)' depends on axioms: \[([^\]]*)\]$", out, re.M)
                expected = re.findall(r'^#print axioms (\S+)$', raw.decode('utf-8'), re.M)
                require(expected and [k for k, _ in report] == expected, str(rel))
                for k, ax in report:
                    require(set(ax.split(', ')) <= AXIOMS, k)
                audits += len(report)
        checked = call('leanchecker', '--verbose', 'Sahbi')
        replayed = set(re.findall(r'^replaying (\S+)$', checked, re.M))
        require(modules == replayed, f'Unexpected kernel replay set: {modules ^ replayed}')
        print(f'{len(modules)} modules rebuilt and replayed; {audits} axiom reports checked; '
              f'elapsed={time.monotonic() - start:.2f}s')
        print(datetime.now(timezone.utc).isoformat(), 'PASS (local supplement only)')

if __name__ == '__main__':
    args = argparse.ArgumentParser(description=__doc__)
    args.add_argument('--modules', required=True, type=Path, help='Frozen proof Modules directory')
    args.add_argument('--mathlib', required=True, type=Path, help='Mathlib checkout with its oleans')
    args.add_argument('--lean-bin', required=True, type=Path, help='Lean 4.35.0 bin directory')
    a = args.parse_args()
    paths = source_tree(a.modules.resolve())
    manifest = ''.join(f'{sha256(data).hexdigest()}  {rel}\n' for rel, data in paths.items())
    require(manifest == (HERE / 'sources.sha256').read_text(encoding='ascii'), 'Source manifest mismatch')
    replay(paths, a.lean_bin.resolve(), a.mathlib.resolve())

