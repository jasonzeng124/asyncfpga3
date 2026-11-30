#!/bin/bash
# oracle_audit.sh REPO OUT -- the board agent's audit, 2026-11-30 (no board): for every v2 vector file of the suite
# (research/data/suite/vec/*.hex with a "// benchvec" header) that has a C source, run the suite's oracle at 1 and at
# 2 passes per call and compare each expected array with the array the vector file fills in. A kernel whose result
# is only its arrays ("void") and whose expected arrays equal the fill has a check that cannot see its stores.
R=${1:?repo}; T=${2:?out dir}; mkdir -p $T; cd $R
for V in research/data/suite/vec/*.hex; do
  head -1 $V | grep -q '^// benchvec' || continue; K=$(basename $V .hex)
  for r in 1 2; do
    ORACLE_RUNS=$r ORACLE_MEMOUT=$T/${K}_m$r.txt research/tools/suite/oracle_mem.sh $K $V > $T/${K}_e$r.txt 2> $T/${K}_err$r.txt || rm -f $T/${K}_m$r.txt
  done
done
python3 - $T <<'PY'
import sys, re, glob, os
T = sys.argv[1]
print("%-20s %5s %4s  %-22s %-22s %-18s %s" % ("kernel", "calls", "mems", "arrays the C changes", "back to the fill at 2", "same at 1 and 2", "result"))
for V in sorted(glob.glob('research/data/suite/vec/*.hex')):
    L = open(V).read().split('\n')
    if not L[0].startswith('// benchvec'):
        continue
    K = os.path.basename(V)[:-4]
    if not os.path.exists(T + '/%s_m1.txt' % K):
        print("%-20s no C source under this name (an RTL-simulation vector file): skipped" % K); continue
    W = int(re.search(r'words=(\d+)', L[0]).group(1))
    sizes = [int(x) for x in re.findall(r'\[(\d+)\]', L[1].split('memories')[1].split(';')[0])] if 'memories' in L[1] else []
    words = [w.lower() for l in L if not l.startswith('//') for w in l.split()]
    per = W + sum(sizes)
    if not sizes or len(words) % per:
        print("%-20s no array in the file's header: skipped" % K); continue
    def mem(f):
        d = {}
        for l in open(f):
            g = dict(re.findall(r'(\w+)=(\S+)', l))
            if 'call' in g:
                d[(int(g['call']), int(g['mem']))] = g['data'].split(',')
        return d
    m1, m2 = mem(T + '/%s_m1.txt' % K), mem(T + '/%s_m2.txt' % K)
    wr = deg = same = tot = 0
    for j in range(len(words) // per):
        off = j * per + W
        for mi, sz in enumerate(sizes):
            fill = [x.zfill(8) for x in words[off:off + sz]]; off += sz
            a1, a2 = m1.get((j, mi)), m2.get((j, mi))
            if a1 is None:
                continue
            tot += 1
            w = a1 != fill; wr += w
            deg += (w and a2 == fill); same += (w and a2 == a1)
    void = open(T + '/%s_e1.txt' % K).read().split()[:1] == ['void']
    flag = ""
    if void and wr == 0: flag = "  <-- void and no array changes: the check cannot see a store"
    elif void and deg == wr and wr: flag = "  <-- void and every changed array is back to the fill at 2 passes"
    print("%-20s %5d %4d  %-22s %-22s %-18s %s%s" % (K, len(words) // per, len(sizes), "%d of %d" % (wr, tot), deg, same, "void" if void else "has a result", flag))
PY
