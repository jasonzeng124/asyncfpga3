#!/usr/bin/env bash
# T191: research's full-stack GLS (cells/gls at research 8333509189, a copy: /tmp/bot/t191/wt-dot2s2) of the own dot2 s2
# rebuild (sdf 1e3173c8, trimmed fasm c3883647, bit d34a2712), adapted from audit/t186/cluster/gate_mem.sh (no git,
# own paths): netlist decoded from the bits (build_ps.sh ... bit), prjxray SDF from research's xray_delay.py, fid model,
# ps7_bench.v host at FCLK 12000 ps, MODE=1, NRUNS=2, +MEMDUMP=1, dot2's own vectors (kernels/dot2/vec.hex, the file
# suite_one.sh picks), own RAM monitor (rammon.py), own oracle afterwards.
# Delays: GLS_SDF_FIELD=band, every arc at ONE band position, no scatter:
#   LUT / interconnect / every unlisted type 0.222, CARRY4 0.34, SELMUX2_1 (F7) 0.30 = formal's c = 0 (tonight);
#   the classes formal leaves at the full band (F8MUX BELs via GLS_SDF_BAND_INST, SLICE_FFX, RAMB18E1, DSP48E1) at U.
# usage: gls.sh TAG U [EDIT]   EDIT = "SINKSUBSTR:PS" adds PS to both ends of every xray.sdf INTERCONNECT triple whose
#        sink contains SINKSUBSTR (the negative control: one RAM pin's last hop), applied before build_ps.sh.
set -u
TAG=$1; U=$2; EDIT=${3:-}
A=/tmp/bot/repo/audit/t191; R=/tmp/bot/t191/wt-dot2s2; B=/tmp/bot/t191/gls; HW0=$B/hw; HW=$B/hw_$TAG; W=$B/work_$TAG; L=$B/$TAG.log
D=dot2_bench_gen; VEC=$R/kernels/dot2/vec.hex
rm -rf $HW $W; mkdir -p $HW
cp $HW0/$D.bit $HW0/$D.sdf $HW0/$D.fasm $HW0/${D}_routed.json $HW0/dot2_kernel_bench.v $HW0/xray.sdf $HW/
if [ -n "$EDIT" ]; then
  python3 - "$HW/xray.sdf" "${EDIT%:*}" "${EDIT##*:}" > $HW/edit.txt <<'PY'
import re, sys
f, sub, add = sys.argv[1], sys.argv[2], int(sys.argv[3]); out = []; n = 0
for ln in open(f):
    m = re.match(r"^(\s*\(INTERCONNECT\s+\S+\s+(\S+)\s+)\((\d+):(\d+):(\d+)\) \((\d+):(\d+):(\d+)\)\)\s*$", ln)
    if m and sub in m.group(2).replace("\\", ""):
        v = [int(m.group(i)) + add for i in range(3, 9)]
        new = "%s(%d:%d:%d) (%d:%d:%d))\n" % ((m.group(1),) + tuple(v))
        print("EDIT -%s+%s" % (ln.strip(), new.strip())); out.append(new); n += 1
    else:
        out.append(ln)
open(f, "w").write("".join(out)); print("edited %d INTERCONNECT line(s) (+%d ps)" % (n, add))
if n != 1: sys.exit("want exactly 1 edited line")
PY
  [ $? = 0 ] || { echo "EDIT FAILED" > $L; exit 1; }
fi
python3 - $HW/${D}_routed.json $U > $HW/f8.band <<'PY'
import json, sys
m = list(json.load(open(sys.argv[1]))["modules"].values())[0]
b = sorted(c["attributes"]["NEXTPNR_BEL"] for c in m["cells"].values() if c["type"] == "SELMUX2_1" and c["attributes"].get("NEXTPNR_BEL", "").endswith("/F8MUX"))
print("# %d F8MUX BELs at band %s (formal: MUXF8 keeps the full band)" % (len(b), sys.argv[2]))
for x in b: print(x, sys.argv[2])
PY
source $TC/openxc7/export.sh >/dev/null 2>&1
export PYTHONPATH=$TC/openxc7-src/prjxray PYTHONDONTWRITEBYTECODE=1
export GLS_SDF=$HW/xray.sdf GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v
export GLS_SDF_FIELD=band GLS_SDF_BAND=0.222 GLS_SDF_BAND_CELL=CARRY4=0.34,SELMUX2_1=0.30,SLICE_FFX=$U,RAMB18E1_RAMB18E1=$U,DSP48E1_DSP48E1=$U
export GLS_SDF_BAND_INST=@$HW/f8.band
unset GLS_SCATTER GLS_SCATTER_REGION GLS_SCATTER_MODE GLS_SCATTER_SEED GLS_SCALE_INST GLS_DELAY_SCALE
export PS_MON_GEN=$A/rammon.py RAMMON_LAUNCH=SLICE_X11Y4/B6LUT:O6,SLICE_X10Y2/C6LUT:O6,SLICE_X6Y19/BFF:Q,SLICE_X7Y19/AFF:Q
{ echo "T191 GLS $TAG U=$U EDIT=[$EDIT] $(date -u)"; env | grep -E '^(GLS_|PS_|RAMMON)' | sort
  [ -n "$EDIT" ] && cat $HW/edit.txt
  md5sum $HW/$D.bit $HW/$D.sdf $HW/xray.sdf $HW/${D}_routed.json $VEC | sed 's#  /tmp/bot/t191/#  #'
  echo "\$ build_ps.sh $HW $W \"\" bit"
  /usr/bin/time -v $R/cells/gls/ps/build_ps.sh $HW $W "" bit 2>&1 | grep -vE "^\s+(Average|Socket|Signals|Page|Swaps|File|Major|Minor|Volun|Invol|Exit|Percent|System|User|Command)" || { echo BUILD_FAIL; exit 1; }
  [ -f $W/run_baked.vvp ] || { echo BUILD_FAIL; exit 1; }
  cd $W && vvp gate.vvp | grep -E "ANNOTATE_DONE|WARNING|ERROR" | head -5
  rm -f gate.vvp
  grep -E "RAMB18E1_RAMB18E1 #" netlist_baked.v | sed 's/(\.CLKARDCLK.*//' | cut -c1-600
  echo "\$ vvp run_baked.vvp +FCLK_PS=12000 +MODE=1 +VECFILE=$VEC +NRUNS=2 +MEMDUMP=1 +TBATCH=1200000 +TEND=2000000000"
  /usr/bin/time -v vvp run_baked.vvp +FCLK_PS=12000 +MODE=1 +VECFILE=$VEC +NRUNS=2 +MEMDUMP=1 +TBATCH=1200000 +TEND=2000000000 2>&1 | grep -vE "^\s+(Average|Socket|Signals|Page|Swaps|File|Major|Minor|Volun|Invol|Exit|Percent|System|User|Command)"
  rm -f run_baked.vvp
} > $L 2>&1
echo DONE >> $L
