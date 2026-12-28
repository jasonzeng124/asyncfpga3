# Dynamatic's WRAP38_PORTB host (image_resize x2 s1-s4) on the generator (helper gen_dyn, 2026-12-22 06:4x-07:3x UTC)

**Result: no generator change is needed.** Stage 6's generator (gen_s6.patch, unchanged) accepts Dynamatic's
image_resize x2 routes s1-s4 (dynedge38_v22pb tasks 1-4, the only Dynamatic routes census.tsv still refused), and is
byte-identical to vvp on them wherever compared below. census_dyn.py adds a with_gen_dyn column to census.tsv:
**Dynamatic 175 OK, 0 refused** (ours 175 OK, unchanged).

**Why the census refused them.** stage4/scripts/census.py predicted "host38.py WRAP38_PORTB host (sha not the pinned
dynsil_ps7.v)". That prediction was wrong. WRAP38_PORTB=1 changes:
- wrap38.py: loads on port A, stores on port B in bd_mem2p's TDP x18 configuration, with ENBWREN tied to 1 and WEBWE
  gating the write;
- host38.py's dynsil_ps7_rtl.v: the zero-delay RAM of build38.sh's RTL check.

It does not change dynsil_ps7.v, the GLS host. On all four rebuilt routes that file has the pinned sha256 7ff8d4dd...
The RAMB18 cells are PORTB = 1, the configuration stage 5 modelled and stage 6 made the default. dyn38_mem.v's skeleton
is the pinned one (memmap38.py is unchanged).

## Routes (rebuilt here; nextpnr 6e5d224472232d5d, the Dynamatic image's: $HOME/dev2/lib/fpgatoolchain, toolchain.sh ok)
How they were built: build38.sh + gls38.sh at 589f52e759 + gen_sim, WRAP38_PORTB=1, from $SHARED/dyn38/front_v22/image_resize
(manifest research/data/dynsame/front_v22_manifest.sha256 OK). The GLS is unchanged for this kernel since dynedge38_v22pb's
2000a9c9c1: cells/gls differs there only in the DSP48E1 model, and image_resize has no DSP.

**The route check (checks/route_check.txt).** The farm kept the bitstream's md5 (route.txt "bit 54aaba44"), but that
number cannot be reproduced: xc7frames2bit writes the frames file's path and the date / time into the .bit header. So
two rebuilds of one route differ in their .bit md5, and a farm md5 is never matched. The check used instead is:
- route.txt without its bit field: identical to the farm's;
- edge38.sh's sta.txt, byte-identical. It is dyn_sta.py on nextpnr's SDF and on the prjxray xray.sdf at four bands, with
  the critical path listed cell by cell;
- gls provenance's netlist (EQUIVALENT), memories (placements) and annotate (ANNOTATE_DONE, 0 SDF warnings) lines,
  identical.

All four routes pass.

## Checks against vvp (scripts/: run_vvp.sh = sweep38.sh's `one`; run_gen.sh = the same plusargs on the binary)
- **Every farm sweep row replayed (checks/rows_s{1..4}.tsv):** 26 / 26, 26 / 26, 22 / 22 and 34 / 34 rows SAME (columns
  1-12: verdict, calls, right, wrong_result, wrong_cycles, hang, echo_bad, collision, wrong_array, ran), META 0-2.
- **Fresh vvp, byte for byte (checks/vvp_cmp.txt):** run.log, judge38 output and every memory dump identical at 5
  periods:
  - s1 6315 m0 PASS, 6290 m0 FAIL (call 0 HANG), 6315 m2 PASS;
  - s2 6355 m0 PASS, 6330 m0 FAIL (wrong_array = 2: the dumps are identical and differ from the PASS dumps).

  vvp takes 50-107 s a run; the generator takes 0.4-1.9 s.
- **Whole-run net traces (checks/traces.txt):** every depth-1 net of tb_ps.dut, iverilog + suite/zz_dump2.v against
  gensim -trace, compared with cmp_trace.py.
  - s1 6290 m0, 0-11.07 us: 16771 nets, 4311680 changes, IDENTICAL;
  - s2 6330 m0, 0-18.53 us: 11730441 changes, IDENTICAL.

  Port B is active in these windows. On s2 each RAM's WEBWE0 rises 900 times (one store per element of a[900]),
  CLKBWRCLK changes 11712 times and DIBDI 92365 times.
- **suite/dyn/dg_task.sh on s1 (checks/dg_task_image_resize_s1.txt):** SAME. The rebuild passes the route check, and
  edge38.sh run with the binary replays the farm's search: the same 26 rows, edge.txt and flip.judge. Fresh vvp at
  EDGE / FIRST_FAIL is identical, and a 3 us trace window is IDENTICAL (1862566 changes). That run was at 9d7d27561b,
  under the first numbering (route 133). checks/dg_task_image_resize_s1_a96.txt repeats it with the delivered dg_task.sh
  at 28e87d405c (gen_s6 + gen_dyn_wide), as part a task 96: SAME, with the same counts.

## Negative controls (checks/negctl.txt), image_resize s1 at 6315 ps META 0, where the clean binary equals vvp
- **pb_nowrite** (stage6/scripts/ncrun.sh's defect: the port B write dropped in rt_ext.c): judge38 DIFF (wrong_array = 2)
  and dumps DIFF. **The run log stays the same 12 lines**, because the results go to memory. On this kernel only the
  judge and the dumps see a store defect: a log-only compare would pass it.
- **Netlist edit** (TSU_DIB 737 -> 20000 ps on both RAMB18; vvp recompiled as gls38.sh compiles; the generator built
  from the edited netlist, same structure hash): vvp FAILs (wrong_array = 2) with 3600 "RAMB18 SETUP VIOLATION ... DIB"
  lines. The generator is byte-identical to vvp there (log 3612 lines, judge, dumps), and differs from the unedited run.

## Not shown
- META > 2; another WRAP38_PORTB kernel: image_resize is the only kernel any request built with WRAP38_PORTB=1.
- Port A / port B collisions on a route: judge38's collision column is 0 on every row, and stage 5's port-A-side
  collision check is blind on even wakes (stage 5 README). Collisions are exercised only by the primitive harness
  (ramb18b).
- s3 and s4 were not compared with a fresh vvp or a trace: their evidence is the 56 sweep rows only.
- Nothing here bears on silicon.
