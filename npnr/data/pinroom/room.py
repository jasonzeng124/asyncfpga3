#!/usr/bin/env python3
"""room.py: on each shipped route of np_ab_a20a/b, the rule's own excess ("bound by .. (N ps left)") on the lines of
the timed critical cycle, at the tighter of the two rule corners, scaled to the cycle's measure (cycle chain / D_ps).
That excess is what sub-element tuning (pin choice on a line's elements) could take back without moving any guard."""
import re, subprocess, statistics as st, sys
show = lambda p: subprocess.run(["git", "show", "origin/claude/cluster:" + p], capture_output=True, text=True).stdout
KS = "collatz collatz64 countloop fold64 horner iterative_division lfsrfind quadrec sqrtsub twoloops varshift xorshift".split()
def lines(d, tag):
    out = {}
    for band in ("0.20", "0.31"):
        for row in show("%s/lines_%s_%s.txt" % (d, tag, band)).splitlines()[1:]:
            c = row.split("\t")
            m = re.search(r"\((\d+) ps left\)", c[-1])
            if len(c) < 8 or not m: continue
            k = c[0]; left = int(m.group(1)); D = int(c[3]); crm = int(c[5])
            o = out.setdefault(k, [10**9, D, crm, int(c[1])])
            if left < o[0]: o[0] = left
    return out
res = []
for part, off in (("a", 0), ("b", 24)):
    for i in range(1, 25):
        t = off + i; k = KS[(t - 1) % 12]; s = (t - 1) // 12 + 1
        base = "results/np_np_ab_a20%s/%d" % (part, i)
        r = show(base + "/result.txt")
        if "status=PASS" not in r: continue
        form = re.search(r"form=(x\d)", r).group(1)
        d = base + ("/u4/auto" if form == "x4" else "/auto")
        it = re.search(r" it=(\d+)", show(d + "/result.txt") or r).group(1)
        trims = int((re.search(r"trims=(\d+)", r) or [0, 0])[1] if re.search(r"trims=(\d+)", r) else 0)
        tag = it + ("t%d" % trims if trims else "")
        L = lines(d, tag) or lines(d, it)
        cyc = show("%s/cyc_%s.txt" % (d, it))
        m = re.search(r"P=(\d+)", cyc)
        if not m or not L: continue
        P = int(m.group(1)); room = 0; n = 0; nl = 0; el = 0
        for row in cyc.splitlines()[1:]:
            mm = re.match(r"\s+(\S+)\s+chain\s+(\d+) \(\s*(\d+) el\)", row)
            if not mm or int(mm.group(3)) == 0: continue
            nl += 1
            key = "BD_SZ_BRIDGE_I_UDUT_" + mm.group(1).upper()
            if key in L:
                left, D, crm, size = L[key]
                room += left * int(mm.group(2)) / max(D, 1); n += 1; el += crm * int(mm.group(2)) / max(D, 1)
        res.append((k, s, form, P, room, n, nl, el / max(n, 1)))
        print("%-18s s%d %s P=%6d cycle lines %2d (%2d with a bound) room %5.0f ps = %4.1f %% of P; mean step %3.0f ps" % (k, s, form, P, nl, n, room, 100 * room / P, el / max(n, 1)))
sh = [100 * r[4] / r[3] for r in res]
print("\n%d routes: room / P median %.1f %%, mean %.1f %%, quartiles %s" % (len(res), st.median(sh), st.mean(sh), [round(x, 1) for x in st.quantiles(sh, n=4)]))
print("room per bound cycle line: median %.0f ps" % st.median([r[4] / r[5] for r in res if r[5]]))
