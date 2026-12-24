#!/usr/bin/env bash
# rounddu13.sh ID TAG -- m13 copy of scratch/m12/rounddack12.sh at the PATCHED tree: research runs/rw/res, references runs/m13/ref
# (refdu13.sh), binaries runs/m13/npnr (npnr-m13), outputs runs/m13/rnd, the xray SDF of the reference; ACKCUT lines against
# the reference's (its ca_rule_<c>.txt).  CPUs 6-7.
# rounddack12.sh -- m12 copy of scratch/dack/rounddack.sh: binaries runs/m12/npnr (npnr-m12), outputs runs/m12/rnd, the xray SDF
# remade by xray12.sh (runs/m12/xray/ID.sdf; refdack.sh's soak_xray.sdf is gone).
# dack copy of scratch/v341b/round341.sh: references runs/dack/ref/ID (refdack.sh), outputs runs/dack/rnd, binaries
# runs/dack/npnr (npnr-dack); IDs dv_rN / dd_rN / du_rN; the ACKCUT lines of the round (ca_<corner>.txt) against the
# step's.  v341b header:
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
N=$HOME/dev2/proj/afpga-npnr; R=$N/runs/rw/res; P=$N/runs/m13/ref/$id; B=$N/runs/m13/npnr/xilinx/rulec; I=${id#*_r}
BIN=$B/rulec_round_compat; [ "${tag%F}" != "$tag" ] && BIN=$B/rulec_round; BIN=${RBIN:-$BIN}
rd=$(awk 'NR==1{print $2}' $P/source.txt)
case $id in dv_r*) Z=$R/research/data/suite/board/v20/test_divui_s1_start.vh ;;
            dd_r*) Z=$R/research/data/suite/board/v20/digitdiv_s1_start.vh ;;
            du_r*) Z=$R/research/data/suite/board/v20/divmodu_s1_start.vh ;;
            pr_r*) Z=$R/research/data/validation/specs/x2/prime_s1_start.vh ;;
            dm_r*) Z=$R/research/data/suite/board/v20/divmods_s1_start.vh ;; esac
ST=$N/runs/m13/rnd/${id}_$tag; D=$ST/r$I; rm -rf $ST; mkdir -p $D
# v341b: pr_rN (N > 1) gets the previous reference round's dip.tsv when non-empty, as ref341.sh gave the Python --dip
PFX=${id%_r*}; [ "$I" -gt 1 ] && [ -s $N/runs/m13/ref/${PFX}_r$((I-1))/rule/dip.tsv ] && DIP=$N/runs/m13/ref/${PFX}_r$((I-1))/rule/dip.tsv
[ -n "${DIP:-}" ] && cp "$DIP" $ST/dip.tsv   # ID_dip (ref34.sh DIP=): the previous round's join dips, as ST/dip.tsv
ln -s $rd/routed.json $D/routed.json; [ -s $rd/arcs.tsv ] && ln -s $rd/arcs.tsv $D/arcs.tsv
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$N/tc/m9
/usr/bin/time -f "%e s wall %U user %S sys %M KB" -o $ST/time.txt env SZ_R=$R SZ_START=$Z CA_BENCHCAP=1 CA_PAD_STALL_PS=10 \
  PYTHONHASHSEED=1 PYTHONDONTWRITEBYTECODE=1 nice -n 10 taskset -c ${CPUS:-6,7} $BIN --dir $D --round $I --json $D/routed.json --xray $P/route/pnr/soak_xray.sdf $([ "${SO:-0}" = 1 ] && echo --signoff) "$@" \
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
# dack: the ACK CUT decision lines -- the step's (its ca_<corner>.txt, the sign-off's stderr) against the round's
for c in slow fast; do
  a=$(grep -h '^ACKCUT' $P/ca_rule_$c.txt 2>/dev/null | sort -u); b=$(grep -h '^ACKCUT' $D/ca_$c.txt 2>/dev/null | sort -u)
  [ "$a" = "$b" ] && echo "   ACKCUT $c SAME ($(printf '%s' "$a" | grep -c .) line(s))" || { echo "   ACKCUT $c DIFFER:"; diff <(echo "$a") <(echo "$b") | head -6; }
done
