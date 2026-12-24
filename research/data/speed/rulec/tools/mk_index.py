#!/usr/bin/env python3
"""mk_index.py PACKDIR > INDEX.tsv -- one row per corpus pack (NAME.tar.xz): provenance from knobs.txt, the reference
rule's CPU per band (user+sys from /usr/bin/time, CA_JOBS=1, on a contended node: CPU, not wall), the proposal's size
(sized lines in rule/sizes.vh, rows of rule/negative_sized.tsv), pack bytes and md5."""
import sys, os, tarfile, hashlib, re
d = sys.argv[1]
print('\t'.join('name kind nextpnr cpu_s_0.20 cpu_s_0.31 wall_s_0.20 wall_s_0.31 sdf_arcs measured_lines verify_runs_0.20 verify_runs_0.31 sized_lines negatives bytes md5 note'.split()))
for f in sorted(os.listdir(d)):
    if not f.endswith('.tar.xz'):
        continue
    p = os.path.join(d, f); n = f[:-7]
    md5 = hashlib.md5(open(p, 'rb').read()).hexdigest()
    k, cpu, wall, sized, neg, arcs, meas, nver = {}, {}, {}, '-', '-', '-', '-', {}
    with tarfile.open(p) as t:
        def rd(m):
            try:
                return t.extractfile(n + '/' + m).read().decode()
            except KeyError:
                return None
        for line in (rd('knobs.txt') or '').splitlines():
            a, _, b = line.partition(' ')
            k[a] = b
        for b in ('0.20', '0.31'):
            s = rd('time_%s.txt' % b) or ''
            m = re.search(r'wall ([\d.]+) user ([\d.]+) sys ([\d.]+)', s)
            cpu[b] = '%.1f' % (float(m.group(2)) + float(m.group(3))) if m else '-'
            wall[b] = m.group(1) if m else '-'
        s = rd('rule_0.20/report.txt') or ''
        a = [int(m.group(1)) for m in re.finditer(r'\s(\d+) arcs$', s, re.M)]
        arcs = str(sum(a)) if a else '-'
        s = rd('rule_0.20/lines.tsv')
        if s is not None:
            meas = str(sum(1 for l in s.splitlines()[1:] if l.split('\t')[1:2] and l.split('\t')[1] != '0'))
        for b in ('0.20', '0.31'):
            m = re.search(r'^iterations (\d+)', rd('rule_%s/verify.txt' % b) or '', re.M)
            nver[b] = m.group(1) if m else '-'
        s = rd('rule/sizes.vh')
        if s is not None:
            sized = str(sum(1 for l in s.splitlines() if l.startswith('`define')))
        s = rd('rule/negative_sized.tsv')
        if s is not None:
            neg = str(sum(1 for l in s.splitlines() if l.strip() and not l.startswith(('#', 'rule\t'))))
    print('\t'.join([n, k.get('kind', '-'), k.get('nextpnr', '-'), cpu['0.20'], cpu['0.31'], wall['0.20'], wall['0.31'],
                     arcs, meas, nver['0.20'], nver['0.31'], sized, neg, str(os.path.getsize(p)), md5, k.get('note', '')]))
