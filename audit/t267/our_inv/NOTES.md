# T267 our_inv NOTES (helper of the auditor; written as I go)

02:04 UTC start. Inputs: research 29c8542ff9 (/tmp/bot/w/research), cluster 71cd680747 (/tmp/bot/w/cluster).

## Restart semantics (step 1) -- first reading
- edge_task.sh SPEC OUTDIR: all state under OUTDIR. Skip logic only in mk() (h/RUNG/md5.txt non-empty, l.119) and
  judge() (g/RUNG_mM/verdict.txt non-empty, l.124). rebuild (l.60-66), vectors (l.83-90), ke_iter (l.96, no skip:
  ke_iter.sh l.15 truncates its log and recomputes every step), ladder (l.107, rewrites rungs/) rerun every start.
- No resume flag. rows.tsv appended (l.143), so a resumed OUTDIR would keep earlier rows.
- Route check every start: l.65 grep "board_rebuild: K seed S OK" and sdf md5[:8] == spec SDF=. fasm md5 is not
  compared in edge_task.sh itself (to check in board_rebuild.sh).
- Every farm body (tfedge_*, ouredge38_*, u8edge_*, val_edge_* via data/validation/vedge.sh, smax_ours*) passes
  OUTDIR=$RUNS/oe; cluster README: RUNS "deleted when the task ends", task "stopped and started again from the top",
  fresh checkout. => a farm restart is a FRESH search (no reuse), unless RUNS survived (check evidence).
