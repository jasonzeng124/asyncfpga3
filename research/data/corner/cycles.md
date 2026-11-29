# Where single kernels' cycles go at the board's measured band, and what each lever could take (2026-11-29)

Flow v10's judged routes, rebuilt byte for byte from research/data/corner/specs_v10/ (board_rebuild.sh; sdf = the
spec's), timed at the measured band of 2026-11-29 (research/tools/corner/p_corner.sh `meas`: LUT / routing / chains
0.2305, CARRY4 0.365, F7 0.32, FF and RAMB at the LUT band) with their timed event graphs. P is the graph's period (the
headline's measure). What-ifs edit the graph, same placement and wires: research/tools/eventgraph/whatif.py,
sizewhatif.py's chain editor, and the small scripts named below (/tmp/bot/scripts in the session that ran them; their
text is in research/JOURNAL.md 2026-11-29). Every what-if that deletes arcs is an UPPER BOUND: the construction that
would take the dependence away adds a latch or a join of its own. nextpnr 6e5d224472232d5d.

| kernel (v10 seed) | P at meas | where the critical cycle goes | lever, what-if on the same graph |
|---|---|---|---|
| countloop s1 | 18529 ps | the loop compare ucmpi1 8.4 ns (6.7 rising through its 15-element line); the 4-phase return through the compare's 5-way fork +2.0 ns over the rising-only floor (16.6) | hoisting the loop invariants' rings (their arcs deleted): -0.9 % (negative: any of the fork's steers binds next) |
| varshift s1 | 27372 ps | all rising: two fused cells in series, [xori1 + shrsi0] 9.5 ns then [shli0 + shrui1 + xori0 + xori2] 8.4 ns: the second's shifters wait for the first's result only because BDC_MAX_FUSE_NODES=4 cut the expression there | BDC_MAX_FUSE_NODES=8 makes it one cell (research/data/fusecap/): local preview and farm A/B (suite13t_s5a_v14fc8) running |
| memsum s1 | 24410 ps | the load's port loop: the port 9.4 ns rising + 9.4 falling | port fast fall (v13): 21641 (-11.3 %); + RAM-band port lines (uco -4, usetup -2 per RAM): 20417 (-5.7 % more), then the loop's own cycle |
| fill s1 | 29950 ps | the store's port + its per-block completion join on the loop | RAM-band port lines: 27373 (-8.6 %); the completion join off the loop (BDC_STORE_LOOPTOKEN): 21935 (-27 %, earlier start); the flow A/B under v14: untrimmed 29860 vs 36211 ps so far |
| sqrtsub s1 | 32516 ps | one fork-out line, ulink_n22__0_folink, 28 elements (31 before the trim; 5 / 5 / 7 on seeds 2-4): 26.6 ns | a per-route pathology of the ratchet; without it 18.3 ns. The median over routes absorbs it |
| image_resize s3 | 76829 ps | the memory port 32.6 rising + 32.8 falling (a load and a store per iteration, each through its setup and clock-to-out lines) | port fast fall (v13): 66839 (-13.0 %); + completion join off the loop (=2 on this nest): 60352 (-9.7 %); + the store not holding the load's token (BDC_MEM_TOKLINK): 49976 (-25.2 % against fast fall alone); + latches on the store's operands: no more (the port's load-then-store binds); RAM-band lines on fast fall: -3.6 % |

**Reading.** The single-cycle-in-Dynamatic loops (countloop, varshift) are set by matched-delay lines and the 4-phase
return; the memory kernels by their ports -- each access's setup and clock-to-out lines, in both phases until the
port's fast fall, plus whatever the loop waits for at the port (the per-block completion join; in an in-place loop the
store holding the load's token). Two of the levers above need a board number first: the RAM-band port lines (BOARD-QUEUE
item 50) and anything that moves the chains against the rest (item 48, flow v15).

**The same cycles split** (research/tools/eventgraph/cycdecomp.py: "chain" = matched-delay elements of operators and
links with their wiring; "wire" = wire between kernel instances; "other" = cells, LUT logic, wire inside an instance --
the memory port's own setup / clock-to-out lines fall here, not under chain):

| kernel | P (ps) | chain | wire between cells | other |
|---|---|---|---|---|
| countloop s1 | 18529 | 7570 (41 %; ucmpi1's 15 elements 5724) | 8299 (45 %, ~1 ns per hop) | 2660 |
| varshift s1 | 27372 | 17111 (63 %) | 7450 | 2811 |
| sqrtsub s1 | 32516 | 26974 (83 %; one 28-element fork-out line) | 4902 | 640 |
| memsum s1 | 24410 | 829 | 6184 | 17397 (the port) |
| fill s1 | 29950 | 10005 | 8072 | 11873 (the port) |
| image_resize s3 | 76829 | 4590 | 6355 | 65884 (the port, two accesses) |

**Revised after formal A73 (2026-11-29):** A68's thin RAM ports are setup races, and item 50 measures the RAM's
clock-to-out only, so a RAM-band rule prices T_CO alone and keeps the setup checks at their widest. Clock-to-out lines
only (uco -4 elements per RAM), same graphs: memsum 21641 -> 20819 ps on top of the port fast fall (-3.8 %; both lines
gave -5.7 %), fill 29950 -> 28051 (-6.3 %, before the store token; 0 after it), image_resize 66839 -> 65264 on fast fall
(-2.4 %).

**loop_path s1** (v10, rebuilt byte for byte, P 42511 ps at the measured band; split chain 12333 / wire 10953 / other
19225): two ports on the cycle -- a load's (umem_controller5, 9.5 ns rising) and the store's (umem_controller3, 9.7) --
plus the compare ucmpi0 9.7 ns and the per-block store-completion join. The store token (the join's arcs from ustore2
deleted, an upper bound): 38652 ps (-9.1 %); the next cycle still starts at the store, whose station releases its
operands only at port-quiet, back through the fork-out latch and the loop index fork to the mux.

**if_loop_2 s1** (v10, rebuilt byte for byte, P 31491 ps at the measured band; chain 490 / wire 7157 / other 23844):
the load's port loop, 13.7 ns rising + 13.7 falling. Port fast fall (v13 / v14): 25126 (-20.2 %); then clock-to-out
lines at the RAM band (uco 13 / 11 -> 9): 24656 (-1.9 %), before the loop's own cycle (22.7 ns) binds.
