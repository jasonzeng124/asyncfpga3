#!/usr/bin/env bash
# chk1_15.sh ID... -- m15pre checks 1 and 2 on one reference round runs/m15/ref/ID (refm15.sh: research's Python at the
# combined tree runs/m15/res = ea5c9fd7c4c + sdf_unescape_all + kwin_start + polf + find_chains by name):
#   vsprev: the reference against the previous ones (P1a): polf's (runs/polf/ref/ID: polf, CPython order, no un-escape),
#           for cl_r1 / lf_r1 also polf's name-order ref2, for a1_r1 m14's (runs/m14/ref: un-escape, no polf); status,
#           per-corner verdict / sizes / negative_sized, merged sizes / negative_sized / dip.tsv, joindip.tsv, every audit
#           run's dump (scratch/m13/cmp_pydumps.py)
#   p1    cmp15.sh: m15 rulec_size --signoff compat, name orders, --no-fprime --no-elem-arc (rows with how text, families
#         E A B J C Ch S W F; verdict, signoff.txt, sizes, negative_sized, merge, dip gate): must be SAME   [check 1]
#   round round15.sh: m15 rulec_round_compat, hash check ON (the drivers' RULEC_TEST_TREE_TIGHTEN), the build's orders
#         (name), --no-fprime --no-elem-arc (not if3_r1: no arcs.tsv)                                        [check 1]
#   full  cmp15.sh with F' and elem_arc on (families + F'): F' rows (C++ only) and elem_arc's F moves, frsum.py [check 1]
#   m14   npnr-m14's rulec_size (no polf), name orders: F rows must differ                                   [check 2]
#   pf    a1_r1 only: npnr-polf's rulec_size (no un-escape), --no-fprime --no-elem-arc: W rows must differ   [check 2]
#   cp    cl_r1 / lf_r1 only: m15 rulec_size and round with CPython's orders: SLOW must differ               [check 2]
#   F     tm_r1 / cl_r1 / a1_r1: the flow round (rulec_round) against the compat round's verdicts
# Log runs/m15/chk1.log.  CPUs 4-7 (CPUS), nice 10.
set -u
N=$HOME/dev2/proj/afpga-npnr; O=$N/runs/m15; S=$N/scratch/m15pre
M14=$N/runs/m14/npnr/xilinx/rulec; PF=$N/runs/polf/npnr/xilinx/rulec; X="--no-fprime --no-elem-arc"
. ~/.venvs/afpga/bin/activate
export PYTHONDONTWRITEBYTECODE=1
log() { echo "$(date -u +%T) $*" >> $O/chk1.log; }
same() { cmp -s "$1" "$2" && echo SAME || echo DIFFER; }
fl() { grep -E "^(F'?|W) +checked" "$1" | awk '{printf "%s %s/%s eq, %s >1ps, %s one-run; ", $1, $7, $4, $17, $22}'; }
vsref() {  # vsref TAG DIR: the reference against another reference
  local P=$2 R=$O/ref/$id line=""
  [ -d $P ] || { log "  vs $1: (none)"; return; }
  for f in status.txt rule_slow/verdict.tsv rule_fast/verdict.tsv rule_slow/negative_sized.tsv rule_fast/negative_sized.tsv \
      rule/negative_sized.tsv rule/dip.tsv jd/joindip.tsv; do
    [ -e $P/$f ] || [ -e $R/$f ] || continue; line+=" $f $(same $P/$f $R/$f);"; done
  for f in rule_slow/sizes.vh rule_fast/sizes.vh rule/sizes.vh; do
    diff <(grep define $P/$f) <(grep define $R/$f) > /dev/null 2>&1 && line+=" $f(defines) SAME;" || line+=" $f(defines) DIFFER;"; done
  log "  vs $1 ($(cat $P/status.txt 2>/dev/null) -> $(cat $R/status.txt)):$line"
  for c in slow fast; do
    python3 $N/scratch/m13/cmp_pydumps.py $P/dump_$c $R/dump_$c > $O/pyd_${id}_$1_$c.txt 2>&1
    log "    dumps $c ($1 vs m15 Python): rc=$? $(tail -1 $O/pyd_${id}_$1_$c.txt | cut -c1-220)"
  done
}
for id in "$@"; do
  t0=$(date +%s); R=$O/ref/$id
  [ -s $R/status.txt ] || { log "$id: NO REFERENCE status"; continue; }
  log "$id ref: $(cat $R/status.txt); $(tr '\n' ';' < $R/time.txt | cut -c1-200); $(tr '\n' ' ' < $R/xray.log)"
  case $id in a1_r1) vsref m14 $N/runs/m14/ref/$id ;; *) vsref polf $N/runs/polf/ref/$id ;; esac
  case $id in cl_r1|lf_r1) vsref polf2 $N/runs/polf/ref2/$id ;; esac
  bash $S/cmp15.sh $id "slow fast" p1 $X > $O/cmp_${id}_p1.txt 2>&1
  log "  p1: $(grep -c 'RESULT SAME' $O/cmp_${id}_p1.txt)/2 RESULT SAME, $(grep -c DIFFER $O/cmp_${id}_p1.txt) DIFFER lines, $(grep -c SAME $O/cmp_${id}_p1.txt) SAME lines; $(fl $O/cmp_${id}_p1.txt)"
  grep DIFFER $O/cmp_${id}_p1.txt | head -6 | while read -r l; do log "    $l"; done
  case $id in if3_r1) ;; *)
    bash $S/round15.sh $id p1 $X > $O/round_${id}_p1.txt 2>&1
    log "  round p1: $(head -1 $O/round_${id}_p1.txt | cut -c1-150)"
    log "    $(grep -c SAME $O/round_${id}_p1.txt) SAME / $(grep -c DIFFER $O/round_${id}_p1.txt) DIFFER: $(grep DIFFER $O/round_${id}_p1.txt | sed 's/^ *//; s/ DIFFER.*//' | tr '\n' ' ')" ;;
  esac
  HOW="--how --fam E,A,B,J,C,Ch,S,W,F,F'" bash $S/cmp15.sh $id "slow fast" full > $O/cmp_${id}_full.txt 2>&1
  log "  full: $(fl $O/cmp_${id}_full.txt) file DIFFERs: $(grep -E '^(verdict|sizes|negative|signoff|== .* merged|   merged|   joindip|   dip)' $O/cmp_${id}_full.txt | grep DIFFER | cut -c1-40 | tr '\n' ' ')"
  python3 $S/frsum.py $O/cx/$id $R > $O/frsum_$id.txt 2>&1; sed 's/^/    /' $O/frsum_$id.txt | while read -r l; do log "    $l"; done
  BIN=$M14/rulec_size CXD=$O/cx14 bash $S/cmp15.sh $id "slow fast" m14 > $O/cmp_${id}_m14.txt 2>&1
  log "  NEG m14: $(grep -c 'RESULT SAME' $O/cmp_${id}_m14.txt)/2 SAME; $(fl $O/cmp_${id}_m14.txt) file DIFFERs: $(grep -E '^(verdict|sizes|negative|== .* merged)' $O/cmp_${id}_m14.txt | grep DIFFER | cut -c1-30 | tr '\n' ' ')"
  if [ $id = a1_r1 ]; then
    BIN=$PF/rulec_size CXD=$O/cxpf bash $S/cmp15.sh $id "slow fast" pf $X > $O/cmp_${id}_pf.txt 2>&1
    log "  NEG polf: $(grep -c 'RESULT SAME' $O/cmp_${id}_pf.txt)/2 SAME; $(fl $O/cmp_${id}_pf.txt) E: $(grep -E '^E +checked' $O/cmp_${id}_pf.txt | awk '{print $7"/"$4" eq, "$22" one-run"}' | tr '\n' ' ')"
    grep -E 'W-unmeasured' $O/cxpf/$id/pf_*/verdict.tsv 2>/dev/null | cut -c1-200 | head -2 | while read -r l; do log "    $l"; done
  fi
  case $id in cl_r1|lf_r1)
    ORD=cpython bash $S/cmp15.sh $id "slow fast" cp $X > $O/cmp_${id}_cp.txt 2>&1
    log "  NEG CPython orders (rulec_size): $(grep -E '^== .* (slow|fast) cp|RESULT|sizes.vh|merged' $O/cmp_${id}_cp.txt | cut -c1-60 | tr '\n' ' ')"
    bash $S/round15.sh $id cp --order cpython $X > $O/round_${id}_cp.txt 2>&1
    log "  NEG CPython orders (round): $(grep -E 'sizes.vh|status.txt' $O/round_${id}_cp.txt | sed 's/^ *//' | tr '\n' ' ')" ;;
  esac
  case $id in tm_r1|cl_r1|a1_r1)
    bash $S/round15.sh $id p1F $X > $O/round_${id}_p1F.txt 2>&1
    log "  flow round: $(head -1 $O/round_${id}_p1F.txt | cut -c1-140); $(grep 'status.txt' $O/round_${id}_p1F.txt | sed 's/^ *//')"
    for c in slow fast; do log "    $c verdict.tsv flow vs compat: $(same $O/rnd/${id}_p1/r${id#*_r}/ca/rule_$c/verdict.tsv $O/rnd/${id}_p1F/r${id#*_r}/ca/rule_$c/verdict.tsv)"; done ;;
  esac
  find $O/cx $O/cx14 $O/cxpf $O/rnd -name 'signoff_m*.sdf' -delete 2>/dev/null
  log "  $id done in $(( $(date +%s) - t0 )) s"
done
log "#### chk1_15 $* done"
