#!/usr/bin/env python3
"""Join the emission scan (em_all.raw: idx md5_base md5_m3 md5_head tok_b tok_m3 tok_h st_b st_m3 st_h) with the fixture
list, the fixture md5s, and the flow's memo tables (every fixture the flow builds must have its md5 in one;
research/tools/suite/suite_one.sh AUTO_PROVED_RW=cache). Prints per-dir summary, changed list and memo coverage."""
import sys, collections
W = sys.argv[1]; R = sys.argv[2]
fx = [l.strip() for l in open(f"{W}/fx_head.txt")]
em = {}
for l in open(f"{W}/em_all.raw"):
    p = l.split(); em[int(p[0])] = p
md5 = {}
for l in open(f"{W}/fx_md5.txt"):
    m, f = l.split(); md5.setdefault(m, []).append(f)
def cls(f):
    if f.endswith('/comp/handshake_transformed.mlir'): return f.rsplit('/', 3)[0]
    return f.rsplit('/', 1)[0]
per = collections.defaultdict(lambda: collections.Counter())
changed = []
for i, f in enumerate(fx, 1):
    p = em[i]; c = cls(f)
    if 'fail' in p[7:10]:
        st = 'fail' if p[7:10] == ['fail'] * 3 else 'MIXED-FAIL'
    else:
        st = 'same' if p[1] == p[2] == p[3] else 'CHANGED'
    if p[2] != p[3]: st += '+M3!=HEAD'
    per[c][st] += 1
    if st.startswith('CHANGED') or st == 'MIXED-FAIL' or 'HEAD' in st: changed.append((f, p))
print("## per directory (handshake-dialect .mlir files tracked at 40cb99c87a): status counts")
for c in sorted(per): print(f"{c}\t" + " ".join(f"{k}={v}" for k, v in sorted(per[c].items())))
print("\n## fixtures whose emission differs between fcb428e871^ and fcb428e871 / HEAD (or fail on one side only)")
for f, p in changed: print(f, *p[1:])
print("\n## the flow's memo tables: every input md5 -> committed fixture(s) and the scan's verdict")
idx = {f: i for i, f in enumerate(fx, 1)}
for t in ["research/data/autorw/cache_v11.tsv", "research/data/validation/autorw/cache_val.tsv",
          "research/data/autorw/cache.tsv", "research/data/autorw/cache_u2.tsv"]:
    cnt = collections.Counter(); rows = []
    for l in list(open(f"{R}/{t}"))[1:]:
        m, k = l.split('\t')[:2]
        fs = md5.get(m, [])
        if not fs: cnt['no committed file with this md5'] += 1; rows.append(f"  NOFILE {k} {m}"); continue
        p = em[idx[fs[0]]]
        st = 'fail' if 'fail' in p[7:10] else ('same' if p[1] == p[2] == p[3] else 'CHANGED')
        cnt[st] += 1
        if st == 'CHANGED': rows.append(f"  CHANGED {k} {' '.join(fs)}")
    print(f"{t}: " + " ".join(f"{k}={v}" for k, v in sorted(cnt.items())))
    for r in rows: print(r)
