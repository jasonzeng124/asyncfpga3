# dspfix: the abc9 arm's NOT-A-BOARD-ROUTE on DSP kernels (np_s11a), a GLS judge gap

## What np_s11a showed
np_s11a's first two finished tasks (9, 12) gave NOT-A-BOARD-ROUTE on exactly the abc9 rows whose kernel has DSP48E1
cells (digitdiv x2 s3, gather x2 s3). The same kernels' base and depth rows PASS. Every other abc9 row is PASS or a
TIMEOUT. The base rows give the DSP kernels of the sample: digitdiv (3 DSP), gather (2), horner (27), memsum (2), so
about 16 of the arm's 64 rows.

## Cause (reproduced on the desktop)
- **The repro:** smoke.sh, row 93 = digitdiv x2 s3 abc9, tc/m14 = the farm's aea5366f9f929858. It gives the same
  NOT-A-BOARD-ROUTE.
  - The bits are EQUIVALENT. The full stack stops in gen.py, before compile / sim / event graph.
  - The suite then reads a `grep: run.log: No such file` line as the route's line (bits=EQUIV?, so NOT-A-BOARD-ROUTE).
- **gen.py's message** (r/N/build.log): `gen.py: DSP48E1 DSP48_X1Y26/DSP48E1: SDF arc A24 -> CARRYOUT3 has no port in the model`.
- **Why abc9 only:** yosys's abc9 flow (synth_xilinx -abc9) leaves the DSPs' unused outputs on nets with no load.
  - Those outputs: CARRYOUT[3:0], CARRYCASCOUT, MULTSIGNOUT, OVERFLOW, UNDERFLOW, PATTERN(B)DETECT.
  - The flow's yosys leaves them unconnected.
  - xray_delay writes an IOPATH arc for every connected pin, so the SDF has arcs into them. gen.py's DSP model has no
    such ports and refuses (fail-closed).
  - In the netlist gen.py simulates (decoded from the bits), those pins do not exist: the arcs time nothing.
  - The DSP configuration itself is the modelled one: all registers 0; A by cascade on one cell; Z from PCIN.

## Fix: dsp_noload_arc.patch (cells/gls/gen.py, md5 8c5c89da8753d8d238041ea72b7e903e)
- **Dropped:** an SDF arc into a DSP output the model has no port for, when that pin drives no load in gen.py's netlist
  (absent from the cell, unconnected, or on a net no cell input and no top output reads). Dropped arcs are counted and
  printed.
- **Still refused:**
  - an unmodelled output that drives a load;
  - one named as a bus, which cannot be checked per bit;
  - any unmodelled input.
- The changed code path is the one that exited before, so every route that passed before runs as it did.

## Checks (the kept route of row 93; gen.py run alone, GLS_WORK = a copy of r/su_digitdiv_3_0)
| case | gen.py | result |
|---|---|---|
| orig | unpatched | rc 1, the refusal above (= the farm) |
| pos | patched | rc 0; arcs into CARRYCASCOUT, CARRYOUT0-3, MULTSIGNOUT, OVERFLOW, PATTERN(B)DETECT, UNDERFLOW dropped on the 3 DSPs |
| neg | patched; CARRYOUT3 of DSP48_X1Y26 put on a net a top output reads | rc 1, the same refusal (the control fails as it must) |
| strip | unpatched, on the SDF with those 4470 IOPATH lines removed | rc 0; netlist.v, netlist_baked.v, annot.sdf, names.map, nets.map byte-identical to pos (only stdout's "SDF claims" count differs) |

**The whole row with the patch** (np_s11b.sh = np_s11a.sh + this patch in NPA; smoke.sh S11_BODY=np_s11b.sh):
- digitdiv x2 s3 abc9 is PASS: rule clean at it=1; sign-off CLEAN at SLOW / FAST; GLS PASS 18 / 18 at both smax and meas.
- 4407 s on 2 desktop cores (the full stack now runs). row93_fixed.txt has its line.

## Next
- When np_s11a finishes: np_s11b re-runs every abc9 row of a DSP kernel with this patch, plus the TIMEOUT rows (their
  sizer state is kept in the arm's SHARED).
- Base / depth rows are not re-run: they never reached the changed path.
- Research owns cells/gls: the patch is offered for the flow's next change.
