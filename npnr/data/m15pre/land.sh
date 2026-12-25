#!/usr/bin/env bash
# land.sh RESEARCH_COMMIT [--rows RULEC_DIR [ID...]] -- m15pre check 5, the landing day's re-align script for npnr-m15 (it
# never builds and never edits a branch; it writes only under runs/m15/land/<commit>):
#   1. a research worktree at RESEARCH_COMMIT: runs/m15/land/<commit11>/tree (git -C repo worktree add --detach; kept for
#      phase 2; remove it with `git -C repo worktree remove --force <abs path>`);
#   2. the REV / REV34 files there against what npnr-m15's rulec_round.cc compiles in (rev_lines.py: which entries move,
#      and the C++ lines to paste), research's rule code (research/tools/static/rule_code.sh), the files research changed
#      since v34.1c ea5c9fd7c4c among the rule files and under research/data/signoff/ (its v34.1d part, the C++ spec
#      delta);
#   3. every point to re-align (land_diff.py): research's find_chains / storage_nodes / polf / F' / elem_arc / un-escape
#      code against what the polf port assumed (repo/npnr/data/polf/README.md 3-4) and the combined test tree runs/m15/res;
#   --rows RULEC_DIR [ID...]: phase 2, once REV is re-pointed and F' / elem_arc re-aligned and the standalone drivers built
#      by the caller in RULEC_DIR (xilinx/rulec of that build, no RULEC_TEST_TREE_*): check 1's rows against this tree --
#      research's Python on each ID (refm15_lf.sh with RES=the tree, default the 14 rounds + lf_r1), then rulec_size
#      --signoff compat with F' and elem_arc ON (research's Python has them now; families + F') and rulec_round_compat
#      (hash check ON: REV must accept the tree) per ID; summary in runs/m15/land/<commit11>/rows.log.
# CPUs 4-7 (CPUS for the drivers; the references two corners at once on REFCPUS, default 4,5), nice 10.
set -uo pipefail
N=$HOME/dev2/proj/afpga-npnr; S=$N/scratch/m15pre; SRC=$N/runs/m15/npnr/xilinx/rulec/rulec_round.cc
C=${1:?RESEARCH_COMMIT}; shift
full=$(git -C $N/repo rev-parse --verify -q "$C^{commit}") || { git -C $N/repo fetch -q origin claude/research; full=$(git -C $N/repo rev-parse --verify -q "$C^{commit}"); } || { echo "no commit $C"; exit 2; }
c11=${full:0:11}; L=$N/runs/m15/land/$c11; W=$L/tree; mkdir -p $L
if [ ! -d $W ]; then git -C $N/repo worktree add -q --detach $W $full || exit 2; fi
[ "$(git -C $W rev-parse HEAD)" = "$full" ] || { echo "$W is not at $full"; exit 2; }
if [ "${1:-}" != --rows ]; then
  echo "# land.sh $c11 ($(date -u +%FT%TZ)): research tree runs/m15/land/$c11/tree, $(git -C $W status --porcelain -uno | wc -l) tracked file(s) changed"
  echo "# $(git -C $W log -1 --format='%h %s' | cut -c1-160)"
  git -C $N/repo merge-base --is-ancestor ea5c9fd7c4c $full && echo "# ea5c9fd7c4c (v34.1c) is an ancestor" || echo "# WARNING: ea5c9fd7c4c is NOT an ancestor"
  echo; echo "## REV / REV34 at this tree (npnr-m15's compiled-in values -> the tree's)"
  python3 -I $S/rev_lines.py $SRC $W
  echo; echo "## rule code: $(bash $W/research/tools/static/rule_code.sh $W 2>&1 | tail -1)   (m14's tree: a95eb1adeb50; the combined test tree: $(bash $N/runs/m15/res/research/tools/static/rule_code.sh $N/runs/m15/res 2>&1 | tail -1))"
  echo; echo "## files changed since ea5c9fd7c4c: the rule files (rule_code.sh's RULE_PATHS) and research/data/signoff/"
  git -C $N/repo diff --name-status ea5c9fd7c4c $full -- cells/verify cells/gls/fid research/tools/corner_audit.py research/tools/corner_sdf.py \
    research/tools/ca_fast.py research/tools/station_row.py research/tools/inplace research/tools/auto/merge_rules.py research/tools/auto/auto_size.sh \
    research/tools/signoff_size.py research/tools/signoff_audit.py research/tools/signoff_netsplit.py research/tools/signoff_joindip.py \
    research/tools/race_find.py research/tools/race_mc.py research/tools/race_kappa.py research/tools/auto/race_pad.py | sed 's/^/  /'
  echo "  -- research/data/signoff/ (new or changed; v34.1d's part and C++ spec delta should be here):"
  git -C $N/repo diff --name-status ea5c9fd7c4c $full -- research/data/signoff | grep -v -E '/(census|evidence)/' | head -60 | sed 's/^/  /'
  for f in $(git -C $N/repo diff --name-only ea5c9fd7c4c $full -- research/data/signoff | grep -i -E 'spec|cxx|c\+\+' | head -8); do
    echo "  ---- $f (md5 $(md5sum < $W/$f | cut -c1-8)): first lines"; sed -n 1,25p $W/$f | cut -c1-160 | sed 's/^/    /'
  done
  echo; python3 -I $S/land_diff.py $W $N/runs/m15/res $N/runs/m14/res
  echo; echo "## what the caller does next (land.sh never does it): re-point REV / REV34 in runs/m15/npnr's rulec_round.cc with the lines above,"
  echo "## set RESEARCH_PIN / RESEARCH_PIN34 to this commit, drop RULEC_TEST_TREE_* from the builds, re-align every CHECK / DIFFERS point,"
  echo "## build the standalone drivers, then: land.sh $c11 --rows <runs/m15/npnr/xilinx/rulec>"
  exit 0
fi
shift; RC=${1:?--rows RULEC_DIR}; shift
IDS=${*:-tm_r1 tm_r2 tm_r3 tm_r4 pr_r1 pr_r2 pr_r3 pr_r4 pr_r5 pr_r6 cl_r1 cl_r4 if3_r1 a1_r1 lf_r1}
[ -x $RC/rulec_size ] && [ -x $RC/rulec_round_compat ] || { echo "no rulec_size / rulec_round_compat in $RC"; exit 2; }
RL=$L/rows.log; log() { echo "$(date -u +%T) $*" | tee -a $RL; }
log "## rows at $c11 with the drivers in $(echo $RC | sed "s#$N/##") ($(git -C $(dirname $(dirname $RC)) rev-parse --short HEAD 2>/dev/null))"
for id in $IDS; do
  RES=$W REFO=$L/ref CPUS=${REFCPUS:-4,5} bash $S/refm15_lf.sh $id >> $L/ref.log 2>&1
  [ -s $L/ref/$id/status.txt ] || { log "$id: NO REFERENCE ($(tail -1 $L/ref.log))"; continue; }
  REFD=$L/ref CXD=$L/cx RES=$W BIN=$RC/rulec_size HOW="--how --fam E,A,B,J,C,Ch,S,W,F,F'" bash $S/cmp15.sh $id "slow fast" land > $L/cmp_$id.txt 2>&1
  log "$id ref $(cat $L/ref/$id/status.txt): cmp $(grep -c 'RESULT SAME' $L/cmp_$id.txt)/2 RESULT SAME, $(grep -c DIFFER $L/cmp_$id.txt) DIFFER lines; $(grep -E "^(F'?|W) +checked" $L/cmp_$id.txt | awk '{printf "%s %s/%s eq, %s one-run; ", $1, $7, $4, $22}')"
  grep DIFFER $L/cmp_$id.txt | head -4 | while read -r l; do log "    $l"; done
  case $id in if3_r1) ;; *)
    RES=$W REFD=$L/ref RND=$L/rnd RBIN=$RC/rulec_round_compat bash $S/round15.sh $id land > $L/round_$id.txt 2>&1
    log "  round: $(head -1 $L/round_$id.txt | cut -c1-140); $(grep -c SAME $L/round_$id.txt) SAME / $(grep -c DIFFER $L/round_$id.txt) DIFFER: $(grep DIFFER $L/round_$id.txt | sed 's/^ *//; s/ DIFFER.*//' | tr '\n' ' ')" ;;
  esac
  find $L/cx $L/rnd -name 'signoff_m*.sdf' -delete 2>/dev/null
done
log "## done (the in-net candidate list's DIFFER is the known C++ subset, named since m9; anything else is a point to re-align)"
