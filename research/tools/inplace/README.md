# research/tools/inplace: nextpnr's in-place line sizing, the flow side (AUTO_INPLACE=1)

The npnr bot's a16 nextpnr (npnr/patches/npnr-async-timing.patch sha256 e6da57e9a1721afe, built by np_build_a16:
nextpnr-xilinx sha256 8ea1dd8ebae975ea; research's copy at `$SHARED/research_tc/npnr_a16`, its export.sh pointed at
the copy) sizes the kernel's delay lines after the route, in place: `NEXTPNR_SIZER=<cmd>` runs the flow's own sizing
rule on the routed state each round, cuts or grows each line (nearest free LUT sites, copies of its own g[1]) and
re-routes only the touched nets. Rounds 1-2 follow the proposal, later rounds only lengthen, at most 6 edit rounds + 1
evaluation; `NEXTPNR_SIZER_FMIN=83` stops a first route whose bench clock misses, with build_bench.sh's "TIMING FAILED"
wording, so auto_size.sh's seed retry catches it. npnr FOR-RESEARCH 2026-12-03 11:15 ("READY: a16").

The three files here are npnr's, vendored unchanged from claude/npnr (npnr/tools/), so the flow does not reach into
another bot's branch at run time:

| file | npnr commit | md5 | what it does |
|---|---|---|---|
| size_step.sh | 6a4f9ba102 | 819d46a99c649b23e4b348015eab5268 | one round: xray_delay.py's SDF of the routed state, corner_audit CA_SIZERULE=1 at AUTO_RULE_CORNERS, merge_rules.py, on a clean round race_find / race_kappa / race_pad -- auto_size.sh's rule() and race_check() steps with the same environment; writes chains.tsv and status.txt |
| size_io.py | 0c52021ddb | e35a0bcebd33a52c8eb91339e5313772 | sizes <-> chains through corner_audit's own macro map: `cur` (the sizes a routed design has), `chains` (a proposal as per-chain lengths) |
| start_sizes.py | 6a4f9ba102 | 118b983a17f77f503e56ef93e9e663df | the start: emit's estimate x its kind's v16 median (ops 0.26, ack 0.17, mux / merge 0.42, sdelay 0.33, links and memory 1.0), >= 2 |

size_step.sh was checked against auto_size.sh's rule before this (research/FOR-NPNR.md 2026-12-03 07:44 / 07:58): the
same merged proposal and negative rows, line for line, on 4 clean and 2 non-clean v16 routes. Not exercised there:
race_pad's raises.

**The hook (research/tools/auto/auto_size.sh; its header has the full text).** It was the opt-in AUTO_INPLACE=1 of
the v17ip A/B; since flow v18 (2026-12-03, the owner's "a fix is just fixed") it is auto_size.sh's only path, and
NEXTPNR_SIZER_FMIN is gone (a17 / a18 take the bar from build_bench.sh's --freq, 83 MHz). rule() is unchanged. What it does:
- the start is start_sizes.py on sizes_est.vh (not x 0.3);
- build I synthesises from start_I.vh (the sizes the loop asked for, every kernel line >= 2: npnr's sizer cannot grow a
  line it finds with one element), passes NEXTPNR_SIZER=research/tools/inplace/size_step.sh, NEXTPNR_SIZER_DIR=
  $RUNS/sizer/NAME_I, SZ_R (this checkout, with the task's patches), SZ_START, NEXTPNR_SIZER_FMIN=83, and afterwards
  writes the sizes the route HAS (size_io.py cur) into sizes_I.vh, which the rule, the ratchet, race_pad and the trim
  read as "the sizes route I was built with". A rebuild of I (a resume, AUTO_TRIM_ONLY, a board item) synthesises
  from start_I.vh again and the sizer re-makes the same route (npnr: collatz s1 twice, sdf e376fc42). sizer_I.txt keeps
  the rounds (nextpnr's summary.txt);
- a clean route ends the loop. npnr's proposal said the loop would end at it 0 by itself; it would not -- after it 0
  auto_size.sh always builds it 1 from the rule's proposal, and phase 1 goes on while a clean route's proposal still
  shortens a line. In place, the shortening is the sizer's own rounds 1-2, so the knob makes "clean" final, at it 0
  too (inplace_0.txt records it, so a resume replays it); at it 0 the race check runs first, as on any route the loop
  ships;
- the race lines the sizer's rounds kept (AUTO_RACE_KEEP) join race_lines.txt.

A route that is still short after the sizer's rounds goes on through the loop as before (the next start is the rule's
proposal on the as-built sizes), each build sized in place again. AUTO_FINISH_SEEDS and AUTO_PLACE_KEEP are refused
with the knob (their builds bypass build()). **A board spec of such a route** is: SIZES = start_I.vh of the shipped
iteration, TC = npnr_a16, ENV + the five sizer variables (SZ_R = the rebuild's checkout, with the same task patches).

The A/B: research/cluster/requests/suite13t_s5a_v17ip_*.sh (v17t8 + AUTO_INPLACE=1 on a16, 4 seeds x 62 kernels).
