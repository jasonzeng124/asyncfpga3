## Stage 7 (2026-12-22 09:13-11:50 UTC, helper gen_vcd): the event graph's full-stack dump, vvp out of fullstack_dump.sh
research/tools/eventgraph/fullstack_dump.sh (lane2_run.sh after every build and auto_size.sh's l2run; eval_task.sh's
hold / tmin dumps), the whole_dump.sh it writes (eventgraph.py's redump of the unsplit netlist), and the copy
research/tools/corner/fullstack_bands.sh (p_corner.sh: SUITE_CORNERS slowmax / meas of every flow v30 build) with its
whole_dump.sh no longer run iverilog or vvp.  research/tools/eventgraph/gensim_dump.sh generates the route's simulator
with a VCD writer (GENSIM_VCD=1: gen_sim.py's vcd_layout / vcd_code, rt.c's -vcd), compiles it once per structure (gcc
-O0, HWDIR/gls_cache/gensim_dump: a band or vector change reuses it) and runs it with vvp's plusargs; the whole netlist
(no gsplit model) is accepted on ps7_bench under GENSIM_VCD=1 only.  No switch back; a netlist it does not cover prints
GENSIM-REFUSED and the script exits 3.  Without GENSIM_VCD, net_gen.c and delays.bin are byte-identical to before.
- Equal: on 7 farm-judged routes (x2, x4, x8, p8, DSP48E1, RAMB18 port B, a validation kernel), the 4 knobs the flow
  passes (DUMP_FIELD=min, the slowmax and meas bands, GATE_PLUSARGS) and the whole-netlist redump (3 judged routes, and
  eventgraph.py's own redump end to end on a divmods s1 rebuild that is not the judged route): run.log byte-identical,
  dump.vcd identical variable by variable after the $date block (header, $dumpall, $dumpvars byte for byte; 0.03-0.25 %
  of steps list different variables in another order inside the step, which no reader reads), and every reader's output
  byte-identical (eventgraph.py, cycdecomp, itercost/analyze, hold_trace, hold_bits, mux_settle, select_arrival,
  vcd_last, valslow's calltrace / rawhops, lane2_run's benchres).  Negative controls fail as they must.
- CPU of fullstack_dump.sh on the 7 routes (user+sys, whole script, fid cache warm, the generator compiling): 729 s with
  vvp against 219 s (3.3x; per route 1.2x-5.6x); the simulator phase 603 s against 95 s (6.4x), of which gcc -O0 is
  ~10 s per route; maxRSS on horner s2 x8 4.47 -> 1.59 GB.  The whole-netlist redump: 214-360 s -> 6.5-9.6 s.
- Still vvp after this and gensim_switch: the SDF annotation gates, Dynamatic's zero-delay RTL checks, the Dynamatic farm
  bodies pinned at 8acc13adfc, the monitors the generator refuses, and tools outside the flow (vcd/README.md).
- Found on the way: eventgraph.py's `in graph only:` diagnostic line (l.430) prints a set in hash order, so it differs
  between any two runs on one dump; P, nodes and arcs do not.  Not fixed (memo key).
Details, the readers and what each reads, every check: vcd/README.md, vcd/evidence/.
