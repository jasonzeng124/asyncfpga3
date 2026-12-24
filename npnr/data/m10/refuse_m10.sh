#!/usr/bin/env bash
# m10 copy of scratch/m9/refuse_m9.sh: runs/m9/ -> runs/m10/ (m10's binaries, outputs in runs/m10); otherwise unchanged.
# refuse_m9.sh BIN OUT -- m9: which research trees the round takes, and what it refuses (refuse_m5d.sh's shape).
# rulec_round (BIN; the flow build's semantics) on test_memory_10's round-1 route of M5c-2's reference
# (runs/m5c2/ref1a/tm_r1: routed.json / arcs.tsv from its source.txt, its xray SDF), round34.sh's environment, no races:
#   so        runs/m5c2/res1a (c100d8aad5), hash check on  -> rc 0, the sign-off round (REV34 checked: yes)
#   so_nr     the same, --no-rev-check                     -> rc 0, the sign-off round (from RULE_CORNERS alone)
#   v34       runs/r34/res (5b6a08845e, read only), check on -> refused by name (rule F)
#   slow      runs/m10/slow1a: res1a's symlink farm with size_step.sh's RULE_CORNERS="slow fast" -> "slow", check on
#             -> refused: RULE_CORNERS="slow" not implemented (+ size_step.sh differs)
#   slow_nr   the same tree, --no-rev-check                 -> refused: RULE_CORNERS="slow" alone
#   band      runs/m10/pinband1a (tests_m9.sh: the band step on c100d8aad5), check on -> refused: size_step.sh differs
#   band_nr   the same, --no-rev-check                      -> rc 0, the band round
#   r1        runs/m5b/resR1 (a3cb05fa07 + R1), check on    -> refused: REV
#   so_ackcut so on tm_r1's xray SDF with uload0.uhold renamed uhold$LUT5 (refuse_m5d.sh's ackcut input) -> rc 0 from
#             56bf4b35 on (no ACK CUT at v34); npnr-m5c2's run_so refused it ("ack-cut site")
# Nothing is written into a research tree: the refusals come before any subprocess; the so cases run research's
# signoff_netsplit.py / --dip-gate from res1a (M5c-2's writable worktree) with PYTHONDONTWRITEBYTECODE=1.
set -u
BIN=$(readlink -f "$1"); mkdir -p "$2"; OUT=$(readlink -f "$2")
N=$HOME/dev2/proj/afpga-npnr; P=$N/runs/m5c2/ref1a/tm_r1; R1A=$N/runs/m5c2/res1a
rd=$(awk 'NR==1{print $2}' $P/source.txt)
SL=$N/runs/m10/slow1a
if [ ! -f $SL/research/tools/inplace/size_step.sh ]; then   # the RULE_CORNERS="slow" tree: a symlink farm, one file edited
  rm -rf $SL; mkdir -p $SL/research/tools/inplace
  for x in $R1A/* $R1A/.[!.]*; do [ -e "$x" ] || continue; case $(basename "$x") in research|.git) ;; *) ln -s "$x" $SL/;; esac; done
  for x in $R1A/research/*; do [ "$(basename "$x")" = tools ] || ln -s "$x" $SL/research/; done
  for x in $R1A/research/tools/*; do [ "$(basename "$x")" = inplace ] || ln -s "$x" $SL/research/tools/; done
  for x in $R1A/research/tools/inplace/*; do [ "$(basename "$x")" = size_step.sh ] || ln -s "$x" $SL/research/tools/inplace/; done
  sed 's/^RULE_CORNERS="slow fast"/RULE_CORNERS="slow"/' $R1A/research/tools/inplace/size_step.sh > $SL/research/tools/inplace/size_step.sh
  echo "slow1a: $(grep -n '^RULE_CORNERS=' $SL/research/tools/inplace/size_step.sh)"
fi
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$N/tc/m6 CA_BENCHCAP=1 CA_PAD_STALL_PS=10 PYTHONHASHSEED=1 PYTHONDONTWRITEBYTECODE=1
unset AUTO_RACE_Z AUTO_RACE_KAPPA
for c in ${CASES:-so so_nr v34 slow slow_nr band band_nr r1 so_ackcut}; do
  case $c in so|so_nr|so_ackcut) sr=$R1A;; v34) sr=$N/runs/r34/res;; slow|slow_nr) sr=$SL;; band|band_nr) sr=$N/runs/m10/pinband1a;; r1) sr=$N/runs/m5b/resR1;; esac
  nr=(); case $c in *_nr) nr=(--no-rev-check);; esac
  W=$OUT/$c; rm -rf "$W"; mkdir -p "$W/r1"
  ln -s $rd/routed.json "$W/r1/routed.json"; ln -s $rd/arcs.tsv "$W/r1/arcs.tsv"
  X=$P/route/pnr/soak_xray.sdf
  if [ $c = so_ackcut ]; then
    X=$W/xray_uhold5.sdf; sed 's/uload0\.uhold\([^a-zA-Z0-9_$]\)/uload0.uhold$LUT5\1/g' $P/route/pnr/soak_xray.sdf > "$X"
    echo "so_ackcut: $(grep -c 'uhold\$LUT5' "$X") SDF lines name uhold\$LUT5" > "$W/note.txt"
  fi
  ( export SZ_R=$sr SZ_START=$R1A/research/data/suite/board/tree/test_memory_10_s2_start.vh
    nice -n 10 taskset -c ${CPUS:-6,7} "$BIN" --dir "$W/r1" --round 1 --json "$W/r1/routed.json" --xray "$X" \
      "${nr[@]}" > "$W/out.txt" 2> "$W/err.txt" )
  rc=$?
  echo "$c: rc $rc, status '$(cat "$W/r1/status.txt" 2>/dev/null)'; $(grep -h -m1 -iE 'unsupported|refus|not supported|checked:' "$W/err.txt" "$W/out.txt" | cut -c1-600)"
done
