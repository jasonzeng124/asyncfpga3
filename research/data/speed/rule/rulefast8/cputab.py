"""cputab.py ROWS... -- CPU (user + sys, s) v3 -> v3+rulefast8_c per input and band, from cmp3.sh rows (route band vs_base
vs_old cpu_base cpu_new wall_base wall_new tag): each pass's pair, ratio new/base, the range over passes; totals per
pass over the inputs every pass has."""
import sys, collections
rows = collections.defaultdict(list); tags = []
for f in sys.argv[1:]:
    for l in open(f):
        c = l.rstrip("\n").split("\t")
        if len(c) < 9: continue
        rows[(c[0], c[1])].append((c[8], float(c[4]), float(c[5]), c[2], c[3]))
        if c[8] not in tags: tags.append(c[8])
print("route\tband\tv3_cpu_s (per pass)\tv3+c_cpu_s (per pass)\tratio range\tchecks")
tot = collections.defaultdict(lambda: [0.0, 0.0])
for k in sorted(rows):
    r = rows[k]
    rat = [n / b for _, b, n, _, _ in r]
    print(f"{k[0]}\t{k[1]}\t{' / '.join('%.1f' % b for _, b, _, _, _ in r)}\t{' / '.join('%.1f' % n for _, _, n, _, _ in r)}\t"
          f"{min(rat):.3f}-{max(rat):.3f}\t{','.join(sorted(set(v + '|' + o for _, _, _, v, o in r)))}")
for k in rows:
    for t, b, n, _, _ in rows[k]:
        tot[t][0] += b; tot[t][1] += n
for t in tags:
    b, n = tot[t]
    print(f"total pass {t} ({sum(1 for k in rows for x in rows[k] if x[0] == t)} runs)\t\t{b:.1f}\t{n:.1f}\t{n / b:.3f}")
