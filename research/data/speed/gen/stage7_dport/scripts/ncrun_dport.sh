#!/bin/bash
# ncrun_dport.sh O RUNG META NC -- stage 7: stage 6's ncrun.sh with the pre-adder's defects.  A negative control on one
# judged run of a gs_task.sh GS_KEEP=1 output O: the run's generated code
# (O/bin/KEY: net_gen.c + the runtime) rebuilt with ONE defect NC in the runtime, run with the same delays and plusargs
# (vvp_full/args.txt, written by vvpfull.sh), its run.log compared with vvp's whole-run log (vvp_full/vvp.log).
# A control counts when the clean binary is IDENTICAL there (vvp_full/cmp.txt) and the control's is not.
#   x_hang   : bs[1] x read as HANG (nhang++, the reset sequence) -- the obvious wrong model of item 1
#   x_str    : bs[1] x printed "XXXX" (control flow as the clean model)
#   bc_ign   : BCASC ignored in a combinational DSP48E1 (b_used = B)
#   pb_nowrite: RAMB18 port B write dropped (the clean edge with WEB = 15)
#   dp_sub   : the pre-adder subtracts, AD = D - A (prims.v's GLS_DSP_PREADD_FAULT=1): a wrong pre-adder sign
#   dp_dign  : D ignored, AD = A (a DPORT cell simulated as DPORT = 0)
set -uo pipefail
O=$1; r=$2; m=$3; nc=$4
W=$O/g/$r; X=$O/g/${r}_m$m; Y=$X/vvp_full; N=$X/nc_$nc; rm -rf "$N"; mkdir -p "$N"
# gs_task v2 with gensim.sh: net_gen.c in the rung's gen/, the runtime beside the binary
cp "$W/gen/net_gen.c" "$N/"; cp "$(dirname "$(cat "$W/bin.txt")")"/{rt.c,rt_ext.c,bench.c,bench_dyn.c} "$N/"
python3 - "$N" "$nc" <<'PY'
import sys
d, nc = sys.argv[1], sys.argv[2]
E = {'x_hang': ('bench.c', [('if (done == 0) {\n            nhang++;', 'if (done != 1) {\n            nhang++;'),
                            ('done == 1 ? "DONE"[c] : done == 0 ? "HANG"[c] : ("DONE"[c] & "HANG"[c])', 'done == 1 ? "DONE"[c] : "HANG"[c]')]),
     'x_str': ('bench.c', [('("DONE"[c] & "HANG"[c])', "'X'")]),
     'pb_nowrite': ('rt_ext.c', [('m->ma[i] = dinb.a; m->mb[i] = dinb.b;', ';')]),
     'dp_sub': ('rt_ext.c', [('else { d->mula.v = (d->dd.v + d->apre.v) & M64(25); d->mula.x = 0; }',
                             'else { d->mula.v = (d->dd.v - d->apre.v) & M64(25); d->mula.x = 0; }')]),
     'dp_dign': ('rt_ext.c', [('else { d->mula.v = (d->dd.v + d->apre.v) & M64(25); d->mula.x = 0; }',
                              'else { d->mula.v = d->apre.v & M64(25); d->mula.x = 0; }')]),
     'bc_ign': ('rt_ext.c', [('if ((g == DG_BCIN) != !!(dsp_cfg[k] & DSP_BCASCF)) break;\n        w64s(&d->b, bit, v);', 'if (g == DG_BCIN) break;\n        w64s(&d->b, bit, v);')])}
f, reps = E[nc]
p = d + '/' + f; s = open(p).read()
for a, b in reps:
    assert s.count(a) == 1, (nc, a); s = s.replace(a, b)
open(p, 'w').write(s)
PY
[ $? = 0 ] || { echo "NC $nc: pattern did not apply" | tee "$N/cmp.txt"; exit 1; }
( cd "$N" && gcc -O1 -w -o gensim rt.c -lm ) || { echo "gcc failed" > "$N/cmp.txt"; exit 1; }
export GENSIM_BENCH_SRC=${R:?set R to the tree gs_task ran from}/cells/gls/ps/ps7_bench.v GENSIM_TB_SRC=${R:?set R to the tree gs_task ran from}/cells/gls/ps/tb_ps.v
( cd "$N" && ./gensim -d "$W/gen/delays.bin" $(cat "$Y/args.txt") > run.log 2> gensim.err ); rc=$?
if cmp -s "$N/run.log" "$Y/vvp.log"; then res=IDENTICAL; else res=DIFFERENT; fi
{ echo "NC $nc rung=$r meta=$m rc=$rc: $res against vvp (clean: $(head -1 "$Y/cmp.txt" | cut -d' ' -f1)); lines $(wc -l < "$N/run.log") vs vvp $(wc -l < "$Y/vvp.log")"
  diff "$Y/vvp.log" "$N/run.log" | head -8; } > "$N/cmp.txt"
head -3 "$N/cmp.txt"
