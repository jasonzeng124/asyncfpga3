#!/usr/bin/env python3
"""cvcprep_dyn.py GLSDIR HOSTV OUTDIR -- copies of the 8acc13adfc GLS sources for OSS CVC on the Dynamatic host bench.
Only the rewrites CVC needs (research/data/speed/cvc/README.md items 2-4), written independently of cvc_prep.py:
  prims.v     : the DSP48E1 specify block (parameter path delays: CVC error 777) kept only under `ifndef CVC_NO_DSP_SPECIFY
                (no DSP in fibcall); fid_core.vh copied unchanged (no generate-free variants: 1114 LUTs, try as is)
  tb_ps.v     : $sdf_annotate (CVC runs it at compile time whatever `if` surrounds it) kept only under `ifndef CVC_NO_SDF
  dynsil_ps7.v: `task automatic` -> `task` (load / rd: one caller, the main initial block; no recursion)"""
import os, sys
gls, hostv, out = sys.argv[1:4]
os.makedirs(out, exist_ok=True)
pr = open(os.path.join(gls, 'prims.v')).read()
d = pr.index('module DSP48E1_DSP48E1'); s = pr.index('    specify', d); e = pr.index('endspecify', s) + len('endspecify')
pr = pr[:s] + '`ifndef CVC_NO_DSP_SPECIFY\n' + pr[s:e] + '\n`endif' + pr[e:]
open(os.path.join(out, 'prims.v'), 'w').write(pr)
open(os.path.join(out, 'fid_core.vh'), 'w').write(open(os.path.join(gls, 'fid_core.vh')).read())
tb = open(os.path.join(gls, 'ps', 'tb_ps.v')).read()
old = '        if (annotate) begin $sdf_annotate("annot.sdf", dut); $display("# sdf annotate done"); end\n'
assert tb.count(old) == 1
open(os.path.join(out, 'tb_ps.v'), 'w').write(tb.replace(old, '`ifndef CVC_NO_SDF\n' + old + '`endif\n'))
h = open(hostv).read()
assert h.count('    task automatic ') == 2
open(os.path.join(out, 'dynsil_ps7.v'), 'w').write(h.replace('    task automatic ', '    task '))
print('ok')
