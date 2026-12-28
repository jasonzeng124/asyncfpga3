# The arm's memory kernels in RTL against the C (memtb, 2026-12-13)

Bench: research/tools/suite/memtb.py with --resp-ps 1000 (its new default).
- The old bench lowered an input request in the same timestep it saw the acknowledge. Since flow v27's bd_c2n_split,
  the input link's C node then loses its state: a 124 ps runt, found by audit T262 (claude/audit 55d4f8f68c).
- So every memory kernel hung, and memtb was blind from 2026-12-11. fir at 0 ps still hangs at call 0 (results_v28_arm.txt, first row).
- The board's bench is clocked, so it never withdraws a request within one timestep.

Emission: mtb1.sh. It is flow v28's exact form: bdc/auto.py on cloud/fixtures/frontend/K, then v28's BDC_ env, with
BDC_TRIP_FUSE=0 (v28) or 1 (the arm). Expected values come from the kernel's C (memtb's oracle), never from a run.
The vectors are research/data/suite/vec/K.hex.

Kernels: the 16 memory kernels of the shipped A/B that have a vector file (dot2, fill, gather and memsum have none).

| run | result |
|---|---|
| v28 (tf0) | 16 / 16 PASS |
| arm (tf1) | 16 / 16 PASS |
| arm + BDC_TRIP_FUSE_NEGCTL=1 (results_negctl.txt) | FAIL on nested_loop and video_filter, the 2 kernels where the control changes the netlist (4 / 96 lines) |

What the 14 NEGCTL passes mean:
- 13 are vacuous. Those kernels have no fused trunci, so the control's netlist is byte-identical to the arm's.
- image_resize is a blind spot. The control changes an address term, (i << 1)[10:1] for [9:0], and the kernel still
  passes. Its body a[i][j] = c - a[i][j] is an in-place map, so some address errors leave the final array unchanged.
  This was not traced further.

results_ringneg.txt is BDC_RING_FUSE_NEGCTL=1, the multi-result region control (every result after the first driven
with the first's low bits). It was still running when this README was written.
