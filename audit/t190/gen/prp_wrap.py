#!/usr/bin/env python3
"""T190 wrapper: run formal's plain_route_pass.py (UNMODIFIED, imported from the formal worktree) with only its two
`lake` subprocess calls redirected (no lake / mathlib here): `lake build ...` -> skipped (the auditor's own olean
build of the closure is used instead), `lake env lean F` -> `lean F` with LEAN_PATH = the auditor's olean dir.
No bytecode is written into the worktrees (sys.dont_write_bytecode, PYTHONDONTWRITEBYTECODE for children).
usage: prp_wrap.py IN.mlir OUT.mlir --keep DIR --bdc BDCDIR   (same args as plain_route_pass.py)"""
import os, subprocess, sys
sys.dont_write_bytecode = True
os.environ['PYTHONDONTWRITEBYTECODE'] = '1'
TOOLS = os.environ.get('PRP_TOOLS', '/tmp/bot/wt-f190/formal/tools-A/rewrite')
LEANBIN = os.path.expanduser('~/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean')
OLEAN = os.environ.get('PRP_OLEAN', '/tmp/bot/t190/olean')
_run = subprocess.run
def run(cmd, *a, **kw):
    if isinstance(cmd, list) and cmd[:2] == ['lake', 'build']:
        print('[t190 wrapper] skipped:', ' '.join(cmd), file=sys.stderr)
        return subprocess.CompletedProcess(cmd, 0, '', '')
    if isinstance(cmd, list) and cmd[:3] == ['lake', 'env', 'lean']:
        env = dict(kw.pop('env', None) or os.environ); env['LEAN_PATH'] = OLEAN
        new = [LEANBIN] + cmd[3:]
        print('[t190 wrapper] ran:', ' '.join(new), file=sys.stderr)
        return _run(new, *a, env=env, **kw)
    return _run(cmd, *a, **kw)
subprocess.run = run
sys.path.insert(0, TOOLS)
import plain_route_pass as PRP  # noqa: E402
sys.argv = [os.path.join(TOOLS, 'plain_route_pass.py')] + sys.argv[1:]
sys.exit(PRP.main())
