# The asyncfpga3 delay-line sizing flow, as the code does it today (flow v17)

Written 2026-12-02 from a read-only checkout of `claude/research` at `2ea9db7054`
(`~/dev2/proj/afpga-npnr/wt/res17`). Every claim cites `file:line` in that checkout. Paths are repo-relative.
Nothing here was run except one read-only count over the farm's v16 loop logs (section 3.6).
`corner_audit.py` line numbers are of the committed file; a v17 task applies `research/data/padstall/
corner_audit_padstall.patch` in its own checkout first, which shifts lines after 128 by 9-11.
Sections 1 and 5 were read by two subagents and spot-checked by me (noted there); sections 0 and 2-4, and 6, are my own read.

## 0. Which flow, which settings

The current flow is **flow v17**, filed 2026-12-02 23:26 UTC as `research/cluster/requests/suite13t_s5a_v17_{1a..4b}.sh`
(`research/JOURNAL.md` "progress 23:26 (**flow v17 FILED: v16 + npnr's a15**"). v17 = v16 + the npnr bot's a15 nextpnr
(pin-inclusive final timing report, so the 83 MHz bench-clock check reads the pin-inclusive number;
`suite13t_s5a_v17_1a.sh:3-6`). The sizing loop itself is v16's.

Each task runs `research/tools/suite/suite_one.sh K S 4 4` (NDRAWS 4, MAXIT 4; `suite13t_s5a_v17_1a.sh`, last block),
which runs `research/tools/auto/auto_size.sh sl_K_S su_K_S K S VEC 4` (`suite_one.sh:135`), then the judge.

The environment (verbatim, `suite13t_s5a_v17_1a.sh`, the `export CA_JOBS=2 ...` line, plus the toolchain lines above it):

| knob | value | what it does for sizing |
|---|---|---|
| `TC` | `$SHARED/research_tc/npnr_a15` | nextpnr with `patches/nextpnr-xilinx-async-timing.patch` (a15) |
| `NEXTPNR_LUT_PIN_DELAY=1 NEXTPNR_LUT_A6=1 NEXTPNR_ASYNC_DPATH=1 NEXTPNR_ASYNC_DPATH_ALL=1 NEXTPNR_ASYNC_CTRL=0.95` | on | the npnr bot's placer/router knobs (its own patch) |
| `AUTO_TRIM=1`, `AUTO_TRIM_SCOPE=cycle`, `AUTO_TRIM_PORTS=1`, `TRIM_STAGEFIX=1` | on | the post-route trim in `final()` (section 4.6) |
| `AUTO_OVERBUILD=3`, `AUTO_OVERBUILD_LATE=4`, `AUTO_LATE_AFTER_SEARCH=1` | on | the late overbuild phase, only after phase 2 and the search fail (3.4) |
| `AUTO_RACE_Z=4.5`, `AUTO_RACE_KAPPA=0.13`, `AUTO_RACE_KEEP=1` | on | the latch-fed steer race check and pad (4.4) |
| `AUTO_GUARD_E=0.90,1.10` | on | rule E guard: request x0.90 vs select x1.10 (`auto_size.sh:155`) |
| `CA_BENCHCAP=1` | on | A'j: the kernel's last operator checked against the bench's clocked capture (2.3) |
| `CA_CELL_BAND=m36` | on | CARRY4 / MUXF7-F8 priced at board item 36's band, not SLOW_MAX (2.1) |
| `CA_PAD_STALL_PS=10` | on | the rule undoes a pad that bought < 10 ps (`research/data/padstall/corner_audit_padstall.patch`, applied at task start) |
| `CA_JOBS=2` | | corner_audit's per-line sensitivity runs 2 at a time |
| `AUTO_CKPT=1` | | memoization only; results unchanged by construction |
| `AUTO_PNR_RETRY=1` | on | a nextpnr "post-placement validity check failed" is retried on another seed (3.5) |
| `AUTO_SEARCH_KEEPDEPTH=1`, `AUTO_SEARCH_OVERBUILD=4` | on | the structure search phase (3.4) |
| `PNR_TIMEOUT=3600` | | nextpnr wall-clock limit per attempt |
| `BDC_MEM_FASTFALL=2 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_SHIFT_MASK=1 BDC_AUTO_REWRITES=0 AUTO_PROVED_RW=cache` | | circuit generation (bdc), not sizing |
| `DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" SUITE_NRUNS_NONDEGEN=1 DRAW_JOBS=2` | | the judge (section 5) |

Defaults inside `auto_size.sh` that v17 does not override and that matter: `MAXIT=4` (argument), `AUTO_FINISH=6`
(`:916`), `AUTO_START_SCALE=0.3` (`:881`), `AUTO_RULE_CORNERS="0.20 0.31"` (`:156`), `AUTO_HEADROOM=1` (`:975`),
`AUTO_SEED_TRIES=3` (`:234`), `AUTO_SEARCH=1` (`:1196`), `AUTO_SHIP_LEAST=1` (`:1174`), `AUTO_TRIM_PLAN=ca` (`:417`),
`AUTO_TRIM_MAX=6` (`:414`), `AUTO_TRIM_ROUNDS=3` (`:714`), `AUTO_OVERBUILD_TRIMBACK=1` (`:653`), `CA_FAST=1`,
`BD_RAM_GUARD_PS=400`, `BD_SKEW_STEER_SELF=1`, `CA_JOINAWARE=1`, `BD_SKEW_MUXN=1`, `BD_SKEW_AND_JOIN=1`,
`PYTHONHASHSEED=1` (`:157-159`). Off in v17: `AUTO_PLACE_KEEP`, `AUTO_FINISH_SEEDS`, `AUTO_NEAR_PS`, `BD_SKEW_E_JOIN`,
`CA_SIZERULE_MLO`, `CA_SIZERULE_FLOOR`, `CA_RAM_BAND`, `CA_CHAIN_BAND_REL`, `AUTO_SEARCH_RESIZE`.

## 1. How a delay line exists in the design

(Read by a subagent; I re-checked `bd_latch.v:112-202`, `gen_bench.py:1422-1450`, `build_bench.sh:200-213, 236-240, 333`.)

### 1.1 The module and one element
The line is module `bd_delay` in `cells/rtl/bd_latch.v:112-157` (there is no bd_delay.v), and `bd_delay_gated`
(`bd_latch.v:182-202`) for generated operators.

```verilog
module bd_delay #(parameter N = 4, parameter FASTFALL = 0, parameter FASTRISE = 0) (input wire a, output wire z);
  localparam [3:0] SIDE_INIT = FASTRISE ? 4'hE : (FASTFALL ? 4'h8 : 4'hA);
  if (N == 0)                                 assign z = a;                                    // bypass: no cells
  if (N != 0 && !FASTFALL && !FASTRISE && !SYMT)   // symmetric: N x  (* keep *) LUT1 #(.INIT(2'h2)) u (.I0(s[i]), .O(s[i+1]))
  if (N != 0 && (FASTFALL || FASTRISE || SYMT))    // g[0]: (* keep *) LUT1 #(.INIT(2'h2)); g[1..N-1]:
                                              //   (* keep *) LUT2 #(.INIT(SIDE_INIT)) u (.I0(s[i]), .I1(a), .O(s[i+1]))
```
(`bd_latch.v:129-155`; `SYMT` = the `-DBD_SYMTRIM` define, `:122-128`.) `bd_delay_gated #(N) (a, gate, z)`: same shape,
g[k>=1] = `LUT2 INIT 4'h8` with `I1 = gate` (`:182-202`).

- **One element** = one directly instantiated Xilinx primitive: LUT1 (INIT 2'h2, O = I0) or LUT2 (I0 = the chain, I1 = the
  side input). INIT `8` (AND: the fall flushes in one hop, FASTFALL), `E` (OR: the rise flushes, FASTRISE), `A` (O = I0,
  BD_SYMTRIM: symmetric but trimmable). Trimmed entry: INIT `C` (O = I1).
- **Attributes:** only `(* keep *)` on each LUT and on the `s` wire. No DONT_TOUCH, KEEP_HIERARCHY, RLOC, LOC, BEL, HU_SET
  in `cells/rtl` or bdc (the generated modules carry `(* keep_hierarchy *)`, e.g. `bdc/compute.py:673`).
- **N:** untyped, no min / max in the RTL; `N == 0` is a bare wire (no cells, no nets). Placeholder defaults up to 528
  (32-bit divide).
- **Taps / muxes:** none. The only "tap" is the fast lines' side input.
- **Netlist names** (nextpnr flattens with `.`): `<line instance path>.chain.g[<i>].u`, e.g.
  `bridge_i.udut.uaddi0.udly.chain.g[3].u`, `bridge_i.udut.ulink_n6__0.many.stage[1].u.rdly.chain.g[0].u`. `RE_LINK =
  ^(?P<base>.+)\.chain\.g\[(?P<i>\d+)\]\.u$` (`tighten.py:295`, `corner_audit.py:71`); `--inst-rx '\.chain\.g\[\d+\]\.u$'`
  matches every element of every line, harness lines included (e.g. `bridge_i.upsnk.chain.g[0..1].u`), and not the `uor`
  anchor, C-elements or latches.
- **Routed JSON:** `type SLICE_LUTX`, `X_ORIG_TYPE LUT1|LUT2`, INIT as a binary string (`10`, `1000`, `1110`, `1010`,
  `1100` when trimmed), `NEXTPNR_BEL` (e.g. `SLICE_X18Y46/B6LUT`), `X_ORIG_PORT_A<k>: I<n>` (pins permuted), `keep`.

### 1.2 The kinds of line (instance -> macro suffix)
| line | instance | variant | knob / macro |
|---|---|---|---|
| link request | `<link>.rdly` (bd_link, `bd_link.v:248-261`) | symmetric; FASTFALL when RFAST (`BDC_LINK_FASTFALL`, `emit.py:917, 945`) | `<link>` (DELAY) |
| link ack-hold | `<link>.uack` (`bd_link.v:262`) | FASTRISE (OR) in the Muller family | `<link>_UACK` (DACK) |
| pipe stages | `<pipe>.many.stage[i].u.rdly` (`bd_link.v:272-308`) | symmetric | internal stages `<pipe>_SDELAY` (one macro for all); last stage `<pipe>` |
| operator / fused unit | `<cell>.udly` behind `(* keep *) LUT1 uor` | `bd_delay_gated` (BDC_FASTFALL=1 default, `compute.py:62`) | `<cell>` (`uor` counts as one element: "DELAY is one shorter", `compute.py:24-27`) |
| 2-input mux | `umux<k>.udly` (`bd_mux.v:77, 83`) | `bd_delay #(.FASTFALL(...))` | `UMUX<k>` |
| merge | `ucontrol_merge<k>.udly` | | `UCONTROL_MERGE<k>` |
| RAM setup / clock-to-out | `<mc>_uport.umem<k>.usetup` / `.uco` (`bd_mem.v:72, 86`) | symmetric; FASTFALL in `rtl/optin/bd_mem_ff.v` (`BDC_MEM_FASTFALL=2` in v17) | `<MC>_UMEM<k>_USETUP` / `_UCO` |
| spec. increment | `<cell>.udly_s` | | `<cell>_SHORT` |

Mapping chain -> macro is `knob_of_base` (`corner_audit.py:1139-1162` = `trim_lines.py:35-55`) then
`macro(p) = "BD_SZ_" + re.sub(r"[^A-Za-z0-9]", "_", p).upper()` (`tighten.py:165-167`). It is one-way ("." and "_"
collide). One macro can own several chains (a pipe's `_SDELAY` covers all internal stages, `_UACK` every stage's uack);
they are built at one length. "Last stage" must be computed from all of a pipe's cells (a last stage with DELAY 0 has no
chain; `TRIM_STAGEFIX=1`, `trim_lines.py:57-80`).

### 1.3 How the count is set
1. `bdc/emit.py` gives `module bdc_<kernel>` one `parameter DELAY_<INST> = <default>` per line and passes it down as
   `.DELAY / .DACK / .SDELAY / .DSETUP_k / .DCO_k` (`emit.py:3603-3605, 4745`). Defaults (deliberately generous): link
   DELAY = `SELECT_PAD(4) x depth` on a select channel else 0; `_UACK` 6 for data, 0 for control; `_SDELAY` 3; operator
   `compute.default_delay(op, w)` (floor 16; carry `max(16, 3w/4)` (+6 for cmp / min / max); mul `max(16, 2w)`; ...);
   2-input mux 12; merge `12 (n-1)`; memory DSETUP 8 / DCO 12 (`emit.py:62-69, 3579-3586, 3863`; `compute.py:308-482`;
   `mem.py:257-258`).
2. `cells/hw/gen_bench.py:1422-1450` wraps the kernel in the bench and, per parameter, emits
   ```
   `ifndef BD_SZ_BRIDGE_I_UDUT_<INST>
    `define BD_SZ_BRIDGE_I_UDUT_<INST> <default>
   `endif
   ... bdc_<k> #( .DELAY_<INST>(`BD_SZ_BRIDGE_I_UDUT_<INST>), ... ) udut ( ...
   ```
3. `cells/hw/build_bench.sh`: `SIZES=build/gen/${TOP}_sizes.vh` or `BD_SIZES=<file>` (`:200-211`); the file is prepended
   to the source list, `SRCS="$SIZES $SRCS"` (`:238`), and read by the same `read_verilog ${BD_DEFINES:-} $SRCS`
   (`:333`), so its defines win over the bench's `` `ifndef `` defaults. No include path. A file none of whose macros
   the bench uses is refused (`:220-237`).

**The .vh format:** optional `//` comment lines; one `` `define BD_SZ_<NAME> <decimal> `` per line, optionally followed
by a `//` comment (`// was 4`); readers use `` ^`define\s+(\S+)\s+(\d+) `` (`corner_audit.py:1175`). In the loop the
files are `$RUNS/auto/NAME/sizes_I.vh` (built), `rule_I.vh` (proposal), `sizes_est.vh`, `sizes_final.vh`.

### 1.4 Stage, link, row
- A **link** (stage) is a `bd_link` `ulink_<chan>`: a Muller C-element LUT6 `<link>.ctl.u.u` (`bd_c2n`: I0 = req_in,
  I1 = c_next = ack_out, I2 = feedback, I3 = rst; `bd_ce.v:48-51`) whose node `c` drives (1) the enable of every latch LUT
  `<link>.lat.pair[k].u` / `.lat.odd.u`, (2) the `rdly` line -> req_out, (3) the `uack` line -> ack_in. The request line
  runs in parallel with the latch enable, not in front of it. A `bd_pipe` is N such stages.
- An **operator's** request path (`compute.py:9-15, 686-693`): input requests -> `bd_join ujoin` (C-element tree) ->
  `joined` -> `uor` LUT1 -> `udly` line -> `z_req` -> the next link's C node, which opens that link's latch on `z_data`
  (the operator's yosys-mapped logic, fed by the upstream links' latches).
- A **row** is one constraint in corner_audit's `report.txt` / `negative_sized.tsv` (`rule margin key fix`).
- Older text says "links" for delay elements ("N links" in tighten.py); in this spec "element" is one chain LUT.

### 1.5 Placement and routing of lines today
- No placement constraint on lines: build_bench's `rloc_stamp.py --variant v2` puts an RLOC_GROUP on {C node, one latch
  LUT} and the mux joins only; chains are grouped only by v4, which nothing in the flow sets (`build_bench.sh:374-384`;
  `rloc_stamp.py:38-43, 61-68`). The XDC holds only two LED pins; no pblock / LOC / region for the kernel.
- Hops are ordinary single-load nets, no dedicated wires: ~150 ps inside one SLICE, 540-630 ps otherwise
  (`rloc_stamp.py:61-64`); ~290 ps per element on average (`compute.py:333`).
- On ~40 routed JSONs on disk every element sat on a `*6LUT` BEL alone in its LUT letter; elements share SLICEs with
  other cells (spmv: 499 of 1304 elements; 381 of 1120 hops inside one SLICE) (subagent's census).
- nextpnr call: `nextpnr-xilinx --chipdb xc7z010clg400.bin --xdc ... --ignore-loops [--seed S] [--pre-place ...]
  --freq 83 --timing-allow-fail --json ... --write X_routed.json --sdf X.sdf --fasm X.fasm` (`build_bench.sh:459-463`);
  synthesis `synth_xilinx -flatten -nosrl -nolutram -nobram ...` keeps the `keep` LUTs (`:325-344`).

## 2. The sizing rule (corner_audit.py, CA_SIZERULE=1)

### 2.1 Inputs and the two corners

`rule I SIZES` (`auto_size.sh:115-169`) runs, for each corner `c` in `0.20 0.31` in parallel (`:156-162`):

```
BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 \
BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
  python3 research/tools/corner_audit.py $CA/seed1 --prefix bridge_i.udut. \
    --band $c --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out $CA/rule_$c
```
(plus the task's `CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=2` from the environment).

Inputs, linked into `$CA/seed1/pnr/` (`auto_size.sh:117-119`):
- `soak_xray.sdf` = `$RUNS/r/NAME_I/xray.sdf`: the **prjxray** SDF of the route, made by
  `cells/gls/fid/xray_delay.py --routed D_routed.json --sdf D.sdf` (`research/tools/fifteen/lane2.sh:42-43`). It rebuilds
  each routed net's RC tree from prjxray-db (per-pip intrinsic delay at four corners, pip R / C, wire R / C, site-pin
  delay) and evaluates prjxray's Elmore model; cell arcs from prjxray-db `timings/*.sdf`. Every arc is written as
  `(FAST_MIN:SLOW_MIN:SLOW_MAX)` ps, rise = fall (`cells/gls/fid/xray_delay.py:1-60`). It is NOT nextpnr's own SDF
  (nextpnr charges every pip one SLOW_MAX number, no fanout loading, no site-pin delays: `xray_delay.py:10-15`).
- `soak_routed.json` = the routed JSON (`D_routed.json`, D = `<kernel>_bench_gen`): cell names, `NEXTPNR_BEL`, `INIT`,
  `X_ORIG_PORT_A<k>` (LUT pin permutation), `X_ORIG_TYPE`.
- `sizes.vh` = the sizes this route was built with.

**The corner SDF** (`research/tools/corner_sdf.py`, called from `corner_audit.py:1259-1267`): each arc collapsed to one
value `v = round(FAST_MIN + b * (SLOW_MAX - FAST_MIN))` (`corner_sdf.py:99-104`), the band `b` chosen per arc:
IOPATH of an instance matched by `--inst-rx`, and INTERCONNECT INTO such an instance, get that band; else IOPATH of a
cell type in `--cell` gets that type's band; everything else (all other wires included) gets `--band`
(`corner_sdf.py:15-18, 160-190`). SETUPHOLD keeps FAST_MIN (`:191-193`). With `CA_SIZERULE=1` the `--cell` default
`CARRY4=1,SELMUX2_1=1,SLICE_FFX=1` stays (`corner_audit.py:1212, 1239-1242`), and `CA_CELL_BAND=m36` replaces the CARRY4
and SELMUX2_1 bands (`corner_sdf.py:116-123`):

```
s = (0.314 + 0.686*band) / (0.314 + 0.686*0.2305)
CARRY4    = (s*(0.30 + 0.365*0.70) - 0.30)/0.70 + 0.025
SELMUX2_1 = (s*(0.296 + 0.32*0.704) - 0.296)/0.704 + 0.025
```

| arc class | corner "0.20" | corner "0.31" |
|---|---|---|
| delay-chain elements `*.chain.g[i].u` (IOPATH) and wires into them | 0.20 | 0.20 |
| every other LUT arc, every other wire, RAMB18, DSP | 0.20 | 0.31 |
| CARRY4 (m36) | 0.355 | 0.482 |
| SELMUX2_1 = MUXF7/F8 (m36) | 0.312 | 0.431 |
| SLICE_FFX (flip-flops) | 1.0 (SLOW_MAX) | 1.0 |

Why two corners: the judge's draws take the chain band and the rest's band independently from [0.20, 0.31]; a race's
margin is linear in the two bands, chains sit on the request side (worst at 0.20), the rest on both sides
(`auto_size.sh:120-125`). The two proposals are merged per line by the max (`research/tools/auto/merge_rules.py:13-30`)
and the negatives concatenated with a corner column (`merge_rules.py:31-35`).

### 2.2 The timing graph every rule walks

- **Arcs** (`cells/verify/tighten.py:410-438`): one directed edge per SDF IOPATH (`inst/A -> inst/O`) and per
  INTERCONNECT (`src pin -> dst pin`), weight = the first value of the (collapsed) triple, in ps.
- **False arcs cut** (`tighten.py:1475-1544`): an IOPATH from a LUT input the cell's `INIT` provably ignores is removed.
  The physical pin `A<k>` is mapped to the logical input `I<n>` through nextpnr's `X_ORIG_PORT_A<k>` attribute
  (`:1528-1533`). This is also how a trimmed line is seen (its INIT changed; 4.6).
- **Storage nodes** = LUT outputs that feed an input of their own instance (`storage_nodes`, `tighten.py:476-491`):
  every C-element, latch and arbiter node. Removing them must leave no cycle (`routed_graph`, `:1452-1472`; else ABORT).
- **Walks.** tighten's rules (A, H, I, F, B, C) never pass through a storage node (`walk`, `:541-583`), optionally
  confined to one cell's instance prefix. Rule E, A' and A'j cross storage level by level, one arrival table per
  crossing, at most `K = 6` crossings (`cells/verify/skew.py:226`, `skew.walk`; `corner_audit.py:558-621`
  `walk_floor`): on the earliest walk a storage node is seeded with its earliest reached input, except a positive
  C-element `\.g[234]\.u\.u/O[56]$` (`skew.py:224`) under `BD_SKEW_AND_JOIN=1`, which is seeded with its LATEST input
  (it fires on its last input); A'j also seeds a link C node from its request pin only (`corner_audit.py:558-566,
  600-618`). A storage node's own feedback arc is never walked.
- **Early vs late.** The early ("request") walk is the shortest path on the graph WITHOUT the fast-fall side-tap arcs
  (`fastfall_side_arcs`, `tighten.py:358-367`: arcs into a chain stage g[i>=1] that do not come from g[i-1]; they carry
  the fall only). The late ("data") walk is the longest path on the full graph (`Timing`, `tighten.py:830-875`).

### 2.3 The constraints (what is measured; `SIZED_RULES = set("AEFHIKLBC")`, `corner_audit.py:173`)

Guards inside corner_audit: `tighten.req_guard` is patched to `max(int(0.03 * t), 50) + SLACK` with SLACK = 0
(`corner_audit.py:227`; defaults `--a-frac 0.03 --a-min 50`, `:1209-1210`) -- NOT tighten's own `max(0.2 t, 200)`
(`tighten.py:1237-1240`). Rule E / J guard: `GUARD_LO = 0.90`, `GUARD_HI = 1.10` (v17's `AUTO_GUARD_E`;
corner_audit's own default 0.97 / 1.03, `:1207-1208`; skew.py's standalone 0.772 / 1.155, `skew.py:282-283`).
`--slack 0`, `--floor 1` (`:1217-1218`). A margin is in ps after the guard; a constraint is short when `margin < slack = 0`.

| rule | where (code) | launch | must be LATE (early walk) | must be EARLY (late walk) | margin | line it sizes ("knob") |
|---|---|---|---|---|---|---|
| A (tighten) | `tighten.py:1857-1962` | every non-storage boundary source of the cell (+ its upstream links) | request: chain tail of `<cell>.uor`'s line (`request_sites`, `:985-1019`) | every other output of the same cell ("peers", `site_peers`) | `t_req - t_data - g(t_data)`; common source (`check`, `:878-896`) else bundled pairing (min request over sources vs max data over sources, `check_bundled`, `:899-959`) minus the upstream link's controller-to-latch lag | the cell's own request line. Reported as "a" (not sized) wherever A' exists |
| A' | `corner_audit.py:360-511` | each upstream bd_link's C node `<link>.ctl.u.u/O6` (or `.ctl.ub/O6`) | early walk (crossing storage) to the chain tail | late walk to each peer, at most one storage crossing deeper than the request (`:486`) | `t_req - t_d - g(t_d)` (`:491-492`), worst over launches | the cell's line. Reported "a" where A'j is sized |
| A'm | `:433-450` | as A' | as A' | the peers no common source reaches (a mux's select-driven data) | as A' | added row |
| A'j (`CA_JOINAWARE=1`) | `corner_audit.py:624-873` | each upstream link C node S | the capture event: a `bd_latch`'s enable (compared at the latch output: enable EN->Q), or the request pin on the same LUT as a steer/mux select pin, or (`CA_BENCHCAP=1`) a bench flip-flop's D/CE on a BUFG clock: the request's earliest entry into that clock domain + 19000 ps (`:140-161, 740-743, 821-822`) | the operator's data at that capture pin (+ D->Q arc for a latch) | `t_e - (t_d + a_d) - g`, g = `max(0.03 (t_d + a_d), 50)`; if a sibling's request at the shared join J is credited (join credit, `:773-808`), `g = max(0.03 (t_d + a_d + t_e + 2 l_cred), 50)` (`:838-840`) | the operator's line, unless the credit binds (knob None, `:859`). A line on no measured constraint whose cell has an A'j row may go to the floor (1) (`:1478-1486`) |
| E | `cells/verify/skew.py` (header `:1-80`, main `:633-`) | storage nodes that reach both pins (common ancestors), the worst over the first 4 by select crossings plus link C nodes (`skew.py:1032-1105`) | the gate's request pin (bd_steer `req.~s / req.s`; bd_mux join `C(x_req, ctl_req.~s)`; with `BD_SKEW_MUXN=1` every bdc_muxnN decode `sel[k] = ctl_req & (s==k)`) | the gate's select pin | `int(0.90 (t_req - t_c) - 1.10 (t_sel - t_c))`, t_c = arrival at the divergence point (`skew.py:1268-1271`) | `req_knob`: the link whose request side (rdly chain or C node) is the last storage crossing on the request path (`skew.py:1323-1340`) |
| H | `tighten.py:1971-2075` | a link controller node (a storage node driving latch enables) | `t_d`: earliest disturbance of its latches' data after the node FALLS, walking through storage that fires instantly (`earliest_disturbance`, `:1283-1317`), or data from outside released `t_exit` after the ack | `t_en`: enable arrival + latch arc | `t_d - t_en - g(t_en)` | the link's ack line `<link>.uack` (DACK) (`ack_knob`, `:1147-1159`) |
| I | `tighten.py:2083-2197` | upstream controller `up` that requests this one and feeds its latches | `t_close = t_rise(up->ctl) + t_ack(ctl->up) + t_fall(up->ctl) + t_close_rel` | `t_data` via the sender's latch + this latch's arc + its loop wire | `t_close - t_data - g(t_data)` | the request line between the two controllers: a pipe's `_SDELAY`, else the link's DELAY (`stage_delay_knob`, `:1161-1186`) |
| F | `audit_fastfall`, `tighten.py:606-687` | a FASTFALL line's side-tap source | `t_reuse` = earliest fall to the tail + shortest path tail -> source | `t_flush` = latest fall of every stage | `t_reuse - t_flush - g(t_flush)` | none attributed (knob None, `corner_audit.py:926`). NB: a LONGER line makes F worse |
| K, L | `tighten.py:2196-2290` | bd_link_dc only (decoupled links) | | | | |
| B | `tighten.py:2405-2460` | common sources of the RAM clock and payload | `<ram>/CLKARDCLK` | ADDR / DI / WE pins | `t_clk - t_payload - (T_SU[port] + 400)`, T_SU = ADDR 566, DI 737, WE 532 (`:175, 192, 419-424`; `BD_RAM_GUARD_PS=400`) | the `usetup` line of the RAM's bd_mem |
| C | `tighten.py:2464-2551` | | `uco` chain tail | `<ram>/CLKARDCLK` | `best - 2454` (T_CO, `:176`; best = min over sources of early(tail) - early(clk)) | the `uco` line |
| D | `tighten.py:2554-` | | | | reported, never sized ("a screen") | |
| J | `cells/verify/arb_fork.py` | | | | reported (`corner_audit.py:963-967`), not in SIZED_RULES | none |
| R | `research/tools/auto/race_pad.py` | | | | appended to `negative_sized.tsv` by the race check, not by corner_audit (4.4) | the link's DELAY |

Only constraints inside the kernel are sized: `kernel_con(k)` = the row's instance starts with `bridge_i.udut.`
(`corner_audit.py:1392-1394`). Only lines whose macro starts with `BD_SZ_BRIDGE_I_UDUT_` are sized (`:1346-1348`,
`MPFX` from `--prefix`, `:1238`); harness lines are measured and kept.

### 2.4 Which line a constraint depends on (measured)

For every line (sizes macro) with size > 0, one extra audit run with that line's internal arcs -- every arc whose source
and destination are both elements of one of its chains (LUT arcs and element-to-element wires) -- scaled to 0
(`corner_audit.py:1345-1377`, `worker` `:236-249`). `dM[mac][k] = margin_base(k) - margin_zeroed(k)` if > 2 ps;
`inf` if the constraint vanished (`:1371-1376`). Only DROPS count: a constraint that improves when the line is removed
(F, the select leg of E) is not a dependence of that line.

### 2.5 The line delay model

From the corner SDF (`chain_geometry`, `corner_audit.py:971-1033`), per chain `base` (all instances
`<base>.chain.g[i].u`, `RE_LINK`, `:71`):
- `n` = elements from the current entry (a trimmed line starts at its `INIT == 1100` LUT2 element, `:986-1006`);
- `D` = rising-path delay through the chain's own arcs from g[entry]'s input pin to the tail: g[0]'s LUT arc, then per
  element `wire(g[i-1] -> g[i]) + LUT arc(g[i])`, minimum over pins (`:1007-1028`);
- `steps` = the per-element `wire + LUT arc` values.
A macro may own several chains (a pipe's `_SDELAY` covers several stages' `rdly`; a link's `_UACK` every stage's `uack`);
its delay is the max over its chains (`d_of`, `:1317-1318`).

Route-wide constants per corner (`:1309-1315`): `c_lo` = the cheapest element step anywhere on the route; `lut_lo` = the
cheapest chain LUT arc. Mapping chains to macros: `knob_of_base` (`:1139-1162`), `macro(p) = "BD_SZ_" +
re.sub(r"[^A-Za-z0-9]", "_", p).upper()` (`:1168-1169`).

Predicted delay of a line resized `n -> m` (`d_new`, `:1320-1339`):
```
m == n : D
m >  n : D + (m - n) * c_lo                      # pad: priced at the route's cheapest step (more elements, never fewer)
m == 0 : 0
m <  n : max(0, D - (n - m) * c_own)             # CA_SIZERULE: c_own = the line's own MEAN step (D/n if one element)
```
(Without CA_SIZERULE: removal at the dearest step, capped at `lut_lo + (m-1) c_lo`.)

### 2.6 The proposal (per corner)

`slope(mac, k) = max(nominal, dM/D)`, `nominal = 0.90` (GUARD_LO) for rule E, `1.0` otherwise (`:1278, 1379-1382`).
`drop(mac, k, m)` = margin lost on k when mac goes to m: 0 for a pad; `min(slope * (D - d_new(m)), dM)` for a shrink
(`:1384-1390`). `credit(k, mac, n0, m) = gk * (m - n0) * c_lo`, `gk = min(nominal, dM/D)` (nominal when dM = inf)
(`:1412-1419`).

1. **Pad what is short** (`fix_negative`, `:1423-1449, 1467-1468`): constraints with margin < 0, worst first;
   `need = 0 - (margin + gain)`; the line is the row's attributed knob if it is a sized line the constraint depends on,
   else the dependent line with the largest `(slope, dM)` (`pad_target`, `:1401-1410`); `m` grows one element at a
   time until `credit >= need`, at most `n0 + 200`; the gain is credited to every constraint that line is on. No
   candidate: the row is "unfixable".
2. **Greedy shrink** (`:1469-1500`): `budget[k] = margin - 0 + gained[k]`; lines sorted by `D` descending; a padded line
   is skipped; a line on no constraint is kept (or floored under the A'j exception); else `m` goes down from `n` while
   `drop(mac, k, m) <= budget[k]` for every constraint it is on (stops at the first failure), not below `--floor 1`;
   the drops are charged to the budgets.
3. **Verify** (`:1507-1531`, at most `--max-iter 30`): the audits re-run on the corner SDF with every changed line's chain
   arcs scaled by `d_new(m)/D` (`verify`, `:1451-1465`). Each constraint below 0: if a line shortened below its size
   depends on it, the one with the largest drop gets +1; else it is padded by step 1's procedure. `CA_PAD_STALL_PS=10`
   (patch, applied in v17): a constraint whose margin moved < 10 ps since its line was last padded has that pad undone
   and the line excluded for it (`corner_audit_padstall.patch`).
4. **Trim back the raises** (`:1533-1551`): each raised line, largest raise first, bisected between its size before the
   raise (fails) and its current size (verifies) for the smallest size that verifies.

Outputs (`:1564-1674`): `sizes.vh` (every macro of the input file, `` `define MACRO N `` with `// was M` on changes);
`negative_sized.tsv` = every sized kernel constraint with margin < 0 **on the route as built** (not the proposal),
`rule margin key fix(line|unfixable)`; `lines.tsv` (size, proposal, D, D_new, constraints, why); `report.txt` (every
constraint, worst first, with "depends on: MACRO(-dM)"); `verify.txt`.

A route is **CLEAN** under the rule when the merged `negative_sized.tsv` has no rows (`auto_size.sh:741-743`, `nneg`).

### 2.7 What one "element" is worth

There is no fixed per-element delay anywhere in the rule: everything is read per route and corner -- `c_own` (own mean
step), `c_lo` (route's cheapest step), and the chain's measured `D`. In the trim mode (`CA_TRIM=1`) a line's new delay is
priced exactly from its entry pins (`_trim_entries`, `corner_audit.py:1047-1109`; 4.6). Typical numbers from the code's
comments: one element "~150-250 ps" (`race_pad.py:11`), a chain link "124 ps of LUT plus 150 ps of interconnect = 274
ps" on an old route (`tighten.py:198-200`), steps 418 -> 304 ps when a chain was re-placed shorter
(`corner_audit.py:44`).

## 3. The loop (auto_size.sh)

### 3.1 Iteration 0: the start

1. `bdc/auto.py` on the kernel's handshake MLIR, `BDC_AUTO=1 bdc/emit.py ... -o kernel.v`, then
   `est_sizes.py kernel.v K > sizes_est.vh` (`auto_size.sh:886-889`): every `parameter DELAY_<INST> = <d>` of
   `module bdc_<K>` becomes `` `define BD_SZ_BRIDGE_I_UDUT_<INST> d `` (`est_sizes.py:13-18`) -- emit.py's
   "deliberately generous" estimates.
2. `shrink_sizes.py sizes_est.vh 0.3 sizes_0.vh --only '^(?!.*_UMEM[0-9]+_(USETUP|UCO)$)'` (`:881, 891`): every size
   `n` -> `0 if n == 0 else max(1, ceil(0.3 n))` (`shrink_sizes.py:24`), except the RAM setup / clock-to-out lines.
3. `build 0`, `rule 0`. A kernel with no matched delay at all ships route 0 (CLEAN if no negative row) (`:895-907`).
4. `sizes_1.vh` = route 0's merged proposal, as is (`:908`). `pinned.txt` emptied (`:911`).

### 3.2 Phase 1, i = 1 .. MAXIT (= 4)

Per iteration (`:961-1014`): `build i sizes_i.vh` (one nextpnr route, 3.5) -> `rule i` -> race check if the route is
rule-clean (4.4) -> `ratchet.py sizes_i.vh rule/sizes.vh rule/negative_sized.tsv sizes_{i+1}.vh pinned.txt [mode]`
(`:980-981`). Modes: `--nopin` at i = 1 ("a recalibration": follow the proposal, pin nothing, `:976-979`); i >= 2 the
pinning ratchet.

`ratchet.py` (`research/tools/auto/ratchet.py:76-89`), per macro, `p` = proposal, `cur` = current:
```
if p > cur and not NOPIN: pinned.add(mac)
v = max(cur, p) if (mac in pinned or RAISE_ONLY) else p
if p > cur: v += HEADROOM                       # 0 in phase 1, 1 in phase 2
if RAISE_ONLY and mac in OVERSET: v = max(cur, p) + OVER
```
It prints `raised N unfixable M negative K lowered L pinned P` (`:93`); auto_size reads `nr = N`, `neg = K` (the count
of negative rows: per corner, plus race rows), `nl = L` (`:983`).

Decisions after each iteration (`:991-1009`):
- `neg == 0` (CLEAN): `LC = i` (last clean); stop if `nl == 0` (the next proposal lowers nothing) or in phase 2.
- `neg != 0` and `nr == 0`: stop (short, and no line the rule can lengthen: NOT CLEAN, RC 3).
- phase 1 and `i >= MAXIT`: stop if some route was clean (`LC` set); else switch to **phase 2**: `sizes_{i+1}` is
  re-made with `--raise-only --headroom 1` (no lowering from phase 1's last step), `IMAX = MAXIT + 6`
  (`:994-1003`).
- phase 2 and `i >= IMAX`: stop (in the first pass of v17; see 3.4).

### 3.3 Phase 2 (raise-only), i = 5 .. 10

Same iteration, ratchet `--raise-only --headroom 1` (`:975`): every line `max(cur, proposal)`, a raised line +1 more.
Stops at the first clean route, or at it 10. Why 6 routes and not padding: a re-route moves every margin by sd ~0.5 ns
and 95 % of rows short on a finish route were not short on the route before (`:912-915`, `:49-57`).

### 3.4 After the loop: ship, search, late phase

- Clean: `final LC` (full stack + trims, 4.6), result `CLEAN it=LC` (`:1169-1171`).
- Not clean: `AUTO_SHIP_LEAST=1` ships the route `1..i` with the smallest total miss (sum over short constraints of the
  worst corner's deficit), then fewest short constraints, then the later (`least_short`, `:774-793, 1173-1184`).
- **Search phase** (`AUTO_SEARCH=1`, `:1034-1168, 1196`): the event graph of the shipped route
  (`research/tools/eventgraph/search.py --all-sites --buildable-only --wire 1000`) may pick a structural edit (an extra
  latch / deeper link, e.g. `BDC_FORK_OUT_LINK=...`). The new structure is emitted; its NEW lines start at
  estimate x 0.3, existing lines keep the shipped sizes (`:1093-1097`); up to 4 routes, raise-only + headroom 1
  (`:1100-1115`); if none is clean, `AUTO_SEARCH_OVERBUILD=4` more routes with every sized line +3 and `BD_SYMTRIM`
  (`:1125-1156`). Ships the search's clean route only if its full-stack period P is lower (`:1159-1167`).
- **Late overbuild phase** (`AUTO_LATE_AFTER_SEARCH=1`, `:73-88, 1198-1202`): only when the first pass ended NOT CLEAN
  with RC 2 (phase 2 exhausted and the search did not rescue it). The script re-runs itself with `AUTO_RESUME=$O
  AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4`; the resume path calls `late_switch` (`:566-587, 953-956`): every line of the
  last route's sizes with size >= 1 (except the latch-fed race links in `race_lines.txt`) is marked trimmable, and
  `ratchet --raise-only --headroom 1 --overbuild 3` makes the next sizes (each such line `max(cur, p) + 3`); up to 4
  more routes, built with `BD_DEFINES=-DBD_SYMTRIM` (every delay line built of trimmable LUT2 elements, `:228-233`).
  A late route counts clean if the rule finds it clean, or if it has no `R` row and the trim step alone makes it clean
  (`trim_check`, `:547-558, 987-990`); the shipped one is first trimmed back (4.6).

### 3.5 The build, the seeds, the 83 MHz check

`build I SIZES` (`:189-258`): `LANE_NORUN=1 lane2.sh LANE NAME_I K SIZES SEED VEC BDC_AUTO=1 [XENV] [BD_DEFINES=-DBD_SYMTRIM]`
-> `cells/hw/build_bench.sh K` with `NEXTPNR_SEED=SEED BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=SIZES`
(`lane2.sh:31-33`), then `xray_delay.py` for the prjxray SDF (`lane2.sh:38-44`). No full stack on intermediate routes.

Seeds: every iteration is built on the task's seed `S` (1..4) unless `seed_I.txt` names another (`:197`). On failure,
up to `AUTO_SEED_TRIES=3` attempts: `S`, `S + 100`, `S + 200` (`:234-235`), but only for two failures:
- the bench side misses 83 MHz: build_bench.sh prints `TIMING FAILED: <x> MHz < 83 MHz target`
  (`build_bench.sh:415, 521`); with `NEXTPNR_SEED` pinned build_bench makes one attempt (`build_bench.sh:424`);
- `AUTO_PNR_RETRY=1`: nextpnr's "post-placement validity check failed" (`auto_size.sh:243-252`).
Any other failure ends the loop (`BUILD FAILED it=I`, `:963`). The seed used is written to `seed_I.txt`; a later rebuild
of the same sizes on the same seed reproduces the route (checked by SDF md5, `:31-36, 620-628`). Under v17 the 83 MHz
check reads a15's pin-inclusive report; the request predicted about 1 build in 10 misses at its first seed
(`suite13t_s5a_v17_1a.sh`, "PREDICTION").

### 3.6 How many nextpnr runs a kernel takes (measured on the farm's v16 logs)

Counted by me (read-only) from the 248 `(kernel, seed)` loops of `results/suite13t_s5a_v16_*` on `origin/claude/cluster`
(each loop's most complete `auto/log.txt`; routes = distinct `it N` and `search it N` lines, plus seed retries; resume
rebuilds not counted). v17's loop is v16's, so the shape carries over.

- nextpnr runs per loop: **median 11, mean 10.3, range 1-18**. Main-loop routes (it 0 .. last): median 9.
- 219 of 248 loops reached phase 2 (no clean route in it 1-4); 59 ran the late overbuild phase; 100 built search routes
  (median 2).
- Which route shipped: search structure 91, phase 2 79, late overbuild 39, phase 1 25, it 0 (nothing to size) 4,
  BUILD FAILED 2, no result 8. 238 ended CLEAN, 0 NOT CLEAN.
- Seed retries (bench clock / placer defect): 74, in 55 loops.
- Not nextpnr runs but post-route work per loop: 2 corner_audit runs per route (each = 1 base audit + one sensitivity
  audit per line + verify runs), the race check on clean routes, and in `final()` the trim steps (each a CA_TRIM rule run
  at 2 corners) and 1-4 full stacks.

## 4. The surrounding steps

Summary first; details below.

| step | changes | reads | when | post-route timing? |
|---|---|---|---|---|
| start (est_sizes + shrink_sizes) | sizes_0 = ceil(0.3 x emit.py estimate) | emitted kernel.v | once, it 0 (and for a search structure's new lines) | no |
| merge_rules | per-line max of the two corners' proposals | the two rule dirs | every rule run | (consumes it) |
| ratchet | next sizes from current + proposal + pins | sizes, proposal, negatives, pinned.txt | every iteration | no (pure function) |
| race check / race_pad | raises a latch-fed steer's link DELAY, adds R rows (route not clean) | routed JSON, four-corner arcs | rule-clean routes; every late route | yes |
| overbuild (late_switch) | +3 elements on every line >= 1 (not race links), BD_SYMTRIM build | sizes, race_lines.txt | once, at the late switch | no |
| trim_check | decides "clean after trims" for a late route | the route, the rule in trim mode | late routes the rule finds short | yes |
| trim-back | gives the +3 back: trims to max(rule need, size - 3) | shipped route | final(), overbuilt route only | yes |
| trim (cycle scope) | shortens critical-cycle lines by LUT INIT, no re-route | shipped route, rule (CA_TRIM), full-stack P | final(), every shipped route | yes, and the full stack per round |
| least_short | which route ships when none is clean | neg_I.txt | end of a NOT CLEAN loop | (consumes it) |
| search phase | the circuit's structure (not sizes) | event graph of the shipped route | after the loop | yes (event graph) |

### 4.1 Start sizes: `est_sizes.py`, `shrink_sizes.py`
Covered in 3.1. No timing. `shrink_sizes.py` (`research/tools/shrink_sizes.py:13-23`): `k = 0 if n == 0 else max(1,
ceil(f*n - 1e-9))` on the macros matching `--only`.

### 4.2 Ratchet (`research/tools/auto/ratchet.py`)
Covered in 3.2 / 3.3. Inputs: CUR.vh, PROP.vh (merged proposal, race pads included), NEG.tsv (for the counts), the pinned
set (file, rewritten). `--near`, `--overbuild` modes: 4.3 / not used. A pinned line is "ever asked to lengthen"; it then
never goes below `max(cur, prop)` (`ratchet.py:2-11, 78-80`).

### 4.3 Overbuild (late phase only in v17)
`late_switch I RULE NEG` (`auto_size.sh:566-587`): writes `trimmable_I.txt` = every macro of `sizes_I.vh` with size >= 1
not in `race_lines.txt` (`:574-581`), then `ratchet.py ... --raise-only --headroom 1 --overbuild 3 trimmable_I.txt`
(`:582-583`): those lines get `max(cur, prop) + 3` (`ratchet.py:83-84`). Markers `overbuild_from.txt`,
`symtrim_from.txt`, `overbuild_to.txt`; the routes from the switch on are built with `BD_DEFINES=-DBD_SYMTRIM`
(`auto_size.sh:228-233`), which makes even symmetric lines trimmable LUT2 chains (INIT 1010, `trim_lines.py:29-32`).
`AUTO_OVERBUILD` without `_LATE` (overbuild at the phase-2 switch, `overbuild_args`, `:559-565`) is NOT what v17 runs:
`AUTO_LATE_AFTER_SEARCH=1` parks both knobs for the first pass (`:81-88`) and `overbuild_args` returns nothing in late
mode (`:562`). The search phase's own overbuild (`AUTO_SEARCH_OVERBUILD=4`) reuses `late_switch` on the search's last
route (`:1125-1131`). Why +3 then trim: a re-route moves margins by sd ~0.5 ns; lines built longer cover that, and the
trim cuts each back to what the route it landed on needs, by bits (`ratchet.py:43-48`).

### 4.4 Race check and race pad (`AUTO_RACE_Z=4.5`, `AUTO_RACE_KAPPA=0.13`, `AUTO_RACE_KEEP=1`)
`race_check I` (`auto_size.sh:588-619`), run on a route the rule finds clean, and on every late-phase route
(`:969-970`; search routes when clean, `:1104`):
1. `xray_delay.py --routed --sdf --arcs arcs.tsv` (four corners per arc, `:594-595`).
2. `research/tools/race_find.py routed.json arcs.tsv specs 20000` (`:596`): every **latch-fed steer race**: a steer LUT
   `*.ucond_brN.u$LUT6|5` whose condition pin is driven by a link latch `L.lat.odd.u/O6` and whose request pin comes from
   a join `*_j.*` that reads `L.rdly.chain.g[last].u/O6` (`race_find.py:36-60`). Both paths start at `L.ctl.u.u/O6`:
   S (must be first) = ctl -> latch enable -> latch O6 -> steer condition pin -> steer output; F = ctl -> rdly g[0] ..
   g[last] -> join -> steer request pin -> steer output (`race_find.py:1-12, 66-104`). Each race is priced by
   `race_mc.py` (Monte Carlo of the judge's draw model, 20 000 points: per-arc base `FAST_MIN + b (SLOW_MAX - FAST_MIN)`,
   chain band and rest band independent U[0.20, 0.31]; each wire x the mean of per-pip factors `1 + 0.126 N(0,1)`, each
   cell arc x its own factor, x a 10x10-slice region factor `1 + 0.02 N(0,1)`; `race_mc.py:17-28`).
3. `race_kappa.py arcs.tsv specs 0.13` (`:601-606`): `kappa = min over {fast, slow} (F_c - S_c)/(F_c + S_c)`, F at its
   arcs' corner minima, S at their maxima; elements to add `ceil((S_c (1+T)/(1-T) - F_c) / e_c)`, e_c the median
   element (chain LUT + element-to-element wire) at that corner minimum (`race_kappa.py:1-30`).
4. `race_pad.py race_I.txt 4.5 sizes_I.vh rule/sizes.vh rule/negative_sized.tsv --kappa racek_I.txt 0.13` (`:609`): a race
   with `mean/sd < 4.5`: the link's DELAY macro `BD_SZ_BRIDGE_I_UDUT_<LINK>` -> `max(prop, cur + 1)`; kappa < 0.13:
   `max(prop, cur + max(1, estimate))`; each such race appends an `R` row to `negative_sized.tsv` (margin `mean -
   round(4.5 sd)`, or `-max(1, short)`), so the route is NOT clean and the ratchet pins the raise
   (`race_pad.py:53-101`). Raised lines go to `race_padded.txt` (never trimmed, `auto_size.sh:520-523`); with
   `AUTO_RACE_KEEP=1` every race link found goes to `race_lines.txt` (never trimmed shorter, never overbuilt,
   `:528-533, 574-581, 612-616`).

### 4.5 trim_check (late phase)
`trim_check I` (`auto_size.sh:547-558`): runs the trim step (4.6, whole route, not cycle-scoped) on a late route the rule
finds short; if the rule finds 0 short constraints after the trims, the route counts as clean (`:987-990`); the bits are
put back untrimmed and the trims kept in `trim_I.txt` for `final()` to re-apply. A route with an `R` row is never made
clean this way (`:988`).

### 4.6 The trim (by LUT INIT, no re-place, no re-route) and the trim-back
**Mechanism** (`research/tools/auto/trim_lines.py:1-19, 151-228`): a bd_delay / bd_delay_gated line is g[0] = LUT1, g[k>=1]
= LUT2(s[k], side) with side = the line's input (FASTFALL AND, INIT `1000`; FASTRISE OR, `1110`; BD_SYMTRIM `1010`).
Setting one element's INIT to `1100` (O = I1 = the side input) makes it the entry: the line is then `N - i` elements,
same edge behaviour. Elements before it stay placed and routed but drive nothing that matters. Any line of N >= 2
LUT2 elements can be shortened to 1..N; lengthening needs a new route. The FASM's LUT INIT is recomputed per touched
site (`fasm_audit.expected_lut_bits`, `:197-224`), the bitstream rebuilt (`mkbit`, `auto_size.sh:259-266`). The rule
then reads the trimmed route by itself: same SDF, the routed JSON's new INIT turns the cut pin's arc into a false arc
(2.2), and `chain_geometry` starts the line at its `1100` element (`corner_audit.py:986-996`).

**The trim step** `trim_route I` (`auto_size.sh:389-546`), up to `AUTO_TRIM_MAX=6` steps (+2 check-only passes):
1. `rule_memo` with `CA_TRIM=1` (the rule's trim mode: only lines whose every chain is a trimmable LUT2 line move; each
   priced exactly at its new entry k = N - m: `d_new = a[k] + D[k] - a[e]`, a[k] the wire from the side-net driver R
   into g[k]'s pin, D[k] that pin's LUT arc + the chain after it; a pad may go up to N and no further; verify re-times
   with the entry moved, not with scaled arcs; `corner_audit.py:94-102, 1047-1109, 1320-1328, 1452-1462`).
2. Step k's short set vs step k-1's: if a NEW constraint is short or the total miss grew, the step is reverted; once per
   step, a partial retry keeps the trims of lines the newly short rows do not depend on (`:421-463`).
3. Otherwise apply every line the trim-mode proposal moves (`:473-480`), filtered by `TRIM_ALLOW` (cycle scope),
   `TRIM_FLOOR` (trim-back), `race_padded.txt` and `race_lines.txt` (`:499-533`); `trim_lines.py --partial`; `mkbit`;
   record `MACRO=LEN` in `trim_I.txt` (`:535-542`).

**In final()** (`auto_size.sh:620-740`), with `AUTO_TRIM=1`:
1. the untrimmed route's full stack first (P0), and its critical cycle (`cycdecomp.py`) (`:632-638`);
2. **trim-back**, only for an overbuilt (late / search-overbuild) route not already trimmed by trim_check: `TRIM_ALLOW` =
   the lines overbuilt at the switch, `TRIM_FLOOR` = `max(1, size - 3)` per line; trim step; full stack; cycle
   (`:648-678`). "So the extra elements buy a clean route and nothing else" (`:639-644`);
3. **cycle scope** (`AUTO_TRIM_SCOPE=cycle`, `:679-731`): `TRIM_ALLOW` = `cycle_macros.py` of the critical cycle: for each
   instance on the cycle, `BD_SZ_BRIDGE_I_UDUT_<X>`, `_UACK`, `_SDELAY` if defined, and with `AUTO_TRIM_PORTS=1` a memory
   port's own trimmable lines (`research/tools/auto/cycle_macros.py:30-48`). Trim step; full stack; if P did not drop,
   the round is reverted; else the new cycle's new lines are added; up to `AUTO_TRIM_ROUNDS=3` rounds (`:701-731`);
4. the final full stack on the route as trimmed (`:736-739`).
Every trim step needs post-route timing (the rule in trim mode, at both corners); every round needs the full stack's
event-graph period P.

### 4.7 Ship the least short (`AUTO_SHIP_LEAST=1`)
`least_short` (`auto_size.sh:774-793`): over routes 1..last, key `(total miss, number of short constraints, -i)`, where a
short constraint's miss is its worst corner's deficit. Consumes `neg_I.txt` only.

### 4.8 Listed tools that the v17 flow does not run
- `research/tools/pad_sizes.py` (pad-only file from tighten logs), `sizes_max.py` (per-cell max of several routes'
  proposals), `sizerule_floor.py` (writes the floor file `CA_SIZERULE_FLOOR` reads; unset in v17): not called by
  auto_size.sh, suite_one.sh, lane2.sh or build_bench.sh (grep).
- `research/tools/auto/trim_plan.py`: only with `AUTO_TRIM_PLAN=1` (`auto_size.sh:481-482`); v17 uses the rule's trim
  mode (`ca`). It prices a trim from report.txt's dependences: `delta * min(1, s/L)` per constraint (`trim_plan.py:13-20`).
- `trim_shrink.sh` (how far a trimmed route sits from the first failing trim: every line K more elements shorter, drawn
  on the same points), `trim_farm.sh` (`AUTO_TRIM_ONLY=1` on a farm route: a paired trim A/B), `trim_table.py` (its
  table), `overbuild_farm.sh` (re-runs a farm loop's finish phase with `AUTO_OVERBUILD=H`): research harnesses.
- `ca_fast_check.py`: checks CA_FAST=1 gives byte-identical audit outputs to the old path.
- `race_find.py` / `race_mc.py` / `race_kappa.py`: called by race_check (4.4).

## 5. The judge after sizing (suite_one.sh)

(From a subagent's read of the judge, spot-checked by me at `bench_gate_m50.sh:29-56` and `suite_one.sh:166-173,
266-273`.) `research/tools/suite/suite_one.sh` after `auto_size.sh` (`:135`):

**The static rule is not a gate** (`suite_one.sh:6-7`: "The static rule is a tool here, not a gate ... a NOT CLEAN loop
still goes to the draws"). The rule's state only appears as `rule=clean|not-clean|not-clean-unfixable` (`:138-140`).

**The route judged**: the one `result.txt` names (`CLEAN it=X`, or `shipped it=X` for a NOT CLEAN loop, `:136-150`),
as trimmed by `final()`; its full-stack line `it_X.txt` gives P, the bits verdict and ffmux (`:151-154`).

**Expected values** come from the kernel's C at run time, never from a run (`:10`): `oracle.sh` compiles the kernel's
C (`gcc -O1 -fwrapv`), `kernel_oracle.sh` for the six original kernels, `oracle_mem.sh` for memory kernels (arrays after
each call, `GATE_MEMEXP`) (`:23-38, 90-127`). `SUITE_NRUNS_NONDEGEN=1` raises the transaction count of a memory kernel
whose arrays after NR calls equal the fill (up to 5, `:96-119`).

**Gate 1, the bits** (`:168`): `fasm_equiv.py` must say `VERDICT: EQUIVALENT` (nextpnr's routed JSON against the netlist
decoded from the bitstream: cells, config, per-pin connectivity, every LUT's function after pin permutation, per-net pips)
and `ffmux_scan.py` must say ffmux-clean; else `status=NOT-A-BOARD-ROUTE`.

**Gate 2, the draws** (`:266-273`): 4 draws at points `K = 10000 + 100 S + j`, j = 1..4, each
`research/tools/corner/bench_gate_m50.sh` (`DRAW_MODEL=m50`). **PASS = bits EQUIVALENT + ffmux-clean + 4 / 4 draws PASS**;
nothing else is gated.

One m50 draw (`bench_gate_m50.sh:29-56`):
- the rest band `XR` uniform within a stratum (quarter) of [0.20, 0.31]; strata are a Latin hypercube over the 4 draws,
  seeded by `crc32("<K>_bench_gen/<100+S>")` (per kernel and seed, not per route);
- the **chains** at `XC = max(0, XR + U(-0.02, 0.02))` (not independent of XR; the rule's corners are more pessimistic:
  chains 0.20 against the rest at 0.31);
- CARRY4 / F7F8 at item 36's point carried to XR, +-0.025; RAMB18 from a stratum of [0.25, 0.35] and FF from [0.30,
  0.52], carried to XR at their own rho (the rule prices FF at 1.0, so the judge tests faster FFs than the rule assumes);
- every arc `fast_min + band (slow_max - fast_min)` from the prjxray SDF (`xray_delay.py`); chain cells' IOPATH arcs and
  the wires into them at XC; scatter: each wire x the mean of per-pip factors `1 + 0.126 N(0,1)`, each cell arc x
  `1 + 0.126 N(0,1)`, each 10x10-slice region x `1 + 0.02 N(0,1)` (`GLS_SCATTER*`, `:53-55`);
- simulated: the whole bitstream (bench + kernel) decoded by `fasm2net.py`, `gen.py`, iverilog with per-pin transport
  delays and the fid metastability / runt model, the behavioural PS7 running the board's batch sequence at FCLK0 = 12000
  ps (83.3 MHz) (`bench_gate.sh:68-80`, `build_ps.sh`).
- A draw fails unless every batch has: its BENCHRES line, `odata == expected` (or 0 for void with arrays right), every
  call completed within 1.2 ms per batch (no hang), the repeated runs agree, no x/z in its signature, no memory
  mismatch / fill failure; and no `RAMB18` timing / x-clock event in the run (`bench_gate.sh:82-183`). A tool abort
  (fasm2net refusal of an unsupported primitive, a band instance missing from the SDF, ...) gives no PASS.
- Runts (pulses < 150 / 500 / 1000 ps on kernel LUT outputs) are reported only (`GATE_RUNTS` unset = 1).

**Metrics, not gates**: P (event-graph period of the shipped route: fixed bands chains 0.21, rest 0.288, CARRY4 / F7F8 /
FF / RAMB at 1, no scatter, on the period vector; `lane2_run.sh`, `research/tools/eventgraph/eventgraph.py`), `P_untrimmed`,
call latency from the draws (`lat_call_med_ns`, `lat_call_sum_ns`), `P_slowmax` / `P_meas` (`SUITE_CORNERS`), LUT count,
`caphold.py` on the rule's corner SDFs (capture-latch hold bound, report only; the v17 request, last block). The race and
kappa checks are loop-internal (they decide `rule=` and which route ships, not PASS). No formal tool runs after the loop.

**Before the judge, a build gate**: the bench clock `fclk0_bufg` must reach 83 MHz on nextpnr's report
(`build_bench.sh:415, 490-527`); a route that misses it is not built at all (3.5); 3 misses = `BUILD-FAILED`.

**What a nextpnr-side sizer must still satisfy** (the judge stays; PROGRAM 2026-12-03: "your judge stays the check after
nextpnr ... adopt it as a flow version by an A/B (P, call latency, compile time, PASS)"):
- 4 / 4 m50 draws of the bits-decoded GLS: right results, right arrays, no hang, no x, no RAM timing event;
- routed JSON, FASM and bitstream that agree (`fasm_equiv` EQUIVALENT): any post-route length change must land in all
  three (as `trim_lines.py` + `mkbit` do), and only primitives `fasm2net.py` models (no LATCH, CLKINV, async SR,
  LUTRAM/SRL, other DSP/BRAM modes);
- nextpnr's SDF must stay a valid template for `xray_delay.py` (same instance names and arc lists, every routed pip
  resolvable in prjxray-db);
- the 83 MHz bench clock on the pin-inclusive report, and the `Max frequency for clock 'fclk0_bufg':` line format;
- the names: `bridge_i.udut.` hierarchy, `.chain.g[k].u` chain cells with placed BELs, `bridge_i.bench_busy`,
  `bridge_i.mem_busy`, the `*_req` channel nets, `ucap` / `udone` / `ucapen` (caphold);
- determinism for a pinned seed (resumes rebuild a route and compare the SDF md5, `auto_size.sh:620-628, 850-855`).

## 6. What constrains doing this inside nextpnr

**The delay model is not nextpnr's.** The rule, the race check and the judge all read `xray_delay.py`'s prjxray SDF: per
routed net an RC tree from prjxray-db (pip / wire / site-pin R, C and four-corner intrinsics), Elmore delays with fanout
loading, prjxray cell arcs, LUT route-throughs and site pips priced by the routing-BEL tables (`xray_delay.py:1-80`);
each arc carries FAST_MIN and SLOW_MAX and the rule interpolates per class band (2.1). nextpnr's own `getPipDelay`
(one SLOW_MAX number per pip, a Manhattan length guess, no loading, flat route-throughs) is what xray_delay was written
to replace (`xray_delay.py:10-15`). A nextpnr-side sizer that is to agree with the judge needs that model (or a measured
equivalence to it), at two band corners, with chain elements at their own band (0.20) separate from the rest.

**The rule is many structural checks, keyed on library instance names.** Everything is found by name patterns the frozen
cell library commits to: request sites `<cell>.uor` (`tighten.py:985-1019`); chain elements `<base>.chain.g[i].u`
(`tighten.py:295`); link controllers `<link>.ctl.u.u` / `.ctl.ub` and latches `<link>.lat.(pair[k]|odd).u$LUT5|6`
(`tighten.py:1025-1026`); ack lines `.uack`, request lines `.rdly`, operator lines `.udly`, memory lines
`<inst>_uport.umemK.(usetup|uco)` (`corner_audit.py:1139-1162`); pipe stages `.many.stage[i].u`; C-tree nodes
`\.g[234]\.u\.u/O[56]$` (`skew.py:224`); steers / muxes from `u`+`uack` and `uj0`+`uj1` siblings with their
`X_ORIG_PORT_A<k>` logical pins (`select_consumers`, `tighten.py:1569-1640`); latch-fed races from `ucond_brN` and
`*_j.*` joins (`race_find.py:36-60`); the bench's flip-flops by their BUFG-driven clock (`corner_audit.py:649-656`). The
sizes macro of a chain is `knob_of_base` + `macro()` of its instance path (`corner_audit.py:1139-1169`). nextpnr sees the
same flattened names (they are its cell names), so these patterns work on its netlist, but the port has to carry every
rule, not one formula: A / A' / A'm / A'j, E (with the AND-join and steer-self options), H, I, F, B, C, plus the R race
rows, each with its own launch, walk and guard (2.3).

**Storage, not cycles, cuts the graph.** Every C-element and latch is a LUT whose output feeds its own input; the walks
stop at (or count crossings of) those nodes, and the false arcs from each LUT's INIT must be cut first, through the
packer's `X_ORIG_PORT_A<k>` pin permutation (2.2). Without the INIT pruning a shared LUT6_2 site shows paths that cannot
exist (`tighten.py:1475-1508`); with a wrong permutation a latch's feedback disappears and the walk runs through storage
(the ABORT, `tighten.py:1760-1770`).

**A length change is a netlist change, unless built long and trimmed.** A line of N elements is N LUT cells; a size is a
Verilog parameter set before synthesis (section 1). After routing only SHORTENING is possible without new cells: a line of
LUT2 elements with a side input is re-entered at g[N-m] by an INIT edit (`trim_lines.py`; `1100` = pass the side input),
priced at the side net's wire into the new entry plus the chain after it, which can be less than the chain alone (the
entry skips the anchor and g[0]: `corner_audit.py:1052-1055`). Lengthening needs new placed and routed cells. Symmetric
LUT1 lines cannot be trimmed unless built with `BD_SYMTRIM` (`trim_lines.py:10-11, 29-32`). A size of 0 is no chain at all
("bd_delay #(.N(0)) is a bare wire", `tighten.py:988-990`): nothing to trim or grow in place. A different DELAY is
also a different yosys parameterised module and moves yosys's global auto-name counter, so harness cells get new
`$abc$...` names too (`build_bench.sh:318-324`; `BD_AUTONAME=1` exists for that, off in v17). Inside nextpnr the
choices are: create / delete chain LUT cells and nets (keeping the `<base>.chain.g[i].u` names, contiguous i, g[0] a LUT1,
and the INIT of the line's kind), or build long and pick the entry by INIT (trimmable kinds only).

**Macro granularity.** One macro sets every chain that maps to it (all internal stages of a pipe share `_SDELAY`; all
stages share `_UACK`); the RTL builds them at one length (1.2). A per-chain length chosen in nextpnr would not be
expressible as a sizes file, which the flow's rebuilds, resumes and board specs read.

**Element count bounds.** `--floor 1`: a sized line is never removed; 0 stays 0 (`corner_audit.py:52, 1491`;
`shrink_sizes.py:24`). One pad step grows a line by at most 200 elements (`corner_audit.py:1438`); a trim moves a line
within 1..N placed elements (`trim_lines.py:168-170`); verify iterates at most 30 times (`:1231`). Only kernel lines
(`BD_SZ_BRIDGE_I_UDUT_*`) and kernel constraints (`bridge_i.udut.*`) are sized; the harness's lines are measured and kept
(`corner_audit.py:1346-1347, 1392-1394`). The RAM lines (`_UMEMk_USETUP`, `_UCO`) are not scaled at the start
(`auto_size.sh:874-881`).

**Not every constraint improves with a longer line.** Rule F (a FASTFALL line must flush before its input can rise again)
gets worse as the line grows; rule I counts a request line twice (rise and fall) on the closing side; a line can sit on
both legs of a rule E race, where padding moves nothing (the reason for `CA_PAD_STALL_PS`, `corner_audit_padstall.patch`);
the dependence pass records only margins that DROP when a line is zeroed (2.4), and only the verify pass (full re-time
with the predicted delays) sees the rest. Hold-side rows: H (ack released only after every latch bit has closed), I (the
stage closes only after its data arrived), C's `2 x best >= T_HOLD` bound (`tighten.py:2534-2551`), and caphold (report
only).

**One route is a sample, and the margins move with placement.** The loop exists because sizes belong to one route and
the route built from them is another: a re-route moves every margin by sd ~0.5 ns with no line changed, and 95 % of the
rows short on a finish route were not short on the route before (`auto_size.sh:19-26, 49-57`); a 24-element line
re-placed as 8 elements got 27 % cheaper per element (`auto_size.sh:19-21`). The pricing (`c_own` for a shrink, the
route's cheapest step `c_lo` for a pad) and the final verdict are both measured on the route as built: the flow ships
only a route the rule finds clean AS BUILT (`negative_sized.tsv` of that route), with the race check passed. A sizer
inside nextpnr that sizes before or during routing still has to re-time the final route with the same rule.

**Things that come from the board harness.**
- The 83 MHz bench clock (`fclk0_bufg`) is a build gate on the PS-clocked bench, not on the kernel; a route that misses it
  is rebuilt on another seed (3.5).
- `CA_BENCHCAP`: the kernel's last operator is checked against the bench's 2-flop synchroniser capture, `19000 ps` after
  the request's entry into the bench clock domain (2 x 10 ns at FCLK0 100 MHz, less 1 ns) (`corner_audit.py:140-151`).
- Rules B / C use prjxray's BRAM constants (T_SU 566 / 737 / 532 ps, T_CO 2454 ps, `tighten.py:175-181`) plus
  `BD_RAM_GUARD_PS=400` on setup.
- Constraints on harness cells (`upipe`, `uspin`, everything outside `bridge_i.udut.`) are reported and not sized.

**Determinism.** The proposal's greedy order among lines of equal delay follows Python set iteration over pin names, so
the flow pins `PYTHONHASHSEED=1` (`auto_size.sh:136-137`); `sized_lines` comes from a dict built in `find_chains` order.
A port must pick a fixed tie-break (e.g. macro name) and will differ from the Python on ties. A route is reproduced from
(sizes, seed, structure) and checked by the nextpnr SDF's md5 (`auto_size.sh:31-36`).

**What the rest of the flow reads from a sizing result.** `sizes_I.vh` (`` `define BD_SZ_... N ``, one per line) for every
route; `rule_I.vh` and `neg_I.txt` (the proposal and the as-built negatives, for resume and least-short);
`trim_I.txt` (`MACRO=LEN`) for a trimmed route; `race_lines.txt` / `race_padded.txt`; `pinned.txt`. The search phase
and the board specs rebuild routes from these files.
