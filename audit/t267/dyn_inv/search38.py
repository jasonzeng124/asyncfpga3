#!/usr/bin/env python3
"""search38.py -- independent re-implementation of research/tools/dyn38/edge38.sh's search at 8acc13adfc
(the version the farm bodies pin), as a pure function of an oracle verdict(period_ps, meta_seed) and J.

Written by the auditor's helper (T267) from the shell source only (git show 8acc13adfc:research/tools/dyn38/edge38.sh);
no research replay code is imported or copied.

The search (uninterrupted, DYN38_RESUME unset):
  ladder A at META 0: STA(b) x {1.5 .. 1.0, 0.98 .. 0.60 step 0.02, 0.55, 0.50}, each period rounded as
    int(round(mb * x / 10)) * 10 (python3 round, as the shell's per()); J periods per batch from the top; a batch
    runs only its periods not yet run at META 0; stop after the first batch holding a failure (at any META).
  if no period passed (edge NA): 2.0 then 3.0 x STA(b) at META 0 until one passes.
  refinement, up to 12 iterations: E, FF = edge_of(rows); window = range(FF+25, E, 25) + [E] (just [E] if FF NA),
    fixed for the iteration; for META 0, 1, 2: run (window minus steps with any failure so far) minus steps already
    run at this META; stop when an iteration runs nothing.
  negative control: 0.5 x STA(b) at META 0 if not yet run.
  edge_of: ok[p] = AND over rows at p of verdict == 'PASS'; scan periods top-down: EDGE = last ok before the first
    not-ok; FIRST_FAIL = the first not-ok.
"""
import collections

LADDER_X = ['1.5', '1.4', '1.3', '1.2', '1.1', '1.0'] + ['%.2f' % (0.98 - 0.02 * i) for i in range(20)] + ['0.55', '0.50']


def per(mb, x):
    """edge38.sh per(): s = $mb (the sta.txt string, as a python float literal)."""
    return int(round(float(mb) * float(x) / 10.0)) * 10


def edge_of(rows):
    ok = collections.defaultdict(lambda: True)
    for p, ms, v in rows:
        ok[p] &= (v == 'PASS')
    ps = sorted(ok, reverse=True)
    edge, ff = None, None
    for p in ps:
        if ok[p]:
            edge = p
        else:
            ff = p
            break
    nonmono = [p for p in ps if ff is not None and p < ff and ok[p]]
    return edge, ff, nonmono


class Search:
    """Run the uninterrupted search against oracle(p, ms) -> verdict string.  Records the order of requests."""

    def __init__(self, mb, J, oracle):
        self.mb, self.J, self.oracle = mb, J, oracle
        self.rows = []          # (p, ms, verdict) in request order
        self.done = set()       # (p, ms)
        self.calls = []         # (phase, ms, [periods]) one per sw() call
        self.phase = 'ladder'

    def untested(self, ms, ps):
        return [p for p in ps if (p, ms) not in self.done]

    def failed_any(self, ps):
        s = set(ps)
        return any(p in s and v != 'PASS' for p, ms, v in self.rows)

    def not_failed(self, ps):
        return [p for p in ps if not self.failed_any([p])]

    def sw(self, ms, ps):
        if not ps:
            return
        self.calls.append((self.phase, ms, list(ps)))
        for p in ps:
            v = self.oracle(p, ms)
            self.rows.append((p, ms, v))
            self.done.add((p, ms))

    def run(self):
        mb, J = self.mb, self.J
        A = [per(mb, x) for x in LADDER_X]
        NEG = per(mb, '0.50')
        # ladder A
        self.phase = 'ladder'
        i = 0
        while i < len(A):
            batch = A[i:i + J]; i += J
            u = self.untested(0, batch)
            if u:
                self.sw(0, u)
            if self.failed_any(batch):
                break
        eA, fA, _ = edge_of(self.rows)
        if eA is None:
            self.phase = 'ladder2'
            for x in ('2.0', '3.0'):
                p = per(mb, x)
                self.sw(0, self.untested(0, [p]))
                if not self.failed_any([p]):
                    break
            eA, fA, _ = edge_of(self.rows)
        self.eA, self.fA = eA, fA
        if eA is None:
            self.result = dict(edge=None, ff=fA, status='NO-EDGE-ladder')
            return self.result
        conv = 'no'
        for it in range(1, 13):
            E, FF, _ = edge_of(self.rows)
            if E is None:
                break
            Bp = [E] if FF is None else list(range(FF + 25, E, 25)) + [E]
            todo = False
            self.phase = 'refine%d' % it
            for ms in (0, 1, 2):
                u = self.untested(ms, self.not_failed(Bp))
                if not u:
                    continue
                todo = True
                self.sw(ms, u)
            if not todo:
                conv = 'yes, iteration %d' % it
                break
        E, FF, NM = edge_of(self.rows)
        self.conv = conv
        if E is None:
            self.result = dict(edge=None, ff=FF, status='NO-EDGE-refine')
            return self.result
        self.phase = 'negctl'
        self.sw(0, self.untested(0, [NEG]))
        self.result = dict(edge=E, ff=FF, nonmono=len(NM), runs=len(self.rows), conv=conv, neg=NEG, status='OK')
        return self.result


class TableOracle:
    """Verdicts from recorded rows {(p, ms): verdict}; a missing (p, ms) gets FAIL if it is in `fail_set`, else
    `missing_as`, and is logged."""

    def __init__(self, table, missing_as='PASS', fail_set=()):
        self.table, self.missing_as, self.fail_set = table, missing_as, set(fail_set)
        self.used, self.missing = [], []

    def __call__(self, p, ms):
        if (p, ms) in self.table:
            self.used.append((p, ms))
            return self.table[(p, ms)]
        self.missing.append((p, ms))
        return 'FAIL' if (p, ms) in self.fail_set else self.missing_as


def replay(mb, J, table, missing_as='PASS', fail_set=()):
    o = TableOracle(table, missing_as, fail_set)
    s = Search(mb, J, o)
    r = s.run()
    extras = sorted(set(table) - set(o.used))
    return dict(result=r, missing=o.missing, used=o.used, extras=extras, search=s)


def read_sweep(path):
    """sweep_sorted.tsv / sweep.tsv -> list of rows (p, ms, verdict, wall_s, raw fields)."""
    out = []
    for ln in open(path):
        f = ln.rstrip('\n').split('\t')
        if len(f) < 3 or not f[0].strip():
            continue
        out.append((int(f[0]), int(f[1]), f[2], f))
    return out


def awk_wall(lines):
    """edge38.sh's sim_wall_s: awk '{s += $13}' over sweep.tsv -- awk splits on runs of blanks, so a row with empty
    fields (an ERROR row) shifts its columns."""
    s = 0.0
    for ln in lines:
        f = ln.split()
        if len(f) >= 13:
            try:
                s += float(f[12])
            except ValueError:
                pass
    return int(s) if s == int(s) else s
