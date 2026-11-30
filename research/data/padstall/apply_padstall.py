#!/usr/bin/env python3
"""apply_padstall.py CORNER_AUDIT_PY -- the CA_PAD_STALL_PS knob (opt-in; unset: corner_audit.py's sizing byte for byte
as before): rule-A/E/... padding stops on a line that bought nothing."""
import sys
p = sys.argv[1]
s = open(p).read()
a0 = 'JOINAWARE = os.environ.get("CA_JOINAWARE", "") == "1"'
assert s.count(a0) == 1, "a0"
s = s.replace(a0, a0 + '''
# CA_PAD_STALL_PS=N (opt-in, 2026-11-30; unset: the sizing below byte for byte as before): in step 3 (verify, pad what
# still fails) a constraint whose margin moved less than N ps since its line was last padded stops being padded on that
# line -- the pad is undone and pad_target() looks for another line (or calls it unfixable). Why: when the padded line
# sits on both sides of a race (rule E's request and condition through one fork-out line), every element added leaves
# the same deficit and the loop pads element by element to max_iter: fill's FIFO preview 1 -> 33 elements for a -24 ps
# deficit that never moved, sqrtsub s2 v14 72 elements (27.9 of its 34.3 ns), twoloops s2 66 (research/JOURNAL.md
# 2026-11-30). The ratchet then keeps the runaway. Padding that buys nothing is not a fix; the constraint stays short and
# is reported as before.
PAD_STALL = int(os.environ["CA_PAD_STALL_PS"]) if os.environ.get("CA_PAD_STALL_PS") else None''')
a1 = '''        def pad_target(k, p=None):
            c = cons[k]
            cand = [mac for mac in sized_lines if k in sens[mac]
                    and not (TRIM and p is not None and p[mac] >= trim_cap[mac])]   # CA_TRIM: a line at N cannot grow'''
assert s.count(a1) == 1, "a1"
s = s.replace(a1, '''        stalled_on = collections.defaultdict(set)   # CA_PAD_STALL_PS: constraint -> lines padding it bought nothing on
        last_pad = {}                                # CA_PAD_STALL_PS: constraint -> (line, its size before, margin then)

        def pad_target(k, p=None):
            c = cons[k]
            cand = [mac for mac in sized_lines if k in sens[mac]
                    and not (TRIM and p is not None and p[mac] >= trim_cap[mac])   # CA_TRIM: a line at N cannot grow
                    and mac not in stalled_on.get(k, ())]''')
a2 = '''                if m > n0:
                    p[mac] = m
                    padded[mac] = True
                    raised_from.setdefault(mac, n0)'''
assert s.count(a2) == 1, "a2"
s = s.replace(a2, '''                if m > n0:
                    if PAD_STALL is not None:
                        last_pad[k] = (mac, n0, cur[k])
                    p[mac] = m
                    padded[mac] = True
                    raised_from.setdefault(mac, n0)''')
a3 = '''            changed = False
            pad_need = {}
            for k, mg in bad.items():
                kk = k if k in cons else None'''
assert s.count(a3) == 1, "a3"
s = s.replace(a3, '''            changed = False
            if PAD_STALL is not None:
                for k, mg in bad.items():
                    if k in last_pad and mg < last_pad[k][2] + PAD_STALL:
                        mac, n_before, mg_before = last_pad.pop(k)
                        stalled_on[k].add(mac)
                        why[mac] = (why.get(mac, "") + "; ") + "STALL: %d->%d bought %+d ps on %s, undone" % (
                            n_before, prop[mac], mg - mg_before, k)
                        prop[mac] = n_before
                        changed = True
            pad_need = {}
            for k, mg in bad.items():
                kk = k if k in cons else None''')
open(p, "w").write(s)
print("CA_PAD_STALL_PS applied to", p)
