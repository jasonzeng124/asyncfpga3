# The call-end store order and the RAM boundary on every suite memory kernel, flow v22's form (2026-12-07)

What: research/tools/suite/memtb.py --store-late --ram-slow 40 --calls 2 --runs 2 --timeout-us 300 on each suite memory
kernel as flow v22 emits it (bdc/auto.py on cloud/fixtures/frontend, then bdc/emit.py --no-top --host-mem with the flow's
BDC_ knobs: STORE_LOOPTOKEN=2, TOKLINK, FIFO=3, 2PORT, OPLINK=2, TOKLINK_DEPTH=2, MEM_BANK=1, FASTFALL=2, SHIFT_MASK=1).
Zero-wire-delay RTL over cells/sim's arcs, every RAM's setup and DCO raised to >= 40 arcs (stores ~5 ns), the kernel's
vector file (research/data/suite/vec/K.hex; fill's kernels/fill/vec.hex), answers and arrays from the C.

Checked per kernel (table.md; each K.txt is memtb's output):
- every array after every call and every out0 against the C;
- the call-end promise of the store lowering: no store station completes while no run is in progress (after a run's
  results were all taken). The flow's store token (=2) gives up the per-block join on 13 of these kernels, so this is the
  order it must still keep. Before today it had been checked on fill only (tb_store1.v, 2026-11-29);
- the RAM boundary: read data must not change while a RAM's acknowledge is high, on every bd_mem and, since today, port
  A of every bd_mem2p (the banked / 2PORT kernels; before today memtb watched nothing on them);
- the program order on chained ports (memtb's ORDER lines, where present).

Result: 18 / 18 PASS, 0 late store completions anywhere, 0 read-data changes under an acknowledge, every acknowledge at
least 4960 ps after its clock edge (the RAM model's clock-to-out is 2454 ps). fir and sumi3_mem have no store station
("nothing to check" for the store order). video_filter is checked separately (../mc/: flow and BDC_STORE_LOOPTOKEN_MC).

The checks can fail (../mc/): BDC_STORE_NOJOIN=1 on video_filter gives late store completions; --keep-dco on video_filter
gives 10599 read-data changes under the acknowledge. Two memtb defects found and fixed while doing this: the store pattern
missed predicated store stations (bdc_pstore_*: fill's second store was unwatched in the first run), and a kernel with no
store station counted as a failure instead of "nothing to check".

Not shown: routed timing (this is RTL), the corners, any kernel outside the suite.
