# a20: a18's data closure on split C-elements (flow v27+)

## The bug
- a18 (adopted in flow v18 onward) gives every handshake connection criticality 0.95.
  - Handshake means a kernel net whose driver is not in the data closure.
  - The data closure is the combinational cells reached forward from a latch, RAM or DSP output. The walk crosses no
    delay-line element, no latch and no state node.
  - A state node was a cell whose output feeds one of its own inputs.
- Flow v27 (research, 12-11) made each link's C-element a bd_c2n_split, a LUT6_2:
  - O5 = the hold loop h, read by both halves.
  - O6 = q, read by every reader.
  - The packer splits it into `ctl.u.u$LUT5` (h, feeds itself: state) and `ctl.u.u$LUT6` (q). The q half reads h, but
    not its own output, so it was not state.
- So the closure walked into the q half from a steer's select gate (a data cell), and the C-element's nets became
  "data".

## Measured (countloop s1, estimate sizes, seed 1; chk_a18.sh / chk_a20.sh)
| flow / nextpnr | data closure | handshake connections at 0.95 | link C nodes in the closure |
|---|---|---|---|
| v26 / a18 (x34) | 966 cells | 5943 | - (no split) |
| v29 / a18 (x34) | 996 | 5256 | **29 of 114** (`ulink_n_trueResult_*` and others) |
| v29 / a20 | 960 | 6205 | 0 |
| v26 / a20 | 960 | 5982 | - |

- On v26, a20 also takes out 6 cells that were walked into the same way: three control merges' arbiter-state halves
  (`ucontrol_merge*.uarb1.ustate$LUT5`, whose sibling feeds itself) and the merges' OR.
- a18's own comments call arbiters state and merges handshake, so this is the same fix.

## The fix (patches/a20, npnr-dev e30919de)
- A cell is a state node if its output feeds one of its own inputs, or if it reads the output of its LUT6_2 pair
  sibling and that sibling is one. The packer links the pair: the 5LUT's constr_parent is the 6LUT.
- NEXTPNR_ASYNC_DPATH_EN is removed: no flow set it, and it found enables by the name `*.ctl.u.u` (audit T260).
- Desktop proof route (ref20.sh: v14 binary_search s1, sizer off): sdf c592c074, fasm 38edfba3, bench clock
  98.50 MHz, identical over two runs.
- One v29 build (countloop s1, estimate sizes) missed the bench harness's 83 MHz at its first seed (81.25 MHz). The
  flow re-places on that; how often it happens is part of the A/B.
