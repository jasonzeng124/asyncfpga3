# dsp2: audit of research's registered-DSP fill for Dynamatic's static timing (helper, T270)

Status: FINAL (about 20:35 local). Supersedes the 20:30 interim.

Setup:
- Tree: origin/claude/research 351bcd89f8. Fetched once, as directed.
- Throwaway worktree /tmp/bot/t270/dsp2/wt, with both patches applied: dyn_sta_dsp.patch and xray_delay_dspreg.patch.
- prjxray-db: /home/afpga/dev2/lib/xray/prjxray-db/zynq7/timings/DSP_L.sdf. 168 cells; 166 parse; the 2 skipped are
  USE_DPORT=TRUE cells.
- Routes rebuilt here with research/tools/static/dynsta_route.sh, nextpnr 6e5d224472232d5d, manifests checked:

| route | form / front | xray_delay DSP patch |
|---|---|---|
| share_test_2 s3 | x2 front | ON |
| mul_example s1 | x2 front_v22 | ON |
| vector_rescale s1 | x2 front_v22 | OFF (XRAY_DSP_REG=0) |
| ipow s1 | x2 front_v20 | OFF (XRAY_DSP_REG=0) |
| horner s2 | x2 front_v20 | OFF (XRAY_DSP_REG=0) |

- Scripts: scripts/{union.py, inst.py, variants.py, dsplaunch.py, cols.sh}.
- Outputs: rt_*/result.txt, rt_*/cols.tsv, rt_*/variants.txt, rt_{st2s3,mul1}/unp/summary.tsv.
- Periods are in ps. "band" means b = 0.2305 with dynsta_cols.sh's --cell values.

## Reproduction (the required re-timed periods)
For share_test_2 s3 and mul_example s1:
- The xray patch was off: its SDF was regenerated with XRAY_DSP_REG=0, and cmp shows it byte-identical to the
  unpatched script's output.
- The dyn_sta patch was on.
- Every column of dyn_cols_local.tsv reproduces EXACTLY:

| route | old | meas | dmax | rule | smax_old | smax |
|---|---|---|---|---|---|---|
| share_test_2 s3 | 6891.3 | 8883.5 | 9269.0 | 10952.4 | 13005 | 17173 |
| mul_example s1 | 4819.7 | 5340.0 | 5823.3 | 7028.2 | 9076 | 10325 |

The unpatched dyn_sta.py on the same SDF also gives 6891.3 / 4819.7.

## Patch set behind sta's local re-timings, and the route check (the hold helper's lead)
- CONFIRMED. With BOTH patches, dynsta_route.sh gives status=ROUTE-DIFFERS on both DSP routes:
  - share_test_2 s3: sta_meas_old = sta_meas = 8883.5;
  - mul_example s1: sta_meas_old = sta_meas = 5340.0.
  - The cause: the xray-patched SDF already carries the DSP arcs, so `--dsp off` no longer removes them.
- sta's local rows ran with dyn_sta_dsp.patch ONLY (xray patch absent, or XRAY_DSP_REG=0). The evidence:
  - In dyn_cols_local.tsv, sta_meas_old differs from sta_meas on all 4 DSP rows. With the xray patch the two are equal.
  - All 28 rows of dyn_cols_local.tsv + local/cols_local.tsv have sta_meas_old equal to a recorded sta_ps:
    26 match dyn_routes.tsv, and 2 (fibcall s3, test_memory_12 s1) match hole1_before.tsv.
  - So in that setting the route-identity check really passed. I reproduced it on 2 routes.
- Consequence for the farm drafts:
  - requests_NOT_FILED/dynsta_a18.sh says the xray patch is "NOT needed" for STA, but needed for hold.
  - If the drafts are filed with that patch at the head, every route with a registered DSP returns ROUTE-DIFFERS and
    its row is dropped.
  - Fix: run the route check (`--dsp off`) on an XRAY_DSP_REG=0 SDF.

## Rows
| Q | verdict | evidence | note |
|---|---|---|---|
| Q1 setup window: band or max | MAX. Band is wrong. | makesdf.py:91 writes every SETUP as (SLOW_MIN::SLOW_MAX). Both ends are at the SLOW corner, and the spread is over bits; there is no fast-corner setup to band towards. Band 0.2305 lands near the fastest bit and goes negative: A -0.139::0.362 gives -23.5 (max 362; DS187 -1 0.37). B -0.178::0.450 gives -33.2 (max 450; DS187 0.45). | The rest of the same STA uses window max: FF CE 109 = hi of prjxray 0.088::0.109, and RAMB is at hi. The band setup sits even BELOW the GLS's implicit setup of 0: 8907.0 with setup 0 against 8883.5 banded, share_test_2 s3. Max costs +385.5 / +483.3 (9269.0 / 5823.3). On the other 3 routes it costs 0, but the worst DSP-captured path is then within 124 ps (horner s2) and 368 ps (ipow s1) of the period. |
| Q2 internal paths | Sound in shape. Conservative with max setup or at band 1; not conservative with band setup. | ~A2->P = CLK->ACOUT + setup(A with AREG=0 -> PREG, window 1.04::3.722). It is 579+1658 = 2237 with band, 4300 with max, 4586 at band 1. The DS187 -1 bound FMAX_MULT_NOMREG (257.47 MHz) is 3884. | Not critical on any of the 5 routes: at most 4.6 ns against periods of 5.3-12.6 ns. The M->P path (setup 0.0) is not exercised: all 60 DSPs on the 5 routes have MREG=0. |
| Q3 timing-cell union | Right cells. Neither too wide nor too narrow on a real instance. | share_test_2 s3 has 9 DSPs in 4 configs: AREG=1, BREG 0/1, MREG=0, PREG 0/1, B_INPUT DIRECT/CASCADE. Every matched cell agrees with the instance. The cell kept for its largest SLOW_MAX is also the largest at the band on every arc. No cross arcs such as A->BCOUT. | The weakness is prjxray's data, not the matching. It is below DS187 -1 on multiplier paths: CLK->P with AREG and multiply is 4.009 against 5.37; BCIN->PREG with multiply is 3.29 against about 5.48 ({A,B}->PREG); PCIN->PREG is 1.40 against 1.80. DS187 floors at band 1 move the period by +8 (share_test_2 s3) and 0 elsewhere. The worst DSP cascade path goes from 7323 to 9084. |
| Q4 GLS; does the xray patch fix it | A static sufficient check is NEEDED. The patch does NOT make the GLS check DSP timing. | (1) xray_delay.py:1209 writes (FAST_MIN:SLOW_MIN:SLOW_MAX) and drops FAST_MAX, and gen.py tri() bands from FAST_MIN. So it is band-scaled, but at the FASTEST bit: CLK->P with PREG=0 is 1443 (slowest bit 2234), PCOUT is 1505 (2344), CLK->P with PREG=1 is 197 (248). (2) The SETUPHOLD is written but never applied: gen.py bakes setups for SLICE_FFX / RAMB only, and iverilog ignores TIMINGCHECK. (3) prims.v:1028-1048 has `pr <= alu` at the edge, so pin->PREG, BCIN->PREG and A2->PREG take zero time. | The GLS checks DSP capture with setup 0 and no internal delay. On share_test_2 s3 and mul_example s1 the static critical path ends at exactly such a pin: a DSP A/B input register. The sufficient check is dyn_sta with setup max (dmax), or --signoff slow (17326 / 10478). The edge is a necessary condition only. |
| Q4b monotonicity argument | INCOMPLETE. The direction holds on the routes checked, but there are three gaps. | (1) The patch bands DSP SETUPHOLDs that are already IN the SDF; the old code took them at max. On the xray-patched SDF, unpatched dyn_sta gives 9269.0 / 5823.3 and patched gives 8883.5 / 5340.0. That is a real shortening, on every SDF that carries DSP setups. (2) A new combinational arc can close a loop; sta() (Kahn) then silently drops the loop AND everything downstream. "Unsorted 0" is an observation, not a proof. Here it is 0 on 5/5 routes, and the non-DSP part of the period equals the old period exactly. (3) Scope: 133 distinct (kernel, seed, corner) rows of 19 kernels with a muli (muli.v always instantiates mul_4_stage) have no re-timed row. For them "0 below" rests on monotonicity against edges measured with a nominal 1000 ps DSP clock-to-out (see Q15). | Old SDFs carry no DSP arcs or setups: 60/60 DSP cells empty on 5 routes. So gap (1) does not hit the un-re-timed rows, but it does hit any re-run with the xray patch. sta() and tri_value are byte-identical between the versions. |
| Q15 old edges of DSP kernels | YES: re-measure (or mark them) before an edge column is shown. Even re-measured, they do not certify DSP timing. | The old edges used 1000 ps for every DSP clock-to-out. Real values at the band are 197 (PREG=1) and 1443 / 1505 (PREG=0); the slowest bit gives 248 / 2234 / 2344. So these are not the same experiment. Research's run still passes at 8770 (share_test_2 s3), so that edge is not contradicted. Its 4-point sweep cannot place the new edge in (8500, 8770]. | On the 5 routes, DSP-launched paths are far from the edges at the band (2.5-2.9 ns). The slowest bit with max setup makes the worst one 4694: a 3-DSP PCOUT->PCIN cascade, 97% of mul_example s1's edge 4845. The GLS gives that path about 2.2 ns (zero-delay capture). |
| False arcs on Dynamatic's side | NONE. 0 ps inflation. | All 60 DSP48E1 on the 5 routes are registered, and their cells in the unpatched xray.sdf have no IOPATH or SETUPHOLD. The fill uses only prjxray's per-config cells and leaves DSPs that already have arcs alone. | B->ACOUT 3850 and A->BCOUT 5400 occur only on combinational DSPs, which no Dynamatic route checked has. On our lines they add +2.9-3.2 ns (task 1). The false arcs inflate one side only. |

## Notes
- The fill never sets the period on vector_rescale s1, ipow s1 or horner s2: their meas = old, and dmax = old as well.
  They all show status=OK with XRAY_DSP_REG=0.
- Hold was not part of this task. dynsta_route.sh printed hold=FAIL on all 5 routes. On the last three, XRAY_DSP_REG=0
  was set, so the DSPs were untimed for hold.
- Big build files are deleted, and the worktree is removed. The scripts load the patched dyn_sta.py from
  /tmp/bot/t270/dsp2/wt. To re-run them, recreate it with
  `git -C /tmp/bot/repo worktree add --detach /tmp/bot/t270/dsp2/wt 351bcd89f8`, then `patch -p1` the two patches.
