# sc_xbs1: the corner sanity check on the 15 xblock seed-1 routes (research/data/suite/board/xblock), before item 70

Request research/cluster/requests/sc_xbs1.sh (splitcorner.sh: slow x 1.0 / lines 0.854, fast x 0.046 / lines 0.0;
GATE_RUNTS=1, counted not failing). Rows: claude/cluster results/sc_xbs1/N/rows.tsv; wrap_if s1 also locally
(rows_local_t15.tsv, rebuilt to its spec's sdf 0b26a8a8 / fasm eb957566 at item 70's tree).

## test_memory_7 s1, fast point: runts 8 / 8 / 26 (<150 / 500 / 1000 ps), all on DATA bits of a load's capture latch

The farm row (task 13) and a local rerun of the fast point alone (test_memory_7_s1_fast_local_row.tsv, the same counts)
agree: PASS 6/6, EQUIVALENT, every array right. The per-net file (test_memory_7_s1_fast_runts.txt) names 7 nets, every
one a data bit of a load station's capture latch, `uload0.ucap.pair[*].u` / `uload1.ucap.pair[0].u`
(n_dataResult_u_data[0..4], n_dataResult_5_u_data[0..1]); 0 hits on every control class (steer 36, mux 42, merge 48,
link 49, chan 55, op 16, state 2, and the other 153 join nets). Narrowest 15 ps (uload1 bit 0).

**Why the monitor counts them:** cells/gls/ps/gen_runt_mon.py watches a LUT whose output feeds one of its own pins (a
state node) "except latch storage (`.lat.`: bd_latch / bd_latch_rst data bits)". The capture latch bdc/mem.py adds to a
load on an arbitrated port is a bd_latch instantiated as `ucap`, so its bits escape the `.lat.` exclusion and are
classed "join" (bdc_load, why A). By the monitor's own rule they are data and are not watched.

**Why they are data pulses and not a hazard:** cap_open = ~done & ~z_ack (bdc/mem.py CAPTURE): the latch is closed from
the RAM's answer (done) until the consumer's acknowledge has fallen, i.e. over the whole window in which a consumer may
read z_data (request rise to acknowledge fall). Open, it follows the port's DOADO, which the other load on the same port
(uload0 / uload1 share it) and the stores move; the pulses on both stations' bits come at the same instants
(3.0087-3.0093 us), as RAM edges would make them. What the gate does check on this data held: EQUIVALENT, every array
right after every call, rule C clean on the route.

**Not shown:** the latch's closing edge against DOADO at this point beyond rule C (the comment in bdc/mem.py: the latch
closes two arcs after p_ack, after DOADO is valid). Monitor fix (exclude `.ucap.` with `.lat.`) waits until no AUTO_CKPT
flow is in flight (cells/gls is a memo key); it changes no verdict here (GATE_RUNTS=1 counts, never fails).
