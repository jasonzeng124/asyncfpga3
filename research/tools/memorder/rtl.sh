#!/usr/bin/env bash
# rtl.sh OUTDIR -- zero-wire-delay RTL (research/tools/suite/rtl_bench.sh: the bench's own Verilog, cells/sim's arcs,
# the gate's PS model and verdict, every array read back after every call against oracle_mem.sh's C) of
#   coverage: the seven tests bdc's deps rule accepts, on their force-mc fixtures (research/data/memorder/fixtures/,
#     installed as build/frontend/K/comp/handshake_transformed.mlir, as the farm request does), three ways:
#     plain (no knob, GATE_NRUNS=1, 0 ps), flow (BDC_AUTO=1 + flow v18's BDC_ knobs, GATE_NRUNS=2, 0 ps),
#     flow500 (the same at 500 ps per arc, GATE_NRUNS=1);
#   the negative control (rawdep2's recipe, research/data/twoport/README.md): loop_array and test_memory_9, the flow's
#     decoupling knobs (=2, FIFO=3, 2PORT, OPLINK=2) and port B's setup line slowed to 400 elements (RTL_DEFS), BDC_AUTO
#     unset, GATE_NRUNS=1: keep = the fixture as is (deps kept: the rule accepts, the knobs refuse); chain = the deps list
#     stripped (sed) but TOKLINK off -- every ordering but the chain decoupled; nochain = stripped and TOKLINK on, depth 2
#     -- the chain broken too. Prediction: keep and chain PASS, nochain FAILS.
# Expected values: oracle_mem.sh on the C (ORACLE_RUNS = the run's GATE_NRUNS), never a run's output.
set -uo pipefail
W=$(cd "$(dirname "$0")/../../.." && pwd); cd "$W"
O=$(mkdir -p "$1" && cd "$1" && pwd); P=${RTL_PAR:-5}
KS="atax bicg divergent_paths loop_array test_memory_9 test_smallbound while_loop_1"
for k in $KS; do
  f=build/frontend/$k/comp/handshake_transformed.mlir
  [ -f "${f%.mlir}.lsq.mlir" ] || cp "$f" "${f%.mlir}.lsq.mlir"
  cp research/data/memorder/fixtures/$k.mlir "$f"
done
DECOUPLE="BDC_MEM_FASTFALL=2 BDC_STORE_LOOPTOKEN=2 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2"
FLOWENV="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_SHIFT_MASK=1 $DECOUPLE BDC_MEM_TOKLINK=1 BDC_MEM_TOKLINK_DEPTH=2 RTL_OPTIN=1"
vec() { [ -f research/data/suite/vec/${1}_rtl.hex ] && echo research/data/suite/vec/${1}_rtl.hex || echo research/data/suite/vec/$1.hex; }
exp() {  # K NRUNS -> $O/exp/K_rN.{exp,mem}, and the fill (runs 0) for the non-degeneracy count
  mkdir -p $O/exp; local v; v=$(vec $1)
  [ -f $O/exp/$1_r$2.exp ] || ORACLE_RUNS=$2 ORACLE_MEMOUT=$O/exp/$1_r$2.mem research/tools/suite/oracle_mem.sh $1 $v > $O/exp/$1_r$2.exp
}
: > $O/jobs.txt
for k in $KS; do
  for r in 0 1 2; do exp $k $r; done
  echo "$k plain 1 0 $(vec $k) build/frontend/$k/comp/handshake_transformed.mlir X=1" >> $O/jobs.txt
  echo "$k flow 2 0 $(vec $k) build/frontend/$k/comp/handshake_transformed.mlir $FLOWENV" >> $O/jobs.txt
  echo "$k flow500 1 500 $(vec $k) build/frontend/$k/comp/handshake_transformed.mlir $FLOWENV" >> $O/jobs.txt
done
for k in loop_array test_memory_9; do
  mkdir -p $O/neg; sed -E 's/handshake\.deps = #handshake<deps\[[^]]*\]>, //' research/data/memorder/fixtures/$k.mlir > $O/neg/${k}_nodeps.mlir
  echo "$k: deps lists left after the strip: $(grep -c 'deps = ' $O/neg/${k}_nodeps.mlir)" >> $O/neg/strip.txt
  env $DECOUPLE BDC_MEM_TOKLINK=1 python3 bdc/emit.py $O/neg/${k}_nodeps.mlir --no-top --host-mem -o $O/neg/${k}_probe.v > $O/neg/${k}_probe.log 2>&1
  DEFS=$(grep -oE 'parameter DELAY_\w+_USETUP_B' $O/neg/${k}_probe.v | sed -E 's/parameter DELAY_(\w+)/-DBD_SZ_BRIDGE_I_UDUT_\1=400/' | tr '\n' ' ')
  echo "$k: RTL_DEFS $DEFS" >> $O/neg/strip.txt
  for ps in 0 500; do
    echo "$k neg_keep_$ps 1 $ps $(vec $k) research/data/memorder/fixtures/$k.mlir $DECOUPLE BDC_MEM_TOKLINK=1 BDC_MEM_TOKLINK_DEPTH=2 RTL_OPTIN=1 RTL_DEFS=$DEFS" >> $O/jobs.txt
    echo "$k neg_chain_$ps 1 $ps $(vec $k) $O/neg/${k}_nodeps.mlir $DECOUPLE BDC_MEM_TOKLINK=0 RTL_OPTIN=1 RTL_DEFS=$DEFS" >> $O/jobs.txt
    echo "$k neg_nochain_$ps 1 $ps $(vec $k) $O/neg/${k}_nodeps.mlir $DECOUPLE BDC_MEM_TOKLINK=1 BDC_MEM_TOKLINK_DEPTH=2 RTL_OPTIN=1 RTL_DEFS=$DEFS" >> $O/jobs.txt
  done
done
sed -i 's/RTL_DEFS=\(-D[^ ]*\) \(-D[^ ]*\)/RTL_DEFS=\1@\2/' $O/jobs.txt   # two defines: one env word (split back below)
run() {  # K TAG NRUNS PS VEC MLIR ENV...
  local k=$1 tag=$2 nr=$3 ps=$4 v=$5 m=$6; shift 6
  local e=() a; for a in "$@"; do e+=("${a//@/ }"); done
  case $m in /*) ;; *) m=$W/$m;; esac
  local t0=$(date +%s)
  local line; line=$(env "${e[@]}" RTL_MLIR=$m GATE_NRUNS=$nr RTL_ROUTE_PS=$ps \
      research/tools/suite/rtl_bench.sh $k $v $O/exp/${k}_r$nr.exp $O/w/${k}_$tag $O/exp/${k}_r$nr.mem 2>&1 | tail -1)
  echo "$k $tag nruns=$nr ps=$ps $(( $(date +%s) - t0 ))s :: $line"
}
export -f run; export O W
mkdir -p $O/w
RES=$O/${RTL_RES:-results.txt}   # RTL_ONLY=REGEX: only the jobs whose tag matches (a rerun), into RTL_RES
grep -E "^[a-z0-9_]+ (${RTL_ONLY:-.*}) " $O/jobs.txt | tr '\n' '\0'  | sed 's/\x00$//' | xargs -0 -P $P -I{} bash -c 'run {}' > $RES 2>&1
# non-degeneracy: words that differ between the fill (runs 0) and the C's answer (runs 1), per kernel and call
python3 - $O $KS >> $RES <<'PY'
import sys, re
O, ks = sys.argv[1], sys.argv[2:]
def rd(p):
    d = {}
    for l in open(p):
        m = re.match(r"call=(\d+) mem=(\S+) data=(\S+)", l)
        if m: d[(int(m.group(1)), m.group(2))] = m.group(3).split(",")
    return d
for k in ks:
    f, a = rd(f"{O}/exp/{k}_r0.mem"), rd(f"{O}/exp/{k}_r1.mem")
    per = {}
    for key in a:
        per.setdefault(key[0], 0); per[key[0]] += sum(x != y for x, y in zip(f[key], a[key]))
    print(f"nondegen {k}: words changed by one run, per call: {[per[c] for c in sorted(per)]}")
PY
echo DONE >> $RES
