#!/bin/bash
# mkspec.sh T -- after u8_v30 task T ended PASS (job_u8r.sh kept its out/ at $SH/out_tT): commit-ready copy at
# research/data/unroll8/local/tT, the board spec specs/K_sS.spec (+ K_sS_start.vh) made by mk_board_specs.py --inplace --all
# --stagefix --part-env u8_v30.sh --cache cache_v11.tsv over research/data/unroll8/local (the way countloop_s2 / s3's were
# made; it reproduces countloop_s3_start.vh byte for byte), the MLIR set to the x8 fixture (mk_board_specs.py gives "-" for
# rw=none), FASM left as the placeholder (edge_task.sh's rebuild, BQ_FASM_REPORT=1, reports it); "edge K_sS | 10 2" goes
# after the last edge line of queue.txt.
# PART=u8b mkspec.sh T -- the same for u8b_v30 task T (local/u8b_tT, part-env u8b_v30.sh).
# FARM=DIR mkspec.sh T -- a u8_v30 task from the farm (DIR = extracted results/u8_v30), copied to farm/tT.
# mkspec.sh --queue N -- AFTER the spec is committed (job_edge.sh reads it from a worktree at HEAD): "edge N | 10 2" at the
# head of the live queue.
set -eu
Q=/tmp/bot/sched/queue
if [ "$1" = --queue ]; then
  L="edge $2 | 10 2"
  git -C /tmp/bot/repo cat-file -e HEAD:research/data/unroll8/specs/$2.spec || { echo "$2.spec not committed"; exit 1; }
  grep -qxF "$L" $Q || flock /tmp/bot/sched/q.lock bash -c "if [ -s $Q ]; then sed -i '1i $L' $Q; else echo '$L' > $Q; fi"
  echo "queued: $L"; exit 0
fi
T=$1; R=/tmp/bot/repo; U=$R/research/data/unroll8
# PART=u8b (2026-12-20): a u8b_v30 task (5 kernels per seed; results committed as local/u8b_tT); default u8_v30
if [ "${PART:-u8}" = u8b ]; then
  SH=$SHARED/local_parts/u8b_v30; KS=(horner iterative_sqrt lfsrfind twoloops xorshift); LD=local/u8b_t$T; PE=$U/u8b_v30.sh
else
  SH=$SHARED/local_parts/u8_v30; KS=(countloop fold64 quadrec varshift); LD=local/t$T; PE=$U/u8_v30.sh
fi
SRC=$SH/out_t$T; PARTS="$U/local"
# FARM=DIR (2026-12-20): u8_v30 task T from the farm's results (DIR = an extracted results/u8_v30 of claude/cluster):
# copied to farm/tT, mk_board_specs.py over local + farm (a later part supersedes an earlier one for the same seed)
if [ -n "${FARM:-}" ]; then SRC=$FARM/$T; LD=farm/t$T; PARTS="$U/local $U/farm"; fi
# PART=u8b FARM=DIR (2026-12-20 evening): a u8b_v30 task from the farm (DIR = an extracted results/u8b_v30), copied to farm/u8b_tT
if [ -n "${FARM:-}" ] && [ "${PART:-u8}" = u8b ]; then LD=farm/u8b_t$T; fi
NK=${#KS[@]}; K=${KS[$(( (T - 1) % NK ))]}; S=$(( (T - 1) / NK + 1 )); N=${K}_s$S
grep -q 'status=PASS' $SRC/result.txt || { echo "t$T: no PASS in $SRC/result.txt"; exit 1; }
rm -rf $U/$LD; mkdir -p $U/$LD
for f in auto draws.txt equiv.txt phases.txt result.txt task.txt; do [ -e $SRC/$f ] && cp -r $SRC/$f $U/$LD/; done
if [ -n "${FARM:-}" ]; then for f in log.txt summary.txt; do [ -e $SRC/$f ] && cp $SRC/$f $U/$LD/; done; grep -E "^ *$T " $FARM/status.txt > $U/$LD/farm_status.txt || true
else tail -1 $SH/task$T.result > $U/$LD/local_result.txt; fi
M=/tmp/bot/tmp/mks_$T; rm -rf $M; mkdir -p $M
python3 $R/research/tools/suite/mk_board_specs.py $M $PARTS --inplace --all --stagefix --part-env $PE \
  --cache $R/research/data/autorw/cache_v11.tsv > $M/log.txt 2>&1
[ -f $M/$N.spec ] || { echo "t$T: mk_board_specs made no $N.spec"; cat $M/log.txt; exit 1; }
cp $M/${N}_start.vh $U/specs/${N}_start.vh
# a trimmed ship route (trims>0) names its trims file inside $M (TRIMS=<path to $M>/N_trims.txt), which no worktree sees: copy it
# beside the spec and point TRIMS there (12-19: quadrec_s1 FLOW-FAILED on it); TRIMS=- (untrimmed) is left as it is
TR=-; [ -f $M/${N}_trims.txt ] && { cp $M/${N}_trims.txt $U/specs/${N}_trims.txt; TR=research/data/unroll8/specs/${N}_trims.txt; }
sed -e "1s|\$| [MLIR set by hand to the x8 fixture: mk_board_specs.py gives \"-\" for rw=none; spec made $(date -u +%F) from research/data/unroll8/$LD by mkspec.sh]|" \
    -e "s|^SIZES=.*|SIZES=research/data/unroll8/specs/${N}_start.vh|" -e "s|^MLIR=-\$|MLIR=research/data/unroll8/fixtures/$K.mlir|" -e "s|^TRIMS=.*_trims.txt\$|TRIMS=$TR|" \
    $M/$N.spec > $U/specs/$N.spec
grep -q "^MLIR=research/data/unroll8/fixtures/$K.mlir" $U/specs/$N.spec || { echo "t$T: MLIR line not set"; exit 1; }
T2=$(grep -oP "^TRIMS=\K.*" $U/specs/$N.spec); [ "$T2" = - ] || [ -f $R/$T2 ] || { echo "t$T: TRIMS=$T2 is not a repo file"; exit 1; }
L="edge $N | 10 2"
grep -qxF "$L" $U/local_tools/queue.txt || { n=$(grep -n '^edge ' $U/local_tools/queue.txt | tail -1 | cut -d: -f1); sed -i "${n}a $L" $U/local_tools/queue.txt; }
echo "t$T: $LD, specs/$N.spec ($(grep '^SDF=' $U/specs/$N.spec)); queue.txt has: $L; after the push: mkspec.sh --queue $N"
