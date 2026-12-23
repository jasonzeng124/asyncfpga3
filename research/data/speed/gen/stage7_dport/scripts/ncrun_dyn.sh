#!/bin/bash
# ncrun_dyn.sh O SNAP P M NC -- stage 7: a negative control on one fresh-vvp run of a Dynamatic dg_task.sh output O
# (step 5: O/vv/vvp/pP_mM.log, the reference).  SNAP is a hard-link copy of O taken once the generator was built
# (dg_task.sh deletes net_gen.c / delays.bin / the netlists at its end): its sim/ (net_gen.c + the runtime as gbuild copied
# it) is rebuilt twice, clean and with ONE defect NC in rt_ext.c, and both run as dg_task.sh's grun runs the binary (cwd
# the build's gls/, the same plusargs).  A control counts when the clean rebuild is IDENTICAL to vvp's log and the
# defective one is not -- on the run log, and on the net-trace window (below).  R = the tree dg_task ran from.
#   m_ign  : MREG ignored (mv follows the multiplier at once, no mr register)
#   cem_ign: CEM ignored (mr loads rm at every clean edge)
set -uo pipefail
O=$(cd "$1" && pwd); SN=$(cd "$2" && pwd); P=$3; M=$4; nc=$5; R=${R:?set R to the tree dg_task ran from}
K=$(sed -n 's/^.* dg_task [av] [0-9]*: \([^ ]*\) s\([0-9]*\) .*/\1_s\2/p' "$O/log.txt" | head -1)
B=$SN/dyn38/$K; V=$O/vv/vvp/p${P}_m$M.log; N=$O/nc/${nc}_p${P}_m$M; rm -rf "$N"; mkdir -p "$N"
[ -s "$V" ] || { echo "no vvp log $V" | tee "$N/cmp.txt"; exit 1; }
NW=$(cat "$B/nwords"); TCM=$(python3 -c "print(max(int(x, 16) for x in open('$B/tcall.hex').read().split()))")
one() {   # one DIR: build DIR/gensim from DIR's sources, run it, log DIR/run.log
  local d=$1
  ( cd "$d" && gcc -O1 -w -o gensim rt.c -lm ) || { echo "gcc failed" > "$d/run.log"; return 1; }
  mkdir -p "$d/mem"
  ( cd "$B/gls" && GENSIM_BENCH_SRC=$B/host/dynsil_ps7.v GENSIM_TB_SRC=$R/cells/gls/ps/tb_ps.v "$d/gensim" -d "$SN/sim/delays.bin" \
      +FCLK_PS=$P +NWORDS=$NW +VECFILE=$B/vec.hex +TCFILE=$B/tcall.hex +TCALL=$TCM +MEMDIR=$B/mem +MEMOUT=$d/mem +META_SEED=$M \
      +TEND=200000000 > "$d/run.log" 2> "$d/gensim.err" ); echo $? > "$d/rc.txt"
}
for d in clean "$nc"; do mkdir -p "$N/$d"; cp "$SN/sim/"{net_gen.c,rt.c,rt_ext.c,bench.c,bench_dyn.c} "$N/$d/"; done
python3 - "$N/$nc/rt_ext.c" "$nc" <<'PY'
import sys
p, nc = sys.argv[1], sys.argv[2]
E = {'m_ign': [('    if (!(dsp_cfg[k] & DSP_MREGF)) rg_mv(k, m);', '    rg_mv(k, m);'),
               ('            if (dsp_cfg[k] & DSP_MREGF) {                // stage 7', '            if (0) {                // NC m_ign, was stage 7')],
     'cem_ign': [('                else if (r->ctl[CT_CEM] == V1) { r->n_m = r->rm; rg_nba(k, 4, RN_NM); }',
                  '                else { r->n_m = r->rm; rg_nba(k, 4, RN_NM); }')]}
s = open(p).read()
for a, b in E[nc]:
    assert s.count(a) == 1, (nc, a); s = s.replace(a, b)
open(p, 'w').write(s)
PY
[ $? = 0 ] || { echo "NC $nc: pattern did not apply" | tee "$N/cmp.txt"; exit 1; }
one "$N/clean"; one "$N/$nc"
# the snapshot's path in the log ($readmemh warnings, the $finish line) is the run's own: written back before the compare
for d in clean "$nc"; do sed -i "s|$SN/|$O/|g" "$N/$d/run.log"; done
c=$(cmp -s "$N/clean/run.log" "$V" && echo IDENTICAL || echo DIFFERENT); x=$(cmp -s "$N/$nc/run.log" "$V" && echo IDENTICAL || echo DIFFERENT)
{ echo "NC $nc $K p$P m$M: clean rebuild $c, control $x against fresh vvp (lines vvp $(wc -l < "$V"), clean $(wc -l < "$N/clean/run.log"), control $(wc -l < "$N/$nc/run.log"); rc $(cat "$N/clean/rc.txt") / $(cat "$N/$nc/rc.txt"))"
  diff "$V" "$N/$nc/run.log" | head -8; } > "$N/cmp.txt"
# the net-trace window as dg_task.sh step 5 takes it (every depth-1 net of tb_ps.dut, [0, NC_TRPS], default 3 us): a
# FRESH vvp of the window (iverilog with suite/zz_dump2.v, compiled once per snapshot) against each binary's -trace,
# cmp_trace.py.  The run log alone cannot see a defect the design's handshakes absorb (edn_fir: an M register that is
# skipped or ignores CEM changes no result, only when P moves), the trace can.
TR1=${NC_TRPS:-3000000}; T=$SN/nc_trace; mkdir -p "$T"; G=$R/cells/gls
if [ ! -s "$T/dump.vvp" ]; then
  cp "$R/research/data/speed/gen/suite/zz_dump2.v" "$T/"
  ( cd "$B/gls" && iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -DDYN38_TOP=tb_ps.dut -I"$G" -I. -o "$T/dump.vvp" "$G/ps/tb_ps.v" \
      netlist_baked.v "$G/prims.v" "$B/host/dynsil_ps7.v" dyn38_mem.v "$T/zz_dump2.v" 2>&1 | grep -v 'procedural continuous' > "$T/compile.log" )
fi
V2=$T/vvp_p${P}_m$M.vcd
if [ ! -s "$V2" ]; then
  mkdir -p "$T/mv_p${P}_m$M"
  ( cd "$B/gls" && vvp -n "$T/dump.vvp" +FCLK_PS=$P +NWORDS=$NW +VECFILE=$B/vec.hex +TCFILE=$B/tcall.hex +TCALL=$TCM +MEMDIR=$B/mem \
      +MEMOUT=$T/mv_p${P}_m$M +META_SEED=$M +TEND=200000000 +DUMP_FROM=0 +DUMP_TO=$TR1 > "$T/vvp_p${P}_m$M.log" 2>&1 ); mv -f "$B/gls/dump2.vcd" "$V2"
fi
for d in clean "$nc"; do
  mkdir -p "$N/$d/mt"
  ( cd "$B/gls" && GENSIM_BENCH_SRC=$B/host/dynsil_ps7.v GENSIM_TB_SRC=$G/ps/tb_ps.v "$N/$d/gensim" -d "$SN/sim/delays.bin" \
      -trace "$N/$d/gs.trace" -trace-from 0 -trace-end "$TR1" +FCLK_PS=$P +NWORDS=$NW +VECFILE=$B/vec.hex +TCFILE=$B/tcall.hex \
      +TCALL=$TCM +MEMDIR=$B/mem +MEMOUT=$N/$d/mt +META_SEED=$M +TEND=200000000 > "$N/$d/gs_trace.log" 2> "$N/$d/gs_trace.err" )
  python3 "$R/research/data/speed/gen/cmp_trace.py" "$V2" "$N/$d/gs.trace" "$TR1" 10 > "$N/$d/trace_cmp.txt" 2>&1
  rm -f "$N/$d/gs.trace"
done
echo "NC $nc $K p$P m$M trace [0, $TR1]: clean $(tail -1 "$N/clean/trace_cmp.txt"), control $(tail -1 "$N/$nc/trace_cmp.txt") ($(head -1 "$N/$nc/trace_cmp.txt" | cut -c1-160))" >> "$N/cmp.txt"
cat "$N/cmp.txt" | grep '^NC'
