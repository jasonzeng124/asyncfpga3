#!/bin/bash
# t_build_ps.sh TREE HWDIR XRAY_SDF OUT -- benchclk3 test (audit T273 B3-4): cells/gls/ps/build_ps.sh's run path (no
# PS_NO_RUN: it splits at gsplit's default 12000 and leaves the run, at the caller's +FCLK_PS, to the caller) must refuse
# where the bench misses 12 ns at the corner, and build as before where it meets it.  A real route (HWDIR, e.g. twoloops
# s1 x8 sdf 74c3cb5c), the real fasm2net / gen.py / bench_sta.py / gsplit.py; only iverilog is a PATH shim (no compile).
#   smax  (band 1.0, as margin_gate.sh smax; this route's bench needs 15000): want exit 3 BENCHCLK-REFUSED, no split
#   meas  (margin_gate.sh meas; the bench meets 12 ns): want the split at 12000 and run_baked.vvp, as before (control)
T=$(cd "$1" && pwd); HW=$2; XS=$3; O=$4; rc=0; mkdir -p "$O/shim"
printf '#!/bin/bash\nwhile [ $# -gt 0 ]; do [ "$1" = -o ] && : > "$2"; shift; done\n' > "$O/shim/iverilog"; chmod +x "$O/shim/iverilog"
D=$(basename "$(ls "$HW"/*_routed.json | head -1)" _routed.json); PX=$TC/openxc7-src/prjxray
for C in smax meas; do
  if [ $C = smax ]; then F=(GLS_SDF_FIELD=band GLS_SDF_BAND=1.0 GLS_SDF_BAND_CELL=CARRY4=1.0,SELMUX2_1=1.0,SLICE_FFX=1.0,RAMB18E1_RAMB18E1=1.0)
  else F=(GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 GLS_SDF_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30); fi
  W=$O/$C; rm -rf "$W"
  e=$( (env "${F[@]}" PATH=$O/shim:$PATH GLS_SDF=$XS GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX \
        "$T/cells/gls/ps/build_ps.sh" "$HW" "$W" "" bit) > "$O/$C.log" 2>&1; echo $?)
  sp=$(sed -n 's/^interior timing (GSPLIT_PERIOD \([0-9]*\)).*/\1/p' "$W/netlist_split.v.split.txt" 2>/dev/null)
  bp=$(sed -n 's/^BENCHSTA period_ps=\([0-9]*\) .*/\1/p' "$W/bench_sta.txt" 2>/dev/null)
  if [ $C = smax ]; then [ "$e" = 3 ] && [ -z "$sp" ] && grep -q BENCHCLK-REFUSED "$O/$C.log" && ok=1 || ok=0; want="exit 3 BENCHCLK-REFUSED, no split"
  else [ "$e" = 0 ] && [ "$sp" = 12000 ] && [ -e "$W/run_baked.vvp" ] && ok=1 || ok=0; want="exit 0, split at 12000, run_baked.vvp"; fi
  r="exit $e, bench_sta period ${bp:-not run}, split GSPLIT_PERIOD ${sp:-none}, run_baked.vvp $( [ -e "$W/run_baked.vvp" ] && echo built || echo absent) (want $want)"
  if [ $ok = 1 ]; then echo "PASS build_ps.sh run path at $C: $r"; else echo "FAIL build_ps.sh run path at $C: $r"; rc=1; fi
  rm -f "$W/netlist.v" "$W/annot.sdf" "$W/netlist_split.v"
done
exit $rc
