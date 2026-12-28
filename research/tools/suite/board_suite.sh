#!/usr/bin/env bash
# board_suite.sh SPECDIR [K...] -- the automatic flow's suite on the board, one self-judging loop.
# For each kernel's spec in SPECDIR (research/tools/suite/mk_board_specs.py; every kernel there, or the K named):
#   1. research/tools/suite/board_rebuild.sh: the route rebuilt byte for byte (sdf and trimmed fasm checked) and its
#      bit put in cells/build/hw/K_bench_gen/;
#   2. the expected results derived from the C exactly as research/tools/suite/suite_one.sh derives them for the GLS
#      gate: its own choice of vector file and oracle (its "case $K in ... esac" block is read from suite_one.sh and
#      evaluated here, so the two cannot drift), oracle_mem.sh with ORACLE_RUNS=2 for a vector file with arrays;
#   3. the vectors on the board: cells/hw/xsdb_bench_vec.tcl (FIXED, 2 runs per call, FCLK0 83.33 MHz as the gate;
#      arrays dumped after each call for a memory kernel), under cells/hw/board.sh's lock;
#   4. research/tools/suite/board_vec_judge.py: the gate's rules against the C (arrays too, for a memory kernel).
# One line per kernel ("K: PASS k/n", "K: FAIL ...", "K: NOT RUN (why)"); last line "board_suite: P of N kernels PASS".
# A spec named K_sS.spec (mk_board_specs.py --all: one per seed; 2026-11-30) is run the same way: K (the name without
# its _sS) chooses the vectors, the oracle and the bit's directory; K_sS names the spec, the work directory and the line.
# Exit 0 only if every kernel named passed. Work files: ${BQ_OUT:-$HOME/runs/bq_suite}/K/ (rebuild.txt, exp.txt,
# memexp.txt, board.log, judge.txt, time.txt: the bench's wall seconds; bitcheck.txt for shipped bits); routes built
# under ${BQ_RUNS:-$HOME/runs/bq}.
# Needs: $TC (cells/verify/toolchain.sh passing), gcc (the oracles), xsdb ($XSDB) and the board.
# BQ_MOCK=1 (no board; cells/hw/test_bench_vec.sh's mock bench answers with the oracle's own values) and
# BQ_SKIP_REBUILD=1 test the loop's plumbing without a board or a toolchain.
# SHIPPED BITS (2026-12-23, PROGRAM 2026-12-22 23:16 item 7): a spec with BIT= (the route's .bit.xz: a repo path, an
# absolute path or git:REF:PATH; the bits the farm judged, research/tools/suite/attach_bits.py) and BITCFG= (bitcfg.py: the md5 of the bits' configuration
# payload) is NOT rebuilt: the shipped file is checked against BITCFG (a file that does not decode, or whose payload is
# not BITCFG, is refused: "NOT RUN (shipped bits ...)") and programmed. One route per run is rebuilt anyway, as the
# item's reproducibility sample: board_rebuild.sh as before, which then also requires the rebuilt bits' BITCFG to be the
# shipped one (a refusal is that route's NOT RUN, so the run cannot pass). BQ_SAMPLE names the sample(s) (K_sS words;
# default: the first spec run that ships bits; BQ_SAMPLE=none: no sample, for dry runs only -- the line before the
# last says so). BQ_SHIPPED=0 rebuilds every route as before. A spec without BIT= is rebuilt as before.
# BQ_NRUNS (default 2) transactions per call (xsdb_bench_vec.tcl's nruns; a memory kernel's oracle runs the same count).
# BQ_VEC_DIR=DIR (default unset: suite_one.sh's vector file) reads the vectors from DIR/K.hex instead (random vectors,
# research/tools/suite/randvec.py), with the same oracle, and DIR/K.nruns (if present) overrides BQ_NRUNS for K; a
# missing DIR/K.hex is that route's NOT RUN. The files must be the filed ones (2026-12-23): DIR/MD5SUMS (md5sum's format)
# must list K.hex with its md5, and K.nruns too when either the file or a line for it exists; anything else (no
# MD5SUMS, an unlisted or changed K.hex, a K.nruns changed, added or removed) is that route's "NOT RUN (vectors refused: ...)".
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd)
SD=$(readlink -f "${1:?usage: board_suite.sh SPECDIR [K...]}"); shift
XSDB=${XSDB:-/home/jayjay/dev2/lib/vivado/2026.1/Vivado_Lab/bin/xsdb}
OUT=${BQ_OUT:-$HOME/runs/bq_suite}; mkdir -p "$OUT"
if [ $# -gt 0 ]; then KS=("$@"); else KS=($(ls "$SD"/*.spec | xargs -n1 basename | sed 's/\.spec$//')); fi
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh")
[ -n "$CASE" ] || { echo "board_suite: no vector / oracle block in suite_one.sh"; exit 2; }
np=0; n=0; SAMPLE=${BQ_SAMPLE:-auto}; NR=${BQ_NRUNS:-2}; smp_ok=""; smp_bad=""
case $NR in ''|*[!0-9]*) echo "board_suite: BQ_NRUNS=$NR is not a count"; exit 2;; esac
for KN in "${KS[@]}"; do
  if [[ $KN =~ ^(.+)_s[0-9]+$ ]]; then K=${BASH_REMATCH[1]}; else K=$KN; fi
  n=$((n + 1)); O=$OUT/$KN; rm -rf "$O"; mkdir -p "$O"
  if [ ! -f "$SD/$KN.spec" ]; then echo "$KN: NOT RUN (no spec $SD/$KN.spec)"; continue; fi
  SB=$(sed -n 's/^BIT=//p' "$SD/$KN.spec" | head -1); SC=$(sed -n 's/^BITCFG=//p' "$SD/$KN.spec" | head -1)
  D=${K}_bench_gen
  if [ -n "$SB" ] && [ "${BQ_SHIPPED:-1}" = 1 ]; then
    # BIT is a repo path, an absolute path, or git:REF:PATH (the bits kept on their own branch, e.g.
    # git:origin/claude/bits:ITEM/K_sS.bit.xz: research's and the farm's checkouts never carry them; fetch REF first)
    case $SB in
      git:*) BF=$O/shipped_$(basename "${SB##*:}"); git -C "$R" show "${SB#git:}" > "$BF" 2> "$O/bitcheck.txt" ||
               { echo "$KN: NOT RUN (shipped bits: git show ${SB#git:} failed: $(head -1 "$O/bitcheck.txt"))"; continue; };;
      /*) BF=$SB;; *) BF=$R/$SB;;
    esac
    [ -n "$SC" ] || { echo "$KN: NOT RUN (shipped bits: the spec names BIT but no BITCFG)"; continue; }
    python3 "$R/research/tools/suite/bitcfg.py" check "$BF" "$SC" > "$O/bitcheck.txt" 2>&1 ||
      { echo "$KN: NOT RUN (shipped bits refused: $(tail -1 "$O/bitcheck.txt"))"; continue; }
    smp=0
    if [ "$SAMPLE" = auto ]; then SAMPLE=$KN; fi
    for w in $SAMPLE; do [ "$w" = "$KN" ] && smp=1; done
    if [ "$smp" = 1 ] && [ "${BQ_SKIP_REBUILD:-0}" != 1 ]; then
      # the reproducibility sample: rebuilt byte for byte as before, and board_rebuild.sh requires its BITCFG
      if ! "$R/research/tools/suite/board_rebuild.sh" "$SD/$KN.spec" > "$O/rebuild.txt" 2>&1; then
        smp_bad="$smp_bad $KN"; echo "$KN: NOT RUN (rebuild sample: $(tail -1 "$O/rebuild.txt"))"; continue
      fi
      smp_ok="$smp_ok $KN"
    fi
    # the shipped file is what runs (the sample's rebuilt bits have the same BITCFG), checked again where xsdb reads it
    mkdir -p "$R/cells/build/hw/$D"
    [ -f "$R/cells/build/hw/$D/$D.bit" ] && [ "$smp" != 1 ] && cp "$R/cells/build/hw/$D/$D.bit" "$R/cells/build/hw/$D/$D.bit.before_bq"
    python3 "$R/research/tools/suite/bitcfg.py" unpack "$BF" "$R/cells/build/hw/$D/$D.bit" &&
      python3 "$R/research/tools/suite/bitcfg.py" check "$R/cells/build/hw/$D/$D.bit" "$SC" >> "$O/bitcheck.txt" 2>&1 ||
      { rm -f "$R/cells/build/hw/$D/$D.bit"; echo "$KN: NOT RUN (shipped bits: the installed copy fails its check)"; continue; }
    how="not rebuilt"; [ "$smp" = 1 ] && how="the rebuild sample, $(grep -qs '^board_rebuild: .* OK' "$O/rebuild.txt" && echo "rebuilt to the same BITCFG" || echo "NOT rebuilt (BQ_SKIP_REBUILD)")"
    echo "board_suite: $KN runs the SHIPPED bits $SB (BITCFG ${SC:0:8} checked; $how)" >> "$O/rebuild.txt"
  elif [ "${BQ_SKIP_REBUILD:-0}" != 1 ]; then
    "$R/research/tools/suite/board_rebuild.sh" "$SD/$KN.spec" > "$O/rebuild.txt" 2>&1 ||
      { echo "$KN: NOT RUN (rebuild: $(tail -1 "$O/rebuild.txt"))"; continue; }
  fi
  V=""; OR=""; PV=""; eval "$CASE"
  NRK=$NR
  if [ -n "${BQ_VEC_DIR:-}" ]; then
    V=$(realpath --relative-to="$R" "$BQ_VEC_DIR/$K.hex" 2>/dev/null || echo "$BQ_VEC_DIR/$K.hex")
    # randvec.py's per-kernel count (a memory kernel whose arrays return to the fill at BQ_NRUNS gets the next count)
    [ -f "$BQ_VEC_DIR/$K.nruns" ] && NRK=$(tr -dc 0-9 < "$BQ_VEC_DIR/$K.nruns")
    # the filed files only: K.hex (and K.nruns) as DIR/MD5SUMS lists them
    vbad=""
    for f in "$K.hex" "$K.nruns"; do
      w=$(awk -v f="$f" '$2 == f || $2 == "*" f {print $1; exit}' "$BQ_VEC_DIR/MD5SUMS" 2>/dev/null)
      g=""; [ -f "$BQ_VEC_DIR/$f" ] && g=$(md5sum < "$BQ_VEC_DIR/$f" | cut -c1-32)
      [ "$f" = "$K.nruns" ] && [ -z "$w$g" ] && continue
      [ -n "$w" ] && [ "$w" = "$g" ] || vbad="$vbad $f md5 ${g:-(no file)}, MD5SUMS ${w:-(no line)};"
    done
    [ -f "$BQ_VEC_DIR/MD5SUMS" ] || vbad=" no $BQ_VEC_DIR/MD5SUMS"
    [ -z "$vbad" ] || { echo "$KN: NOT RUN (vectors refused:${vbad%;})"; continue; }
  fi
  [ -n "$V" ] && [ -f "$R/$V" ] || { echo "$KN: NOT RUN (no vector file '$V')"; continue; }
  MEMV=0; head -1 "$R/$V" | grep -q '^// benchvec' && MEMV=1
  if [ "$MEMV" = 1 ]; then
    ( cd "$R" && ORACLE_RUNS=$NRK ORACLE_MEMOUT="$O/memexp.txt" research/tools/suite/oracle_mem.sh "$K" "$V" ) \
      > "$O/exp.txt" 2> "$O/oracle.err" || { echo "$KN: NOT RUN (oracle: $(head -1 "$O/oracle.err"))"; continue; }
  else
    ( cd "$R" && $OR < "$V" ) > "$O/exp.txt" 2> "$O/oracle.err" || { echo "$KN: NOT RUN (oracle: $(head -1 "$O/oracle.err"))"; continue; }
    [ "$(grep -c . "$O/exp.txt")" = "$(grep -c . "$R/$V")" ] || { echo "$KN: NOT RUN (oracle: line count)"; continue; }
  fi
  BIT=build/hw/${K}_bench_gen/${K}_bench_gen.bit
  tb0=$(date -u +%s)
  if [ "${BQ_MOCK:-0}" = 1 ]; then
    lay=0; mi=""
    if [ "$MEMV" = 1 ]; then   # the mock bench describes itself from the file's header (words, mems) and comment
      read -r w m < <(head -1 "$R/$V" | sed -n 's/^\/\/ benchvec words=\([0-9]*\) mems=\([0-9]*\).*/\1 \2/p')
      lay=$(( (m << 24) | (w << 16) | 0xB5C2 ))
      mi=$(sed -n '2s/.*memories \(.*\); seed.*/\1/p' "$R/$V" | grep -o '\[[0-9]*\] [iu][0-9]*' | sed 's/\[\([0-9]*\)\] [iu]\([0-9]*\)/\1:\2/' | paste -sd,)
    fi
    ( cd "$R/cells" && MOCK_EXP="$O/exp.txt" MOCK_LAYOUT=$lay MOCK_MEMINFO="$mi" MOCK_MEMEXP="$O/memexp.txt" \
        tclsh hw/mock_xsdb_vec.tcl hw/xsdb_bench_vec.tcl "$BIT" "$R/$V" "$NRK" 0x00100C00 "$MEMV" 0 ) > "$O/board.log" 2>&1
  else
    ( cd "$R/cells" && hw/board.sh "$XSDB" hw/xsdb_bench_vec.tcl "$BIT" "$R/$V" "$NRK" 0x00100C00 "$MEMV" 0 ) > "$O/board.log" 2>&1
  fi
  # the bench's wall time (program + calls; JTAG-bound): what the next item's time estimate is made from
  echo "$KN: $(( $(date -u +%s) - tb0 )) s from programming to the last call, $(grep -c . "$O/exp.txt") calls x $NRK runs" > "$O/time.txt"
  python3 "$R/research/tools/suite/board_vec_judge.py" "$O/exp.txt" "$O/board.log" \
    $([ "$MEMV" = 1 ] && echo "$O/memexp.txt") > "$O/judge.txt" 2>&1
  rc=$?
  echo "$KN: $(head -1 "$O/judge.txt")"
  [ "$rc" = 0 ] && np=$((np + 1))
done
# the item's reproducibility sample (shipped bits only): which route was rebuilt and whether its bits were the shipped ones
if [ -n "$smp_ok$smp_bad" ]; then
  echo "board_suite: rebuild sample:${smp_ok:+ REPRODUCED$smp_ok}${smp_bad:+ NOT REPRODUCED$smp_bad}"
elif grep -qs '^BIT=' $(printf "$SD/%s.spec " "${KS[@]}") && [ "${BQ_SHIPPED:-1}" = 1 ]; then
  echo "board_suite: rebuild sample: NONE (BQ_SAMPLE=$SAMPLE${BQ_SKIP_REBUILD:+, BQ_SKIP_REBUILD=$BQ_SKIP_REBUILD}): not an item's run"
fi
echo "board_suite: $np of $n kernels PASS"
[ "$np" = "$n" ]
