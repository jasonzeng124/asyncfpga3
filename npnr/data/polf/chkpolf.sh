#!/usr/bin/env bash
# chkpolf.sh ID... -- the polf checks on one reference round runs/polf/ref/ID (refpolf.sh: research's Python at
# runs/polf/res = ea5c9fd7c4c + polf_rule_f_polarity.patch), each a cmppolf.sh / roundpolf.sh run (rulec_size --signoff
# compat, both corners, every audit run's rows against the Python's dumps, families E A B J C Ch S W F checked):
#   p1    npnr-polf with --no-fprime --no-elem-arc (polf alone, the tree's rule): must be SAME
#   m13   npnr-m13's rulec_size (rule F's blind t_back): the negative control, F rows must differ where polf moves them
#   np    npnr-polf with --no-polf --no-fprime --no-elem-arc: must give m13's F counts (the switch is m13's walk)
#   full  npnr-polf with its defaults (F' rows on, elem_arc on): F' rows are C++ only; F rows moved by elem_arc counted
#   round rulec_round_compat at the test tree (hash check on: the build's RULEC_TEST_TREE_TIGHTEN), --order cpython
#         --no-fprime --no-elem-arc (not for if3_r1: no arcs.tsv)
# Summary lines in runs/polf/chk.log.  CPUs 6-7, nice 10.
set -u
N=$HOME/dev2/proj/afpga-npnr; O=$N/runs/polf; S=$N/scratch/polf
. ~/.venvs/afpga/bin/activate
export PYTHONDONTWRITEBYTECODE=1
log() { echo "$(date -u +%T) $*" >> $O/chk.log; }
fl() { grep -E "^F'? +checked" "$1" | awk '{printf "%s %s/%s eq, %s >1ps, %s one-run; ", $1, $7, $4, $17, $22}'; }
# m13's chk1_13.sh mask: times and the runs/<run>/ path
mask() { sed -E -e 's/rc=([0-9]+) [0-9.]+ s wall [0-9.]+ user [0-9.]+ sys [0-9]+ KB/rc=\1 <time>/' -e 's/[0-9.]+ s wall +[0-9.]+ s cpu/<t>/' \
  -e 's/[0-9.]+ s (wall|cpu)//g' -e 's/rc=([0-9]+) [0-9.]+ s:/rc=\1 <t>:/' -e 's#runs/(rw|polf)/#runs/X/#g' -e 's/== ([a-z0-9_]+) (a1|p1) round/== \1 X round/' \
  -e 's#rnd/([a-z0-9_]+)_(a1|p1)/#rnd/\1_X/#g' -e 's/stage ([a-z]+) +[0-9.]+ s/stage \1 <t>/' "$1"; }
for id in "$@"; do
  [ -s $O/ref/$id/status.txt ] || { log "$id: no reference status"; continue; }
  bash $S/cmppolf.sh $id "slow fast" p1 --no-fprime --no-elem-arc > $O/cmp_${id}_p1.txt 2>&1
  BIN=$N/runs/m13/npnr/xilinx/rulec/rulec_size bash $S/cmppolf.sh $id "slow fast" m13 > $O/cmp_${id}_m13.txt 2>&1
  bash $S/cmppolf.sh $id "slow fast" np --no-polf --no-fprime --no-elem-arc > $O/cmp_${id}_np.txt 2>&1
  HOW="--how --fam E,A,B,J,C,Ch,S,W,F,F'" bash $S/cmppolf.sh $id "slow fast" full > $O/cmp_${id}_full.txt 2>&1
  r=$(grep -c 'RESULT SAME' $O/cmp_${id}_p1.txt); d=$(grep -cE 'DIFFER' $O/cmp_${id}_p1.txt)
  log "$id ref $(cat $O/ref/$id/status.txt): p1 RESULT SAME $r/2, DIFFER lines $d; $(fl $O/cmp_${id}_p1.txt)"
  log "   m13: $(grep -c 'RESULT SAME' $O/cmp_${id}_m13.txt)/2 SAME; $(fl $O/cmp_${id}_m13.txt) $(grep -E '^(verdict|sizes|negative|== .* merged)' $O/cmp_${id}_m13.txt | grep -c DIFFER) file DIFFERs"
  cmp -s <(grep -E '^F ' $O/cmp_${id}_m13.txt) <(grep -E '^F ' $O/cmp_${id}_np.txt) && npm="= m13's F lines" || npm="F lines DIFFER from m13's"
  log "   np (--no-polf): $npm; $(fl $O/cmp_${id}_np.txt)"
  log "   full: $(fl $O/cmp_${id}_full.txt) $(grep -E '^(verdict|sizes|negative|== .* merged)' $O/cmp_${id}_full.txt | grep -c DIFFER) file DIFFERs"
  case $id in if3_*) ;; *)
    bash $S/roundpolf.sh $id p1 --order cpython --no-fprime --no-elem-arc > $O/round_${id}_p1.txt 2>&1
    r=$(diff <(mask $N/runs/rw/round_$id.txt | grep -v 'stage ') <(mask $O/round_${id}_p1.txt | grep -v 'stage ') > $O/round_${id}_p1.vsrw 2>&1 && echo SAME || echo "DIFFER ($(grep -c '^[<>]' $O/round_${id}_p1.vsrw) lines)")
    log "   round p1: $(head -1 $O/round_${id}_p1.txt | cut -c1-120) | SAME $(grep -c SAME $O/round_${id}_p1.txt) DIFFER $(grep -c DIFFER $O/round_${id}_p1.txt); vs rw's round_$id.txt (the named netsplit_cands difference included; times, paths masked): $r"
    find $O/rnd -name 'signoff_m*.sdf' -delete 2>/dev/null ;;
  esac
  find $O/cx/$id -name 'signoff_m*.sdf' -delete 2>/dev/null
done
log "#### chkpolf $* done"
