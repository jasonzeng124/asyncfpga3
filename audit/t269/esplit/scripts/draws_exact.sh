#!/usr/bin/env bash
# T269: the two paths of each row under gen.py's OWN delays (read_sdf of a built GLS's re-keyed SDF) for the flow's
# corners and the farm record's 4 m50 draws (exact: same env as bench_gate_m50.sh, same RNG stream order).
E=/tmp/bot/t269/esplit; W=$E/g/work_a2_fastmin_pairs; OJ=$E/hw/prime_bench_gen_routed.json
for row in "ca/paths_g1.22323|umux1.uj1 " "ca/paths_g772.22324|ucond_br12.u\$LUT5 "; do
  D=${row%%|*}; K=${row#*|}
  for c in min meas slowmax 10101 10102 10103 10104; do
    timeout 900 python3 $E/scripts/pathsum.py gen $E/$D "$K" $W $OJ $c 2>&1 | tail -1 | sed "s|^|$K |"
  done
done
