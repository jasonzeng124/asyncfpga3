#!/usr/bin/env python3
"""fmt_cmp.py GEN_DIR WORK -- stage 6: bench.c's 4-state $display formatters (fmt_d %0d, fmt_h %08h / %0h, the BENCHRES
fields' slices) against vvp on 400 seeded random 32-bit 4-state words (x / z whole, partial, single bits).  Prints
FMT_SAME n or the first differences.  iverilog 12, gcc."""
import random, subprocess, sys, os, re
gen, w = sys.argv[1], sys.argv[2]
os.makedirs(w, exist_ok=True)
r = random.Random(5); vals = []
for i in range(400):
    kind = r.randrange(6); a = r.getrandbits(32); b = 0
    if kind == 1: b = r.getrandbits(32)
    elif kind == 2: b = 0xffffffff
    elif kind == 3: b = 0xffffffff; a = r.choice([0, 0xffffffff, r.getrandbits(32)])
    elif kind == 4: b = 1 << r.randrange(32)
    elif kind == 5: a = r.getrandbits(r.randrange(1, 32)); b = 0 if r.random() < .5 else (r.getrandbits(4) << r.randrange(28)) & 0xffffffff
    vals.append((a & 0xffffffff, b & 0xffffffff))
with open(os.path.join(w, 't2.v'), 'w') as f:
    f.write('module t; reg [31:0] v;\ninitial begin\n')
    for a, b in vals:   # bench.c's w4: (a, b) = 0 (0,0) 1 (1,0) z (0,1) x (1,1)
        s = ''.join('01zx'[((a >> k) & 1) | (((b >> k) & 1) << 1)] for k in range(31, -1, -1))
        f.write("v = 32'b%s; $display(\"%%0d|%%08h|%%0h|%%0d|%%0d|%%0d|%%0d\", v, v, v, v[31:16], v[7:7], v[10:8], v[3:3]);\n" % s)
    f.write('end endmodule\n')
src = open(os.path.join(gen, 'bench.c')).read()
fns = ''.join(m.group(0) for m in re.finditer(r'^static void fmt_[dh]\(.*?^}\n', src, re.S | re.M))
with open(os.path.join(w, 't2.c'), 'w') as f:
    f.write('#include <stdio.h>\n#include <stdint.h>\n#include <string.h>\ntypedef struct { uint32_t a, b; } w4;\n')
    f.write('static const unsigned VA[][2]={%s};\n' % ','.join('{%du,%du}' % v for v in vals))
    f.write('static w4 sl(w4 v, int hi, int lo) { int n = hi - lo + 1; uint32_t m = n >= 32 ? ~0u : ((1u << n) - 1); w4 r = {(v.a >> lo) & m, (v.b >> lo) & m}; return r; }\n')
    f.write(fns)
    f.write('int main(void){ for (unsigned i=0;i<sizeof VA/sizeof VA[0];i++){ w4 v={VA[i][0],VA[i][1]}; char a[40],b[40],c[40],d[40],e[8],f[8],g[8];\n'
            ' fmt_d(a,v,32); fmt_h(b,v,32,1); fmt_h(c,v,32,0); fmt_d(d,sl(v,31,16),16); fmt_d(e,sl(v,7,7),1); fmt_d(f,sl(v,10,8),3); fmt_d(g,sl(v,3,3),1);\n'
            ' printf("%s|%s|%s|%s|%s|%s|%s\\n",a,b,c,d,e,f,g);} return 0; }\n')
subprocess.run(['gcc', '-O1', '-o', 't2', 't2.c'], cwd=w, check=True)
co = subprocess.run(['./t2'], cwd=w, capture_output=True, text=True).stdout
subprocess.run(['iverilog', '-o', 't2.vvp', 't2.v'], cwd=w, check=True)
vo = subprocess.run(['vvp', '-n', 't2.vvp'], cwd=w, capture_output=True, text=True).stdout
if co == vo:
    print('FMT_SAME %d lines (%d with x / z characters)' % (len(vo.splitlines()), sum(1 for l in vo.splitlines() if re.search('[xXzZ]', l))))
else:
    for x, y in zip(co.splitlines(), vo.splitlines()):
        if x != y: print('gen', x, 'vvp', y)
