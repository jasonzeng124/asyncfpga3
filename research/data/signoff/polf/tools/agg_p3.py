#!/usr/bin/env python3
"""agg_p3.py CENSUS_DIR [CENSUS_DIR2 ...] -- tally frdiag.py's P3 rows (rule F's mirror for FASTRISE lines: every
element's latest rise against the input's earliest next fall, t_exit_R + t_back(tail RISE -> src FALL)).

Columns of r_<corner>.tsv: corner base links t_fill t_exit_R t_back_RF_pol t_back_blind margin_pol margin_blind.
NA = no path back from the tail's rise to src's fall (pol: by polarity; blind: on any arc)."""
import sys, os, glob

def num(x):
    try:
        return int(float(x))
    except ValueError:
        return None

for corner in ('slow', 'fast'):
    rows, routes, fails, skipped = [], set(), [], []
    for top in sys.argv[1:]:
        for d in sorted(glob.glob(os.path.join(top, '*'))):
            f = os.path.join(d, 'r_%s.tsv' % corner)
            if not os.path.isfile(f):
                continue
            err = open(os.path.join(d, 'r_%s.err' % corner)).read() if os.path.isfile(
                os.path.join(d, 'r_%s.err' % corner)) else ''
            if 'rc=0' not in err:
                fails.append(os.path.basename(d))
                continue
            routes.add(d)
            for ln in open(f):
                if ln.startswith('#') or not ln.strip():
                    continue
                c = ln.rstrip('\n').split('\t')
                rows.append((os.path.basename(d), c[1].replace('bridge_i.udut.', ''), num(c[2]), num(c[3]),
                             num(c[4]), num(c[5]), num(c[6]), num(c[7]), num(c[8])))
    print('== %s: FASTRISE lines %d on %d routes (frdiag failures %d: %s)' % (
        corner.upper(), len(rows), len(routes), len(fails), ' '.join(f[:40] for f in fails[:12])))
    meas = [r for r in rows if r[7] is not None]
    na_both = [r for r in rows if r[7] is None and r[8] is None]
    na_pol = [r for r in rows if r[7] is None and r[8] is not None]
    print('  measured %d; NA (no path back even blind: sender outside the design) %d; NA by polarity only %d' % (
        len(meas), len(na_both), len(na_pol)))
    if meas:
        mp = sorted(r[7] for r in meas)
        print('  margin_pol: min %d, p10 %d, median %d; rows < 0: %d' % (
            mp[0], mp[len(mp) // 10], mp[len(mp) // 2], sum(1 for m in mp if m < 0)))
        mb = sorted(r[8] for r in meas if r[8] is not None)
        print('  margin_blind (polarity-blind back walk, diagnostic only): min %d; rows < 0: %d' % (
            mb[0], sum(1 for m in mb if m < 0)))
        print('  smallest margin_pol:')
        for r in sorted(meas, key=lambda r: r[7])[:8]:
            print('    %6d  %-40s %-48s links %3d t_fill %5d t_exit_R %5d t_back %5d (blind %s)' % (
                r[7], r[0][2:40], r[1][:48], r[2], r[3], r[4], r[5], r[6]))
    if na_both:
        print('  NA lines (links histogram): %s' % sorted(
            {l: sum(1 for r in na_both if r[2] == l) for l in set(r[2] for r in na_both)}.items()))
    for r in na_pol[:10]:
        print('    NA-pol-only %-40s %-48s links %d blind %s' % (r[0][2:40], r[1][:48], r[2], r[6]))
    print()
