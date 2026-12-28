#!/bin/bash
# rtl.sh OUT FIXTURE_LIST -- the RTL run (research/tools/suite/rtl_bench.sh) of every kernel in FIXTURE_LIST (lines
# "TAG K PATH.mlir [NRUNS]"; TAG names the work dir and the output line), emitted the flow's way (BDC_AUTO=1 + the export lines of research/cluster/requests/suite13t_s5a_v24u4r.sh
# = flow v24 / v25's environment, as ident.sh), judged against the C as suite_one.sh judges a route: a v2 vector file
# (arrays) through oracle_mem.sh at GATE_NRUNS (2) with every array read back after each call, else oracle.sh. Vectors
# as suite_one.sh / rejudge.sh pick them. RTL_TREE=DIR runs DIR/research/tools/suite/rtl_bench.sh, i.e. that checkout's bdc
# and cells (e.g. a worktree at the previous commit: the arm the cycles are compared with). One line per kernel in OUT/rtl.txt. JOBS (default 4) kernels at a time.
R=/tmp/bot/repo; O=$(mkdir -p "$1" && cd "$1" && pwd); L=$(readlink -f "$2")
ENVF=$O/env; sed -n "s/^export //p" "$R/research/cluster/requests/tripcut_a.sh" | grep -v "^TC=" > "$ENVF"; [ -n "$RTL_EXTRA" ] && echo "$RTL_EXTRA" >> "$ENVF"
one() { local T=$1 K=$2 F=$3 NR=${4:-2} V OR w=$O/w/$1 line; mkdir -p "$w"
  case $K in
    xorshift) V=research/data/eventgraph/gate/xor19.hex; OR="research/tools/fifteen/kernel_oracle.sh xorshift";;
    collatz) V=research/data/eventgraph/gate/col18.hex; OR="research/tools/fifteen/kernel_oracle.sh collatz";;
    collatz64) V=research/data/eventgraph/gate/c6419.hex; OR="research/tools/fifteen/kernel_oracle.sh collatz64";;
    ipow) V=research/data/eventgraph/gate/ipow17.hex; OR="research/tools/fifteen/kernel_oracle.sh ipow";;
    isprime) V=research/data/alltable/isp17.hex; OR="research/tools/fifteen/kernel_oracle.sh isprime";;
    gcd) V=research/data/suite/vec/gcd8.hex; OR="research/data/gcd_draws/gcd_oracle.sh";;
    *) V=kernels/$K/vec.hex; [ -f "$R/$V" ] || V=research/data/suite/vec/$K.hex; OR="research/tools/suite/oracle.sh $K";;
  esac
  [ -f "$R/$V" ] || { echo "$T $K NO VECTORS"; return; }
  local MEM=""
  if head -1 "$R/$V" | grep -q '^// benchvec'; then
    ( cd "$R" && ORACLE_RUNS=$NR ORACLE_MEMOUT="$w/memexp.txt" research/tools/suite/oracle_mem.sh "$K" "$V" ) > "$w/exp.txt" 2> "$w/oracle.err" || { echo "$T $K NO-ORACLE"; return; }
    MEM=$w/memexp.txt
  else
    ( cd "$R" && $OR < "$V" ) > "$w/exp.txt" 2> "$w/oracle.err" || { echo "$T $K NO-ORACLE"; return; }
  fi
  line=$( set -a; . "$ENVF"; set +a; cd "$R" && BDC_AUTO=1 RTL_OPTIN=1 RTL_MLIR=$F GATE_NRUNS=$NR \
          "${RTL_TREE:-$R}/research/tools/suite/rtl_bench.sh" "$K" "$R/$V" "$w/exp.txt" "$w/run" $MEM 2> "$w/rtl.err" | tail -1 )
  echo "$T $line"
}
export -f one; export R O ENVF RTL_TREE
xargs -P "${JOBS:-4}" -L 1 bash -c 'one "$0" "$@"' < "$L" > "$O/rtl.txt" 2>&1
sort -o "$O/rtl.txt" "$O/rtl.txt"
