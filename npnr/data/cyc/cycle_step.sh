#!/usr/bin/env bash
# cycle_step.sh DIR [measure] -- the command of nextpnr's cycle pass (NEXTPNR_CYCLE=<this script>; nextpnr npnr-cyc,
# npnr-sel, npnr-sel2: xilinx/line_size.cc's Arch::cyclePass).  nextpnr has written its route as it ships, after the in-place
# sizer's last evaluation, to DIR (routed.json and nextpnr.sdf as a sizer round writes them, routed.fasm in the same
# state).  This
# times that route at the flow column, as research's p_corner.sh worst does on a built route (the netlist decoded from
# the bits, prjxray SDF, the event graph's period), and writes DIR/nets.txt: the nets of its critical cycle outside
# delay chains, "net weight" at weight 8 (cwnets.py beside this file).  nextpnr then places again from the input netlist
# on the same seed with those nets weighted; that route is its output.  No nets.txt (or a failure): nextpnr keeps the
# first route.
# "measure" (nextpnr npnr-sel, on its second route: the selection ships the better route): the period only, no
# nets.txt; prints "cycle_step: K P=<ps> measure (VERDICT: EQUIVALENT) Ts" and exits 0 when P is a number, else 1.
# Either mode fails (exit 1) on a route that is not EQUIVALENT (fasm_equiv's VERDICT in p_corner.sh's line): no
# weights from it (nextpnr ships it without a pass 2), and no period for the selection (pass 1 ships).
# Env (all optional but TC):
#   TC          the toolchain (prjxray, fasm2frames, xc7frames2bit; nextpnr's flow exports it)
#   CYC_R       a checkout of claude/research at the flow's commit (default SZ_R, the sizer's; else the worktree nextpnr
#               runs in: the flow starts it in <worktree>/cells)
#   CYC_K       the kernel (default: the routed json's src attributes, build/gen/<K>_kernel_bench.v)
#   CYC_KV      the kernel's bench verilog for the event graph (default ./build/gen/<K>_kernel_bench.v: nextpnr's cwd)
#   CYC_VEC     the vector file (default as research/tools/suite/suite_one.sh picks it: the gate vectors for xorshift,
#               collatz and collatz64, else kernels/K/vec.hex, else research/data/suite/vec/K.hex)
#   CYC_WEIGHT  the weight (default 8)
# Writes DIR/pc.txt (p_corner.sh worst's line), DIR/pc.run.log, DIR/nets.txt, DIR/cwnets.log, DIR/frames.log and
# DIR/bit.log; its work dirs DIR/hw (the route as p_corner.sh's HW dir, with its GLS cache) and DIR/pc (p_corner.sh's)
# are deleted when it exits, whatever the outcome.  Prints one line: "cycle_step: K P=... nets N (cwnets' summary) Ts".
set -uo pipefail
t0=$(date +%s)
DIR=$(cd "$1" && pwd) || { echo "cycle_step: no dir $1"; exit 2; }
MODE=${2:-weights}
H=$(cd "$(dirname "$0")" && pwd)
: "${TC:?cycle_step: TC (the toolchain) is not set}"
for f in routed.json nextpnr.sdf routed.fasm; do
  [ -s "$DIR/$f" ] || { echo "cycle_step: $DIR/$f missing"; exit 1; }
done
R=${CYC_R:-${SZ_R:-$(cd .. && pwd)}}
[ -x "$R/research/tools/corner/p_corner.sh" ] || { echo "cycle_step: $R has no research/tools/corner/p_corner.sh (set CYC_R)"; exit 1; }
K=${CYC_K:-$(grep -o -m1 'build/gen/[A-Za-z0-9_]*_kernel_bench\.v' "$DIR/routed.json" | head -1 | sed 's|.*/||; s|_kernel_bench\.v$||')}
[ -n "$K" ] || { echo "cycle_step: no kernel name in $DIR/routed.json (set CYC_K)"; exit 1; }
KV=${CYC_KV:-$PWD/build/gen/${K}_kernel_bench.v}
[ -s "$KV" ] || { echo "cycle_step: $KV missing (set CYC_KV)"; exit 1; }
if [ -n "${CYC_VEC:-}" ]; then VF=$CYC_VEC
else
  case $K in xorshift) VF=research/data/eventgraph/gate/xor19.hex;; collatz) VF=research/data/eventgraph/gate/col18.hex;;
    collatz64) VF=research/data/eventgraph/gate/c6419.hex;;
    *) VF=kernels/$K/vec.hex; [ -f "$R/$VF" ] || VF=research/data/suite/vec/$K.hex;; esac
  VF=$R/$VF
fi
[ -f "$VF" ] || { echo "cycle_step: no vector file for $K ($VF)"; exit 1; }
W=${CYC_WEIGHT:-8}
D=${K}_bench_gen; HW=$DIR/hw
rm -rf "$HW" "$DIR/pc" "$DIR/pc.run.log" "$DIR/nets.new"; mkdir -p "$HW"
trap 'rm -rf "$HW" "$DIR/pc" "$DIR/nets.new"' EXIT
ln -s ../routed.json "$HW/${D}_routed.json"; ln -s ../nextpnr.sdf "$HW/$D.sdf"; ln -s ../routed.fasm "$HW/$D.fasm"
cp "$KV" "$HW/${K}_kernel_bench.v"
# the bits, as research/tools/corner/rebuild_variant.sh makes them from the fasm (p_corner.sh decodes the .bit)
P=xc7z010clg400-1; DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PX=$TC/openxc7-src/prjxray
PYTHONPATH="$PX:$TC/openxc7/lib/python" python3 "$PX/utils/fasm2frames.py" --db-root "$DB" --part "$P" "$HW/$D.fasm" \
  > "$HW/$D.frames" 2> "$DIR/frames.log" &&
"$TC/openxc7/bin/xc7frames2bit" --part_file "$DB/$P/part.yaml" --part_name "$P" --frm_file "$HW/$D.frames" \
  --output_file "$HW/$D.bit" > "$DIR/bit.log" 2>&1 || { echo "cycle_step: bitstream FAILED (see $DIR/frames.log, bit.log)"; exit 1; }
rm -f "$HW/$D.frames"
# p_corner.sh worst as it runs on its own: none of the variables its tools read (the bands, the GLS / gsplit / PS
# settings) may come in from the flow's environment, which nextpnr passes on
for v in $(compgen -e | grep -E '^(GLS_|GSPLIT_|DUMP_|PS_|XRAY_SDF_IN$|GATE_PLUSARGS$)'); do unset "$v"; done
"$R/research/tools/corner/p_corner.sh" "$HW" "$K" "$DIR/pc" "$VF" worst > "$DIR/pc.txt" 2>&1
PP=$(grep -o 'P=[0-9A-Z]*' "$DIR/pc.txt" | head -1)
V=$(grep -o 'VERDICT: [A-Z ]*[A-Z]' "$DIR/pc.txt" | head -1)
if [ "$V" != "VERDICT: EQUIVALENT" ]; then
  if [ "$MODE" = measure ]; then what="measure: no period"; else what="no weights"; fi
  echo "cycle_step: $K ${PP:-P=NA} $what: ${V:-VERDICT ?} is not EQUIVALENT (see $DIR/pc.txt)"; exit 1
fi
if [ "$MODE" = measure ]; then
  case $PP in P=[0-9]*) echo "cycle_step: $K $PP measure ($V) $(( $(date +%s) - t0 ))s"; exit 0;; esac
  echo "cycle_step: $K ${PP:-P=NA} measure: no period (see $DIR/pc.txt)"; exit 1
fi
[ -d "$DIR/pc/eventgraph" ] || { echo "cycle_step: $K ${PP:-P=NA}: no event graph (see $DIR/pc.txt)"; exit 1; }
PYTHONPATH="$R/research/tools/eventgraph" python3 "$H/cwnets.py" "$DIR/pc/eventgraph" "$HW/${D}_routed.json" "$W" \
  > "$DIR/nets.new" 2> "$DIR/cwnets.log" || { echo "cycle_step: $K ${PP:-P=NA}: cwnets.py FAILED ($(tail -1 "$DIR/cwnets.log"))"; exit 1; }
mv "$DIR/nets.new" "$DIR/nets.txt"
echo "cycle_step: $K ${PP:-P=NA} nets $(grep -c . "$DIR/nets.txt") ($(tail -1 "$DIR/cwnets.log")) $(( $(date +%s) - t0 ))s"
