# count_bits.py: per farm auto_size log, bitstreams made by the OLD flow (every build: lane2.sh/build_bench.sh; every
# trim-step / partial-retry / re-apply mkbit) vs the NEW flow (mkbit at l2run, once per FASM content: an l2run that is a
# stack-memo hit has the FASM of an earlier l2run -> no new bit; others counted as one new bit each, an upper bound).
import re, subprocess, sys, collections
files = [l.strip() for l in open(sys.argv[1])]
agg = collections.defaultdict(lambda: [0, 0, 0, 0])   # kind -> [logs, old, new, l2run]
for f in files:
    try:
        t = subprocess.run(['git', 'show', 'origin/claude/cluster:' + f], capture_output=True, text=True).stdout
    except Exception:
        continue
    builds = len(re.findall(r'^it \S+ \S+ [0-9a-f]{8} P=NORUN', t, re.M))
    tsteps = len(re.findall(r'^trim: it \S+ step \d+: \d+ chain\(s\) moved', t, re.M))
    tretry = len(re.findall(r'^trim: it \S+ step \d+ opened .* kept', t, re.M))
    treap = len(re.findall(r'^trim: it \S+ re-applied', t, re.M))
    l2 = len(re.findall(r'^(final it \S+|trim: it \S+ round \d+: P=)', t, re.M))
    memo = len(re.findall(r'^ckpt: it \S+ stack from memo', t, re.M))
    old = builds + tsteps + tretry + treap
    new = min(old, max(l2 - memo, 0))
    kind = re.match(r'[a-z]+', f.split('/')[1]).group(0)
    a = agg[kind]; a[0] += 1; a[1] += old; a[2] += new; a[3] += l2
tot = [0, 0, 0, 0]
for k in sorted(agg, key=lambda k: -agg[k][1]):
    a = agg[k]; tot = [x + y for x, y in zip(tot, a)]
    print(f"{k:12s} logs {a[0]:5d} old_bits {a[1]:6d} ({a[1]/a[0]:.1f}/log) new_bits {a[2]:6d} ({a[2]/a[0]:.1f}/log) l2run {a[3]}")
print(f"TOTAL logs {tot[0]} old_bits {tot[1]} new_bits {tot[2]} -> {100*(1-tot[2]/max(tot[1],1)):.0f}% fewer bitstreams")
