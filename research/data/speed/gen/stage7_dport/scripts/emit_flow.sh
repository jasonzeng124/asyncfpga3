#!/bin/bash
# emit_flow.sh SPEC OUTDIR -- the route's kernel as the FLOW emits it (stage 7 census fix): bdc/emit.py on the spec's MLIR
# with BDC_AUTO=1 BDC_AUTO_REWRITES=0 and the spec's WHOLE ENV line, as research/tools/suite/board_rebuild.sh passes them
# to lane2.sh -> cells/hw/build_bench.sh.  gen_cover's emit_all.sh (stage 4's census) passed only the BDC_* / FE_* keys of
# ENV and no BDC_AUTO=1, so its kernels were not the routes' (share_test_2: no pre-adder).  Prints one census line.
R=${R:-$(cd "$(dirname "$0")/../../../../../.." && pwd)}
spec=$1; O=$2; mkdir -p "$O"
n=$(basename "$spec" .spec)
K=$(grep -m1 '^K=' "$spec" | cut -d= -f2)
M=$(grep -m1 '^MLIR=' "$spec" | cut -d= -f2-)
[ "$M" = "-" ] && M=cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir
ENVL=$(grep -m1 '^ENV=' "$spec" | cut -d= -f2-)
cd "$R"
# shellcheck disable=SC2086
env -i PATH="$PATH" HOME="$HOME" TMPDIR="${TMPDIR:-/tmp}" BDC_AUTO=1 BDC_AUTO_REWRITES=0 $ENVL python3 bdc/emit.py "$M" --no-top --host-mem -o "$O/$n.v" > "$O/$n.log" 2>&1
rc=$?
v=$O/$n.v
if [ $rc != 0 ]; then echo "$n EMITFAIL $(tail -1 "$O/$n.log")"; exit; fi
m2p=$(grep -c "^ *bd_mem2p " "$v"); m1=$(grep -c "^ *bd_mem " "$v"); mff=$(grep -c "^ *bd_mem_ff " "$v")
mul=$(grep -c " \* " "$v")
echo "$n K=$K mlir=$M bd_mem=$m1 bd_mem_ff=$mff bd_mem2p=$m2p mul_exprs=$mul"
