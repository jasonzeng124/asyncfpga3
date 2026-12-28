#!/usr/bin/env bash
# gensim_dump.sh WORK CACHE NETLIST KEEP LOG PLUSARGS... -- the compiled simulator (research/data/speed/gen) in the place
# iverilog + vvp held in the event graph's full-stack dump: fullstack_dump.sh's split run (NETLIST netlist_split.v, KEEP
# keep.v, LOG run.log), the whole_dump.sh it writes (netlist_baked.v, -, run_whole.log), and the same two in
# research/tools/corner/fullstack_bands.sh.  In WORK:
#   1. GENSIM_VCD=1 gen_sim.py code NETLIST: the route's simulator with the VCD writer (net_gen.c) and the netlist's own
#      delays (delays.bin); GENSIM_VCD_XMR = the nets KEEP names hierarchically (tb_ps.dut.<net>: they share an identifier
#      with their model register in vvp's dump; KEEP "-": none, as for the whole netlist, which vvp ran without keep.v);
#   2. gcc $GENSIM_DUMP_OPT (default -O0: a dump binary serves the few dumps of one route, and the VCD build compiles ~8x
#      faster than at -O1; research/data/speed/gen/vcd/README.md) under compile_slot.sh, once per structure hash and code
#      key (net_gen.c, the runtime sources, gcc --version, the options) in CACHE (CACHE not writable: WORK/gensim_cache);
#   3. the run with PLUSARGS (vvp's, unchanged) and -vcd dump.vcd: WORK/dump.vcd is the file vvp's $dumpvars(1, tb_ps.dut)
#      of dump.v wrote (header, identifiers, the #0 checkpoint, every variable's changes; README for what was compared)
#      and its stdout is LOG, the bytes vvp wrote ("VCD info" line included); stderr in gensim[_TAG].err.
# A netlist or a run the generator does not cover: ONE line "GENSIM-REFUSED generate|gcc|run: <reason>" on stdout and as
# LOG, no dump.vcd, exit 3.  There is no fallback to vvp.  timing.tsv: wall / user / sys per step (TAG-prefixed).
# The generator is always this checkout's (auto_size.sh's stack memo key hashes its sources): no GENSIM_SRC.
set -uo pipefail
W=$(cd "$1" && pwd); C=$2; N=$3; KEEP=$4; LOG=$5; shift 5
R=$(cd "$(dirname "$0")/../../.." && pwd); G=$R/cells/gls
GEN=$R/research/data/speed/gen; OPT=${GENSIM_DUMP_OPT:--O0}
cd "$W" || exit 3
T=""; [ "$LOG" = run.log ] || T=_${LOG%.log}       # run.log: gensim.*; run_whole.log: gensim_run_whole.*
TIMEFORMAT='%R %U %S'
refuse() { rm -f dump.vcd delays.bin; rm -rf gensim; echo "GENSIM-REFUSED $1" | tee "$LOG"; exit 3; }
tm() { printf '%s\t%s\n' "${T#_}${T:+:}$1" "$(tail -1 .tm | tr ' ' '\t')" >> timing.tsv; }
rm -f dump.vcd
XMR=""; [ "$KEEP" != - ] && XMR=$(grep -o 'tb_ps\.dut\.[A-Za-z0-9_]*' "$KEEP" | sed 's/^tb_ps\.dut\.//' | sort -u | tr '\n' ' ')
{ time GENSIM_VCD=1 GENSIM_VCD_XMR=$XMR python3 -I "$GEN/gen_sim.py" code "$N" gensim > gensim$T.gen.log 2>&1 ; } 2> .tm
rc=$?; tm gen
[ $rc = 0 ] && [ -s gensim/net_gen.c ] && [ -s gensim/delays.bin ] \
  || refuse "generate: $(grep -v '^\s*$' gensim$T.gen.log | tail -1 | cut -c1-240)"
H=$(sed -n 's/^hash \([0-9a-f]*\) .*/\1/p' gensim$T.gen.log | head -1)
[ -n "$H" ] || refuse "generate: no structure hash in gen_sim.py's output"
KEY=$( { cat gensim/net_gen.c; for f in rt.c rt_ext.c bench.c bench_dyn.c; do cat "$GEN/$f"; done
         gcc --version 2>&1 | head -1; echo "$OPT"; } | md5sum | cut -c1-12)
{ mkdir -p "$C" && [ -w "$C" ]; } 2>/dev/null || C=$W/gensim_cache
mkdir -p "$C"; C=$(cd "$C" && pwd); B=$C/${H:0:16}_$KEY
(
  flock 9
  if [ -x "$B/gensim" ]; then printf '%s\t0\t0\t0\n' "${T#_}${T:+:}gcc-cached" >> timing.tsv
  else
    rm -rf "$B.tmp"; mkdir -p "$B.tmp"
    cp gensim/net_gen.c "$B.tmp/"; for f in rt.c rt_ext.c bench.c bench_dyn.c; do cp "$GEN/$f" "$B.tmp/"; done
    { time "$R/research/tools/compile_slot.sh" gcc $OPT -w -o "$B.tmp/gensim" "$B.tmp/rt.c" -lm > "$B.tmp/gcc.log" 2>&1 ; } 2> .tm; tm gcc
    if [ -x "$B.tmp/gensim" ]; then rm -f "$B.tmp/net_gen.c"; rm -rf "$B"; mv "$B.tmp" "$B"
    else cp "$B.tmp/gcc.log" gensim$T.gcc.log 2>/dev/null; rm -rf "$B.tmp"; fi
  fi
) 9> "$B.lock"
[ -x "$B/gensim" ] || refuse "gcc: $(tail -1 gensim$T.gcc.log 2>/dev/null | cut -c1-200)"
mv -f gensim/delays.bin delays.bin; rm -rf gensim; echo "$B/gensim" > gensim$T.bin
# the paths the bench prints ($finish, $readmemh warnings) are the ones iverilog was given
{ time GENSIM_BENCH_SRC=$G/ps/ps7_bench.v GENSIM_TB_SRC=$G/ps/tb_ps.v "$B/gensim" -d delays.bin "$@" -vcd dump.vcd \
    > "$LOG" 2> gensim$T.err ; } 2> .tm; rc=$?; tm run
rm -f .tm delays.bin
# exit 0: the run ended as vvp's would ($finish, the bench's own FAIL / timeout lines included in LOG); anything else
# is the runtime saying the run left what it covers (4, 5: "not covered" on stderr) or failed (2, 3)
[ $rc = 0 ] || refuse "run: exit $rc: $(tail -1 gensim$T.err 2>/dev/null | cut -c1-200)"
