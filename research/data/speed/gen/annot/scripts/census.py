import sys, re, collections
P = [
 ('hdr', re.compile(r'^\(DELAYFILE$|^  \((SDFVERSION|DESIGN|VENDOR|PROGRAM) "[^"]*"\)$|^  \(DIVIDER /\)$|^  \(TIMESCALE 1ps\)$')),
 ('cell', re.compile(r'^  \(CELL \(CELLTYPE "(\w+)"\) \(INSTANCE ([^\s()]*)\)$')),
 ('delay', re.compile(r'^    \(DELAY \(ABSOLUTE$')),
 ('io', re.compile(r'^        \(IOPATH (\w+) (\w+) \((\d+):(\d+):(\d+)\) \((\d+):(\d+):(\d+)\)\)$')),
 ('ic', re.compile(r'^        \(INTERCONNECT (\S+) (\S+) \((\d+):(\d+):(\d+)\) \((\d+):(\d+):(\d+)\)\)?$')),
 ('dclose', re.compile(r'^    \)\)$')),
 ('tc', re.compile(r'^    \(TIMINGCHECK$')),
 ('sh', re.compile(r'^      \(SETUPHOLD \((posedge|negedge) (\w+)\) \((posedge|negedge) (\w+)\) \((-?\d+):(-?\d+):(-?\d+)\) \((-?\d+):(-?\d+):(-?\d+)\)\)$')),
 ('tclose', re.compile(r'^    \)$')),
 ('cclose', re.compile(r'^  \)$')),
 ('fclose', re.compile(r'^\)$')),
]
for path in sys.argv[1:]:
    cnt = collections.Counter(); other = []; ct = None
    cellio = collections.Counter(); shc = collections.Counter(); icterm = 0; icn = 0
    for ln, l in enumerate(open(path), 1):
        l = l.rstrip('\n')
        for k, rx in P:
            m = rx.match(l)
            if m:
                cnt[k] += 1
                if k == 'cell': ct = m.group(1)
                if k == 'io': cellio[(ct, re.sub(r'\d+$','#',m.group(1)), re.sub(r'\d+$','#',m.group(2)))] += 1
                if k == 'sh': shc[(ct, m.group(1), re.sub(r'\d+$','#',m.group(2)), m.group(3), m.group(4))] += 1
                if k == 'ic': icn += 1; icterm += l.endswith('))')
                break
        else:
            other.append((ln, l[:120]))
    print('==', path, dict(cnt), 'unclassified', len(other), 'ic closed', icterm, 'of', icn)
    for o in other[:5]: print('   OTHER', o)
    print('   IOPATH kinds:', sorted(cellio.items()))
    print('   SETUPHOLD kinds:', sorted(shc.items()))
