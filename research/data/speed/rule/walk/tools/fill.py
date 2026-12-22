# fill.py: put the final rows into keep/README.md (@PASS2@ @KE@ @CPU@ @END@) and copy them to keep/rows.
import collections, shutil, subprocess
K = '/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_walk/keep'; R = '/tmp/bot/runs/rule_walk'
shutil.copy(f'{R}/bar2/rows.tsv', f'{K}/rows/bar2_pass2_side_by_side.tsv'); shutil.copy(f'{R}/ke/rows_ke.tsv', f'{K}/rows/rows_ke.tsv')
rd = lambda f: [l.rstrip('\n').split('\t') for l in open(f) if l.strip()]
b1, b2, ke = rd(f'{K}/rows/bar1_pass1_sequential.tsv'), rd(f'{K}/rows/bar2_pass2_side_by_side.tsv'), rd(f'{K}/rows/rows_ke.tsv')
p2same = sum(r[2].startswith('SAME') for r in b2)
pass2 = f'{p2same} / {len(b2)} SAME' + ('' if p2same == len(b2) else ' (' + ', '.join(f'{r[0]} {r[1]} {r[2]}' for r in b2 if not r[2].startswith('SAME')) + ')')
kesame = sum(r[1].startswith('SAME') for r in ke)
ke_s = f'{kesame} / {len(ke)} SAME (10 files + stdout): ' + ', '.join(r[0] for r in ke) + \
    ('' if kesame == len(ke) else ' -- NOT SAME: ' + ', '.join(f'{r[0]} {r[1]}' for r in ke if not r[1].startswith('SAME')))
ke_s += '; CPU OLD -> NEW (s): ' + ', '.join(f'{r[0]} {r[2]} -> {r[3]}' for r in ke)
c1 = {(r[0], r[1]): (float(r[3]), float(r[4])) for r in b1}; c2 = {(r[0], r[1]): (float(r[3]), float(r[4])) for r in b2}
rows = ['| input | band | pass 1 (sequential) OLD -> NEW s | ratio | pass 2 (side by side) OLD -> NEW s | ratio |', '|---|---|---|---|---|---|']
for k in sorted(c1, key=lambda k: (k[0].split('/')[0], k[0], k[1])):
    a = c1[k]; b = c2.get(k)
    rows.append(f'| {k[0]} | {k[1]} | {a[0]:.1f} -> {a[1]:.1f} | {a[1] / a[0]:.3f} | ' + (f'{b[0]:.1f} -> {b[1]:.1f} | {b[1] / b[0]:.3f} |' if b else '- | - |'))
def tot(c, pre):
    ks = [k for k in c if k[0].startswith(pre)]
    o, n = sum(c[k][0] for k in ks), sum(c[k][1] for k in ks)
    return o, n, len(ks)
lines = []
for pre in ('horner', 'usqrt', 'fibcall', ''):
    o1, n1, m1 = tot(c1, pre); o2, n2, m2 = tot(c2, pre)
    lines.append(f'| **{pre or "all"}** | sum | {o1:.0f} -> {n1:.0f} ({m1}) | {n1 / o1:.3f} | ' + (f'{o2:.0f} -> {n2:.0f} ({m2}) | {n2 / o2:.3f} |' if m2 else '- | - |'))
cpu = '\n'.join(rows + lines) + '''
(user + sys of the whole rule, parent + forks; /usr/bin/time; CA_JOBS=1; load 36-70 on the 16-CPU node. Pass 2 ran the
two side by side, so both saw the same load.)
Expected from the per-call measurement (rows/twalk_selfcheck_summary.txt, thread CPU of both codes on the same calls in one
process): horner x8 -0.86 to -0.88 s a round (twalk 1.31-1.55 s -> 0.46-0.67 s, 2.3-2.9x), usqrt -4 / -14 ms, fibcall
+41 ms. Against a horner round's ~440-800 s that is 0.1-0.2 %: inside the scatter above, which is what the rows show.'''
end = subprocess.run(['date', '-u', '+%H:%M'], capture_output=True, text=True).stdout.strip()
p = f'{K}/README.md'; s = open(p).read()
s = s.replace('@PASS2@', pass2).replace('@KE@', ke_s).replace('@CPU@', cpu).replace('@END@', end)
open(p, 'w').write(s)
print(pass2); print(ke_s); print(cpu)
