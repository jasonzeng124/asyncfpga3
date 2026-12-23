#!/bin/bash
# recompare4.sh PASSDIR... -- the comparisons again against a merge-only reference: the flow's ca/rule/ is
# merge_rules.py AND race_pad.py (auto_size.sh, AUTO_RACE_Z / KAPPA: races, M6), so REF2/<id>/rule/ is merge_rules.py
# re-run on the flow's own rule_0.20 / rule_0.31 (M4's scope).  Also records whether race_pad changed the flow's
# rule/ (RACEPAD=yes|no: its sizes.vh / negative_sized.tsv differ from the pure merge).  Per pass:
# PASSDIR/summary2.txt, one line per round: rulec_cmp's last line | cmp4.py's | RACEPAD.
set -u
N=~/dev2/proj/afpga-npnr
S=$N/scratch/rulec4
W=$N/runs/rulec4
R2=$W/ref2
. ~/.venvs/afpga/bin/activate
mkdir -p $R2
for r in $N/runs/cyc4/fx/*/sizer/bq_countloop_*/r[1-6] $N/runs/cyc/fx/*/sizer/bq_countloop_*/r*; do
  [ -d "$r/ca" ] || continue
  id=$(echo "${r#$N/runs/}" | sed 's#/fx/#_#; s#/sizer/bq_countloop_[0-9]*/#_#')
  ref=$R2/$id
  if [ ! -f "$ref/knobs.txt" ]; then
    mkdir -p "$ref"
    for b in 0.20 0.31; do ln -sfn "$r/ca/rule_$b" "$ref/rule_$b"; done
    # merge_rules.py names each corner by its dir's basename: run it on the flow's own dirs
    python3 $W/src/research/tools/auto/merge_rules.py "$ref/rule" "$r/ca/rule_0.20" "$r/ca/rule_0.31"
    printf 'name %s\nrun_root %s\nreference_tree %s\nbands 0.20 0.31\n' "$id" "$r/ca" "$W/src" > "$ref/knobs.txt"
  fi
  if cmp -s "$ref/rule/sizes.vh" "$r/ca/rule/sizes.vh" && cmp -s "$ref/rule/negative_sized.tsv" "$r/ca/rule/negative_sized.tsv"; then
    rp=no; else rp=yes; fi
  for P in "$@"; do
    c=$P/$id
    [ -f "$c/rule/sizes.vh" ] || continue
    res=$(python3 $S/rulec_cmp.py "$ref" "$c" -v 2>&1)
    echo "$res" > "$c/cmp2.txt"
    own=$(python3 $S/cmp4.py "$r/ca" "$c" 2>&1)
    echo "$own" >> "$c/cmp2.txt"
    echo "$(echo "$res" | tail -1 | sed 's/ ROWS=.*//') | $(echo "$own" | tail -1) | RACEPAD=$rp" >> "$P/summary2.txt.tmp"
  done
done
for P in "$@"; do mv "$P/summary2.txt.tmp" "$P/summary2.txt" 2>/dev/null; done
