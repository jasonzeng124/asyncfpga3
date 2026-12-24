#!/usr/bin/env bash
# prime12.sh -- dack's prime check on m12 (after lanes_m12.sh pr): the m12 lane pr_m12t (tc/m12t, compat, with each
# round's xray SDF kept) must have pr_py's route at every round -- routed.json (creator line set to pr_py's tc/v341b,
# 0.9.2-224-g0951e291) and arcs.tsv by pr_py's outputs.md5, the kept xray SDF by the md5 refdack.sh recorded in
# runs/dack/ref/pr_rN/source.txt -- then npnr-m12's rulec_size --signoff compat on rounds 1-4 against the step
# (cmpdack12.sh), and the walk-cut control RULEC_NEG_ACKCUT=C (decisions made, no walk cut) on r1 at both corners.
set -u
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/m12; L=$D/runs/m12/pr_m12t/lane/sizer/bq_prime_1; P=$D/runs/dack/pr_py/outputs.md5
. ~/.venvs/afpga/bin/activate; export PYTHONDONTWRITEBYTECODE=1
cm() { sed '0,/"creator": /s/(Version [^)]*)/(Version 0.9.2-224-g0951e291)/' "$1" | md5sum | cut -c1-32; }
for r in 1 2 3 4; do
  a=$(cm $L/r$r/routed.json); b=$(awk -v p="lane/sizer/bq_prime_1/r$r/routed.json" '$3==p{print $1}' $P)
  c=$(md5sum < $L/r$r/arcs.tsv | cut -c1-32); d=$(awk -v p="lane/sizer/bq_prime_1/r$r/arcs.tsv" '$3==p{print $1}' $P)
  e=$(md5sum < $L/r$r/xray.inproc.sdf | cut -c1-32); f=$(awk '$2=="soak_xray.sdf"{print $3}' $D/runs/dack/ref/pr_r$r/source.txt)
  echo "r$r md5: routed.json (creator = pr_py's) $([ "$a" = "$b" ] && echo SAME || echo "DIFFER ($a vs $b)"); arcs.tsv $([ "$c" = "$d" ] && echo SAME || echo "DIFFER"); xray SDF $([ "$e" = "$f" ] && echo "SAME as refdack's xray_delay.py" || echo "DIFFER ($e vs $f)")"
done
for r in 1 2 3 4; do bash $S/cmpdack12.sh pr_r$r "slow fast" f; done
for c in slow fast; do RULEC_NEG_ACKCUT=C bash $S/cmpdack12.sh pr_r1 $c negC; done
grep -h BD_SZ_BRIDGE_I_UDUT_UORI0 $D/runs/dack/ref/pr_r1/rule_slow/sizes.vh $D/runs/m12/cx/pr_r1/f_slow/sizes.vh $D/runs/m12/cx/pr_r1/negC_slow/sizes.vh 2>/dev/null | sed 's/^/== uori0 (ref, c, negC slow): /'
