# mk_tables.py BAR_ROWS KE_ROWS -- markdown tables for README.md from the bar rows (cmpab2.sh SBS=1) and the
# knife-edge rows (ke_cmp.sh); ratio = NEW CPU / OLD CPU (user + sys of the whole rule run), per kernel min / max / mean.
import sys, statistics as st
bar = [l.rstrip('\n').split('\t') for l in open(sys.argv[1]) if l.strip()]
print('| round | band | verdict | OLD CPU s | NEW CPU s | NEW/OLD |'); print('|---|---|---|---|---|---|')
for r in bar: print(f'| {r[0]} | {r[1]} | {r[2]} | {float(r[3]):.1f} | {float(r[4]):.1f} | {float(r[5]):.3f} |')
print()
by = {}
for r in bar: by.setdefault(r[0].split('/')[0], []).append((float(r[3]), float(r[4])))
print('| kernel | pairs | OLD CPU s (sum) | NEW CPU s (sum) | ratio of sums | ratio min - max | mean of ratios |'); print('|---|---|---|---|---|---|---|')
allr = []
for k, v in by.items():
    rs = [n / o for o, n in v]; allr += rs
    so, sn = sum(o for o, n in v), sum(n for o, n in v)
    print(f'| {k} | {len(v)} | {so:.1f} | {sn:.1f} | {sn / so:.3f} | {min(rs):.3f} - {max(rs):.3f} | {st.mean(rs):.3f} |')
so, sn = sum(float(r[3]) for r in bar), sum(float(r[4]) for r in bar)
print(f'| all | {len(bar)} | {so:.1f} | {sn:.1f} | {sn / so:.3f} | {min(allr):.3f} - {max(allr):.3f} | {st.mean(allr):.3f} |')
print()
if len(sys.argv) > 2:
    ke = [l.rstrip('\n').split('\t') for l in open(sys.argv[2]) if l.strip()]
    print('| round | knife-edge rule, OLD vs NEW | OLD CPU s | NEW CPU s | ke_rule\'s last line (NEW) |'); print('|---|---|---|---|---|')
    for r in ke: print(f'| {r[0]} | {r[1]} | {float(r[2]):.1f} | {float(r[3]):.1f} | {r[6] if len(r) > 6 else ""} |')
