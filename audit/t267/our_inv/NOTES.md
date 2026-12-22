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

02:30 UTC provenance (collect_results.py + match_rows.py; seed in result.txt may be 1000+s, normalised):
- every EDGE row of ours_v30 / ours_u8m / ours_val matches >= 1 result file on all 15 fields; claimed source among them
  except the 2 LOCAL overrides in assemble_v29.sh (comp4/1 digitdiv s1 -> research/data/tripfuse/local_comp4_t1;
  comp2/1 fold64 s1 -> local_comp2_t1). MISSING rows (no source): v30/u8m digitsum s1 (tfedge_comp4/5 TIMEOUT),
  u8m quadrec s4 (local, running), val ns_search s3 (val_edge_a1/10 RUNNING 08:58 at cluster 71cd680747).
- p8loc: research/data/pred8v29/ours_local/K_sS (task.txt + rows.tsv + result.txt only; no log.txt);
  u8m: unroll8/edge_local/K_sS (local, job_edge.sh) or unroll8/farm/edge_K_sS (= u8edge_u8f/u8fm/u8g/u8h tasks).
- local runner research/data/unroll8/local_tools/job_edge.sh l.5: rm -rf $O $W before each start => fresh; restart.sh
  re-queues a job only if no result kept ($SH/edge_N/result.txt).
- horner s2 x8: judge rule bench_gate.sh l.144/153: a batch counts only if completed == n; PASS iff ok == len(exp).
  HANG batch (completed=0) => FAIL whatever later batches do. replica batches 0-2 cycles 21+3920+3920 = 7861 = verdict.

02:25 UTC inventory.py results (233 sources = 151 v30 + 22 u8m-only + 59 val + 1 MISSING-without-source):
- FARM 194 sources: edge_task.sh's own log.txt size (SKIPPED.txt "log.txt(N)") = predicted bytes for ONE start + 77
  on ALL 194 (77 = unknown checkout/TC path prefix of the header line). A reused OUTDIR would add a 2nd header, rebuilt,
  vectors, ke, chain lines (>= ~600 B). => every farm result came from one fresh edge_task.sh start. 16 sources had 2
  runner starts (1st PREEMPTION, 2nd completed): cut1/57-60, cut2/65-68, u8f/1-2, u8g/6, val a1/2,a1/5,a2/13,b1/31,b1/32.
- replay of the search from rows.tsv on the chain from rungs/*.txt (J, version's batch rule): exact run set, edge,
  first_fail, runs, lat_ship, lat_edge on all 194 farm + 14 local with chains. Every decisive FAIL on the farm is definite
  (printed failing batch / RAMB18 / annotation), incl. 37 judge crashes (ValueError on mism_st=X: x odata or RAMB18).
- route: farm rebuilt sdf == spec SDF at request commit (194/194); spec FASM placeholder at run time on all 194;
  28 have a real FASM at HEAD == rebuilt fasm.
- local: quadrec s1 x8 d5 hand-killed (FAIL 3/10, no hang): edge could be d5 (LOWER; recorded conservative).
  horner s2 x8 d8 row latsum = 2 x (2^32-1) x 12 + 60 => the run's own log shows 2 HANG batches: definite FAIL.

02:35 UTC all_farm_logcheck.py: 971 farm tasks of every ours edge request (tfedge_*, ouredge38_*, u8edge_*, val_edge_*)
with an EDGE result: 87 multi-start; residual constant per request (77; 65 = older header without " corner meas";
36 = ouredge38_b/76 run with TC=image, a shorter TC path) and the replay exact on 971/971. No farm OUTDIR was ever reused.
Deliverables copied: our_inventory.tsv (364 rows), sources.tsv (233), row_source.tsv, match.tsv, all_results.tsv,
all_farm_logcheck.tsv. README.md next.

02:45 UTC README.md written (method, restart semantics with file:line, per-source table, horner / quadrec answers,
counts, comparison with research). Done; remaining UNVERIFIED: p8 local single-start (no log), 10 local decisive FAILs
not re-derivable from kept files (not restart-related; could only lower an edge).
