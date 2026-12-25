#!/usr/bin/env bash
# m15pre copy of scratch/m14/round14.sh: binaries runs/m15/npnr (RBIN= overrides; rulec_round_compat built with the combined tree's RULEC_TEST_TREE_TIGHTEN, so the hash check is ON), outputs runs/m15/rnd (RND=), research runs/m15/res (RES=), references runs/m15/ref (REFD=), CPUs 4-7; a1_r1 = the backslash fixture (start runs/m14/a1/start.vh, empty); lf_r1 = lfsrfind x2 s1 r1 (start runs/lfsr/RUNS/auto/su_lfsrfind_1/start_1.vh).
# (m14 header:) binaries runs/m14/npnr, outputs runs/m14/rnd, research runs/m14/res, references runs/m14/ref.
# m13 copy of scratch/rw/roundrw.sh: binaries runs/m13/npnr (npnr-m13), outputs runs/m13/rnd; research runs/rw/res, references runs/rw/ref.
# rw copy of scratch/m11/round341.sh: research runs/rw/res (203da2033c2 + v34.1c parts), references runs/rw/ref, outputs
# runs/rw/rnd, binaries runs/rw/npnr (npnr-rw), CPUs 6-7.
export PYTHONDONTWRITEBYTECODE=1
# v341b copy of scratch/m9/round34.sh: references runs/v341b/ref/ID (ref341.sh, research c2d4f478bc3 = runs/v341b/res),
# outputs runs/v341b/rnd, binaries runs/v341b/npnr (npnr-v341b), CPUs 4-5, --round N from the ID (racehole R! tail), and
# the status / full negative_sized (after the R! row) compared.  m9 header:
# m9 copy of scratch/m5c2/round34.sh: outputs in runs/m9/rnd, binaries runs/m9/npnr (npnr-m9), pinned to CPUs 6-7, and
# WITHOUT --signoff (SO=1 adds it): the round must take the sign-off itself (size_step.sh RULE_CORNERS="slow fast", the
# hash check on: REV34).
# round34.sh ID TAG [rulec_round args...] -- M5c part 2 items 5 and 6: the in-process round under the v34 pin's sign-off
# (rulec_round --signoff: both corners, the in-net split, jd/, merge, the join dip gate by research's Python), on the
# round of reference runs/m5c2/ref34/ID (its routed.json / arcs.tsv from the lane, its xray SDF), against the pin's
# Python there (ref34.sh: signoff_size.py at SLOW and FAST, merge_rules.py, signoff_size.py --dip-gate) and the pin's
# size_io.py chains on the Python's merged sizes.  TAG ending in F: the flow build's rulec_round, else rulec_round_compat.
# Out: runs/m5c2/rnd/ID_TAG/r1 (ST = runs/m5c2/rnd/ID_TAG).  No races (AUTO_RACE_Z unset, as ref34.sh).  For ID_dip
# (ref34.sh with DIP=FILE), give the same DIP=FILE: it becomes ST/dip.tsv.
set -u
id=$1; tag=$2; shift 2
# REF=1a (default): research c100d8aad5 (v34.1a, runs/m5c2/res1a) and its reference runs/m5c2/ref1a/ID; REF=34: the pin
# 5b6a08845e (runs/m5c2/res34, re-made; runs/m5c2/ref34/ID; give RBIN= a cde878cd rulec_round_compat: rule F at MIN).
REF=${REF:-1a}
N=$HOME/dev2/proj/afpga-npnr; R=${RES:-$N/runs/m15/res}; P=${REFD:-$N/runs/m15/ref}/$id; B=$N/runs/m15/npnr/xilinx/rulec; I=${id#*_r}
BIN=$B/rulec_round_compat; [ "${tag%F}" != "$tag" ] && BIN=$B/rulec_round; BIN=${RBIN:-$BIN}
rd=$(awk 'NR==1{print $2}' $P/source.txt)
case $id in tm_r*) Z=$R/research/data/suite/board/tree/test_memory_10_s2_start.vh ;;
            cl_r*) Z=$R/research/data/tripfuse/board_comp/countloop_s1_start.vh ;;
            pr_r*) Z=$R/research/data/validation/specs/x2/prime_s1_start.vh ;;
            a1_r*) Z=$N/runs/m14/a1/start.vh ;;
            lf_r*) Z=$N/runs/lfsr/RUNS/auto/su_lfsrfind_1/start_1.vh ;; esac
ST=${RND:-$N/runs/m15/rnd}/${id}_$tag; D=$ST/r$I; rm -rf $ST; mkdir -p $D
# v341b: pr_rN (N > 1) gets the previous reference round's dip.tsv when non-empty, as ref341.sh gave the Python --dip
case $id in pr_r*) [ "$I" -gt 1 ] && [ -s ${REFD:-$N/runs/m15/ref}/pr_r$((I-1))/rule/dip.tsv ] && DIP=${REFD:-$N/runs/m15/ref}/pr_r$((I-1))/rule/dip.tsv ;; esac
[ -n "${DIP:-}" ] && cp "$DIP" $ST/dip.tsv   # ID_dip (ref34.sh DIP=): the previous round's join dips, as ST/dip.tsv
ln -s $rd/routed.json $D/routed.json; ln -s $rd/arcs.tsv $D/arcs.tsv
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$N/tc/m14   # m14: tc/m9 is gone; TC/openxc7-src/prjxray is the in-net split's prjxray
/usr/bin/time -f "%e s wall %U user %S sys %M KB" -o $ST/time.txt env SZ_R=$R SZ_START=$Z CA_BENCHCAP=1 CA_PAD_STALL_PS=10 \
  PYTHONHASHSEED=1 PYTHONDONTWRITEBYTECODE=1 nice -n 10 taskset -c ${CPUS:-4-7} $BIN --dir $D --round $I --json $D/routed.json --xray $P/route/pnr/soak_xray.sdf $([ "${SO:-0}" = 1 ] && echo --signoff) "$@" \
  > $ST/round.txt 2>&1; rc=$?
echo "== $id $tag round rc=$rc $(cat $ST/time.txt): $(head -1 $ST/round.txt)"
grep -E 'stage|join dip' $ST/round.txt | sed 's/^/   /'
cmp -s $D/sizes.vh $P/route/pnr/sizes.vh && echo "   cur sizes.vh SAME" || echo "   cur sizes.vh DIFFER"
for c in slow fast; do
  for f in sizes.vh negative_sized.tsv; do
    if [ "$f" = sizes.vh ]; then diff <(grep define $P/rule_$c/$f) <(grep define $D/ca/rule_$c/$f) > /dev/null; else cmp -s $P/rule_$c/$f $D/ca/rule_$c/$f; fi \
      && echo "   rule_$c/$f SAME" || echo "   rule_$c/$f DIFFER"
  done
  python3 -c "import json,sys; a=json.load(open(sys.argv[1])); b=json.load(open(sys.argv[2])); print('   rule_$c/netsplit_cands.json', 'SAME (%d pairs)' % len(a) if a == b else 'DIFFER (%d vs %d)' % (len(a), len(b)))" \
    $P/rule_$c/netsplit_cands.json $D/ca/rule_$c/netsplit_cands.json
  python3 -c "import json,sys; a=json.load(open(sys.argv[1])); b=json.load(open(sys.argv[2])); print('   rule_$c/netsplit.json', 'SAME' if a == b else 'DIFFER')" \
    $P/rule_$c/netsplit.json $D/ca/rule_$c/netsplit.json
  python3 $N/scratch/m5c2/cmp_jd.py $P/rule_$c/jd $D/ca/rule_$c/jd $c | sed 's/^/   /'
  diff <(sed 's/^corner.*in-net split: //' $P/rule_$c/signoff.txt) <(sed 's/^corner.*in-net split: //' $D/ca/rule_$c/signoff.txt) > /dev/null \
    && echo "   rule_$c/signoff.txt SAME (from the in-net split on)" || { echo "   rule_$c/signoff.txt DIFFER:"; cat $P/rule_$c/signoff.txt $D/ca/rule_$c/signoff.txt | sed 's/^/     /'; }
done
norm() { grep define $1 | awk '{s=$5; sub(/^rule_/,"",s); print $2, $3, s}' | sort; }
diff <(norm $P/rule/sizes.vh) <(norm $D/ca/rule/sizes.vh) > /dev/null && echo "   merged sizes.vh SAME" || echo "   merged sizes.vh DIFFER"
diff <(cut -f1-4 $P/rule/negative_sized.tsv | sort) <(cut -f1-4 $D/ca/rule/negative_sized.tsv | sort) > /dev/null \
  && echo "   merged negative_sized (after the dip gate) SAME (cols 1-4)" || { echo "   merged negative_sized DIFFER:"; \
  diff <(cut -f1-4 $P/rule/negative_sized.tsv | sort) <(cut -f1-4 $D/ca/rule/negative_sized.tsv | sort) | head -6; }
cmp -s $P/jd/joindip.tsv $D/ca/jd/joindip.tsv && echo "   joindip.tsv SAME" || echo "   joindip.tsv DIFFER"
cmp -s $P/rule/dip.tsv $ST/dip.tsv && echo "   dip.tsv SAME ($(wc -l < $ST/dip.tsv) line(s))" || echo "   dip.tsv DIFFER"
python3 $R/research/tools/inplace/size_io.py chains $R $rd/routed.json $P/rule/sizes.vh $P/route/pnr/sizes.vh $ST/none.txt > $ST/chains.py.tsv 2>/dev/null
cmp -s $ST/chains.py.tsv $D/chains.tsv && echo "   chains.tsv SAME as size_io.py chains on the Python's merge ($(wc -l < $D/chains.tsv) lines)" || echo "   chains.tsv DIFFER"
echo "   status: $(cat $D/status.txt 2>/dev/null); python: $(($(tail -n +2 $P/rule/negative_sized.tsv | grep -c .))) short row(s)"
# v341b: the full merged negative_sized (after the dip gate and the racehole R! row) and the status, as written
cmp -s $P/rule/negative_sized.tsv $D/ca/rule/negative_sized.tsv && echo "   merged negative_sized (final, with R!) SAME bytes" \
  || { echo "   merged negative_sized (final) DIFFER:"; diff $P/rule/negative_sized.tsv $D/ca/rule/negative_sized.tsv | head -6; }
cmp -s $P/status.txt $D/status.txt && echo "   status.txt SAME: $(cat $D/status.txt)" || echo "   status.txt DIFFER: python '$(cat $P/status.txt)' C++ '$(cat $D/status.txt 2>/dev/null)'"
for c in slow fast; do
  cmp -s $P/rule_$c/verdict.tsv $D/ca/rule_$c/verdict.tsv && echo "   rule_$c/verdict.tsv SAME ($(wc -l < $D/ca/rule_$c/verdict.tsv) lines)" \
    || { echo "   rule_$c/verdict.tsv DIFFER:"; diff $P/rule_$c/verdict.tsv $D/ca/rule_$c/verdict.tsv | head -6; }
  cmp -s $P/rule_$c/signoff.txt $D/ca/rule_$c/signoff.txt && echo "   rule_$c/signoff.txt SAME bytes" || echo "   rule_$c/signoff.txt DIFFER bytes"
done
