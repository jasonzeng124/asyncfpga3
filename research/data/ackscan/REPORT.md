# ackscan helper REPORT (2026-12-22)

Question: which v30 shipped routes have rule rows bound by a walk that launches at link L's node and leaves through
L's own acknowledge (divack's shape), and what would cutting them give.

## STATE (11:57 UTC): DONE
- done: everything in the brief; deliverables in keep/ (README.md, ack_hits.tsv, MANIFEST.txt). Nothing running.
- worktrees removed (11:57): wt, wtcut, wtdiv, /tmp/bot/runs/ackscan (lane worktrees + rebuild dirs); pruned.
  /tmp/bot/tmp/ackscan (farm archive, rule-rerun dirs with xray.sdf) left; wiped at job end.
- a successor: nothing pending. Possible follow-ups (not started): fold aj_cut.diff into divack.patch's rule part
  before divack's A/B is filed; prime s4 / if_loop_3 s2,s4 cut sizes are estimates.

## Milestone 1 (09:30 UTC): structural scan done
- scripts/scan_kernel.sh + ackscan.py: every shipped route's (kernel, form, BDC env) netlist (77 distinct over the 212
  routes of ours_v30.tsv + ours_val.tsv), emitted with HEAD's bdc, DELAY params 1, yosys flatten; divack's (M)-site
  scan (ack_cut without the uhold restriction) at every link / pipe-stage C node: exactly 2 links have a storage-free
  path from their own ack into their own latch D: prime ulink_n46 -> udivui0.uhold, if_loop_3 ulink_n30 -> udivsi0.uhold.
- ackscan2.py (every storage node, data pins reached only through an ack net): + digitdiv/digitsum ufork7's node (->
  udivui0 uhold -> fork outputs' D), the arbitrated merges' arbiter A nodes (won = g2 | ack -> index link D), loads'
  capture-latch ENABLES (crosses storage). None of these is a link C launch (A'/A'm/A'j/E's added C nodes).
- routed_scan.py (tighten.routed_graph on real SDFs, 15 local rounds): prime r1 -> n46 only; 14 others 0. Agrees.

## Milestone 2 (09:53 UTC): forced cut, prime s1 round 1 (amscan's rebuild = the shipped build's round 1; old LUT2 uhold)
- wtcut = HEAD + divack.patch + formal's aj_cut.diff + scripts/force_cut.py (CA_ACKCUT_FORCE=1: cut every (M)-site arc,
  any cell kind; estimate only). xray.sdf regenerated (arcs.tsv byte-identical to the flow's).
- 0.31: exactly one line changes against the flow's own r1 lines.tsv: UCMPI4 31 -> 55 (cut; E ucond_br12 -2792 ps)
  vs 31 -> 926 (flow). Kernel links proposed 859 vs 1730. ACKCUT log: cut only at ulink_n46 (1 arc into udivui0.uhold).
- running: ctl at 0.31 in my harness (reproduction check), PID above.
- 10:10 ctl (my harness, HEAD corner_audit) reproduces the flow's prime s1 r1 rule_0.31 lines.tsv and
  negative_sized.tsv byte-identically. Cut arm differs only in UCMPI4 (926 -> 55; next binding: E at ucond_br12
  launched at ulink_n36__1, sel 13217 ps vs req 13051 ps -- formal's true path).

## Milestone 3 (10:01 UTC): scan redone at each route's BUILD commit (farm log.txt 'head'; p8 local: ad0d044d93)
- 212 routes, 93 distinct netlists (7 farm commits + ad0d044d93; 3 local reruns at HEAD), 0 failures. Same result:
  link C nodes with ack -> own D: if_loop_3 n30 (udivsi0.uhold), prime n46 (udivui0.uhold) only. Wider scan
  categories unchanged (arbiter A nodes -> index D, digitdiv/digitsum ufork7 -> uhold -> fork outputs' D,
  load/mem-controller ack -> latch ENABLE). keep/{routes_scan,hits,scan2_all}.tsv are this run (HEAD run: keep/head_scan).

## Milestone 4 (10:20 UTC): prime s2 SHIPPED route rebuilt (board_rebuild, sdf cf3777d2 = spec; npnr_a18
8eb763d9512916cd, toolchain.sh OK; wt at 2106402e04; final in-place round r4, /tmp/bot/runs/ackscan/sizer/bq_prime_2)
- 0.31 ctl (HEAD corner_audit) = the rebuild's own r4 lines.tsv = the farm's lines_0_0.31.txt (byte-identical).
  Binding row of UCMPI4 (517): E at ucond_br15, launch ulink_n46, sel 112948 ps vs req 138271 ps (+201 guarded).
- 0.31 cut (forced, n46's ack arc into udivui0.uhold): only UCMPI4 changes, 517 -> 52 (E at ucond_br15, launch
  ulink_n36__1, sel 13428 ps); kernel links proposed 1095 -> 630. A'j row of ucmpi4 likewise moves to ulink_n36__1.
- running: 0.20 ctl + cut (PIDs above); next: if_loop_3 s3 rebuild (largest UMUX3), then its 0.31 ctl + cut.
- 10:25 prime s2 0.20: ctl = farm lines_0_0.20 (byte-identical), UCMPI4 proposal 454; cut 48 (E ucond_br15). Merged
  (max of corners, as merge_rules): ctl 517, cut 52.
- 10:26 launched if_loop_3 s3 rebuild (scripts/rebuild.sh if_loop_3 3; spec sdf e3332f1c).

## Milestone 5 (11:21 UTC): if_loop_3 s3 SHIPPED route rebuilt + the divack-only arm
- if_loop_3 s3: board_rebuild rc 0 10:58, sdf e3332f1c = spec, 4 rounds (npnr_a18 8eb763d9512916cd, toolchain.sh ok
  10:25); xray.sdf regenerated, arcs.tsv identical; ctl = farm lines_0_0.31 and lines_0_0.20 (byte-identical).
  Forced cut (all walks): UMUX3 0.31 468 -> 5, 0.20 413 -> 5 (next row: A'm umux3 itself, D 1096 ps); fires at n30 only.
- divack-ONLY arm (wtdiv: divack.patch + force, no aj_cut.diff): if_loop_3 s3 UMUX3 5 / 5 (= the full cut: divack
  alone covers it); prime s2 UCMPI4 434 (0.31) / 381 (0.20), bound by A'j ucmpi4 -> prime needs aj_cut.diff too
  (formal A105 saw 424 on its patched r2).
- keep/ack_hits.tsv regenerated (scripts/mk_hits.py), keep/README.md (prime s3 cells pending), keep/evidence/
  {prime_s1_r1, prime_s2_shipped, if_loop_3_s3_shipped}, keep/ctl_vs_cut_lines.diff (9 comparisons, 1 line each).
- running: chain3.sh (PID 2430801) -> prime s3 rebuild started 11:19:46 (driver rebuild_prime_s3.driver.txt) + post.

## Milestone 6 (11:57 UTC): prime s3 SHIPPED route + deliverables final
- prime s3: board_rebuild rc 0 11:38:57, sdf 23c64706 = spec, 3 rounds (npnr_a18, toolchain.sh ok 11:19:46);
  arcs.tsv identical; ctl = farm lines_0_0.31 / 0.20 byte-identical. cut (all walks): UCMPI4 0.31 517 -> 49,
  0.20 455 -> 44; next row E ucond_br12 from ulink_n36__1 (sel 12994 ps; ctl from ulink_n46, sel 110926 ps).
  div (divack.patch only): 433 / 381, bound by A'j ucmpi4. Kernel links 0.31: 1075 ctl, 607 cut, 991 div.
- keep/: README.md, ack_hits.tsv, MANIFEST.txt (164 lines, repo paths research/data/ackscan/...), evidence/ for
  prime s1 r1, prime s2, prime s3, if_loop_3 s3; ctl_vs_cut_lines.diff (13 comparisons, exactly 1 line each);
  scripts/ incl. arm_cut.diff / arm_div.diff.
- Implication for divack's A/B (divack.patch without aj_cut.diff): prime UCMPI4 ~433 not ~50 -> P ratio ~0.91-0.92,
  not the predicted 0.65; if_loop_3 unaffected (divack alone: 5).
