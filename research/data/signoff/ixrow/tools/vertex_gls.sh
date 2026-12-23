#!/usr/bin/env bash
# vertex_gls.sh TREE HWDIR DESIGN XRAY_SDF VECFILE EXPFILE WORK VERTEX LINK UPS [SDF_OVERRIDE]
# One routed GLS (vvp, the netlist decoded from HWDIR/DESIGN.bit, prjxray SDF, fid model, ps7_bench host) at a
# sign-off vertex of the draw model, with gen_ix_mon.py's rule-I capture monitor on LINK's latch:
#   VERTEX = v1: chains 0.20, rest 0.31, CARRY4 / F7F8 at m36's top for 0.31 (0.482 / 0.431), FF 0.637, RAMB 0.485
#            v2: chains 0.31, rest 0.20, CARRY4 / F7F8 at m36's bottom for 0.20 (0.305 / 0.262), FF 0.30->@0.20, RAMB @0.20
#   no scatter (a vertex).  SDF_OVERRIDE (optional): an SDF to use instead of XRAY_SDF (the NEG's shortened line).
# Writes WORK/run.log, WORK/verdict.txt (odata per batch vs EXPFILE, IXMON summary).
set -uo pipefail
TREE=$1 HW=$2 D=$3 XS=$4 VEC=$5 EXP=$6 W=$7 V=$8 LINK=$9 UPS=${10} SOV=${11:-}
mkdir -p "$W"; W=$(cd "$W" && pwd)
G=$TREE/cells/gls; PX=$TC/openxc7-src/prjxray
case $V in
  v1) XC=0.20 XR=0.31 YC=0.4817 YF=0.4305;;
  v2) XC=0.31 XR=0.20 YC=0.3051 YF=0.2624;;
  *) echo "vertex?"; exit 2;;
esac
read -r YFF YR <<< "$(python3 -c "
xr=$XR
s50=(0.314+0.686*xr)/(0.314+0.686*0.2285)
def carry(y0,rho): return max(0.0,(s50*(rho+y0*(1-rho))-rho)/(1-rho))
y0f, y0r = (0.52, 0.35) if '$V' == 'v1' else (0.30, 0.25)
print('%.4f %.4f' % (carry(y0f,102.0/322.0), carry(y0r,585.0/2454.0)))")"
python3 "$TREE/research/tools/band_inst_list.py" "$HW/${D}_routed.json" '\.chain\.g\[\d+\]\.u$' "$XC" "$W/chains.band" > /dev/null
echo "vertex $V chains $XC rest $XR carry $YC f7f8 $YF ff $YFF ram $YR scatter none sdf ${SOV:-$XS}" > "$W/vertex.txt"
export GLS_SDF=${SOV:-$XS} GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX
export GLS_SDF_FIELD=band GLS_SDF_BAND=$XR GLS_SDF_BAND_CELL=CARRY4=$YC,SELMUX2_1=$YF,SLICE_FFX=$YFF,RAMB18E1_RAMB18E1=$YR \
       GLS_SDF_BAND_INST=@$W/chains.band
export PS_MON_GEN=/tmp/bot/tmp/ixrow_tools/gen_ix_mon.py IXMON_LINK=$LINK IXMON_UPS=$UPS
"$G/ps/build_ps.sh" "$HW" "$W/env" "" bit > "$W/build.log" 2>&1 || { echo "BUILD FAILED"; tail -5 "$W/build.log"; exit 1; }
grep -q "^ix monitor:" "$W/build.log" || { echo "MONITOR NOT BUILT"; exit 1; }
[ -s "$W/env/run_baked.vvp" ] || { echo "NO run_baked.vvp"; exit 1; }
cd "$W/env"
/usr/bin/time -f "vvp %e s %M KB" vvp run_baked.vvp +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE="$VEC" +TBATCH=1200000 +TEND=2000000000 \
  > "$W/run.log" 2> "$W/vvp.err"
python3 - "$W/run.log" "$EXP" > "$W/verdict.txt" <<'PY'
import re, sys
log, exp = sys.argv[1], sys.argv[2]
want = [l.strip() for l in open(exp) if l.strip()]
got, done, bad = [], 0, []
L = open(log, errors="replace").read().splitlines()
for l in L:
    if l.startswith("BENCHRES"):
        m = dict(kv.split("=", 1) for kv in l.split()[1:] if "=" in kv)
        b = int(m["batch"]); got.append((b, m.get("odata"), m.get("completed"), m.get("n"), m.get("mism_st"), l.endswith("DONE")))
ok = len(got) == len(want)
for b, od, c, n, ms, dn in got:
    w = want[b] if b < len(want) else None
    good = od == w and c == n and dn and not (int(ms or "0") & 1)
    ok &= good
    if not good: bad.append("batch %d odata %s want %s completed %s/%s mism_st %s" % (b, od, w, c, n, ms))
s = [l for l in L if l.startswith("IXMON_SUM")]
late = [l for l in L if l.startswith("IXMON_LATE")]
print("bench %s %d/%d batches%s" % ("PASS" if ok else "FAIL", sum(1 for g in got if g[1] == (want[g[0]] if g[0] < len(want) else None)), len(want),
      ("; " + "; ".join(bad[:4])) if bad else ""))
print("ixmon last: %s" % (s[-1] if s else "NO IXMON_SUM LINE (monitor did not run)"))
print("ixmon late lines: %d%s" % (len(late), (" first: " + late[0]) if late else ""))
PY
cat "$W/verdict.txt"; tail -1 "$W/vvp.err"
