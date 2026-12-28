# PREDICTION (helper dctl), written 2026-12-22 22:16 UTC, before any routed result

The trial: varshift x4, stage 0 of ulink_n_trueResult_24 as bd_link_dc (BROAD=1, LDN=0, DELAY = the pipe's SDELAY,
DACK = the pipe's UACK), everything else unchanged (bdc BDC_DCTL_LINKS=ulink_n_trueResult_24; keep/bdc_dctl.patch).
A/B: both arms at the SAME line lengths (the shipped s1 route's sizes, sizer round 4: UXORI15 = 46), the SAME placer
seeds (NEXTPNR_SEED 1, 1002, 3, 4 = the suite's s1-s4), the flow's build (lane2.sh / build_bench.sh, spec ENV, MLIR
cloud/fixtures/frontend_u4), nextpnr 8eb763d9512916cd. Metric: the steady main-loop iteration (the full stack's
period, lane2_run.sh / eventgraph, meas-like 'worst' bands of fullstack_dump.sh) and the bench's per-call latency.

## Numbers
- Control (bd_link_ctl): the binding cycle is the body channel's own four-phase handshake (README section 1);
  ~25 ns per iteration at ship sizes (24.26 at the d3 rung + 3 elements).
- **dctl minus control, per main iteration: +0.6 ns, range -0.4 to +1.6 ns (-1.6 % to +6.4 %), mean over 4 seeds.**
  Why: the cycle keeps every hop it has (four-phase RTZ included: decoupling cannot remove a channel's own return to
  zero); B0's ack rise gains one LUT arc plus the b -> a wire (~0.35-0.8 ns), its ack fall and forward request are
  unchanged; DACK moves from the fall to the rise (same element count). Route-to-route scatter of a few hundred ps
  either way. The Nov. graph model (bd_deco_attempt) at the same stage: +0.98 ns (a different cell; same sign).
- Per-call latency (bench sum, 10 calls): the same sign, +0 to +2 %.
- No seed faster than its control by more than 0.5 ns per iteration.
- Correctness at ship sizes: GLS PASS at FAST_MIN and SLOW_MAX on all 8 routes; ANNOTATE_DONE, 0 SDF warnings.
- CAPTURE (rule K) with rule A's lead credited: positive on all 32 bits at every corner (the region's data settles
  >= 2.45 ns before the steer's request at d3, more at ship). tighten's conservative rule K (both halves launched
  together): UNCERTAIN -- it may report some bits short by up to ~0.5 ns; if so that is the rule's pairing, and the
  GLS decides.
- Failing control (dctl arm, seed 1, UXORI15 = 16): GLS FAILS (wrong values) at meas and SLOW_MAX; the control arm at
  16 PASSES at meas (as trace38's per-line judge found on the d3 rung).

## Decision rule (fixed now)
- ADOPTION CANDIDATE (to the owner, varshift only) only if ALL of: mean per-iteration change <= -5 % over the 4
  seeds; every seed faster; every gate passes on every dctl route (corner_audit incl. rule K with rule A's lead,
  GLS min / max against the C, ANNOTATE_DONE / 0 SDF warnings); the failing control fails.
- REJECT if the mean change is > -2 % (noise or a loss), or any correctness gate fails on a non-control route.
- Otherwise (-5 % < mean <= -2 %): inconclusive; more seeds before anything else.
- Quadrec / countloop are run only on ADOPTION CANDIDATE (the brief).

## Addendum 22:38 UTC, still before any routed result (the prediction above is unchanged)
The event graph with September's cell modelled (keep/eg/whatif_dctl.py, README 1b) on trace38's seed-1 d3 graph:
B0 as bd_link_dctl, BROAD=1: +525 ps per iteration (+2.2 %), inside the predicted range; no link of varshift, quadrec,
countloop or fold64 gets faster with it at BROAD=1.

## Addendum, 2026-12-22 22:47 UTC: the owner's measure (PROGRAM.md 22:34 / 22:38 UTC), before any routed metric

Written before any routed number exists. The route logs show only "built:" lines (sdf/fasm/bit md5s), with no meas, period or gate output.

**Speed figure, restated.** It is no longer a GLS edge or an equal-lines period. It is
- KERNEL-ONLY time per call: GLS core request rise to done rise, at the meas corner, per call and summed over the 10 calls of vec.hex; and
- ns per iteration: the rise-to-rise interval of ulink_n60__2's request inside the kernel windows;

both taken on the route AS SHIPPED. "As shipped" means each arm's lines are set by the static sizing rule: corner_audit.py CA_SIZERULE with the flow's knobs, applied to that arm's own route, then rebuilt at the rule's proposal. The control is bd_link_ctl at ship on the same seeds, 1/1002/3/4 (s1-s4), with NEXTPNR_SEED pinned in both arms.

**Prediction (dctl minus control, as shipped):**
- ns per iteration: +0.6 ns, range -0.4 to +3.0 ns. The upper end applies if rule K's capture constraint pads UXORI15 or the B0 delay on the dctl arm. The equal-lines mechanism part is unchanged from 22:16, and the graph's September model at B0 gives +0.525 ns.
- Kernel-only time per call, summed over the 10 calls: +2 %, range -1.5 % to +12 %.
- Per call, the sign is the same on all 10 calls. The setup/exit share does not change the sign.
- Correctness is unchanged:
  - GLS PASS at FAST_MIN and SLOW_MAX on every route;
  - the failing control (UXORI15=16, below the M10 slack) FAILS on the dctl arm.

**Decision rule.** The thresholds are unchanged and now apply to the kernel-only sum and to ns per iteration, as shipped, against the ship control on the same seeds.
- **ADOPTION CANDIDATE** only if all of these hold:
  - the mean is at most -5 % on both figures;
  - every seed is faster;
  - all gates pass on every route (audits, slow and fast GLS);
  - the failing control fails.
- **REJECT** if either of these holds:
  - the mean is above -2 % on the kernel-only figure;
  - any correctness gate fails.
- Otherwise the result is **INCONCLUSIVE**.

**Relabel.** The equal-lines A/B (both arms with sizes_ship_s1.vh, UXORI15=46) is now a MECHANISM CHECK. It isolates the controller's own effect with the lines held equal. It is not the speed figure, and its numbers are not quoted as speed.

**Locally reachable this job.** One local route takes about 25 min on 1 core, and 3 cores are allowed, so the full as-shipped 4 seeds x 2 arms (sizer rounds included) probably cannot finish here. It is drafted as a farm request, NOT filed. Whatever subset completes locally is reported as a subset, with its seeds named.

## Addendum, 2026-12-23 00:02 UTC: the as-shipped dctl arm gets LDN=1; what the rule says first. Written before any as-shipped routed result

**Static rule on the equal-lines s1 dctl route.** Band 0.20, report from corner_audit, no sizer. The route is short on four rows:

| Rule | Margin | What it says |
|---|---|---|
| K | -97 ps | "the request from ucond_br16 needs 97 ps more lead" |
| L | -145 ps | "add LDN to this link" |
| I | -108 ps | the s1 stage after dc0 |
| A | -145 ps | umux1 from s1 |

Neither K nor L has a "depends on" line, and both are in SIZED_RULES:
- they enter negative_sized.tsv as unfixable;
- the in-place sizer then ends with status "short";
- the flow would not ship the route.

How each is fixed:
- **L:** LDN, a cell parameter, fixes it. tighten.py: "no kernel has yet [needed it], so there is no knob to size, only a verdict". The as-shipped dctl arm is therefore emitted with LDN=1 (BDC_DCTL_LDN=1; one bd_delay element on the ld path, about 290 ps at band 0.20 against the 145 ps short). The ld path is in the return-to-zero phase, so I expect at most +0.1 ns per iteration from it.
- **K:** no line fixes it. Rule K measures the request and the data from their own drivers, launched together, without the sender's rule A lead. A delay upstream of b therefore does not count, and K is decided by the route's local wiring.

Dynamic capture margin on that route: min 6.69 ns (keep/capture.py). The rule is conservative here, but the rules stay gates.

**Prediction for the as-shipped dctl s1 route (LDN=1), against the ship control:**
- P(the sizer's last round is short on rule K) ~ 0.6 (September: short on most links over 4 seeds). If it is short, the arm FAILS a correctness gate, so the decision is REJECT. Its kernel-only time is still measured, labelled UNSIGNED.
- Rule L passes at both bands.
- Speed as in the 22:47 addendum: per iteration +0.6 ns (range -0.4 to +3.0); kernel-only sum +2 % (range -1.5 to +12 %).

**Decision rule unchanged.** The LDN=0 as-shipped arm is not run: its rule L row is known to be short and unfixable by the sizer.
