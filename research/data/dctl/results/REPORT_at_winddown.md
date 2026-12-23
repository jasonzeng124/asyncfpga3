# dctl: one four-phase decoupled latch controller on varshift's x4 body stage (helper report)

Brief: research/PROGRAM.md "Owner, 2026-12-22 21:55 UTC" (508d5b02e6). Worktree $WD/wt (detached; private commit
c622a6e7bf = HEAD 91c8d404a9 + keep/bdc_dctl.patch, needed because lane2.sh builds the worktree's HEAD).
Deliverables: keep/ (README.md sections 1-2, PREDICTION.md 22:16 UTC, FORMAL_ASK.md, si/, scripts). Toolchain OK
(nextpnr 8eb763d9512916cd; toolchain.txt).

## STATE (03:19 UTC) -- WOUND DOWN (coordinator 03:1x: start nothing new). Earlier STATE entries: keep/history/.
- MEASURED (README.md sec 1-5; per-route text in keep/results/<route>/; table keep/results/results2.txt):
  - Event graph on trace38's dumps (sec 1): decoupling cannot shorten varshift's binding cycle, which is one channel's
    own four-phase handshake.
  - Ring state-space model keep/si/dctl_ring_si.py: the trial PASSES and its 3 mutants FAIL. formal A112 reproduced it
    independently and added HOLD / PW / LTA.
  - RTL with the C oracle: ctl PASS 10/10, dctl PASS 10/10. tb_ctl: bd_link_dc 4/4.
  - keep/kwin.py reproduces trace38's calltrace windows (varshift s1 d3: 10000 / 35739 ps, 24262 ps per iteration).
  - ROUTED KERNEL-WINDOW A/B, AS SHIPPED, ONE SEED (s1):
    - ctl (the shipped route, sdf fef36f96 = spec): 2800.8 ns, 24.822 ns per iteration.
    - dctl1 (LDN=1; in-place sizer clean after 5 rounds): 2779.9 ns, 24.536.
    - dctl1 - ctl: -0.74 %, -0.286 ns per iteration. The dctl route's sized line is 1.25 ns shorter (route scatter).
    - Both PASS at meas / FAST_MIN / SLOW_MAX; annotate DONE, 0 SDF warnings; answers = the C.
  - Equal lines (mechanism only, unsigned routes): +0.21 ns (s1) and +2.53 ns (s1002) per iteration. s1002 is outside
    the 22:16 range.
  - Failing control (UXORI15 16): dctl FAILS all three corners (6/10); ctl PASSES them.
  - Rules K / L / H / I at B0 / B1 (README 5d): K and L flip sign by route. B1's rule H is priced through B0's ult
    (hpath.py). LTA is measured by no static rule; its dynamic margin is 5.8-6.5 ns.
- NOT SHOWN: no 4-seed as-shipped figure (farm draft keep/farm/dctl_ab.sh, 18 tasks, time=420, NOT filed, start-tested
  to the build). No board. No RTL or SI run of the LDN=1 emission. quadrec and countloop were not tried.
- LEFT RUNNING UNATTENDED (keep/queue4.sh queue6.txt; nothing else queued):
  1. eq dctl 1002: corner_audit at 0.31 only. Its text lands in $WD/routes/dc_ship_dctl_s1002/ (ca_report_0.31.txt).
  2. ship dctl1 s2: $WD/routes/ds_dctl1_s1002/, route.log lines "sizer:", "meas:", "kwin:", "capture:", "gate min / max:",
     "done"; ETA about 04:50 UTC. The GLS dumps are on /tmp (lost at job end); everything judged is in route.log /
     kwin.txt / sizer_rounds.txt / ca_report_*.txt.
- HOW A SUCCESSOR JUDGES THEM (PREDICTION.md, 22:47 addendum + 00:02):
  - Correctness gates for ds_dctl1_s1002:
    - sizer_rounds.txt last line "clean 0" (rule-signed, K and L included);
    - "meas: annotate DONE sdf-warn/err 0 odata OK 10/10";
    - gate min and max "PASS 10/10".
    Any failure means REJECT.
  - Speed: kwin.txt's SUM window (kernel-only) and iterations-interval mean (ns per iteration), against the ship ctl s2
    from the SAME measure (kwin.py on a meas-corner dump of the shipped s2 route, spec sdf of
    research/data/tripfuse/board_comp/varshift_s2.spec). There is no local one: farm task 6, or helper kwin's ship
    re-time if its window equals kwin.py's.
  - Thresholds: ADOPTION CANDIDATE only at a mean of -5 % or better over at least 4 seeds, with every seed faster and
    every gate passing. REJECT at a mean above -2 %. Otherwise inconclusive.
  - With s1 at -0.74 %, the trial is on the REJECT side unless s2-s4 are each about -6 % or better.
- Worktree /tmp/bot/tmp/dctl/wt (private commit 49c9b10474 = 91c8d404a9 + keep/bdc_dctl.patch). $WD/wt is removed.
  Nothing was committed to any branch, nothing was filed, and nothing was pushed.
- Incident (22:1x): a truncated first route.sh ran rm -rf /tmp/bot/runs/ca/ with $N empty. Most likely it was empty;
  route.sh now refuses any other rm path.
