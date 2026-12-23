#!/usr/bin/env bash
# gensim.sh -- the compiled simulator (research/data/speed/gen: gen_sim.py, netparse.py, ext.py, rt.c, rt_ext.c, bench.c,
# bench_dyn.c) in the place iverilog + vvp held in the flow's judges (owner 2026-12-21 22:37 UTC: once it meets the bar,
# "vvp leaves the path, with no switch").  Two steps, as iverilog and vvp were:
#   gensim.sh build WORK NETLIST [CACHE]
#       gen_sim.py code NETLIST -> WORK/gensim/net_gen.c and WORK/delays.bin (this netlist's own delays: the draw, the
#       rung, the corner); then WORK/gensim.bin names the binary compiled for that code:
#       CACHE/<structure hash, 16>_<code key, 12>/gensim.  The code key is the md5 of net_gen.c, the runtime sources
#       (rt.c rt_ext.c bench.c bench_dyn.c), `gcc --version` and the gcc options; the structure hash is the generator's
#       own (a table from another structure is refused by the binary at load).  gcc runs once per key (flock on the key,
#       under compile_slot.sh as iverilog did); every later draw / rung / period of the same structure reuses it.
#       CACHE: $GENSIM_CACHE, else the 3rd argument, else WORK/../gensim_cache.  The NETLIST is netlist_split.v (runt_mon.v
#       beside it is read when present), or Dynamatic's netlist_baked.v with GENSIM_HOST=dyn38 GENSIM_DYN_HOST
#       GENSIM_DYN_MEM.  A netlist the generator does not cover: prints ONE line "GENSIM-REFUSED generate: <reason>",
#       exit 3; gcc failing: "GENSIM-REFUSED gcc: <last line>", exit 3.  Nothing here falls back to vvp: since 2026-12-22
#       (owner 22:12 UTC) the CALLERS run vvp for a route the generator refuses by name (research/tools/eventgraph/
#       bench_gate.sh, research/tools/dyn38/gls38.sh and sweep38.sh: "GENSIM-REFUSED generate: ..." with no python
#       traceback, a run's exit 4, or exit 5 with its "not covered" / "overflows" line), and stamp the result vvp.
#   gensim.sh run WORK PLUSARGS...
#       WORK/gensim.bin -d WORK/delays.bin PLUSARGS (vvp's plusargs, unchanged), stdout + stderr as vvp's (the caller
#       redirects).  Exit 0 as vvp after $finish; 4 = refused at run time (the reason is stderr's last line, e.g. "x in a
#       vector word: not covered"); anything else is a failure of the simulator (5: a DSP48E1 case not covered).
#       GENSIM_BENCH_SRC / GENSIM_TB_SRC: the source paths the bench prints in its "$finish called" / $readmemh lines, which
#       the caller sets to the paths iverilog was given, so the output is the same bytes.
#   gensim.sh stamp
#       ONE word naming the simulator, for every result it makes (owner 2026-12-22 22:12 UTC: "the generator's commit and
#       mode ... the way nextpnr's build is stamped"): gensim@CONTENT/MODE/COMMIT. CONTENT = md5 (8) of the generator's
#       sources, defined as research/data/speed/gen/suite/dyn/dg_task.sh's gen_md5 (gen_sim.py netparse.py ext.py rt.c
#       and every gen/*.c), so a stamp names the bar's generator id; MODE = rt.c's default (faithful | collapse), plus
#       GENSIM_OPT when it is not -O1; COMMIT = the last commit of this checkout that changed the generator's 7 files or
#       this script (10 hex), "+dirty" when the tree differs from it there, "nogit" outside a git tree.
# gcc -O1 (research decision 2026-12-22 04:1x: -O2's run speed at half the compile, identical outputs; GENSIM_OPT another
# level, e.g. for a timing study -- it changes the binary's cache key, never the simulator). The generator is ALWAYS this
# checkout's research/data/speed/gen (no other source: suite_one.sh's draw memo key hashes those files). Nothing here, and
# no environment variable, selects vvp here (the callers' named-refusal fallback above is the only vvp path, and it is
# stamped).
# timing.tsv in WORK: phase wall / user / sys seconds (gen, gcc or cache-hit) for the before / after phase tables.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd)
GEN=$R/research/data/speed/gen
OPT=${GENSIM_OPT:--O1}
TIMEFORMAT='%R %U %S'
cmd=${1:-}; shift || true
case $cmd in
build)
  W=$(cd "$1" && pwd); N=$(readlink -f "$2"); C=${GENSIM_CACHE:-${3:-$W/../gensim_cache}}
  mkdir -p "$C"; C=$(cd "$C" && pwd); rm -f "$W/gensim.bin"
  for f in gen_sim.py netparse.py ext.py rt.c rt_ext.c bench.c bench_dyn.c; do
    [ -f "$GEN/$f" ] || { echo "GENSIM-REFUSED generate: $GEN/$f missing"; exit 3; }
  done
  tf=$(mktemp "$W/.tm.XXXXXX")
  { time python3 -I "$GEN/gen_sim.py" code "$N" "$W/gensim" > "$W/gensim.gen.log" 2>&1 ; } 2> "$tf"; rc=$?
  printf 'gen\t%s\n' "$(tail -1 "$tf" | tr ' ' '\t')" >> "$W/timing.tsv"
  if [ $rc != 0 ] || [ ! -s "$W/gensim/net_gen.c" ] || [ ! -s "$W/gensim/delays.bin" ]; then
    rm -f "$tf"; echo "GENSIM-REFUSED generate: $(grep -v '^\s*$' "$W/gensim.gen.log" | tail -1 | cut -c1-240)"; exit 3
  fi
  mv -f "$W/gensim/delays.bin" "$W/delays.bin"
  H=$(sed -n 's/^hash \([0-9a-f]*\) .*/\1/p' "$W/gensim.gen.log" | head -1)
  [ -n "$H" ] || { rm -f "$tf"; echo "GENSIM-REFUSED generate: no structure hash in gen_sim.py's output"; exit 3; }
  # genfast (2026-12-23): on a route with the gsplit cycle model, gen_sim.py also writes the program as two translation
  # units: model_gen.c (the model, the bench harness: nearly all of gcc's time) and net_tab.c (net_gen.c without the
  # model's bodies). The model is compiled ONCE per text into CACHE/model_<MKEY>/model.o (MKEY = md5 of model_gen.c,
  # rt.c, gcc --version and the options; the same on every rung, draw and corner of a route), and each structure
  # compiles only net_tab.c + the runtime and links that object. net_gen.c is the same program in one unit (VCD builds,
  # Dynamatic's host and every other recipe compile it as before; the binary key then is computed as before).
  SPLIT=0; [ -s "$W/gensim/model_gen.c" ] && [ -s "$W/gensim/net_tab.c" ] && SPLIT=1
  if [ $SPLIT = 1 ]; then
    MKEY=$( { cat "$W/gensim/model_gen.c" "$GEN/rt.c"; gcc --version 2>&1 | head -1; echo "$OPT"; } | md5sum | cut -c1-12)
    MO=$C/model_$MKEY
    (
      flock 9
      if [ -s "$MO/model.o" ]; then
        printf 'gcc-model-cached\t0\t0\t0\n' >> "$W/timing.tsv"
      else
        rm -rf "$MO.tmp"; mkdir -p "$MO.tmp"; cp "$W/gensim/model_gen.c" "$GEN/rt.c" "$MO.tmp/"
        { time gcc $OPT -w -c -DGS_MODEL_TU -o "$MO.tmp/model.o" "$MO.tmp/rt.c" > "$MO.tmp/gcc.log" 2>&1 ; } 2> "$tf"
        printf 'gcc-model\t%s\n' "$(tail -1 "$tf" | tr ' ' '\t')" >> "$W/timing.tsv"
        if [ -s "$MO.tmp/model.o" ]; then rm -f "$MO.tmp/rt.c"; rm -rf "$MO"; mv "$MO.tmp" "$MO"
        else cp "$MO.tmp/gcc.log" "$W/gensim.gcc.log" 2>/dev/null; rm -rf "$MO.tmp"; fi
      fi
    ) 9> "$MO.lock"
    [ -s "$MO/model.o" ] || { rm -f "$tf"; echo "GENSIM-REFUSED gcc: $(tail -1 "$W/gensim.gcc.log" 2>/dev/null | cut -c1-200)"; exit 3; }
    KEY=$( { cat "$W/gensim/net_tab.c"; for f in rt.c rt_ext.c bench.c bench_dyn.c; do cat "$GEN/$f"; done
             gcc --version 2>&1 | head -1; echo "$OPT"; echo "model $MKEY"; } | md5sum | cut -c1-12)
  else
    KEY=$( { cat "$W/gensim/net_gen.c"; for f in rt.c rt_ext.c bench.c bench_dyn.c; do cat "$GEN/$f"; done
             gcc --version 2>&1 | head -1; echo "$OPT"; } | md5sum | cut -c1-12)
  fi
  B=$C/${H}_$KEY
  (
    flock 9
    if [ -x "$B/gensim" ]; then
      printf 'gcc-cached\t0\t0\t0\n' >> "$W/timing.tsv"
    else
      rm -rf "$B.tmp"; mkdir -p "$B.tmp"
      for f in rt.c rt_ext.c bench.c bench_dyn.c; do cp "$GEN/$f" "$B.tmp/"; done
      if [ $SPLIT = 1 ]; then
        # gcc's memory here is small (net_tab.c + the runtime; the model object is linked in): no machine-wide compile slot
        cp "$W/gensim/net_tab.c" "$B.tmp/net_gen.c"
        { time gcc $OPT -w -o "$B.tmp/gensim" "$B.tmp/rt.c" "$MO/model.o" -lm > "$B.tmp/gcc.log" 2>&1 ; } 2> "$tf"
      else
        cp "$W/gensim/net_gen.c" "$B.tmp/"
        { time "$R/research/tools/compile_slot.sh" gcc $OPT -w -o "$B.tmp/gensim" "$B.tmp/rt.c" -lm > "$B.tmp/gcc.log" 2>&1 ; } 2> "$tf"
      fi
      printf 'gcc\t%s\n' "$(tail -1 "$tf" | tr ' ' '\t')" >> "$W/timing.tsv"
      if [ -x "$B.tmp/gensim" ]; then
        rm -f "$B.tmp/net_gen.c"; rm -rf "$B"; mv "$B.tmp" "$B"
      else
        cp "$B.tmp/gcc.log" "$W/gensim.gcc.log" 2>/dev/null; rm -rf "$B.tmp"
      fi
    fi
  ) 9> "$B.lock"
  rm -f "$tf"
  [ -x "$B/gensim" ] || { echo "GENSIM-REFUSED gcc: $(tail -1 "$W/gensim.gcc.log" 2>/dev/null | cut -c1-200)"; exit 3; }
  echo "$B/gensim" > "$W/gensim.bin"
  echo "gensim: structure $H, binary $B/gensim ($(tail -1 "$W/timing.tsv" | cut -f1))"
  ;;
run)
  W=$(cd "$1" && pwd); shift
  [ -s "$W/gensim.bin" ] && [ -s "$W/delays.bin" ] || { echo "GENSIM-REFUSED run: no gensim.bin / delays.bin in $W (gensim.sh build first)"; exit 3; }
  exec "$(cat "$W/gensim.bin")" -d "$W/delays.bin" "$@"
  ;;
stamp)
  # a copy of this script without the generator's sources beside it (dg_task.sh's OUTDIR/gt) cannot name them: nosrc
  if [ ! -s "$GEN/gen_sim.py" ] || [ ! -s "$GEN/rt.c" ]; then echo "gensim@nosrc/unknown/nogit"; exit 0; fi
  GM=$(cat "$GEN/gen_sim.py" "$GEN/netparse.py" "$GEN/ext.py" "$GEN/rt.c" "$GEN"/*.c 2>/dev/null | md5sum | cut -c1-8)
  MD=collapse; grep -q 'static int faithful = 1' "$GEN/rt.c" 2>/dev/null && MD=faithful; [ "$OPT" = -O1 ] || MD="$MD$OPT"
  F=""; for f in gen_sim.py netparse.py ext.py rt.c rt_ext.c bench.c bench_dyn.c; do F="$F research/data/speed/gen/$f"; done
  F="$F research/tools/eventgraph/gensim.sh"
  # shellcheck disable=SC2086
  C=$(git -C "$R" log -1 --format=%h --abbrev=10 -- $F 2>/dev/null)
  # shellcheck disable=SC2086
  if [ -z "$C" ]; then C=nogit; elif ! git -C "$R" diff --quiet HEAD -- $F 2>/dev/null; then C="$C+dirty"; fi
  echo "gensim@$GM/$MD/$C"
  ;;
*) echo "usage: gensim.sh build WORK NETLIST [CACHE] | run WORK PLUSARGS... | stamp" >&2; exit 2;;
esac
