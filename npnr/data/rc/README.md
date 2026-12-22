# rc / M1: the delay layer in C++ (xray_delay.py inside nextpnr-xilinx)

Milestone M1 of `npnr/PROGRAM.md`: prjxray's RC (Elmore) delay model of a routed design, as
`cells/gls/fid/xray_delay.py` computes it for the flow's delay-line sizing round, ported to C++ inside nextpnr-xilinx
and computed on the in-memory route, with a small API for later milestones. Patch:
`npnr/patches/rc/npnr-async-timing.patch` (`git diff e79c6b16 npnr-rc` of the nextpnr worktree; branch `npnr-rc` is
`npnr-a21` + two commits).

## Which xray_delay.py

`research/tools/inplace/size_step.sh` (the sizer round nextpnr calls with `NEXTPNR_SIZER`) runs

    PYTHONPATH=$tc/openxc7-src/prjxray python3 "$R/cells/gls/fid/xray_delay.py" --routed "$DIR/routed.json" \
        --sdf "$DIR/nextpnr.sdf" --out "$DIR/xray.sdf" --arcs "$DIR/arcs.tsv" > "$DIR/xray.log" 2>&1

(exit status nonzero: `size_step: xray_delay FAILED`). `corner_audit` reads `xray.sdf`; `race_find` / `race_kappa`
read `arcs.tsv`. The flow at v29 (asyncfpga3 c42537904d) and research's current branch (`origin/claude/research`
08a7630309, 2026-12-22) have the same `xray_delay.py` and the same `size_step.sh` (diff empty), so there is one
reference: the port follows that file.

## Design

Four files in `xilinx/`:

- **`xray_rc_core.h` / `.cc`**: the model, with no nextpnr dependency (it also builds alone:
  `scratch/rc/drv.cc` includes it and reads a routed JSON, as xray_delay.py does). It sees a design through
  `DesignView`: cells by name; their type, bel, parameters and connections as nextpnr's JSON writer writes them; each
  net's route as `(wire, pip)` pairs in the order of its `ROUTING` attribute.
  - `database(log)`: prjxray-db of `$XRAY_DB` for `$XRAY_PART` (default xc7z010clg400-1), loaded once per process.
  - `NetRc`: the RC tree of one net's route (prjxray `timing.py`'s Outpin / Wire / Buffer / PassTransistor / Inpin,
    xray_delay.py's rules for site pips, route-throughs, pseudo pips, LV nodes, zero-R buffers). `sinkWire(type, bel,
    port)` finds the route wire a cell pin sinks on (xray_delay.py `sink_wire()`, the LUT pin permutation included);
    `delayTo(wire)` gives that sink's `SinkDelay`: the four corners separately, `corners()` = `tot[i] + rc`
    (FAST_MIN, FAST_MAX, SLOW_MIN, SLOW_MAX, ns), and its parts (intrinsic per corner, the input pin's, site extras,
    the RC term). The RC term is one value per arc, added to every corner: prjxray-db has one R and one C per wire,
    pip and pin, and only the intrinsic delays differ by corner (xray_delay.py's docstring says the same). The SDF
    keeps three columns (FAST_MIN:SLOW_MIN:SLOW_MAX); the API and arcs.tsv keep all four, and the check compares all
    four. So corner sign-off (each corner's MAX for the later path, its MIN for the earlier) reads them directly.
  - `XrayRc`: the design. `net(n)` builds a net's `NetRc` at first use and caches it; `invalidate(n)` drops it after a
    re-route (the next `net(n)` rebuilds from the current route); `cellArc(cell, from, to)` is a cell arc from
    `timings/<type>.sdf` (xray_delay.py `CellArcs.lookup()`); `run(sdf_text, &out, res)` is xray_delay.py's whole
    round on nextpnr's own SDF: the rewritten SDF text and `res.rows` (arcs.tsv rows: rounded ps and the unrounded
    ns), its stats and examples. With `run(sdf_text, nullptr, res)` no SDF text is built.
  - Subsets: `Options::select_net` / `select_cell` (predicates on net and instance names; `Options::prefix("p")`; a
    list is a predicate over a set of names) make `run()` compute only the INTERCONNECT arcs of the nets accepted and
    the IOPATH arcs / RAM checks of the cells accepted (an arc with no net is tested with ""); the other SDF lines
    are the template's and get no row. The sizing rule reads only the kernel (`bridge_i.udut.*`). The per-net API
    computes only the nets it is asked for anyway.
  - `writeArcs(res, out, unrounded)`, `writeLog(res, out)`: arcs.tsv (or the same with unrounded corner values) and
    xray_delay.py's stderr summary.
- **`xray_rc.h` / `.cc`**: `XrayDesign`, the `DesignView` of a nextpnr `Context`. Wire, pip and bel names are built
  as `Arch::getWireName` / `getPipName` / `getBelName` build them, but without interning new IdStrings; cells and
  parameters are looked up without creating IdStrings; connections follow `json/jsonwrite.cc`'s grouping of `X[i]`
  ports under `X`; the route comes from `net->wires` (so it is current after any re-route, without
  `archInfoToAttributes()`).
- **`main.cc`**: the development entry, a test hook to be removed at adoption: with `NEXTPNR_XRAY_SDF=<path>`,
  after routing (at the end of `customBitstream`, after the FASM and before `--write` / `--sdf` write the same
  route), nextpnr writes what xray_delay.py writes for this route: `<path>` (its SDF), `$NEXTPNR_XRAY_ARCS` (default `<path>.arcs.tsv`), `<path>.log` (summary); with
  `NEXTPNR_XRAY_RAW=<path2>` also the arcs with unrounded corner values (for the check). It first checks every net's
  rebuilt route string against its `ROUTING` attribute (a warning counts mismatches) and logs its times. With
  `NEXTPNR_XRAY_SELECT=<prefix>` it also computes the subset `<prefix>*` (rows only, a fresh `XrayRc`, written to
  `<arcs>.select.tsv`) and the whole design the same way, and logs both times.

Use from a later milestone (the sizer round in nextpnr):

    XrayDesign d(ctx);  xray_rc::XrayRc x(d);
    const xray_rc::NetRc *n = x.net(ni);  int w = n->sinkWire(type, bel, port);  xray_rc::SinkDelay sd;  n->delayTo(w, sd);
    ... re-route ni ...;  x.invalidate(ni);

`XRAY_RC_NEGCTL=pip|fanout` (environment, test only, to be removed with the hook) plants the negative control below.

### Loading the data

- prjxray-db as xray_delay.py loads it through prjxray (`Database`, `Grid`, `NodeModel`, `timing.py`): the part's
  fabric from `mapping/parts.yaml` / `devices.yaml`; every `tile_type_*.json` (wires with R/C, pips with their
  timing class and is_pseudo / is_pass_transistor, sites and site pins); `tilegrid.json`; `timings/<type>.sdf` per
  tile type at first use (cell arcs, slice routing-bel arcs, RAM SETUP/HOLD).
- The node model (which tile wires form one node, in which order) is built as prjxray's `NodeModel` builds it from
  `tileconn.json` and `node_wires.json`, with Python sets: the order of a node's wires is CPython 3.12's set
  iteration order, and xray_delay.py's RC tree depends on it (the node's first wire carries a zero-R buffer's
  rule; LV nodes take their first two wires' RC). The C++ emulates CPython's `setobject.c` (insertion, resize,
  merge, probing) and gets the same order: its node dump is byte-identical to a dump of prjxray's pickled model
  (1,188,449 nodes, 11,885 unnamed nodes dropped as prjxray drops them).
- Building it takes ~3-4 s (12 s under load 13); it is cached as a binary file keyed by a hash of every database
  file the model depends on, in `$XRAY_RC_CACHE` or `$TMPDIR` (else `/tmp`) `/afpga_xray_rc_<uid>/` (a directory
  of that user, not group/world-writable; written by temp file and rename). From the cache: ~0.5-0.8 s.
- Python number semantics where they matter: `sum()` is CPython 3.12's compensated (Neumaier) sum; `round()` is
  half-to-even; `int()` truncates; numbers are parsed with `strtod` (correctly rounded, as Python's `float()`). The
  nextpnr build is `-O3` without `-march`, so no FMA contraction on x86-64.

## The check (scratch/rc/)

- `bare_rc.sh NAME NETLIST XDC`: nextpnr alone (tc/rc) on an input netlist with the hook; `lane_rc.sh SPEC NAME`:
  a research board spec built by `npnr/data/cyc/rebuild_variant_ip.sh` with `TC=tc/rc` and the hook in the
  environment (INPLACE removed: one plain route, so the hook sees the route the flow writes). Both under
  `scratch/arm.lock`, `nice -n 10`.
- `check_run.sh DIR ROUTED SDF`: xray_delay.py (unchanged, timed with `/usr/bin/time`) on the routed JSON and SDF that
  same nextpnr call wrote; `xray_delay_raw.py` (xray_delay.py with its `ps()` not rounding) for the unrounded
  values; `cmp` of the SDFs and arcs.tsv; `compare.py`.
- `compare.py PY_ARCS C_ARCS [PY_RAW C_RAW]`: arcs matched by (kind, src, dst, occurrence), not line order; reports
  missing / extra arcs, the rounded exact-equal fraction, unrounded max |diff| per corner, arcs over 0.5 ps and 1 ps,
  bit-exact fraction; FAIL if an arc is missing / extra or over 1 ps.
- Predictions were written first: `PREDICT.txt`.

## Results (2026-12-22)

Every run: nextpnr (tc/rc) with the hook, then xray_delay.py (unchanged, the v29 = claude/research file) on the
routed JSON and SDF that same nextpnr call wrote. "bit-exact" = the unrounded doubles equal on all four corners.

| design | arcs (IC / IO / SH) | nets | arc set | rounded ps equal | unrounded max \|diff\| | > 0.5 ps / > 1 ps | xray.sdf, arcs.tsv (cmp) |
|---|---|---|---|---|---|---|---|
| countloop x4 s1 (bare nextpnr, seed 1) | 53,751 / 43,068 / 0 | 12,314 | equal | 100 % | 0 (bit-exact 100 %) | 0 / 0 | identical |
| horner x8 s2 (research u8s1 spec, lane) | 63,906 / 396,854 / 0 | 15,207 | equal | 100 % | 0 (bit-exact 100 %) | 0 / 0 | identical |
| iterative_sqrt x8 s2 (lane; DSP48E1) | 85,132 / 683,629 / 0 | 20,368 | equal | 100 % | 0 (bit-exact 100 %) | 0 / 0 | identical |
| test_memory_10 s2 (tree spec, lane; 2 RAMB18E1) | 30,717 / 22,955 / 76 | 7,652 | equal | 100 % | 0 (bit-exact 100 %) | 0 / 0 | identical |
| countloop, final binary (+ subset) | as above | 12,314 | equal | 100 % | 0 | 0 / 0 | identical |
| horner x8 s2, final binary (bare nextpnr on the lane's netlist, seed 2: the same route, SDF md5 c627845e; + subset) | as above | 15,207 | equal | 100 % | 0 | 0 / 0 | identical |

xray_delay.py's stats lines (pip kinds, site pips charged, arcs kept and why) are identical too. The kernel subset
(`bridge_i.udut.*`) equals xray_delay.py's whole-design rows filtered the same way (`check_subset.py`: countloop
51,272 rows, horner 410,455, iterative_sqrt 713,547; 0 differ). The countloop netlist routed alone with seed 1 gives
the same route as the sizer round r1 of `runs/cyc/fx/base_ip` (same SDF md5), where the driver gave the same
result, so countloop is one design. iterative_sqrt's lane stopped at the flow's own timing gate (78.77 MHz < 83, no
ALLOW_SLOW) after nextpnr had finished; its route was checked from the lane's nextpnr output.

The binaries: countloop and horner ran f4aa9fed (before the LUT-pin index and the subset code), iterative_sqrt and
test_memory_10 5edd3d0f (before the subset code), countloop_final and horner_final b293539a (npnr-rc 0cf44eb3, the
patch). The driver built from the final core re-checked countloop, horner and iterative_sqrt: arcs.tsv identical (and the
SDF, checked on iterative_sqrt).

Negative control (`XRAY_RC_NEGCTL`, driver on the same routes, compared with xray_delay.py's output for them):

| design | control | compare.py |
|---|---|---|
| countloop | `pip`: the first buffered pip with R > 0 of the first net with >= 4 sinks (ps7 MAXIGP0ARESETN) loses its RC term (73.4 ps) | FAIL: 912 arcs over 1 ps, max 73.4 ps on all four corners; arc set equal |
| countloop | `fanout`: one wire's C (9.4 fF) on that net moved to the net's first wire | FAIL: 4 arcs over 1 ps, max 11.4 ps |
| horner x8 | `pip` (72.6 ps) | FAIL: 912 arcs over 1 ps, max 72.6 ps |
| horner x8 | `fanout` (11.1 fF) | FAIL: 1 arc over 1 ps, max 13.9 ps |

## Timings

xray_delay.py: `/usr/bin/time` of the whole script (prjxray node model from its pickle cache, JSON, SDF, delays,
writes), desktop load 6-12. C++: the hook's own timers in the same nextpnr process (database from its cache; the
SDF template is nextpnr's `writeSDF` into memory, which the flow's `--sdf` does anyway).

| design | xray_delay.py wall / user CPU / maxrss | C++ database | C++ delays + SDF + arcs text (CPU) | rows only, whole design | rows only, kernel subset | kernel nets' IC arcs only |
|---|---|---|---|---|---|---|
| countloop x4 | 15.7 s / 13.8 s / 1.1 GB (32.8 / 18.0 under load 11) | 0.38 s | 0.96 s (0.96) | 0.82 s | 0.42 s | 0.39 s (driver) |
| horner x8 | 18.5 s / 17.5 s / 1.6 GB (final run: 24.7 / 23.4) | 0.53 s | 2.82 s (2.82) | 2.25 s | 1.79 s | 0.81 s (driver) |
| iterative_sqrt x8 | 56.2 s / 37.1 s / 2.1 GB | 0.54 s | 4.68 s (4.56) | 3.86 s CPU (driver) | 3.10 s CPU (driver) | 1.01 s (driver) |
| test_memory_10 | 19.4 s / 14.0 s / 1.0 GB | 0.87 s | 1.04 s (0.98) | | | |

- The database: from the node-model cache 0.4-0.9 s; building the node model without the cache 3.8 s at load ~10
  (12 s at load 13); xray_delay.py's pickle load alone is 4-9 s.
- nextpnr's own `writeSDF` into memory (the template): 0.4 s countloop, 2.4 s horner, 4.0 s iterative_sqrt; file
  writes 0.3-3 s. Neither is part of the model.
- The kernel subset of x8 designs is most of their arcs (horner: 410,455 of 460,760), almost all of them cell
  (IOPATH) arcs that do not depend on the route; the route-dependent part, the kernel nets' INTERCONNECT arcs, is
  29,550 arcs in 0.8 s, and part of that is scanning the SDF template. A sizer that asks `XrayRc::net()` only for the
  nets it re-routed skips the template altogether.

## Left out / limits

- The hook (`NEXTPNR_XRAY_SDF`, `NEXTPNR_XRAY_ARCS`, `NEXTPNR_XRAY_RAW`, `NEXTPNR_XRAY_SELECT`) and `XRAY_RC_NEGCTL`
  are test hooks, to be removed at adoption; nothing in nextpnr calls the layer otherwise yet (M2).
- Not ported: xray_delay.py's `XRAY_NEGCTL_WRONG_PIP` (its own negative control, which picks a pip by Python's
  randomized string hash) and `--nets` (a debug filter of its report); `--sitepip-ps` is `Options::sitepip_ps`.
- Where xray_delay.py crashes (a single disconnected cell port: IndexError) the C++ reads "no net"; where it exits
  with a message (a RAMB18E1 with no site or no arc in the database) the C++ throws and the hook stops nextpnr with
  that message; unresolved routing elements are counted and warned (xray_delay.py exits 2).
- The node model, CPython set order included, is pinned to CPython 3.12's set implementation, which is what the
  flow's xray_delay.py runs on; a different Python could order a node's wires differently, and then xray_delay.py's
  own results would move, not the C++'s.
- `run()` still reads nextpnr's SDF text as the list of arcs (as xray_delay.py does); arcs straight from the netlist
  (each net's users) are the next step for the sizer.
- What the four designs exercise: SLICE_LUTX, SLICE_FFX, SELMUX2_1 (F7/F8), CARRY4, DSP48E1 (horner,
  iterative_sqrt: 48 cells; most of their IOPATH arcs keep nextpnr's number in xray_delay.py too, `io_kept_nextpnr_DSP48E1`,
  and so in the C++), RAMB18E1 (test_memory_10: prjxray's clock-to-out inserted and 76 SETUP/HOLD rows), BUFGCTRL,
  PS7, IOBs, the constant nets. Cell types not in them (RAMB36, other DSP configurations, IDELAY, ...) follow
  xray_delay.py's code paths but were not run.

## Predictions (PREDICT.txt) against the outcome

- P1 (arc set identical on every design): yes.
- P2 (values bit-exact on >= 99.9 %, SDF and arcs.tsv byte-identical): 100 % bit-exact, byte-identical on all.
- P3 (the negative control flagged, tens of ps): yes, 72-73 ps for a dropped pip RC term; 11-14 ps for one wire's
  capacitance misplaced.
- P4 (times): xray_delay.py 14-18 s CPU on countloop as predicted, but not minutes on horner x8 (17-23 s CPU; 37 s
  on iterative_sqrt x8). C++ under 1 s on countloop (0.96 s) and under 10 s on horner (2.8 s) as predicted; the
  database faster than predicted (3.8 s without the cache, 0.4-0.9 s with it).

## Files

- `~/dev2/proj/afpga-npnr/nextpnr`, branch `npnr-rc` (local, not pushed): 68ec3a01 (the layer), 0cf44eb3 (subsets,
  four corners explicit). Patch: `npnr/patches/rc/npnr-async-timing.patch` = `git diff e79c6b16 npnr-rc`.
- `tc/rc`: the shadow toolchain with this nextpnr (`scratch/rc/mk_tc_rc.sh` makes it from `build/dev`).
- `scratch/rc/`: `drv.cc` (the core alone on a routed JSON), `compare.py`, `check_subset.py`, `xray_delay_raw.py`,
  `check_run.sh`, `bare_rc.sh`, `lane_rc.sh`, `mk_tc_rc.sh`, `dump_pickle_nodes.py` (prjxray's pickled node model
  as text, for the node-model identity check: `drv --dump-nodes`), `PREDICT.txt`, this file.
- `runs/rc/` (bulk, not backed up): per design the input netlist (lanes), routed JSON, SDF, logs, xray_delay.py's
  arcs.tsv and `check.txt`; `negctl/*.txt`, `subset/drv_subset.txt`.
- The node-model cache: `<tmp>/afpga_xray_rc_<uid>/nodes_<hash>.bin` (32 MB), rebuilt when missing.
