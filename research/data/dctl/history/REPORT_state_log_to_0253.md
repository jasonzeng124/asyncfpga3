## STATE (02:29 UTC)
- MEASURE CHANGED (coordinator, owner PROGRAM 22:34 / 22:38): the speed figure is the KERNEL-ONLY time per call (GLS core
  request rise -> done rise) and ns per iteration, of the route AS SHIPPED (lines set by the static sizing rule), against
  the bd_link_ctl control at ship on the same seeds. PREDICTION.md addendum written 22:47 UTC (before any routed
  metric) restates the prediction and decision rule in those terms; the equal-lines A/B is now a MECHANISM CHECK only.
- Done: step 1 (README sec 1: event graph on trace38's dumps, keep/eg -> $WD/eg), step 2 (capture condition; ring
  model keep/si/dctl_ring_si.py PASS + mutants FAIL, si_runs.txt), FORMAL_ASK.md, step 3 PREDICTION.md (22:16 UTC +
  addendum). Emission: BDC_DCTL_LINKS knob (keep/bdc_dctl.patch); control emission == shipped kernel.v (bar the header).
  RTL (rtl_bench.sh, zero wire delay, C oracle): control PASS 10/10 (1339 RTL cycles), dctl PASS 10/10 (1350).
  tb_ctl with -DBD_LINK_DC in the worktree: bd_link_dc 4/4 ok. keep/kwin.py (kernel window per call + ns/iteration in
  the windows) reproduces trace38's calltrace on varshift s1 d3 (10000 / 35739 ps; 24262 ps per iteration).
- Running (mine): keep/queue2.sh queue2.txt (log queue2.log, PID of the nohup shell in queue2.log's ps; at most 3 routes;
  stops starting at 04:30). Running now: route.sh ctl 1 (PID 121499), ctl 1002 (121501), dctl 1 (161201) (equal lines,
  keep/sizes_ship_s1.vh). queue2 order: eq dctl 1 u16 (FAILING CONTROL) -> ship dctl 1 (INPLACE sizer + knob) -> ship
  ctl 1 (trace38's rebuild of the shipped s1 route, meas + gates only) -> eq ctl 1 u16 -> eq dctl 1002 -> ship dctl/ctl
  2, 3, 4 -> eq ctl/dctl 3, 4. The old queue.sh (161144) was killed by PID at 22:53 (its lines are in queue.done).
  Each route: $WD/routes/<name>/route.log; dc_* = equal lines (route.sh), ds_* = as shipped (route_ship.sh: sizer
  rounds, final sizes, rule reports, kwin.txt). Work dirs /tmp/bot/tmp/dctl/runs (hw, r, ca, sizer), $WD/gls, $WD/gate.
- 23:26 first routed numbers (EQUAL LINES = mechanism check only, s1's ship sizes, meas corner; not the speed figure):
  ctl s1 25.810 ns/iter, kernel sum 2905.6 ns; dctl s1 26.022 (+0.21 ns, +0.8 %), 2927.4 ns (+0.75 %); ctl s1002 24.356,
  2759.8 ns. All three: annotate DONE 0 SDF warnings, odata OK 10/10 vs the C. dctl s1 dynamic capture margin (lt fall
  after the last Q move, keep/capture.py): min 6.69 ns, median 10.78 ns over 184 closings; no Q move after a close.
- 23:38 scratch file limit (coordinator / PROGRAM 23:16): new worktree /tmp/bot/tmp/dctl/wt at the same private commit
  c622a6e7bf (+ build/frontend copied); route.sh / route_ship.sh / meas_dump.sh / kwin.py / period.py / capture.py now use it
  and keep GLS / gate work in /tmp/bot/tmp/dctl/{gls,gate} (text results copied to routes/<N>/). keep/cleanup_wt.sh
  (nohup, log /tmp/bot/tmp/dctl/cleanup_wt.log) waits for the 3 routes started on $WD/wt, moves their dumps to /tmp and
  removes $WD/wt (rm + prune). A NEW JOB has no /tmp: recreate the worktree with `git -C /tmp/bot/repo worktree add --detach
  /tmp/bot/tmp/dctl/wt <HEAD>` + `git apply keep/bdc_dctl.patch` + a local commit + build/frontend copied, before any route.
- 23:50 queue now keep/queue4.sh queue2.txt (log queue4.log): weighted (route.sh 1, route_ship.sh 2: the sizer runs two rule
  bands at once; meas-only ship ctl 1 via the symlink route_shipm.sh 1), total <= 3. route_ship.sh passes CA_JOBS=1
  DRAW_JOBS=1 after the spec's ENV (corner_audit: deterministic workers, parallelism only). queue2/queue3 killed by PID.
  Equal-lines caveat: at seeds other than s1 the s1 sizes are not what the rule asks for that route (ctl s1002's rule report
  at 0.20: 81 negatives incl. uxori15 PAD to 56): those routes are unsigned, a mechanism check only.
- 00:03 RULE on the equal-lines dctl s1 route (band 0.20): K -97 ps (no line: K pairs request and data at their drivers),
  L -145 ps ("add LDN"), I -108 (s1 after dc0), A -145 (umux1). K and L are SIZED_RULES -> negative_sized.tsv -> the
  in-place sizer would end "short" -> not shippable. So the as-shipped dctl arm is now dctl1 = + BDC_DCTL_LDN=1 (new knob,
  private commit 49c9b10474 in /tmp/bot/tmp/dctl/wt; keep/bdc_dctl.patch refreshed; unset = unchanged, checked: the
  dctl and ctl emissions equal the routed ones; LDN=1 differs by one parameter). PREDICTION addendum (00:02 UTC) written
  before any as-shipped result: P(K short at the ship route) ~0.6 -> REJECT on correctness if so. Queue: keep/queue4.sh
  queue5.txt (log queue5.log): ship dctl1 1 -> ship ctl 1 (trace38's rebuild) -> eq ctl 1 u16 -> eq dctl 1002 -> ship
  dctl1/ctl 2..4 -> eq 3, 4. The LDN=0 ship arm is not run (marked done in queue.done).
- 00:18 scratch: $WD/wt REMOVED 00:09 (rm + prune; the 3 routes that used it had finished); their GLS / gate work moved to
  /tmp/bot/tmp/dctl/{gls,gate}; $WD now holds 212 files (text only). Equal-lines s1 / s1002 routes DONE: all PASS at
  FAST_MIN and SLOW_MAX (10/10, EQUIVALENT), annotate DONE 0 warnings, odata OK 10/10 (results2.py table). Running:
  eq dctl 1 u16 (failing control; built 00:09, sdf a5088773) and ship dctl1 1 (INPLACE, nextpnr pid 647401 --seed 1
  --freq 83, sha 8eb763d9512916cd, sizer round 1 at 00:13).
- 00:36 FAILING CONTROL (dctl, LDN=0, UXORI15 = 16, equal-lines s1 route sdf a5088773) FAILS as it must: meas odata FAIL
  6/10 (vectors 3, 4, 5, 7: the looping calls), FAST_MIN FAIL 6/10, SLOW_MAX FAIL 6/10; capture.py: 62 of 184 closings
  have a Q move after lt closed, min margin 1 ps (vs min 6.69 ns at UXORI15 = 46). Its ctl counterpart (eq ctl 1 u16) is
  queued. Ship dctl1 s1: sizer round 1 "short 37" (round 1 of the rule; K +309 ok, L +677 ok with LDN=1 on THIS route),
  UXORI15 41 -> 37 proposed; round 2 running. queue: keep/queue4.sh queue6.txt (log queue6.log): ship ctl 1 -> eq ctl 1
  u16 -> eq dctl 1002. s2-s4 as shipped cannot finish locally before 05:31 (INPLACE ~2 h + checks): farm draft only.
- 01:24 failing control done (dc_u16_dctl_s1): FAIL at meas / FAST_MIN / SLOW_MAX (6/10 each); its rule report flags
  uxori15 (a -10999 ps, PAD to 56) but rule K is +29 (ok) and L +474 on THAT route: the corruption comes from the short
  upstream line (rule A / a), which the Muller arm tolerates in GLS and the dc latch does not; rule K alone does not see
  it. K / L vary by route (equal-lines s1: K -97, L -145; u16: +29, +474; ship dctl1 r1: +309, +677).
  Running: ship dctl1 s1 (sizer r1 short 37, r2 short 8, r3 short 25 (race pads), r4 running; no K / L rows), ship ctl 1
  (trace38's shipped route, sdf fef36f96 = spec MATCH; meas + gates). Queued: eq ctl 1 u16, eq dctl 1002.
- 01:52 SHIP CONTROL s1 done (ds_ctl_s1 = the shipped route, sdf fef36f96 MATCH): annotate DONE 0 warnings, odata OK
  10/10, FAST_MIN PASS 10/10, SLOW_MAX PASS 10/10; kernel-only sum 2800.8 ns, 24.822 ns per iteration. ship dctl1 s1:
  sizer r4 short 1, r5 running. eq ctl 1 u16 built 01:42 (sdf 5a984313), meas running.
- 02:29 AS-SHIPPED s1 PAIR DONE.
  - ds_dctl1_s1 (dctl + LDN=1; in-place sizer 5 rounds, last CLEAN at both bands; sdf 3ecb518f; final UXORI15 41):
    annotate DONE 0 warnings, odata OK 10/10, FAST_MIN PASS 10/10, SLOW_MAX PASS 10/10. Kernel-only sum 2779.9 ns,
    24.536 ns per iteration.
  - The control ds_ctl_s1 (the shipped route, UXORI15 46): 2800.8 ns, 24.822 ns per iteration.
  - dctl - ctl: -0.75 % kernel-only, -0.286 ns (-1.15 %) per iteration. ONE seed; s2-s4 = farm draft.
  - The dctl route's uxori15 line is 1.25 ns shorter in the dump (10.753 vs 12.000 ns, keep/linedelay.py): the rule
    asked for 41 on that placement. So the controller itself costs roughly +0.2 to +1.0 ns per iteration (with the
    +0.21 ns equal-lines mechanism); route scatter, not the cell, gives the -0.29.
  - Failing control complete: ctl at UXORI15 16 PASSES meas / FAST_MIN / SLOW_MAX 10/10; dctl at 16 FAILS all three.
  - formal A112 read (97c88b8cfa):
    - B1's rule H row is priced through B0's ult (keep/hpath.py on the ship route's last-round SDF: B1 C fall -> ult/A3
      671 -> ult/O6 732 -> B0 latch enable 1020 -> B0 latch O6 1081 -> B1 D 1643 ps; t_en 729; margin +864 at 0.20,
      +946 at 0.31: a real margin).
    - K and L sit next to each other on every route (README sec 5).
    - LTA is measured by no static rule; its dynamic margin (keep/dcrace.py, meas dump) is 5.76 to 6.50 ns.
  - Running: eq dctl 1002 (mechanism, started 02:27). Queued: ship dctl1 2 (starts when eq ctl 1 u16's rule step ends).
- Next: kwin.py on every finished route (route_ship.sh runs it; run it by hand on the dc_* routes); farm request
  draft (keep/farm/, NOT filed) for 4 seeds x 2 arms as shipped; README sec 4-5; MANIFEST.txt.
- Incident: a first, truncated route.sh ran with $N empty and RUNS=/tmp/bot/runs and did rm -rf /tmp/bot/runs/ca/ then
  recreated it; /tmp/bot/runs has no hw/ r/ wt/ siblings (no flow uses RUNS=/tmp/bot/runs itself), so most likely
  nothing was there; the recreated dir (2 dangling symlinks) is removed. route.sh now refuses any other rm path.
