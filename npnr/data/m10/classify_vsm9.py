#!/usr/bin/env python3
# classify_vsm9.py -- for every DIFFER line of runs/m10/vsm9.txt: does the file still differ from m9's once timings
# ("12.3 s", "12.3s", "(1.2 cpu)", "in 4 s", any decimal fraction, max RSS, column padding), m10's corner label b1_c0_i0 (m9: b1_c1_i0.20 / b1_c1_i0) and the
# runs/m10 -> runs/m9 path are masked?  Prints the files that do, with their first differing lines.
import re, sys, os
B = os.path.expanduser('~/dev2/proj/afpga-npnr/runs')
T = re.compile(rb'\d+(\.\d+)?(e[-+]?\d+)? ?(s|ms|KB)\b|\(\d+(\.\d+)? cpu\)|\d+(\.\d+)?s \(cpu \d+(\.\d+)?s\)')
def norm(p, m10):
    x = open(p, 'rb').read()
    if m10: x = x.replace(b'runs/m10/', b'runs/m9/').replace(b'/m10/', b'/m9/')
    x = x.replace(b'b1_c1_i0.20', b'LABEL').replace(b'b1_c0_i0', b'LABEL').replace(b'b1_c1_i0', b'LABEL')
    # timings: every decimal fraction, maxrss / KB counts, and the column padding around them
    return [re.sub(rb'\s+', b' ', re.sub(rb'maxrss_kb \d+|\d+ KB', b'M', re.sub(rb'\d+\.\d+(e[-+]?\d+)?', b'F', T.sub(b'T', l)))) for l in x.splitlines()]
sec = None; n = 0; left = []
for line in open(f'{B}/m10/vsm9.txt'):
    if line.startswith('=== '): sec = line[4:].strip(); continue
    if not line.startswith('   DIFFER ') and not re.match(r'^\S+: \d+ common', line): continue
    if re.match(r'^\S+: \d+ common', line): top = line.split(':')[0]; continue
    f = line.split('DIFFER ', 1)[1].strip(); n += 1
    a, b = norm(f'{B}/m9/{sec}/{top}/{f}', False), norm(f'{B}/m10/{sec}/{top}/{f}', True)
    if a != b:
        d = [(i, x, y) for i, (x, y) in enumerate(zip(a, b)) if x != y][:2]
        left.append(f'{sec}/{top}/{f}: lines {len(a)} / {len(b)}; ' + ' | '.join(f'{i+1}: {x[:120]!r} -> {y[:120]!r}' for i, x, y in d))
print(f'{n} differing files; {n - len(left)} equal once timings, the label and the path are masked; {len(left)} still differ:')
for l in left: print('  ' + l)
