#!/usr/bin/env python3
"""T256 (audit, own code): research's flow v16 vs v15 four-seed paragraph (7ce9063e46, 2026-12-01 19:25 UTC) from the
farm's result lines and auto/log.txt at a claude/cluster commit. v15 = suite13t_s5a_v15_<n><a|b> + resumes (not v15u2),
v16 = suite13t_s5a_v16_<n><a|b> + resumes; a later part's line supersedes an earlier one for the same (kernel, seed).
Pairs under two filters: 'pass' (status=PASS both sides, research's) and 'clean' (+ rule=clean, bits=EQUIVALENT).
Bench clock: every 'missed the bench clock (TIMING FAILED: X MHz)' line in the parts' */auto/log.txt, counted per task
dir and deduplicated per (base part, task number, line) in case a resume's log repeats its base's lines.
usage: v16.py CLUSTER_REF"""
import re, subprocess, sys, statistics as st, math
ref = sys.argv[1]
def git(*a): return subprocess.run(['git', '-C', '/tmp/bot/repo'] + list(a), capture_output=True, text=True).stdout
allp = git('ls-tree', '--name-only', ref + ':results').split()
def rank(p):
    m = re.search(r'_r(\d+)(b?)$', p); return (0, 0) if not m else (1 + int(m.group(1)), 1 if m.group(2) else 0)
def base(p): return re.sub(r'_r\d+b?$', '', p)
def parts(rx): return sorted([p for p in allp if re.fullmatch(rx, p)], key=lambda p: (base(p), rank(p)))
def load(ps):
    out = {}
    for p in ps:
        for t in git('ls-tree', '--name-only', '%s:results/%s' % (ref, p)).split():
            l = git('show', '%s:results/%s/%s/result.txt' % (ref, p, t)).split('\n')[0]; w = l.split()
            if len(w) < 3 or not w[1].isdigit(): continue
            kv = dict(re.findall(r'(\w+)=(\S+)', l)); kv['_part'] = '%s/%s' % (p, t); out[(w[0], w[1])] = kv
    return out
p15, p16 = parts(r'suite13t_s5a_v15_\d[ab](_r\d+b?)?'), parts(r'suite13t_s5a_v16_\d[ab](_r\d+b?)?')
A, B = load(p15), load(p16)
print('ref %s\nv15 parts %s\nv16 parts %s' % (git('rev-parse', '--short', ref).strip(), ' '.join(p15), ' '.join(p16)))
for nm, D in (('v15', A), ('v16', B)):
    for s in '1234':
        c = {}
        for k, kv in D.items():
            if k[1] == s: c[kv.get('status')] = c.get(kv.get('status'), 0) + 1
        print('  %s s%s %s' % (nm, s, dict(sorted(c.items(), key=str))))
print('v16 not PASS: %s' % ['%s s%s %s %s' % (k[0], k[1], kv.get('status'), kv['_part']) for k, kv in sorted(B.items()) if kv.get('status') != 'PASS'])
def ok(kv, mode): return kv.get('status') == 'PASS' and (mode == 'pass' or (kv.get('rule') == 'clean' and kv.get('bits') == 'EQUIVALENT'))
def gm(r): return math.exp(sum(map(math.log, r)) / len(r))
for mode in ('pass', 'clean'):
    for key in ('P', 'lat_call_sum_ns'):
        ks = sorted(k for k in A if k in B and ok(A[k], mode) and ok(B[k], mode) and A[k].get(key, '').isdigit() and B[k].get(key, '').isdigit())
        r = [int(B[k][key]) / int(A[k][key]) for k in ks]
        per = ' '.join('s%s %+.1f %% (%d)' % (s, 100 * (gm(rs) - 1), len(rs)) for s in '1234' for rs in [[x for k, x in zip(ks, r) if k[1] == s]] if rs)
        print('[%s] %s pairs %d over %d kernels: geomean %+.2f %%, median %+.2f %%, faster %d slower %d equal %d; by seed %s' % (mode, key, len(r), len(set(k[0] for k in ks)), 100 * (gm(r) - 1), 100 * (st.median(r) - 1), sum(x < 1 for x in r), sum(x > 1 for x in r), sum(x == 1 for x in r), per))
for nm, ps in (('v15', p15), ('v16', p16)):
    logs = [f for f in git('ls-tree', '-r', '--name-only', ref, 'results/').split('\n') if re.match(r'results/(%s)/[^/]+/auto/log.txt$' % '|'.join(map(re.escape, ps)), f)]
    hits = git('grep', '-h', '-n', 'missed the bench clock', ref, '--', *logs).strip().split('\n') if logs else []
    raw = [l for l in git('grep', 'missed the bench clock', ref, '--', *logs).split('\n') if l.strip()] if logs else []
    per, seen = {}, set()
    for l in raw:
        f, txt = l.split(':', 2)[1], l.split(':', 2)[2]
        pp, t = f.split('/')[1], f.split('/')[2]; key = (base(pp), t, txt.strip())
        per.setdefault(f, []).append(txt); seen.add(key)
    mhz = [float(m) for l in raw for m in re.findall(r'TIMING FAILED: ([\d.]+) MHz', l)]
    mhz_d = [float(re.search(r'([\d.]+) MHz', k[2]).group(1)) for k in seen if re.search(r'([\d.]+) MHz', k[2])]
    print('%s: task dirs with auto/log.txt %d; miss lines %d in %d task dirs; median %.1f MHz, min %.2f; deduplicated by (base part, task, line): %d lines in %d (base, task); median %.1f min %.2f' % (
        nm, len(logs), len(raw), len(per), st.median(mhz) if mhz else 0, min(mhz) if mhz else 0, len(seen), len(set(k[:2] for k in seen)), st.median(mhz_d) if mhz_d else 0, min(mhz_d) if mhz_d else 0))
ks = sorted(k for k in A if k in B and ok(A[k], 'pass') and ok(B[k], 'pass') and A[k].get('lat_call_sum_ns', '').isdigit() and B[k].get('lat_call_sum_ns', '').isdigit())
nv = [(k, A[k].get('nvec'), B[k].get('nvec')) for k in ks if A[k].get('nvec') != B[k].get('nvec')]
print('latency pairs (pass filter) with different nvec: %d %s' % (len(nv), ['%s s%s %s/%s' % (k[0], k[1], a, b) for k, a, b in nv]))
for f in ('suite13t_s5a_v16_3b/31', 'suite13t_s5a_v16_4b/2'):
    print(f, [re.sub(r'\s+', ' ', l)[-60:] for l in git('grep', '-h', 'missed the bench clock', ref, '--', 'results/%s/auto/log.txt' % f).strip().split('\n')])
