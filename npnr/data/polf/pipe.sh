#!/usr/bin/env bash
# pipe.sh ID... -- as each reference runs/polf/ref/ID finishes (its status.txt), the polf checks on it: chkpolf.sh (C++ vs
# the polf Python; m13 / --no-polf negative controls; full; the compat round), frcmp.sh (F' vs research's frdiag.py) and
# the order probe (the compat round with --order name against --order cpython: where research's name-ordered find_chains
# could change a round).  if3_r1's frdiag runs last (the large one).  Summary lines: runs/polf/chk.log, fr.log, ord.log.
set -u
N=$HOME/dev2/proj/afpga-npnr; S=$N/scratch/polf; O=$N/runs/polf
ord() {
  local id=$1
  bash $S/roundpolf.sh $id nm --order name --no-fprime --no-elem-arc > $O/round_${id}_nm.txt 2>&1
  local a=$O/rnd/${id}_p1/r1 b=$O/rnd/${id}_nm/r1 d=""
  for f in sizes.vh ca/rule/sizes.vh ca/rule_slow/sizes.vh ca/rule_fast/sizes.vh ca/rule/negative_sized.tsv; do
    cmp -s $a/$f $b/$f || d="$d $f"
  done
  echo "$(date -u +%T) $id: --order name vs cpython: $([ -z "$d" ] && echo "SAME (sizes x4, negative_sized)" || echo "DIFFER:$d"); nm round vs Python ref: SAME $(grep -c SAME $O/round_${id}_nm.txt) DIFFER $(grep -c DIFFER $O/round_${id}_nm.txt)" >> $O/ord.log
}
for id in "$@"; do
  while [ ! -s $O/ref/$id/status.txt ]; do sleep 30; done
  [ "$id" = tm_r1 ] || bash $S/chkpolf.sh $id
  case $id in if3_*) ;; *) bash $S/frcmp.sh $id; ord $id;; esac
done
for id in "$@"; do case $id in if3_*) bash $S/frcmp.sh $id;; esac; done
touch $O/pipe.done
