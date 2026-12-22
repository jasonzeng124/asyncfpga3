#!/usr/bin/env python3
"""killsim.py -- explain a non-exact source as 8acc13adfc's OLD resume: the uninterrupted search is killed after its
first k requested runs (request order; a sw() call's periods in the order xargs starts them), the next start keeps
those rows (DYN38_RESUME=1, sweep.tsv kept) and runs 8acc13adfc's search again from the top over them (untested() skips
what is there, edge_of() sees every row).  Up to 3 starts (2 kills).  A kill point is accepted when the final row set
equals the recorded (period, META) set exactly.  The rows saved at a kill may lag (saver every 5 min) -- a prefix
models that as an earlier kill.
usage: python3 -I killsim.py sources.json replay.json SRC [SRC...]
"""
import json, sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from search38 import Search, TableOracle

S = {s['src']: s for s in json.load(open(sys.argv[1]))}
R = {r['src']: r for r in json.load(open(sys.argv[2]))}


class Kill(Exception):
    pass


class Seq:
    """oracle that records request order and raises Kill after `limit` new requests (pre-existing rows excluded)."""

    def __init__(self, table, limit=None):
        self.table, self.limit, self.n, self.order = table, limit, 0, []

    def __call__(self, p, ms):
        if self.limit is not None and self.n >= self.limit:
            raise Kill()
        self.n += 1
        self.order.append((p, ms))
        return self.table.get((p, ms), 'PASS')     # unrecorded -> PASS (the final set check rejects it anyway)


def run_from(mb, J, table, pre_rows, limit):
    o = Seq(table, limit)
    s = Search(mb, J, o)
    s.rows = list(pre_rows); s.done = set((p, ms) for p, ms, v in pre_rows)
    try:
        s.run()
        return s.rows, True
    except Kill:
        return s.rows, False


def table_of(rows):
    t = {}
    for f in rows:
        k = (int(f[0]), int(f[1]))
        t[k] = f[2] if t.get(k, 'PASS') == 'PASS' else t[k]
    return t


def kill_states(mb, J, table, pre_rows):
    """rows at a kill during the search started over pre_rows: every earlier sw() call complete, of the call in
    progress its first a periods plus any subset of the next J (xargs -P J: runs in flight finish in any order)."""
    o = Seq(table, None)
    s0 = Search(mb, J, o)
    s0.rows = list(pre_rows); s0.done = set((p, ms) for p, ms, v in pre_rows)
    s0.run()
    calls = s0.calls
    seen = set()
    done_rows = list(pre_rows)
    for ph, ms, ps in calls:
        n = len(ps)
        for a in range(0, n):
            nxt = ps[a:a + J]
            for mask in range(0, 1 << len(nxt)):
                sub = ps[:a] + [nxt[i] for i in range(len(nxt)) if mask >> i & 1]
                if len(sub) == n:
                    continue
                key = frozenset(sub)
                if (ph, ms, key) in seen:
                    continue
                seen.add((ph, ms, key))
                yield ph, ms, done_rows + [(p, ms, table.get((p, ms), 'PASS')) for p in sub]
        done_rows = done_rows + [(p, ms, table.get((p, ms), 'PASS')) for p in ps]


for src in sys.argv[3:]:
    s, r = S[src], R[src]
    e = s['edge']; mb = e['sta_meas_gls_ps']
    tab = table_of(s['sweep']); want = set(tab)
    sub_found = []
    for J in sorted(set([r['J']] + [J for J in (2, 4, 8) if J in r['J_ok']])):
        for ph, ms, kept in kill_states(mb, J, tab, []):
            rows2, _ = run_from(mb, J, tab, kept, None)
            if set((p, ms2) for p, ms2, v in rows2) == want:
                sub_found.append((J, ph, ms, len(kept)))
    if sub_found:
        ks = sorted(set(f[3] for f in sub_found))
        print('%-50s 1 kill (parallel-completion model): %d explanations; rows kept at the kill in %s; e.g. %s' % (
            src, len(sub_found), ks[:12], sub_found[:3]))
    else:
        print('%-50s 1 kill (parallel-completion model): none' % src)

for src in sys.argv[3:]:
    s, r = S[src], R[src]
    e = s['edge']; mb = e['sta_meas_gls_ps']
    tab = table_of(s['sweep']); want = set(tab)
    Js = sorted(set([r['J']] + [J for J in (2, 4, 8) if J in r['J_ok']]))
    found = []
    for J in Js:
        # total length of the uninterrupted request sequence
        full, _ = run_from(mb, J, tab, [], None)
        N = len(full)
        for k1 in range(1, N + 1):
            rows1, fin = run_from(mb, J, tab, [], k1)
            if fin:
                break
            # start 2 (old resume), to the end
            rows2, fin2 = run_from(mb, J, tab, rows1, None)
            if set((p, ms) for p, ms, v in rows2) == want:
                found.append((J, 'kill after %d' % k1, len(rows1)))
            # start 2 killed again after k2 new runs, start 3 to the end
            for k2 in range(1, 200):
                rows2b, fin2b = run_from(mb, J, tab, rows1, k2)
                if fin2b:
                    break
                rows3, _ = run_from(mb, J, tab, rows2b, None)
                if set((p, ms) for p, ms, v in rows3) == want:
                    found.append((J, 'kills after %d then %d' % (k1, k2), (len(rows1), len(rows2b))))
    print('%-50s recorded %d rows; %s' % (src, len(want), ('%d explanations, e.g. ' % len(found) + '; '.join(
        'J=%s %s (rows kept %s)' % f for f in found[:6])) if found else 'NO old-resume explanation (<= 3 starts, prefix kills)'))

# 3 starts: first kill = any prefix (k1), second kill = parallel-completion model over the second start's calls
if os.environ.get('KILL2'):
    for src in sys.argv[3:]:
        s, r = S[src], R[src]
        e = s['edge']; mb = e['sta_meas_gls_ps']
        tab = table_of(s['sweep']); want = set(tab)
        found = []
        for J in sorted(set([r['J']] + [J for J in (2, 4, 8) if J in r['J_ok']])):
            full, _ = run_from(mb, J, tab, [], None)
            for k1 in range(1, len(full)):
                rows1, fin = run_from(mb, J, tab, [], k1)
                if fin:
                    break
                for ph, ms, kept in kill_states(mb, J, tab, rows1):
                    rows3, _ = run_from(mb, J, tab, kept, None)
                    if set((p, m2) for p, m2, v in rows3) == want:
                        found.append((J, k1, ph, ms, len(kept)))
        print('%-50s 2 kills (prefix, then parallel model): %d explanations; rows kept (k1, kill2) e.g. %s' % (
            src, len(found), sorted(set((f[0], f[1], f[4]) for f in found))[-8:]))

# 3 starts, both kills in the parallel-completion model (first kill restricted to refinement calls)
if os.environ.get('KILL2P'):
    for src in sys.argv[3:]:
        s, r = S[src], R[src]
        e = s['edge']; mb = e['sta_meas_gls_ps']
        tab = table_of(s['sweep']); want = set(tab)
        found = []
        for J in sorted(set([r['J']] + [J for J in (2, 4) if J in r['J_ok']])):
            for ph1, ms1, kept1 in kill_states(mb, J, tab, []):
                if not ph1.startswith('refine'):
                    continue
                for ph2, ms2, kept2 in kill_states(mb, J, tab, kept1):
                    rows3, _ = run_from(mb, J, tab, kept2, None)
                    if set((p, m) for p, m, v in rows3) == want:
                        found.append((J, ph1, ms1, len(kept1), ph2, ms2, len(kept2)))
        print('%-50s 2 kills (both parallel model, first in refinement): %d explanations; e.g. %s' % (
            src, len(found), sorted(set(found))[:6]))
