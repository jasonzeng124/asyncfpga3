#!/bin/bash
# dg_task.sh PART N OUTDIR -- the generated simulator (research/data/speed/gen/, at THIS checkout) against vvp on one Dynamatic
# route of the suite (owner 2026-12-21 21:20 / 22:37: the same verdicts, per-call lines and edges as vvp on every suite
# kernel, both sides, before vvp leaves the path).  The route = row (N, PART) of research/data/speed/gen/suite/dyn/
# routes_dyn.tsv (mkroutes_dyn.py: part a = flow v30's Dynamatic front, dyn_v30best.tsv; part v = the validation kernels'
# Dynamatic routes, dyn_all.tsv);
# its vvp reference is suite/dyn/ref/K_sS_FORM.ref (mkref_dyn.py: the farm task's or local run's result / route / sta /
# edge / sweep_sorted / flip.judge / gls provenance, byte for byte).  Steps (suite/REPORT.md "The Dynamatic side"):
#   1. the route rebuilt as the reference's request built it: research/tools/dyn38/build38.sh from the staged export
#      $SHARED/dyn38/FRONT/K (its manifest checked as the request checked it) with the route's env (WRAP38_PORTB=1 for
#      dynedge38_v22pb; VAL = research/data/validation/vdyn.sh's set-up: the validation fixture as build/frontend/K and
#      dyn/wide_args.patch or dyn/narrow_args.patch for the kernels listed there), then gls38.sh (the netlist decoded
#      from the bits, the ANNOTATE gate, run_baked.vvp for step 5).  nextpnr must be 6e5d224472232d5d (the image's: TC,
#      default $HOME/dev2/lib/fpgatoolchain), never npnr_a18.  THE ROUTE CHECK: the .bit's md5 cannot be compared
#      (xc7frames2bit writes the frames path and the date / time into its header), so the route counts as the reference's
#      when route.txt without its bit field, edge38's sta.txt (dyn_sta.py on nextpnr's SDF and on xray.sdf at four bands,
#      with the critical path listed cell by cell) and gls provenance's names / netlist / memories / annotate lines are
#      byte-identical to the reference's; else NO-CHECK reason=REBUILD-DIFFERS(file).  The build dir is OUTDIR/dyn38/K_sS,
#      as run38.sh laid out the references' (yosys keeps the source path in some cell names); a sta.txt equal but for hop
#      names (a reference built under another root: the K = 8 local runs) passes as route=ok-names (a NOTE says so).
#   2. gen_sim.py code with the Dynamatic host (GENSIM_HOST=dyn38: dynsil_ps7.v pinned by sha256, dyn38_mem.v by its
#      skeleton) and gcc ONCE (DG_OPT, default -O1): every period and META seed of a route is the same netlist.  A refusal
#      is NO-CHECK with the generator's reason.
#   3. the edge search replayed: research/tools/dyn38/edge38.sh itself, with sweep38.sh running the binary instead of vvp
#      (both from research/data/speed/gen/flow/gensim_flow_dyn.patch, applied to COPIES in OUTDIR/gt, never to the tree;
#      gensim.sh from the tree or from gensim_flow_ours.patch).  Compared with the reference: sweep_sorted.tsv columns
#      1-12 row by row (period, META, verdict, calls, right, wrong_result, wrong_cycles, hang, echo_bad, collision,
#      wrong_array, ran; not wall_s) -- the same SET of rows (the search took the same path) and the same values;
#   4. edge.txt: its text line and its TSV row (EDGE, FIRST_FAIL, STA columns, nonmonotone passes, negctl, flipctl, runs,
#      cycles; not sim_wall_s) identical; flip.judge (judge38.py --flip on EDGE's META-0 log) byte-identical when the
#      reference kept it.  A reference row the generator's search did not run is run too (rows.tsv: ref-only).
#   5. per-call lines: a FRESH vvp of run_baked.vvp (gls38's own compile) at up to DG_VVP periods (default 2: EDGE and
#      FIRST_FAIL at META 0, from the reference's edge.txt) against the binary at the same plusargs: run log, judge38
#      output and every memory dump byte-identical (no normalization: one build dir); and a net-trace window (DG_TRACE=1,
#      default): every depth-1 net of tb_ps.dut over DG_TRACE_PS (default 3 us) from the start of FIRST_FAIL's first
#      failing call (EDGE's run from 0 when there is none): iverilog with suite/zz_dump2.v against the binary's -trace,
#      cmp_trace.py (end-of-step values).  A row that differs from the reference gets one more fresh vvp at the first
#      such (period, META), which says whether the generator or the reference's older GLS version differs.
# THE ROUTED-FILE CACHE (owner 2026-12-22 22:05 UTC; research/tools/rcache/README.md): step 1's build dir (build38.sh +
#   gls38.sh: the route, the netlist decoded from its bits, the delays, the annotation gate, gls38's compiled simulator) is
#   ONE packed file per route on scratch, named by rcache.py key-dyn (nextpnr, the staged export's manifest lines, front,
#   env, and the reference's route identity: route.txt without bit, sta.txt, the provenance lines compared below).  An
#   entry is unpacked into B (its members' md5s checked; the filler's B path in text files replaced by this task's), and
#   THE ROUTE CHECK below runs on it exactly as on a build; an entry that fails it is refused (moved aside), the route
#   built, checked, and the entry replaced.  A route built here that passes the check fills its entry; step 2's binary is
#   added to it.  result.txt: rcache=hit|filled|refused+filled|miss... (cost.tsv: rcache_get / rcache_put).  No setting
#   turns it off.
# DG_NEG=1 (negative control): +1 ps on the ICBUF driving the net with the most changes in the trace window, in the
#   binary's delay table, BEFORE any run; the task must then come out DIFFERS.
# v2 (helper gsx, 2026-12-22; audit T268 Q4's weaknesses, as found in gs_task.sh, checked here): every generator run keeps
#   its rc (.rc): rc 0 with a complete log ("$finish called", a DYNSUMMARY or tb_ps.v's PSSUMMARY TIMEOUT line) = ran;
#   rc 4 / 5 with the generator's NAMED refusal as the last stderr line ("... not covered" / "... overflows") = REFUSED,
#   and the lines it printed before
#   refusing are compared with a fresh vvp's first lines (a difference there is DIFFERS); anything else = FAILED, never
#   SAME, never NO-CHECK.  A refused period in the generator's search (edge38.sh's "GENSIM-REFUSED period ...") no longer
#   ends the task unread: every row the search ran before it is compared with the reference's, the reference's other
#   rows are run too (ref-only), the refused period gets a fresh vvp (the prefix compare), and the route is NO-CHECK only
#   if nothing differs.  edge38.sh's rc other than 0 without a named refusal (GENSIM-FAILED, a crash, its NA exits) =
#   FAILED.  gen_sim.py's python traceback and gcc failing = FAILED (a SystemExit refusal stays NO-CHECK).  A fresh vvp
#   that fails (rc, no "$finish") or a trace comparator that does not finish = TOOL-FAILED, never DIFFERS; the trace
#   window ends at the last whole time step before DG_TRACE_MAXCH vvp-side changes (default 40 M: cmp_trace.py holds
#   ~0.23 kB per change per side).  Per-call lines, .judge and memory dumps are compared at the vvp periods only
#   (level=rows+vvp@P_M,..): elsewhere only the judge's columns 3-12 are (DG_VVP raises the count).
# result.txt: status=SAME|DIFFERS|FAILED|TOOL-FAILED|NO-CHECK kernel seed form part level= rows=same/compared rowset=same|differs
#   edge=same|differs|none flip=same|differs|- vvp=identical/compared (refused= failed= toolfail=) trace=identical|different|- route=ok ... reason=...; rows.tsv: one line per
#   (period, META) (ref and generator columns 1-12, gen_s); cost.tsv: wall / user / sys per phase.  SAME = everything
#   compared the same and nothing unchecked; DIFFERS = anything compared differs (reason= names it, and vvp_at_diff= says
#   whether a fresh vvp agrees with the generator there); NO-CHECK = the rest (reason=).
set -uo pipefail
PT=$1; N=$2; O=$3
R=$(cd "$(dirname "$0")/../../../../../.." && pwd); GEN=$R/research/data/speed/gen; SU=$GEN/suite; DY=$SU/dyn
D38=$R/research/tools/dyn38; G=$R/cells/gls
mkdir -p "$O"; O=$(cd "$O" && pwd)
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; export TC
J=${DG_J:-${JOBS:-2}}; OPT=${DG_OPT:--O1}; NVV=${DG_VVP:-2}; TRON=${DG_TRACE:-1}; TRPS=${DG_TRACE_PS:-3000000}; TRMAX=${DG_TRACE_MAXCH:-40000000}
NP=$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" 2>/dev/null | cut -c1-16)
GC=$(gcc --version 2>/dev/null | head -1)
GM=collapse; grep -q 'static int faithful = 1' "$GEN/rt.c" && GM=faithful
GMD5=$(cat "$GEN/gen_sim.py" "$GEN/netparse.py" "$GEN/ext.py" "$GEN/rt.c" "$GEN"/*.c 2>/dev/null | md5sum | cut -c1-8)
log() { echo "$(date -u +%FT%TZ) $*" >> "$O/log.txt"; }
NOTE=$O/notes.txt; : > "$NOTE"
note() { echo "$*" >> "$NOTE"; log "NOTE $*"; }
TIMEFORMAT='%R %U %S'
tm() {   # tm ITEM CMD... : run CMD, append "ITEM wall user sys rc" (children included) to cost.tsv
  local it=$1 rc tf; shift; tf=$(mktemp "$O/.tm.XXXXXX")
  { time "$@" 2>&3 ; } 3>&2 2> "$tf"; rc=$?
  printf '%s\t%s\t%s\n' "$it" "$(tail -1 "$tf" | tr ' ' '\t')" "$rc" >> "$O/cost.tsv"; rm -f "$tf"; return $rc
}
IFS=$'\t' read -r _ PART K S F FR MF ENV RSRC RC _ REDGE RFF RRUNS RWALL < <(grep -v '^#' "$DY/routes_dyn.tsv" | awk -F'\t' -v n="$N" -v p="$PT" '$1 == n && $2 == p')
fin() {   # fin STATUS EXTRA: result.txt, clean the big files, exit 0
  echo "status=$1 kernel=${K:-?} seed=${S:-?} form=${F:-?} part=${PART:-?} $2 gen=$(git -C "$R" rev-parse --short=10 HEAD 2>/dev/null) gen_mode=$GM gen_md5=$GMD5 opt=$OPT gcc=\"$GC\" nextpnr=$NP ref=${RSRC:-?} rcache=${RCS:-none}" > "$O/result.txt"
  log "RESULT $(cat "$O/result.txt")"
  find "$O" -type f \( -name '*.vvp' -o -name 'netlist*.v' -o -name '*.sdf' -o -name '*.json' -o -name '*.fasm' -o -name '*.bit' \
    -o -name '*.vcd' -o -name '*.trace' -o -name 'delays*.bin' -o -name 'gensim' -o -name 'net_gen.c' -o -name '*.frames' \) -delete 2>/dev/null
  find "$O" -type d \( -name fid -o -name rtl -o -name v \) -prune -exec rm -rf {} + 2>/dev/null
  exit 0
}
[ -n "${K:-}" ] || fin NO-CHECK "reason=no-route-$N-in-part-$PT-of-routes_dyn.tsv"
REF=$DY/ref/${K}_s${S}_$F.ref
log "dg_task $PT $N: $K s$S $F part $PART front $FR env $ENV ref $RSRC ($RC) TC $TC nextpnr $NP gen $(git -C "$R" rev-parse --short=10 HEAD 2>/dev/null) gen_mode $GM gen_md5 $GMD5 gcc $GC J $J opt $OPT"
[ -s "$REF" ] || fin NO-CHECK "reason=no-reference($REF)"
rsec() {   # rsec NAME: the reference's section NAME (mkref_dyn.py's "=== NAME" blocks)
  awk -v n="=== $1" '$0 == n {f = 1; next} /^=== / {f = 0} f' "$REF"
}
mkdir -p "$O/ref"; for f in result.txt route.txt sta.txt edge.txt sweep_sorted.tsv flip.judge gls_provenance.txt; do rsec "$f" > "$O/ref/$f"; done
grep -q 'status=OK' "$O/ref/result.txt" || fin NO-CHECK "reason=reference-result-is-not-OK"
RSW=1; [ -s "$O/ref/sweep_sorted.tsv" ] || { RSW=0; note "the reference kept no sweep_sorted.tsv (result line only): rows are not compared"; }
rkv() { grep -oP "(?<=\b$1=)\S+" "$O/ref/result.txt" | head -1; }
[ "$NP" = 6e5d224472232d5d ] || fin NO-CHECK "reason=nextpnr-$NP-is-not-the-Dynamatic-image's-6e5d224472232d5d(TC=$TC)"
command -v gcc > /dev/null || fin NO-CHECK "reason=no-gcc"

# 1. the route
FK=$SHARED/dyn38/$FR/$K
grep " \./$K/" "$R/$MF" > "$O/manifest_$K.sha256"
[ -s "$O/manifest_$K.sha256" ] && ( cd "$SHARED/dyn38/$FR" && sha256sum -c --quiet "$O/manifest_$K.sha256" ) > "$O/manifest.txt" 2>&1 \
  || fin NO-CHECK "reason=staged-export-\$SHARED/dyn38/$FR/$K-differs-from-$MF"
unset WRAP38_PORTB DYN38_WIDE_ARGS
case "$ENV" in
  *WRAP38_PORTB=1*) export WRAP38_PORTB=1;;
esac
if [ "$ENV" = VAL ]; then
  # research/data/validation/vdyn.sh's set-up, in this checkout (vdyn.sh ran 8acc13adfc's tools; the route check below
  # says whether this checkout's build is the same route)
  VF=$R/research/data/validation/fixtures; SUF=; [ "$F" = x2 ] || SUF=_$( [ "$F" = x4 ] && echo u4 || echo "$F" )
  mkdir -p "$R/build/frontend/$K/comp" && cp "$VF/frontend/$K/comp/"* "$R/build/frontend/$K/comp/" \
    && { [ -z "$SUF" ] || cp "$VF/frontend${SUF}/$K/comp/handshake_transformed.mlir" "$R/build/frontend/$K/comp/handshake_transformed.mlir"; } \
    || fin NO-CHECK "reason=validation-fixture-copy-failed($K$SUF)"
  for P in wide_args narrow_args; do
    if grep -qx "$K" "$R/research/data/validation/dyn/$P.txt"; then
      if git -C "$R" apply --check "research/data/validation/dyn/$P.patch" 2> /dev/null; then
        git -C "$R" apply "research/data/validation/dyn/$P.patch" && note "VAL: dyn/$P.patch applied to this checkout's tools"
      elif git -C "$R" apply -R --check "research/data/validation/dyn/$P.patch" 2> /dev/null; then
        note "VAL: dyn/$P.patch already applied in this checkout"
      else fin NO-CHECK "reason=dyn/$P.patch-does-not-apply"; fi
    fi
  done
  grep -qx "$K" "$R/research/data/validation/dyn/wide_args.txt" && export DYN38_WIDE_ARGS=1
fi
# the build dir as the references' run38.sh laid it out (ROOT/dyn38/K_sS): yosys keeps the source path in some cell
# names (".../K_sS/v/handshake_cmpi_0.v:33$2537..."), and sta.txt prints their last ~70 characters
B=$O/dyn38/${K}_s$S; rm -rf "$B"; mkdir -p "$O/dyn38"
RC=$R/research/tools/rcache/rcache.py; SRC=build; RCN=""; RCS=""
RCK=$(python3 "$RC" key-dyn "$PT" "$N" 2>&1) && RCN=$RCK || { RCS=nokey; note "rcache: not cached ($(echo "$RCK" | tail -1 | cut -c1-160))"; }
if [ -n "$RCN" ]; then
  if tm rcache_get python3 "$RC" get "$RCN" --relocate "$B" "b/=$B/" > "$O/rcache.txt" 2>&1; then SRC=cache; RCS=hit
    # gls38's "sim:" provenance line names the FILLER's gls38 build of the simulator; this task's is step 2's (gbuild)
    [ -f "$B/gls/provenance.txt" ] && echo "rcache:    this build dir is the routed-file cache entry $RCN ($(sed -n 's/.*; \(filled [^;]*\);.*/\1/p' "$O/rcache.txt" | head -1)); a sim: line above is the filler's gls38 build, the runs use step 2's binary" >> "$B/gls/provenance.txt"
  else
    RCS=$(head -1 "$O/rcache.txt" | awk '{print tolower($2)}'); rm -rf "$B"; mkdir -p "$O/dyn38"
    [ "$RCS" = refused ] && python3 "$RC" refuse "$RCN" "$(head -1 "$O/rcache.txt" | cut -c1-200)" > /dev/null 2>&1
  fi
  log "$(head -2 "$O/rcache.txt" | tr '\n' ' ' | cut -c1-240)"
fi
build() {
  tm build "$D38/build38.sh" "$FK" "$K" "$B" "$S" > "$O/build.log" 2>&1 \
    || fin NO-CHECK "reason=REBUILD-FAILED($(tail -1 "$O/build.log" | tr ' ' '_' | cut -c1-120))"
  tm gls "$D38/gls38.sh" "$B" "$B/gls" > "$O/gls.log" 2>&1 \
    || fin NO-CHECK "reason=GLS-FAILED($(tail -1 "$O/gls.log" | tr ' ' '_' | cut -c1-120))"
}
[ "$SRC" = build ] && build
# the route check (STA as edge38.sh computes it: the same commands)
sta() {
  local STA=$R/research/tools/suite/dyn_sta.py F0 pn sn sm ma mb
  F0=$(grep -oP "(?<=Max frequency for clock 'clk': )[0-9.]+" "$B/route/pnr.log" | tail -1)
  pn=$(python3 -c "print('%.1f' % (1e6 / $F0))")
  sn=$(python3 "$STA" "$B/route/dynsil_top.sdf" --band 1 --paths 0 | grep -oP '(?<=period_ps )\S+')
  sm=$(python3 "$STA" "$B/gls/xray.sdf" --band 1 --paths 0 | grep -oP '(?<=period_ps )\S+')
  ma=$(python3 "$STA" "$B/gls/xray.sdf" --band 0.2305 --cell CARRY4=0.365,SELMUX2_1=0.32 --paths 0 | grep -oP '(?<=period_ps )\S+')
  python3 "$STA" "$B/gls/xray.sdf" --band "${DYNSIL_BAND:-0.2305}" \
    --cell "${DYNSIL_BAND_CELL:-CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30}" --paths 1 > "$O/sta.txt"
  mb=$(grep -oP '(?<=period_ps )\S+' "$O/sta.txt" | head -1)
  echo "nextpnr $pn ps; dyn_sta: nextpnr SDF $sn, prjxray SLOW_MAX $sm, meas (dyn_corner) $ma, meas (GLS band) $mb" >> "$O/sta.txt"
}
nobit() { sed -E 's/; bit [0-9a-f]{8}$//' "$1"; }
provl() { grep -E '^(names|netlist|delays|memories|annotate): ' "$1"; }
routecheck() {   # route.txt without bit, sta.txt, gls provenance against the reference's -> rchk (empty: the same), RCK
  cp "$B/route/route.txt" "$O/route.txt"; cp "$B/gls/provenance.txt" "$O/gls_provenance.txt"
  : > "$NOTE.rc"
  tm sta sta
  rchk=""
  if [ -s "$O/ref/route.txt" ]; then cmp -s <(nobit "$O/route.txt") <(nobit "$O/ref/route.txt") || rchk="$rchk route.txt"
  else rnote "the reference kept no route.txt: route.txt is not compared"; fi
  RCK=ok
  stamask() { awk '/^ +[0-9]/ && NF >= 5 {$(NF - 1) = "NAME"} {print}' "$1"; }   # a path hop's cell / pin name -> NAME
  if [ -s "$O/ref/sta.txt" ]; then
    if ! cmp -s "$O/sta.txt" "$O/ref/sta.txt"; then
      # equal but for names: every hop's delay, arrival, kind and cell type, the header and the summary line identical;
      # the names differ where they carry the build path (a reference built under another ROOT). Kept as route=ok-names.
      if cmp -s <(stamask "$O/sta.txt") <(stamask "$O/ref/sta.txt"); then RCK=ok-names
        rnote "sta.txt equal to the reference's except $(diff "$O/sta.txt" "$O/ref/sta.txt" | grep -c '^<') hop names (path-derived): route=ok-names"
      else rchk="$rchk sta.txt"; fi
    fi
  else
    # result line only: its nextpnr / STA numbers against this route's (edge38.sh's own values, from sta.txt's last line)
    sl=$(tail -1 "$O/sta.txt")
    [ "$(grep -oP '^nextpnr \K\S+' <<< "$sl")" = "$(rkv nextpnr_ps)" ] && [ "$(grep -oP 'meas \(GLS band\) \K\S+' <<< "$sl")" = "$(rkv sta_gls_ps)" ] \
      && [ "$(grep -oP 'meas \(dyn_corner\) \K[^,]+' <<< "$sl")" = "$(rkv sta_meas_ps)" ] || rchk="$rchk sta-values"
    rnote "the reference kept no sta.txt: the route check is its nextpnr_ps / sta_meas_ps / sta_gls_ps only"
  fi
  if [ -s "$O/ref/gls_provenance.txt" ]; then cmp -s <(provl "$O/gls_provenance.txt") <(provl "$O/ref/gls_provenance.txt") || rchk="$rchk gls_provenance"
  else rnote "the reference kept no gls_provenance.txt: the GLS lines are not compared"; fi
}
rnote() { echo "$*" >> "$NOTE.rc"; }
routecheck
if [ -n "$rchk" ] && [ "$SRC" = cache ]; then
  # the entry is not the reference's route: refused (the check failing on it is logged), moved aside, the route built
  log "rcache: entry $RCN REFUSED by the route check (REBUILD-DIFFERS(${rchk# })): rebuilding"
  note "rcache: entry $RCN REFUSED by the route check (differs in${rchk}); the route was built instead"
  python3 "$RC" refuse "$RCN" "route check: differs in${rchk}" > /dev/null 2>&1
  RCS=refused; SRC=build; rm -rf "$B"; mkdir -p "$O/dyn38"; build; routecheck
fi
while IFS= read -r l; do note "$l"; done < "$NOTE.rc"; rm -f "$NOTE.rc"
[ -z "$rchk" ] || fin NO-CHECK "reason=REBUILD-DIFFERS(${rchk# })"
log "route = the reference's ($RCK: route.txt without bit, sta.txt, gls provenance): $(head -1 "$O/route.txt" | cut -c1-140)"
if [ "$SRC" = build ] && [ -n "$RCN" ]; then   # fill: the build dir as build38 + gls38 left it (rtl/: the RTL harness run)
  tm rcache_put python3 "$RC" put "$RCN" --kind dyn --root "$B" --meta "route=$PT $N" "b/=$B/" > "$O/rcache_put.txt" 2>&1 \
    && RCS=${RCS:+$RCS+}filled || { RCS=${RCS:+$RCS+}notfilled; note "rcache: $(tail -1 "$O/rcache_put.txt" | cut -c1-200)"; }
  log "rcache: $(tail -1 "$O/rcache_put.txt" | cut -c1-200)"
fi

# 2. the generator, once (gen_sim.py + gcc; gensim.sh's recipe and key, its cache is OUTDIR/gc)
SIM=$O/sim; mkdir -p "$SIM"
gbuild() {
  GENSIM_HOST=dyn38 GENSIM_DYN_HOST=$B/host/dynsil_ps7.v GENSIM_DYN_MEM=$B/gls/dyn38_mem.v \
    python3 -I "$GEN/gen_sim.py" code "$B/gls/netlist_baked.v" "$SIM" > "$O/gen.log" 2>&1 || { grep -q '^Traceback' "$O/gen.log" && return 5; return 3; }
  for f in rt.c rt_ext.c bench.c bench_dyn.c; do cp "$GEN/$f" "$SIM/"; done
  # gensim.sh's binary key (structure hash + md5 of net_gen.c, the runtime, gcc --version, the options): a binary of the
  # same key in B/gensim_cache (gls38's, or this step's from an earlier task, restored with the route) is the same
  # compile; else gcc, and the binary goes into the route's entry
  GH=$(sed -n 's/^hash \([0-9a-f]*\) .*/\1/p' "$O/gen.log" | head -1)
  GK=$( { cat "$SIM/net_gen.c"; for f in rt.c rt_ext.c bench.c bench_dyn.c; do cat "$GEN/$f"; done
          gcc --version 2>&1 | head -1; echo "$OPT"; } | md5sum | cut -c1-12)
  GB=$B/gensim_cache/${GH}_$GK/gensim
  if [ -n "$GH" ] && [ -x "$GB" ]; then cp "$GB" "$SIM/gensim"; echo "binary ${GH}_$GK reused (B/gensim_cache)" > "$O/gcc.log"; return 0; fi
  gcc $OPT -w -o "$SIM/gensim" "$SIM/rt.c" -lm > "$O/gcc.log" 2>&1 || return 4
  if [ -n "$GH" ] && [ -n "$RCN" ] && [ "$RCS" != nokey ]; then
    python3 "$RC" addfile "$RCN" "b/gensim_cache/${GH}_$GK/gensim=$SIM/gensim" >> "$O/rcache_put.txt" 2>&1
  fi
  return 0
}
tm gen_gcc gbuild; rc=$?
[ $rc = 3 ] && fin NO-CHECK "reason=GENSIM-REFUSED-generate($(grep -v '^\s*$' "$O/gen.log" | tail -1 | tr ' ' '_' | cut -c1-200))"
[ $rc = 5 ] && fin FAILED "reason=GEN-FAILED-generate(python-traceback:$(grep -v '^\s*$' "$O/gen.log" | tail -1 | tr ' ' '_' | cut -c1-160))"
[ $rc = 4 ] && fin FAILED "reason=GEN-FAILED-gcc($(tail -1 "$O/gcc.log" | tr ' ' '_' | cut -c1-120))"
log "generator: $(head -1 "$O/gen.log")"
NW=$(cat "$B/nwords"); TCM=$(python3 -c "print(max(int(x, 16) for x in open('$B/tcall.hex').read().split()))")
gargs() { echo "+FCLK_PS=$1 +NWORDS=$NW +VECFILE=$B/vec.hex +TCFILE=$B/tcall.hex +TCALL=$TCM +MEMDIR=$B/mem +MEMOUT=$2 +META_SEED=$3 +TEND=200000000"; }
grun() {   # grun DIR P M [gensim args]: one run of the binary as sweep38 runs vvp (dumps kept), judged
  local d=$1 p=$2 m=$3; shift 3; local L=$d/p${p}_m$m.log M=$d/mem_p${p}_m$m; rm -rf "$M"; mkdir -p "$M"
  ( cd "$B/gls" && GENSIM_BENCH_SRC=$B/host/dynsil_ps7.v GENSIM_TB_SRC=$G/ps/tb_ps.v \
      "$SIM/gensim" -d "$SIM/delays.bin" "$@" $(gargs "$p" "$M" "$m") > "$L" 2> "${L%.log}.err" ); echo $? > "${L%.log}.rc"
  python3 "$D38/judge38.py" "$L" "$B" "$B/est.txt" --memout "$M" > "${L%.log}.judge"
}
vrun() {   # vrun DIR P M [VVP]: sweep38's vvp run (dumps kept), judged
  local d=$1 p=$2 m=$3 V=${4:-run_baked.vvp}; local L=$d/p${p}_m$m.log M=$d/mem_p${p}_m$m; rm -rf "$M"; mkdir -p "$M"
  ( cd "$B/gls" && vvp -n "$V" $(gargs "$p" "$M" "$m") > "$L" 2>&1 ); echo $? > "${L%.log}.rc"
  python3 "$D38/judge38.py" "$L" "$B" "$B/est.txt" --memout "$M" > "${L%.log}.judge"
}
# v2: a run's class.  logok: a complete log; named: the generator's named refusal (bench.c / rt_ext.c) as the last stderr line
logok() { grep -q '\$finish called' "$1" 2>/dev/null && grep -qE '^(DYNSUMMARY |PSSUMMARY TIMEOUT)' "$1"; }   # tb_ps.v's +TEND end is a defined end
named() { grep -v '^\s*$' "$1" 2>/dev/null | grep -v '^gensim: ' | tail -1 | grep -qE '(not covered\)?|overflows)$'; }
gclass() {   # gclass LOG -> ran | refused rc N: why | failed rc N: why
  local b=${1%.log} rc; rc=$(cat "$b.rc" 2>/dev/null || echo NA)
  if [ "$rc" = 0 ]; then logok "$1" && echo ran || echo "failed rc 0, log not complete"
  elif { [ "$rc" = 4 ] || [ "$rc" = 5 ]; } && named "$b.err"; then echo "refused rc $rc: $(grep -v '^\s*$' "$b.err" | grep -v '^gensim: ' | tail -1 | cut -c1-120)"
  else echo "failed rc $rc: $(grep -v '^\s*$' "$b.err" 2>/dev/null | tail -1 | cut -c1-120)"; fi
}
pfx() { python3 - "$1" "$2" <<'PY'
import sys
g = open(sys.argv[1], errors='replace').read().splitlines(); r = open(sys.argv[2], errors='replace').read().splitlines()
for i, l in enumerate(g):
    if i >= len(r) or r[i] != l:
        print('line %d differs' % (i + 1)); sys.exit()
print('same %d' % len(g))
PY
}
cmprun() {   # cmprun VVPDIR GENDIR P M -> "p_m ..."; rc 0 identical, 1 differs, 2 refused (named), 3 vvp TOOL-FAILED, 4 generator FAILED
  local a=$1 g=$2 b=p$3_m$4 s="p$3_m$4" bad=0 gc p vr
  vr=$(cat "$a/$b.rc" 2>/dev/null || echo NA)
  if [ "$vr" != 0 ] || ! logok "$a/$b.log"; then echo "$s TOOL-FAILED (fresh vvp rc $vr$(logok "$a/$b.log" || echo ', its log not complete'))"; return 3; fi
  gc=$(gclass "$g/$b.log")
  case "$gc" in
    ran) ;;
    refused*) p=$(pfx "$g/$b.log" "$a/$b.log")
      case "$p" in same*) echo "$s REFUSED ($gc; ${p#same } line(s) before it = vvp's)"; return 2;;
        *) echo "$s log=DIFF before the refusal ($p; $gc)"; return 1;; esac;;
    *) echo "$s FAILED ($gc)"; return 4;;
  esac
  if cmp -s "$a/$b.log" "$g/$b.log"; then s="$s log=SAME($(wc -l < "$a/$b.log")l)"; else s="$s log=DIFF"; bad=1; fi
  if cmp -s "$a/$b.judge" "$g/$b.judge"; then s="$s judge=SAME"; else s="$s judge=DIFF"; bad=1; fi
  if diff -rq "$a/mem_$b" "$g/mem_$b" > /dev/null 2>&1; then s="$s mem=SAME($(ls "$a/mem_$b" | wc -l)f)"; else s="$s mem=DIFF"; bad=1; fi
  echo "$s | $(head -1 "$a/$b.judge" | cut -c1-150)"; return $bad
}

# DG_NEG=1: the delay table edited before any run (the trace window's busiest ICBUF-driven net, +1 ps)
TRP=""; TRM=0; TR0=0
if [ "$RFF" != NA ] && [ -n "$RFF" ]; then TRP=$RFF; else TRP=$REDGE; fi
if [ "${DG_NEG:-0}" = 1 ]; then
  mkdir -p "$O/neg"
  grun "$O/neg" "$TRP" 0 -trace "$O/neg/pick.trace" -trace-end "$TRPS"
  for n in $(awk '{c[$2]++} END {for (k in c) print c[k], k}' "$O/neg/pick.trace" | sort -rn | awk '{print $2}' | head -50); do
    python3 "$GEN/perturb.py" "$B/gls/netlist_baked.v" "$SIM/delays.bin" "$SIM/delays_neg.bin" "$n" 1 > "$O/neg/perturb.txt" 2>&1 && break
  done
  if [ -s "$SIM/delays_neg.bin" ]; then mv "$SIM/delays_neg.bin" "$SIM/delays.bin"; note "DG_NEG=1: delay table edited: $(cat "$O/neg/perturb.txt")"
  else note "DG_NEG=1: no ICBUF-driven net found to edit"; fi
fi

# 3-4. edge38.sh with the binary (copies of edge38 / sweep38 with gensim_flow_dyn.patch's hunks, in OUTDIR/gt)
X=$O/gt; rm -rf "$X"; mkdir -p "$X/research/tools/dyn38" "$X/research/tools/eventgraph"
cp "$D38/edge38.sh" "$D38/sweep38.sh" "$D38/judge38.py" "$X/research/tools/dyn38/"
ln -s "$R/research/tools/suite" "$X/research/tools/suite"; ln -s "$R/cells" "$X/cells"
python3 - "$GEN/flow/gensim_flow_dyn.patch" research/tools/dyn38/edge38.sh research/tools/dyn38/sweep38.sh > "$O/gt_dyn.patch" <<'PY'
import sys
out, keep = [], False
for l in open(sys.argv[1]):
    if l.startswith('diff --git '):
        keep = any(l.rstrip().endswith('b/' + f) for f in sys.argv[2:])
    if keep:
        out.append(l)
sys.stdout.write(''.join(out))
PY
# after the switch commit the tree's edge38 / sweep38 already run the generator (their own code, no patch): copied as is
if grep -q 'eventgraph/gensim.sh" run' "$X/research/tools/dyn38/sweep38.sh"; then echo "tree's sweep38.sh runs gensim.sh: no patch" > "$O/gt_patch.log"
else ( cd "$X" && patch -p1 --no-backup-if-mismatch < "$O/gt_dyn.patch" ) > "$O/gt_patch.log" 2>&1 || fin NO-CHECK "reason=gensim_flow_dyn.patch-(edge38/sweep38)-does-not-apply"; fi
if [ -f "$R/research/tools/eventgraph/gensim.sh" ]; then cp "$R/research/tools/eventgraph/gensim.sh" "$X/research/tools/eventgraph/"; GP=tree
else
  python3 - "$GEN/flow/gensim_flow_ours.patch" > "$X/research/tools/eventgraph/gensim.sh" <<'PY'
import sys
L = open(sys.argv[1]).read().split('\n'); i = L.index('+++ b/research/tools/eventgraph/gensim.sh') + 2
o = []
for l in L[i:]:
    if not l.startswith('+'):
        break
    o.append(l[1:])
sys.stdout.write('\n'.join(o) + '\n')
PY
  GP=patch
fi
chmod +x "$X/research/tools/dyn38/"*.sh "$X/research/tools/eventgraph/gensim.sh"
grep -q 'eventgraph/gensim.sh" run' "$X/research/tools/dyn38/sweep38.sh" && [ -s "$X/research/tools/eventgraph/gensim.sh" ] \
  || fin NO-CHECK "reason=patched-sweep38/gensim.sh-missing"
echo "$SIM/gensim" > "$B/gls/gensim.bin"; ln -sf "$SIM/delays.bin" "$B/gls/delays.bin"
# edge38.sh runs its ladder DYN38_J periods at a time and stops after the first batch with a failure: the rows a search
# runs depend on J (the reference request's JOBS, not recorded). edge_sim.py replays edge38's search on the reference's own
# verdicts and names the J that reproduces its rows (213 of the 222 references: 4); the generator's search runs with it.
# Parallelism (sweep38's xargs -P) is DG_PAR (default JOBS) in the COPY only: runs are independent, the rows do not change.
JREF=4; RPL=full
if [ "$RSW" = 1 ]; then
  python3 "$DY/edge_sim.py" "$O/ref/sweep_sorted.tsv" "$O/ref/edge.txt" > "$O/edge_sim.txt" 2>&1
  jr=$(sed -n 's/^jref //p' "$O/edge_sim.txt")
  if [ -n "$jr" ] && [ "$jr" != none ]; then JREF=$jr
  else RPL=partial; note "edge_sim.py: no J reproduces the reference's rows (an interrupted / resumed reference search?): the row SET and runs are not compared, every reference row still is"; fi
fi
sed -i 's/^J=\${DYN38_J:-4}; MS=/J=${DG_PAR:-${DYN38_J:-4}}; MS=/' "$X/research/tools/dyn38/sweep38.sh"
grep -q 'DG_PAR' "$X/research/tools/dyn38/sweep38.sh" || fin NO-CHECK "reason=sweep38-copy:J-line-not-found"
log "edge38 (generator, gensim.sh from $GP) starts: DYN38_J=$JREF (edge_sim.py), parallel ${DG_PAR:-$J}"
# DYN38_STOP=0: sweep38.sh's stop at a run's first wrong call (research/data/speed/search/earlystop) is OFF here -- the
# references' rows are full runs (columns 5-12 count every call), and a stopped FAIL row would differ in them
tm edge env DYN38_J=$JREF DG_PAR=${DG_PAR:-$J} DYN38_STOP=0 "$X/research/tools/dyn38/edge38.sh" "$B" "$O/edge" > "$O/edge.log" 2>&1
erc=$?
# v2: edge38.sh's stop line on a period the generator did not run to its end; its rc otherwise
GREF=""; GFL=""; GR=$(grep -m1 '^GENSIM-' "$O/edge.log")
if [ -n "$GR" ]; then
  gp=$(sed -n 's/^GENSIM-REFUSED period p\([0-9]*_m[0-9]*\):.*/\1/p' <<< "$GR")
  if [ -n "$gp" ] && grep -q '^VERDICT GENSIM-REFUSED run:' "$O/edge/sweep/p$gp.judge" 2>/dev/null && named "$O/edge/sweep/p$gp.err"; then
    GREF=$gp; note "the generator refused period p$gp (named): its search stopped there; every row it ran before, and the reference's other rows, are compared"
  else GFL="edge38: $(cut -c1-160 <<< "$GR")"; note "generator FAILED in the search: $GR"; fi
elif [ "$erc" != 0 ]; then GFL="edge38 rc $erc: $(tail -1 "$O/edge.log" | tr '\t' ' ' | cut -c1-160)"; note "generator FAILED: $GFL"; fi
[ -s "$O/edge/sweep/sweep.tsv" ] || fin FAILED "reason=generator-edge38-ran-no-period(rc=$erc:$(tail -1 "$O/edge.log" | tr ' ' '_' | cut -c1-160))"
# rows: the reference's and the generator's (period, META) rows, columns 1-12; ref-only rows run as well
GS=$O/edge/sweep/sweep_sorted.tsv
[ -s "$GS" ] || sort -n -k1,1 -k2,2 "$O/edge/sweep/sweep.tsv" > "$GS"
mkdir -p "$O/extra"
python3 - "$O/ref/sweep_sorted.tsv" "$GS" > "$O/refonly.txt" <<'PY'
import sys
k = lambda p: {tuple(l.split('\t')[:2]) for l in open(p) if l.strip()}
for p, m in sorted(k(sys.argv[1]) - k(sys.argv[2]), key=lambda x: (int(x[0]), int(x[1]))):
    print(p, m)
PY
while read -r p m; do grun "$O/extra" "$p" "$m"
  case "$(gclass "$O/extra/p${p}_m$m.log")" in
    ran) ;;
    refused*) echo "VERDICT GENSIM-REFUSED run: $(gclass "$O/extra/p${p}_m$m.log")" > "$O/extra/p${p}_m$m.judge";;
    *) echo "VERDICT GENSIM-FAILED $(gclass "$O/extra/p${p}_m$m.log")" > "$O/extra/p${p}_m$m.judge";;
  esac
  h=$(head -1 "$O/extra/p${p}_m$m.judge")
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t-\n' "$p" "$m" "$(grep -oP 'VERDICT \K[\w-]+' <<< "$h")" \
    "$(grep -oP 'calls=\K\d+' <<< "$h")" "$(grep -oP 'right=\K\d+' <<< "$h")" "$(grep -oP 'wrong_result=\K\d+' <<< "$h")" \
    "$(grep -oP 'wrong_cycles=\K\d+' <<< "$h")" "$(grep -oP 'hang=\K\d+' <<< "$h")" "$(grep -oP 'echo_bad=\K\d+' <<< "$h")" \
    "$(grep -oP 'collision=\K\d+' <<< "$h")" "$(grep -oP 'wrong_array=\K\d+' <<< "$h")" "$(grep -oP 'ran=\K\d+' <<< "$h")" >> "$O/extra/sweep.tsv"
done < "$O/refonly.txt"
python3 - "$O/ref/sweep_sorted.tsv" "$GS" "$O/extra/sweep.tsv" > "$O/rows.tsv" 2> "$O/rows_sum.txt" <<'PY'
import sys, os
def rd(p):
    d = {}
    if os.path.isfile(p):
        for l in open(p):
            f = l.rstrip('\n').split('\t')
            if len(f) >= 12:
                d[(int(f[0]), int(f[1]))] = f
    return d
ref, gen, ext = rd(sys.argv[1]), rd(sys.argv[2]), rd(sys.argv[3])
same = diff = refd = gfail = 0; first = None
print('# period\tmeta\tstatus\tin\tref cols 3-12\tgen cols 3-12\tgen_wall_s')
for key in sorted(set(ref) | set(gen)):
    r = ref.get(key); g = gen.get(key) or ext.get(key)
    where = 'both' if key in ref and key in gen else ('ref-only' if key in ref else 'gen-only')
    if r is None or g is None:
        st = 'UNCOMPARED'
    elif g[2].startswith('GENSIM-REFUSED'):
        st = 'REFUSED'; refd += 1
    elif g[2].startswith('GENSIM-'):
        st = 'GEN-FAILED'; gfail += 1
    else:
        st = 'SAME' if r[2:12] == g[2:12] else 'DIFF'
    if st == 'SAME':
        same += 1
    elif st == 'DIFF':
        diff += 1
        first = first or key
    print('%d\t%d\t%s\t%s\t%s\t%s\t%s' % (key[0], key[1], st, where, ' '.join(r[2:12]) if r else '-',
                                         ' '.join(g[2:12]) if g else '-', g[12] if g and len(g) > 12 else '-'))
rowset = 'same' if set(ref) == set(gen) else 'differs(ref=%d,gen=%d,ref-only=%d,gen-only=%d)' % (
    len(ref), len(gen), len(set(ref) - set(gen)), len(set(gen) - set(ref)))
sys.stderr.write('rows=%d/%d rowset=%s firstdiff=%s refused=%d genfail=%d\n' % (same, len(ref), rowset, '%d_%d' % first if first else '-', refd, gfail))
PY
read -r RW RS FD RRF RGF < <(sed -E 's/rows=(\S+) rowset=(\S+) firstdiff=(\S+) refused=(\S+) genfail=(\S+)/\1 \2 \3 \4 \5/' "$O/rows_sum.txt")
# a search the generator stopped (refusal / failure) ran fewer rows: its row SET and its edge are not the reference's to compare
RRF=${RRF:-0}; RGF=${RGF:-0}
[ -z "$GREF$GFL" ] || { [ "$RS" = same ] || RS="not-compared(search-stopped:${RS})"; }
[ "$RSW" = 1 ] || { RW=-; RS=no-reference-rows; FD=-; }
# edge.txt (text line, TSV row without sim_wall_s), flip.judge
e1() { sed -n 1p "$1"; }; e2() { sed -n 2p "$1" | cut -f1-15,17; }
# partial (jref none): not the count of passes below FIRST_FAIL (column 12) nor runs (15): both depend on which rows the
# search ran (collatz64 s2 p8: every reference row SAME, EDGE / FIRST_FAIL equal, passes below 3 (ref) vs 2, runs 74 vs 82)
[ "$RPL" = full ] || e2() { sed -n 2p "$1" | cut -f1-11,13,14,17; }
if [ ! -s "$O/edge/edge.txt" ]; then ED=none   # v2: the search stopped (GREF / GFL): no edge to compare
elif [ -s "$O/ref/edge.txt" ]; then
  ED=same; { { [ "$RPL" != full ] || cmp -s <(e1 "$O/edge/edge.txt") <(e1 "$O/ref/edge.txt"); } && cmp -s <(e2 "$O/edge/edge.txt") <(e2 "$O/ref/edge.txt"); } || ED=differs
else
  # result line only: EDGE, FIRST_FAIL, runs, the two controls
  read -r _ _ _ _ _ _ _ gE gF _ _ _ gN gFl gR _ < <(sed -n 2p "$O/edge/edge.txt")
  ED=same; [ "$gE $gF $gR $gN $gFl" = "$(rkv edge_ps) $(rkv first_fail_ps) $(rkv runs) negctl_$(grep -oP 'negctl_\K\w+' "$O/ref/result.txt") flip_$(grep -oP 'flip_\K\w+' "$O/ref/result.txt")" ] || ED=differs
  note "the reference kept no edge.txt: EDGE / FIRST_FAIL / runs / negctl / flip compared with its result line"
fi
FL=-; if [ -s "$O/ref/flip.judge" ]; then
  if [ ! -s "$O/edge/flip.judge" ] && [ -n "$GREF$GFL" ]; then FL=none; else FL=same; cmp -s "$O/edge/flip.judge" "$O/ref/flip.judge" || FL=differs; fi; fi
log "rows $RW rowset $RS first diff $FD edge $ED flip $FL"

# 5. fresh vvp at EDGE / FIRST_FAIL (META 0), and at the first differing row
if [ -s "$O/ref/edge.txt" ]; then read -r _ _ _ _ _ _ _ E0 FF0 _ < <(sed -n 2p "$O/ref/edge.txt"); else E0=$(rkv edge_ps); FF0=$(rkv first_fail_ps); fi
PER=(); [ -n "${E0:-}" ] && [ "$E0" != NA ] && PER+=("$E0 0"); [ -n "${FF0:-}" ] && [ "$FF0" != NA ] && PER+=("$FF0 0")
PER=("${PER[@]:0:$NVV}"); [ "$FD" != - ] && PER+=("${FD%_*} ${FD#*_}"); [ -n "$GREF" ] && PER+=("${GREF%_m*} ${GREF#*_m}")
# vvp is this check's REFERENCE (never the flow's judge): after the switch commit gls38.sh builds the generator instead of
# run_baked.vvp, so the reference image is compiled here with the command gls38.sh used before the switch.  v2: an image
# that is not built is a harness failure: its fresh vvp runs fail (cmprun rc 3 -> TOOL-FAILED), after anything compared
# that differs (DIFFERS) or a generator failure (FAILED), never before them
if [ ! -s "$B/gls/run_baked.vvp" ]; then
  ( cd "$B/gls" && "$R/research/tools/compile_slot.sh" iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -DDYN38_TOP=tb_ps.dut -I"$G" -I. \
      -o run_baked.vvp "$G/ps/tb_ps.v" netlist_baked.v "$G/prims.v" "$B/host/dynsil_ps7.v" dyn38_mem.v 2>&1 | grep -v 'procedural continuous' ) > "$O/ivl_ref.log"
  if [ -s "$B/gls/run_baked.vvp" ]; then note "run_baked.vvp (the vvp reference) compiled here: gls38.sh at this checkout builds the generator only"
  else note "vvp-reference-image-not-built ($(tail -1 "$O/ivl_ref.log" | cut -c1-120)): its fresh vvp runs fail (TOOL-FAILED)"; fi
fi
mkdir -p "$O/vv/vvp" "$O/vv/gen"; VV=0; VVN=0; VAD=-; VVD=0; VVR=0; VVT=0; VVF=0
UPER=(); for pm in "${PER[@]}"; do [[ " ${UPER[*]/%/;} " == *" $pm;"* ]] || UPER+=("$pm"); done; PER=("${UPER[@]}")
k=0; for pm in "${PER[@]}"; do set -- $pm; tm "vvp_p$1_m$2" vrun "$O/vv/vvp" "$1" "$2" & k=$((k + 1)); [ $((k % J)) = 0 ] && wait; done; wait
for pm in "${PER[@]}"; do
  set -- $pm
  grun "$O/vv/gen" "$1" "$2"
  l=$(cmprun "$O/vv/vvp" "$O/vv/gen" "$1" "$2"); r=$?; echo "$l" >> "$O/vvp_cmp.txt"
  VVN=$((VVN + 1)); case $r in 0) VV=$((VV + 1));; 1) VVD=$((VVD + 1));; 2) VVR=$((VVR + 1));; 3) VVT=$((VVT + 1));; *) VVF=$((VVF + 1));; esac
  if [ "$FD" = "$1_$2" ] && [ $r -le 1 ]; then
    # does a fresh vvp agree with the generator, or with the reference, at the first differing row?
    vr=$(awk -F'\t' -v p="$1" -v m="$2" '$1 == p && $2 == m' "$O/ref/sweep_sorted.tsv" | cut -f3-12 | tr '\t' ' ')
    vj=$(head -1 "$O/vv/vvp/p$1_m$2.judge"); vv=$(printf '%s %s %s %s %s %s %s %s %s %s' "$(grep -oP 'VERDICT \K\w+' <<< "$vj")" \
      "$(grep -oP 'calls=\K\d+' <<< "$vj")" "$(grep -oP 'right=\K\d+' <<< "$vj")" "$(grep -oP 'wrong_result=\K\d+' <<< "$vj")" \
      "$(grep -oP 'wrong_cycles=\K\d+' <<< "$vj")" "$(grep -oP 'hang=\K\d+' <<< "$vj")" "$(grep -oP 'echo_bad=\K\d+' <<< "$vj")" \
      "$(grep -oP 'collision=\K\d+' <<< "$vj")" "$(grep -oP 'wrong_array=\K\d+' <<< "$vj")" "$(grep -oP 'ran=\K\d+' <<< "$vj")")
    if [ $r = 0 ]; then VAD="fresh-vvp=generator($([ "$vv" = "$vr" ] && echo "=ref" || echo "!=ref:GLS-version"))"
    else VAD="fresh-vvp!=generator$([ "$vv" = "$vr" ] && echo "(=ref)")"; fi
  fi
done
log "fresh vvp: $VV/$VVN identical; at the first differing row: $VAD"
# also: the edge sweep's own logs at those periods equal the separate generator runs (the binary is deterministic)
for pm in "${PER[@]}"; do set -- $pm
  [ -s "$O/edge/sweep/p$1_m$2.log" ] && { cmp -s "$O/edge/sweep/p$1_m$2.log" "$O/vv/gen/p$1_m$2.log" || note "sweep log p$1_m$2 differs from the separate run"; }
done
# the net-trace window at FIRST_FAIL (else EDGE), META 0, from the start of its first failing call
TRS=-
if [ "$TRON" = 1 ] && [ -s "$O/vv/vvp/p${TRP}_m0.log" ]; then
  c=$(grep -m1 -oP '^  call \K\d+' "$O/vv/vvp/p${TRP}_m0.judge" || true)
  if [ -n "$c" ] && [ "$c" -gt 0 ]; then TR0=$(grep -oP "^DYNRES call=$((c - 1)) .* t=\K\d+" "$O/vv/vvp/p${TRP}_m0.log" | head -1); fi
  TR0=${TR0:-0}; TR1=$((TR0 + TRPS)); T=$O/trace; mkdir -p "$T"; cp "$SU/zz_dump2.v" "$T/"
  ( cd "$B/gls" && iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -DDYN38_TOP=tb_ps.dut -I"$G" -I. -o "$T/dump.vvp" "$G/ps/tb_ps.v" \
      netlist_baked.v "$G/prims.v" "$B/host/dynsil_ps7.v" dyn38_mem.v "$T/zz_dump2.v" 2>&1 | grep -v 'procedural continuous' > "$T/compile.log" )
  mkdir -p "$T/mv" "$T/mg"
  tvv() { ( cd "$B/gls" && vvp -n "$T/dump.vvp" $(gargs "$TRP" "$T/mv" 0) +DUMP_FROM=$TR0 +DUMP_TO=$TR1 > "$T/vvp.log" 2>&1 ); mv -f "$B/gls/dump2.vcd" "$T/vvp.vcd"; }
  tm trace_vvp tvv
  # v2: the compared window ends at the last whole time step before DG_TRACE_MAXCH vvp-side changes (cmp_trace.py's memory)
  Bc=$(awk -v b="$TR1" -v mx="$TRMAX" 'd && /^#/ {t = substr($0, 2) + 0; if (t > b) exit; if (n >= mx) {print t - 1; exit}; next}
                                      d && /^[01xzXZ]/ {n++} /^\$enddefinitions/ {d = 1}' "$T/vvp.vcd" 2>/dev/null)
  if [ -n "$Bc" ] && [ "$Bc" -gt "$TR0" ]; then note "trace window [$TR0, $TR1] cut to [$TR0, $Bc] by DG_TRACE_MAXCH=$TRMAX vvp-side changes"; TR1=$Bc; fi
  ( cd "$B/gls" && GENSIM_BENCH_SRC=$B/host/dynsil_ps7.v GENSIM_TB_SRC=$G/ps/tb_ps.v "$SIM/gensim" -d "$SIM/delays.bin" \
      -trace "$T/gs.trace" -trace-from "$TR0" -trace-end "$TR1" $(gargs "$TRP" "$T/mg" 0) > "$T/gs.log" 2> "$T/gs.err" )
  python3 "$GEN/cmp_trace.py" "$T/vvp.vcd" "$T/gs.trace" "$TR1" 10 > "$T/cmp.txt" 2>&1
  TRS=$(tail -1 "$T/cmp.txt"); case "$TRS" in IDENTICAL|DIFFERENT) ;; *) TRS="none($(tail -1 "$T/cmp.txt" | tr ' ' '_' | cut -c1-80))";; esac
  log "trace p${TRP}_m0 [$TR0, $TR1]: $(head -1 "$T/cmp.txt") -> $TRS"
fi

# status
NRF=$((RRF + VVR)); [ -n "$GREF" ] && [ "$VVR" -gt 0 ] && NRF=$((NRF - 1))   # the refused period of the search: one run, in rows and at its vvp
LV="rows+vvp@$(printf '%s\n' "${PER[@]}" | sed 's/ /_m/' | tr '\n' ',' | sed 's/,$//')"
EX="level=$LV rows=$RW rowset=$RS edge=$ED flip=$FL vvp=$VV/$VVN refused=$NRF failed=$((RGF + VVF))${GFL:+(search)} toolfail=$VVT trace=${TRS,,} route=$RCK jref=$JREF replay=$RPL"
bad=""; [ "$(grep -c $'\tDIFF\t' "$O/rows.tsv")" = 0 ] || bad="$bad rows"
case "$RS" in same|not-compared*) ;; *) [ "$RSW" = 0 ] || [ "$RPL" != full ] || bad="$bad rowset";; esac
case "$ED" in same|none) ;; *) bad="$bad edge";; esac
[ "$FL" = differs ] && bad="$bad flip"; [ "$VVD" = 0 ] || bad="$bad vvp"; [ "$TRS" = DIFFERENT ] && bad="$bad trace"
if [ -n "$bad" ]; then fin DIFFERS "$EX first_diff=$FD vvp_at_diff=$VAD reason=differs:${bad# }"; fi
# v2: the generator failing (any rc but 0 and its named refusal, edge38's rc) = FAILED; the harness failing = TOOL-FAILED
fl=""; [ -n "$GFL" ] && fl="$fl search:${GFL// /_}"; [ "$RGF" = 0 ] || fl="$fl rows-gen-failed:$RGF"; [ "$VVF" = 0 ] || fl="$fl vvp-period-gen-failed:$VVF"
[ -z "$fl" ] || fin FAILED "$EX reason=failed:$(cut -c1-200 <<< "${fl# }")"
tf=""; [ "$VVT" = 0 ] || tf="$tf fresh-vvp-failed:$VVT"; case "$TRS" in none*) [ "$TRON" = 1 ] && tf="$tf trace-comparator:$TRS";; esac
[ -z "$tf" ] || fin TOOL-FAILED "$EX reason=tool-failed:${tf# }"
unc=""; [ "$VVN" -ge 1 ] || unc="$unc no-vvp-compare"; [ "$TRON" = 1 ] && [ "$TRS" != IDENTICAL ] && unc="$unc trace-$TRS"
[ -n "$GREF" ] && unc="$unc search-stopped-by-a-named-refusal(p$GREF)"; [ "$NRF" = 0 ] || unc="$unc refused-runs:$NRF"
grep -q UNCOMPARED "$O/rows.tsv" && [ "$RSW" = 1 ] && [ "$RPL" = full ] && unc="$unc uncompared-rows"; [ "$RSW" = 1 ] || unc="$unc reference-result-line-only"
[ "$RPL" = full ] || unc="$unc reference-search-not-replayable(edge_sim:jref-none)"
[ -z "$unc" ] || fin NO-CHECK "$EX reason=unchecked:${unc# }"
fin SAME "$EX"
