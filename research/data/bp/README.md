# research/data/bp: back-pressure check results (research/tools/bp/README.md)

- v26s1_rows.tsv: bp_v26s1 (farm, 2026-12-11, request research/cluster/requests/bp_v26s1.sh at 440c6ffb89): one row per
  route, splitcorner.sh's format, points fast (x 0.046) and mid (x 0.29), 4 us hold. dot2 s1's row is the local rerun
  (the farm's mid point left no output).
- v26s1_bp.tsv: each route and point's last BPSUMMARY (held released waited late lost reissued).
- v28s1_rows.tsv / v28s1_bp.tsv: bp_v28s1 (farm, 2026-12-11, research/cluster/requests/bp_v28s1.sh at 1edae174e0, nextpnr
  8eb763d9512916cd): flow v28's 38 seed-1 routes (research/data/suite/board/v28), fast and mid, 4 us hold. 38 / 38 rebuilt
  at their spec's sdf, 38 / 38 PASS at both points, runts 0 / 0 / 0 on all 76; lost > 0 only on fill (2 lost, 2 reissued
  at both points: its next call waits on the release, as v26). The prediction in the request's header held.
- v26s1_longhold_*.tsv: the 13 routes with waited 0, rerun locally with BP_HOLD = 3 x their longest call under 4 us.
- v26_neg_rows.tsv: fold64 s3 and lfsrfind s4 (v26 routes with a negative C-element return gate value), local, 4 us hold;
  their BPSUMMARY lines are appended to v26s1_bp.tsv.
