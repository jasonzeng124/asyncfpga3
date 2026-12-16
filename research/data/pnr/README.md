# nextpnr aimed at our circuits (owner, PROGRAM.md 2026-11-29 20:30 UTC) -- first steps

**Prediction (wire_share.py, wire_share_v13.txt):** on 49 shipped v13 routes (28 kernels), wire between cells is a
median 32.9 % of the critical cycle; 17.9 % lies above a 362 ps per-hop floor (the placer's own best hops). An
estimate, not a bound.

**A patched nextpnr built here** (bfdeaf7c + patches/, setup-toolchain.sh's order and cmake line, in $SHARED/npnr):
every toolchain.sh fingerprint ok; it rebuilds item 50's s1 route byte for byte (fasm d64616a7, sdf d21a2c9d, routed
json cdf436d7).

**nextpnr-xilinx-crit-file.patch (here, NOT in patches/):** common/timing.cc get_criticalities() -- the one place
placer1, HeAP, router2 and timing_opt read criticality -- with NEXTPNR_CRIT_FILE=PATH ("net<TAB>cell<TAB>crit" lines)
sets each named net user's criticality (NEXTPNR_CRIT_MODE=only: every other user 0; default merge: the larger of the
file's and the analyser's, others the analyser's). Unset: nothing runs (fill s1's route rebuilt by the patched binary
without it: sdf a3f199c9, the original). Not in patches/ yet: a toolchain.sh fingerprint for it would fail on the
installed binary and stop every build here and on the farm until the image is rebuilt (`ASK: image`), so it moves
there only when a flow-level test says it pays.

**research/tools/pnr/crit_from_graph.py:** per (net, sink cell) of the route's timed event graph, criticality = 1 -
cyc / (0.15 P), cyc = the slack of the worst cycle through the connection that also passes the critical cycle
(reduced costs, two Dijkstras).

**WITHDRAWN 2026-11-30 (claude/npnr FOR-RESEARCH 00:4x, confirmed here): the two crit-file rows below were timed
from the UNTRIMMED .bit (rebuild_variant.sh did not remake it after the trims; their provenance says `NOT EQUIVALENT:
LUT FUNCTION DIFFERS`), against a trimmed, EQUIVALENT baseline -- the +7.0 / +7.2 % include the trim gain. Re-timed rows
follow the table.** **First test, fixed sizes (2026-11-29, rebuild_variant.sh with the shadow toolchain /tmp/bot/tcx):** fill s1 flow v14
(item 51's control; same sizes, seed, trims), criticality from its own graph at the measured band (131 connections):

| placement | P at the measured band | chain | wire between cells | other (incl. the port) |
|---|---|---|---|---|
| as routed (a3f199c9) | 28264 | 10247 | 8998 | 9019 |
| crit file, mode only (bf1d0812) | 30255 (+7.0 %) | 11396 | **6003** | 12856 |
| crit file, merge (fc332f55) | 30313 (+7.2 %) | 12232 | **6197** | 11884 |

**Re-timed 2026-11-30** (research/tools/corner/variant_bit.sh: each arm's .bit made from the fasm its json names, then
p_corner.sh at the measured band; every provenance EQUIVALENT):

| placement (fill s1 flow v14, same sizes and seed) | untrimmed | with the spec's trims |
|---|---|---|
| as routed (item 51's control) | 32845 | 28264 |
| crit file, mode only | 30255 (**-7.9 %**) | 25776 (-8.8 %) |
| crit file, merge | 30313 (**-7.7 %**) | 26245 (-7.1 %) |

So at fixed sizes the crit file is a GAIN of about 8 %. The untrimmed column is the fair one: the spec's trims were
chosen for the original route's margins (claude/npnr FOR-RESEARCH 00:53). The struck reading below came from
comparing an untrimmed variant with a trimmed baseline: The placer did what the file asked -- the cycle's wire between cells fell by 2.8-3.0 ns -- but the chains' and the
port's insides grew more. Fixed sizes are unfair to a new placement (the flow re-sizes every line to the route it
builds), so the next test is the flow itself with the crit file (local_part.sh, shadow toolchain), fill s1 and
collatz s1 against flow v14's same seeds.

**Flow-level test (2026-11-29, local_part.sh on flow v14 with the shadow toolchain and each route's crit file, merge
mode):** collatz s1 P 15443 vs flow v14's 13808 (+11.8 %); fill s1 27756 vs 28772 (-3.5 %); both PASS 4 / 4,
rule-CLEAN. No consistent gain on two seeds (within the flows' +-10 % route scatter, opposite signs). Handed to
claude/npnr with everything above (owner, 2026-11-29 23:00 UTC).
