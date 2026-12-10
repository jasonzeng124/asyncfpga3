# fold64 s2: the C-element return gate's -398 ps, unforced and under forced back-pressure (2026-12-10, session -9)

Route: fold64 seed 2, flow v26 (suite_v26 task 42's route, rebuilt locally from 3a5bc4ad60: sdf c6e21a7b, PASS,
ceret_int_ps -398 / -440). nextpnr npnr_a18 8eb763d9512916cd. GLS: research/tools/eventgraph/fullstack_dump.sh's
full stack (bits-decoded netlist, prjxray SDF, fid model), column FAST_MIN (DUMP_FIELD=min), ps7_bench FIXED mode,
FCLK 12000 ps, 10 batches x 2 runs, fold64's vec.hex. Expected values: exp.txt (the suite's C oracle for the vector).

The cell: bridge_i.udut.ulink_n126.many.stage[1].u.ctl.u.u (bd_c2n, SLICE_X14Y16/A6LUT), output n126_req = the
kernel's o_req, which also enables a 64-bit latch array. research/tools/ce_return.py: self loop 2069 ps, internal
return 1671 ps (Q -> own uack chain -> a[1] -> stage[0]'s C-element -> rdly -> r[1]), raw margin -398.

| net (dump name) | design net |
|---|---|
| Q1 (n1944) | n126_req, stage[1]'s C-element output |
| r1 (n1949) | ulink_n126.many.r[1] (stage[0] rdly output) |
| ack1 (n1689) | n126_ack (the consumer = the bench's o_ack path) |
| c0 (n4330) | ulink_n126.many.stage[0].u.c |
| ureq0 (n4939) | n126_u_req = umux9's request after its 5-LUT udly chain |
| a1 (n3820) | ulink_n126.many.a[1] (stage[1]'s uack chain output) |

## Unforced (events_unforced.tsv, run_dmin.txt)
20 tokens (one per call). From each Q1 rise: a1 rises +424 ps; ureq0 falls +4843 .. +13852; r1 falls +5695 .. +14704;
ack1 rises +28 .. +38 ns. No Q1 pulse under 3 ns. Stage[1] fires 808 ps after c0 rises (its ack is already low), so
c0's fall waits for the producer's return to zero, which comes ~4 ns after the internal path would have arrived.
The path the gate times never fires first. Bench: PASS 10/10, mism_st 2 on every batch.

## Forced back-pressure (bp_force.v, events_forced.tsv, run_dbp.txt)
bp_force.v holds n126_ack high from the consumer's ack and releases it 20 ns after the next r[1] rise, so that stage[0]
has returned to zero before stage[1] fires (at every release: r1=1 ureq0=0 c0=1 q1=0, see the BPFORCE lines). This
is ordinary back-pressure, a consumer slow to drop its ack, made 20 ns long. First release (t = 1983798 ps = 0):

    +610 Q1 rise, +1034 a1 rise, +1473 c0 fall, +2009 r1 fall, +2281 Q1 fall

Q1 is high for **1671 ps on all 10 releases**: exactly ce_return.py's return, under its 2069 ps loop. Q1 fell with
r1 = 0 and ack1 = 0, which a C-element must hold at 1. The token was lost: the consumer never acked it (ack1's next
rise is the next call's token). The bench still printed the right odata, because it latched an edge on o_req
asynchronously and, when its 2-flop sample never saw the level, captured on its res_wait timeout. It flags that as
hold_fallback (mism_st bit 2) on 8 of the 10 batches. In the other 2, the sample presumably caught the 1.67 ns pulse
(about 1.67 / 12 of the time).

## What this shows and what it does not
- The gate's -398 ps is a real hazard path, not an over-report: back-pressure drives it, in the GLS, to the picosecond.
  fold64's bench never back-pressures n126 (one token per call, the consumer's ack pulse is 2.2 ns, the calls are
  microseconds apart). The board runs the same bench and call pattern. So fold64's 4 shipped NEG routes are
  correct on that bench, but they are not safe in an arbitrary environment.
- A first reading (journal 2026-12-10, commit 359a5e9166) proposed return = max(internal, producer branch). That is
  unsound: under back-pressure the producer finishes first, and the internal return is the whole story.
- **Two blind spots in the GLS verdict.**
  - research/tools/eventgraph/bench_gate.sh read mism_st bit 0 only, so the forced run was PASS 10/10 (verdicts.txt,
    "old"). From 2026-12-10 a batch with bit 2 set is not a pass ("new": FAIL 2/10, and the unforced run's line is
    unchanged). Bit 2 was never set in 16 390 BENCHRES lines of suite_v26 (3518) and smax_ours (12872) when this
    went in.
  - The runt monitor's suite thresholds (150 / 500 / 1000 ps) would not flag a 1671 ps runt. Its loop threshold does
    (gate_runts.txt: bench_gate.sh, GATE_RUNTS_T=150,500,0, i.e. 2255 ps here; forcing injected through build_ps.sh's
    PS_MON_GEN hook). Forced: 10 x 1671 ps on ulink_n126.many.stage[1].u.en (class link) and on uxori5.uor (op).
    **But unforced, the same threshold flags 30 ordinary 1593 ps pulses on 3 control_merge2 nets** (arbiter state R0,
    its delay chain, its OR): over all classes it would fail a clean route. Restricted to class link
    (GATE_RUNTS_CLASSES=link) it separates the two runs here: link 0 unforced, 1 / 119 forced. One route only;
    whether class link with the loop threshold is clean across the suite is untested. Not changed here.
    Offline (15:30): suite_v26's draw lines (draw model m50, tasks 1-72 as of 67 done, 268 draws) give each draw's
    narrowest monitored pulse of any width and its longest kernel loop. Narrowest < loop + 187 ps (the loop threshold)
    on 4 draws, all of them fold64 s2 (2237-2418 ps vs loops 2717-2913). So the all-class loop threshold would refuse
    only this route, and that refusal is a false one: the threshold is ONE number, the route's longest loop, while
    the pulses it catches are on nets whose own loops are short. A per-net threshold (each pulse against the loop of
    the C-element it feeds) is the principled form. Not built.
- Not shown: anything on the board; whether silicon resolves a 1671 ps drive against a 2069 ps LUT loop the same way
  the fid model does (BOARD-QUEUE item 2, H_RUNT, is the general question); any kernel other than fold64.

Files: bp_force.v (the forcing module, appended to dump.v); fsdump_force.sh.txt (the dump script used: a copy of
fullstack_dump.sh with a DUMP_NETS list and DUMP_EXTRA_FILE, R hard-wired to the local worktree; a record, not a
tool); events_*.tsv; run_*.txt (BENCHRES / BENCHSUMMARY / BPFORCE lines); verdicts.txt (the old and new bench_gate
verdict code on both runs); exp.txt.
