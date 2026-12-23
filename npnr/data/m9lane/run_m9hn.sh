#!/usr/bin/env bash
# run_m9hn.sh: horner x8 s2 at research c100d8aad5 with tc/m9 (flow) in-process; the owner's "about a minute" round.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; cd "$D" || exit 1
R=$D/runs/m9/res1a; L=$D/runs/m9/hn.log
{ echo "start $(date -u +%FT%TZ)"
  scratch/m9lane/lane_m9.sh "$R/research/data/suite/board/u8s1/horner_s2.spec" hn_m9 "$D/tc/m9" "$R" NEXTPNR_SIZER_INPROC=1; echo "lane rc=$?"
  echo "== hn_m9"; cat runs/m9/hn_m9/info.txt; cat runs/m9/hn_m9/time.txt
  echo "== ok / fell back"; grep -E "in-process rounds: |IN-PROCESS ROUND FAILED|fell back|not supported" runs/m9/hn_m9/pnr.log | head -10
  echo "== rounds"; grep -E "in-process round: |band (slow|fast):|xray in-process" runs/m9/hn_m9/rounds.txt | head -40
  echo "== verdicts / residue"; grep -h -E "^verdict|within .* ps of their bound|below slack" runs/m9/hn_m9/lane/sizer/bq_horner_2/r*/report.txt runs/m9/hn_m9/pnr.log 2>/dev/null | sort | uniq -c | head -10
  echo "== M7b's band lane (a3cb05fa07, tc/m7bc) for the time"; grep -E "in-process round: " runs/m7b/hn_c7b/rounds.txt 2>/dev/null | head -8
  echo "end $(date -u +%FT%TZ)"; } > "$L" 2>&1
touch "$D/runs/m9/hn.done"
