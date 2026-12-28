#!/bin/bash
# mkkeep.sh -- stage 6 deliverables: evidence copied into the EDIT tree's stage6/checks, one patch against 9ec2733f40
# (generator + harness + stage6/ + README + census.tsv), checked to apply to origin/claude/research; keep/ holds the patch,
# the resulting files (repo paths in MANIFEST.txt with sha256) and the helper scripts.
set -eu
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_s6; W=$WD/wt; G=$W/research/data/speed/gen; L=/tmp/bot/runs/gen_s6/local
C=$G/stage6/checks; mkdir -p $C/routes $C/harness
for d in lfsr_s1 digitsum_s3 digitdiv_s3 memsum_s4 gather_s4 mul_example_s1 iir_s1; do
  o=$C/routes/$d; rm -rf $o; mkdir -p $o
  cp $L/$d/result.txt $L/$d/log.txt $L/$d/rows.tsv $L/$d/edge.txt $o/ 2>/dev/null || true
  for x in $L/$d/g/*_m*/vvp_full/cmp.txt; do [ -f $x ] || continue; r=$(basename $(dirname $(dirname $x))); cp $x $o/vvpfull_$r.txt; cp $(dirname $x)/args.txt $o/vvpfull_${r}_args.txt; done
  for x in $L/$d/g/*_m*/nc_*/cmp.txt; do [ -f $x ] || continue; r=$(basename $(dirname $(dirname $x))); n=$(basename $(dirname $x)); cp $x $o/${n}_$r.txt; done
done
cp /tmp/bot/runs/gen_s6/regen.txt $C/regen.txt; cp /tmp/bot/runs/gen_s6/scan/undriven_all.txt $C/undriven.txt
cp /tmp/bot/runs/gen_s6/prim/full2.out $C/harness/full_final.txt
python3 - /tmp/bot/runs/gen_s6/prim $C/harness/controls.txt <<'PY2'
import sys, json, os
src, dst = sys.argv[1], sys.argv[2]
D = [('nc_ktern', "k_tern as at 9ec2733f40 (z / z -> x with an x select)"), ('nc_noref', "gen_sim.py without the z-source refusal"),
     ('nc_bc_ignored', "BCASC ignored in a combinational DSP48E1 (b_used = B)"), ('nc_bc_nowake_b', "BCIN not waking the cell"),
     ('bc1', "clean: dspcomb_bcasc"), ('zok1', "clean: zpins / zpins_ok")]
with open(dst, 'w') as o:
    o.write('# prim harness negative controls (each a copy of the generator with the one defect named) and their clean runs\n')
    for d, what in D:
        f = os.path.join(src, d, 'results.jsonl')
        if not os.path.exists(f): continue
        o.write('== %s: %s\n' % (d, what))
        for l in open(f):
            r = json.loads(l)
            o.write(('%-14s %-28s %-8s %s %s' % (r.get('cls'), r.get('case'), r.get('tag'), r.get('status'), (r.get('msg') or '')[:100].replace('\n', ' '))).rstrip() + '\n')
PY2
[ -f /tmp/bot/runs/gen_s6/reg/verdicts.txt ] && cp /tmp/bot/runs/gen_s6/reg/verdicts.txt $C/regression.txt
cp $WD/launch.sh $WD/vvpfull.sh $WD/ncrun.sh $WD/reg_s6.sh $WD/mkkeep.sh $G/stage6/scripts/
cd $W; git add -A research/data/speed/gen; git reset -q -- 'research/data/speed/gen/__pycache__' 'research/data/speed/gen/prim/__pycache__' 2>/dev/null || true
K=$WD/keep; rm -rf $K; mkdir -p $K/files
git diff --cached --binary 9ec2733f40 > $K/gen_s6.patch
# apply check against origin/claude/research, in a temporary index (no checkout)
T=$(mktemp -d); GIT_INDEX_FILE=$T/idx git read-tree origin/claude/research; GIT_INDEX_FILE=$T/idx git apply --cached --check $K/gen_s6.patch && echo "applies to origin/claude/research $(git rev-parse --short=10 origin/claude/research)" > $K/APPLY.txt; rm -rf $T
{ echo "# gen_s6 (stage 6) deliverables. gen_s6.patch: git apply against 9ec2733f40 (also checked: $(cat $K/APPLY.txt))."
  echo "# Each line: sha256  repo path (the file as the patch leaves it); a copy is under files/<repo path>."
  git diff --cached --name-only --diff-filter=AM 9ec2733f40 | while read f; do mkdir -p $K/files/$(dirname $f); cp $f $K/files/$f; echo "$(sha256sum < $f | cut -c1-64)  $f"; done; } > $K/MANIFEST.txt
git reset -q
