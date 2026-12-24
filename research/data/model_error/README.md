# Where the model's error against silicon lives (owner, PROGRAM.md 2026-11-29 20:30 UTC, point 2) -- first table

Each board number beside the simulation of the same bits at the measured band of 2026-11-29 (research/tools/corner/
p_corner.sh `meas`: LUT / routing / chains 0.2305, CARRY4 0.365, F7 0.32, FF and RAMB at 0.2305). Board conditions:
the August ring route at 0.9229 (night of 11-28/29) or 0.9237-0.9240 (evening of 11-29).

| board item (route) | kind | board | model (meas) | board / model |
|---|---|---|---|---|
| 42 rerun (collatz s1, flow v10) | loop, compare + add | 14.287 ns / iteration | 14.131 | +1.1 % |
| 49 (collatz s1, flow v14) | loop | 13.248 | 13.365 | -0.9 % |
| 48 (August collatz bitstream) | loop | 93.2 ns / step | 93.61 | -0.4 % |
| 51 ctl (fill s1, flow v14) | memory: one store per iteration | 27.374 ns / iteration | 28.31 | -3.3 % |
| 51 slt (fill s1, + store token) | memory | 21.553 | 22.12 | -2.6 % |
| 52 ctl (test_stdint s1, flow v14) | memory: in place, load + store | 4629 ns / call | 4668 | -0.8 % |
| 52 ip (test_stdint s1, + in-place token) | memory: in place | 3321 | 3477 | -4.5 % |
| auditor T198 (7 routes, night of 11-28/29) | mixed | | | -5.0 .. +1.5 % |

**First check: the measured RAM / FF bands do not explain the memory kernels' error.** Item 50 measured the RAMB18's
clock-to-out at y 0.30 and the slice FF at 0.36-0.46, where the table's model put both at 0.2305. Re-timed with RAMB
0.30 and FF 0.40 (everything else as above), all four memory routes keep P to the ps: fill ctl 28264, slt 21899,
test_stdint ctl 46321 / ip 34210 ps (latency per call 4668 / 3477 ns unchanged). Their critical cycles run through the
ports' matched lines (LUT chains sized for the RAM at SLOW_MAX), not through the RAM's or the flops' own arcs.

**Leads, not yet tested:**
- The LUT band tonight was 0.226-0.229 (item 50's rings), not 0.2305: about -0.5 % on every route, too little for
  the memory kernels' -2.6 .. -4.5 %.
- Wires at the BRAM interface: the auditor's caveat on item 50 (T201) is that their x-span is about the RAM arc's, so
  item 50's RAM y absorbs any offset in them. If those wires are faster than the LUT band says, item 50's RAM y is too
  high AND the memory ports' paths near the BRAM run faster than modelled -- both observations at once. A ring through
  the BRAM column's interconnect without the RAM would separate the two.
- The in-place arm's -4.5 % against its control's -0.8 % on the same kernel: the routes differ (another placement);
  per-route decomposition of the cycle into wire classes (local, long, BRAM-column) against each route's error is the
  next analysis.

**The first failure on silicon (BOARD-QUEUE item 54, 2026-11-29 23:04-23:13 UTC):** v14 collatz s1's loop-exit
compare line shortened in steps by LUT INITs only: the board passes 9 / 7 / 5 / 4 elements and fails at 3 (the exit
steer's condition late; the second run of each call hangs); the GLS at the measured band passes 3 and fails at 2. So
at an edge the model is optimistic by one element of that line (~0.3-0.4 ns), within its per-route error band, and in
the direction where the compare's data path is slower on silicon than modelled relative to the LUT chain that
matches it. A second route (collatz64's exit compare, formal B30's thinnest steer) is being gated for the next item.
