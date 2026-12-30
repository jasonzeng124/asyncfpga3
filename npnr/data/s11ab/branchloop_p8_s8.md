# synth11 gate 4 finding: branchloop p8 seed 8, unresolved abc9-only tool failure

The abc9 arm failed place and route at iteration 0. The matched base arm passed. This is a class **c** finding under
`research/data/synth11/PREDICTION.md` gate 4, not a measured timing regression. It also fails gate 5: no bitstream
comparison, annotation, kernel-window measurement or simulation controls on the failed row. Keep both rows. No rerun,
substitution or adoption. The arm difference does not establish a cause.

| Row 446 | Result | Sign-off window (ps) | Measured-band window (ps) |
|---|---|---:|---:|
| `base_r446` | PASS, CLEAN, EQUIVALENT, both annotations DONE/0, both controls OK | 9477743 | 4863178 |
| `abc9_r446` | BUILD-FAILED, NOT-CLEAN, `classes=a:0,b:0,c:2` | not run | not run |

## Exact inputs and provenance

- Request `np_np_s11d`, outer task **16**, `claude/npnr` commit `8d9a47af7506d994cfa27cad57cd01dca3b62194`.
  `npnr/data/s11ab/pack_s11d.tsv`: `16 abc9 446 branchloop p8 8 2400` and `16 base 446 branchloop p8 8 2400`.
  `seed58.patch` adds `446 branchloop 8 p8 2 492c9ee8` to `research/data/v34/tasks_v34.txt`.
- Research commit `7c175acc38159ec798f165e134e1529e29ce4038`, set `f`, fixture
  `cloud/fixtures/frontend_p8/branchloop/comp/handshake_transformed.mlir`, SHA-256
  `d5f514db1eb6e3ca95bbbf4ca5fce4e309b6ad3230cd048fc06020b35750b332`. Emitted `kernel.v` MD5 prefix `492c9ee8`.
  Vector `kernels/branchloop/vec.hex`, Git blob `dc69f79f045cd96acfbee037df8a1e751f99bdf2`.
- The request applied `research/data/synth11/synth_arm.patch`, then `sdf_unescape_all`, `kwin_start`,
  `lane2_synth_json`, `runt_busy_flop`, `dsp_noload_arc`, `rmon_noesc`, `annot_noload_arc`, `seed58`, and pinned m14.
  The resulting **task-local** commit was `e317579cdcbfba70bfd14e43f840ed0d3d320ddb` (not a published ref).
  Rule `a95eb1adeb50`, flow `fd1dc5bbbb94`, both clean. Toolchain `m14`, nextpnr SHA-256 prefix `aea5366f9f929858`;
  `npnr/patches/m14/npnr-async-timing.patch` SHA-256 `b791107fa268ce0a8f12b698e11cdf5bb98d376ee1e9e4f10082c39b43b28419`.

## Command path (from the pinned scripts, not a new run)

The farm entry is `TASK=16 bash npnr/cluster/requests/np_s11d.sh` in the runner environment. It sources
`np_s11c.sh`; lines 251–253 of that file dispatch the row from its patched worktree. With the script's per-row
paths and its default compile slots, the failed row's invocation is:

```sh
setsid env -u BD_SYNTH_ARM BD_SYNTH_ARM=abc9 RUNS="$RO/runs" OUT="$RO/out" SHARED="$SB/abc9" \
  TASK=1 ROWS=446 RQ=np_s11d_abc9 JOBS=2 TMPDIR="$TD" GATE_ANNOTATE=1 COMPILE_SLOTS=3 \
  PYTHONDONTWRITEBYTECODE=1 bash research/data/v34/v34_build.sh
```

`RO=$RUNS/s11/abc9_r446` and `SB=$SHARED/npnr/s11/s11a/e317579cdcbf` use the outer task paths; `TD` is the row's
private temporary directory. Base uses `base` instead of `abc9` in the paths and request suffix, with `BD_SYNTH_ARM`
unset. The pinned v34 body supplies the full environment, including `PNR_TIMEOUT=21600`, and calls
`SUITE_TAG=p8 research/tools/suite/suite_one.sh branchloop 8 4 4`. The abc9 map uses `synth_xilinx -family xc7`
with `-abc9`, the Xilinx `abc9_model.v` and `abc9 -W 300`. `auto/log.txt` records 138 lines, estimate 1098, start 422
elements. The in-process sizer ran one round (`rulec:1/1`).

`research/tools/fifteen/lane2.sh` pins `NEXTPNR_SEED=8` for the initial build. The nextpnr command in
`cells/hw/build_bench.sh`, with the initial build's settings, is below. It runs from the lane's `cells/` under
the sizing environment set by `research/tools/auto/auto_size.sh`, not as a standalone build. These are the script
settings; the farm did not retain a process trace or the generated PNR inputs.

```sh
TOP=branchloop_bench_gen
OUT=build/hw/$TOP
timeout 21600 "$TC/openxc7/bin/nextpnr-xilinx" --chipdb "$TC/openxc7/xc7z010clg400.bin" \
  --xdc "$OUT/$TOP.xdc" --ignore-loops --seed 8 --freq 83 --timing-allow-fail \
  --json "$OUT/$TOP.json" --write "$OUT/${TOP}_routed.json" \
  --sdf "$OUT/$TOP.sdf" --fasm "$OUT/$TOP.fasm" > "$OUT/pnr.log" 2>&1
```

## Retained evidence

`claude/cluster` commit `d990b3edc08c244152cfae36fe637d30ba0a3584`, under `results/np_np_s11d/16/`:

- `task_s11.txt` gives the full task-local commit, patch fingerprints and per-row summaries.
- `abc9_r446/summary.txt` and `abc9_r446/suite_result.txt` both report
  `branchloop 8 status=BUILD-FAILED (it=0: PNR FAILED on attempt 1/1:) sim=none shadow=-`.
- `abc9_r446/auto/log.txt`, `abc9_r446/auto/result.txt`, `abc9_r446/phases.txt`, `abc9_r446/result.txt`: sizing,
  iteration, phase and verdict records. Row wall 134 s versus 7200 s row limit; no row timeout.
- `abc9_r446/task.txt`, `abc9_r446/built_from.txt`, `abc9_r446/toolchain.txt`, `abc9_r446/synth_stat.txt`,
  `abc9_r446/exp.txt`: provenance, synthesis and expected answers. Compare `base_r446/result.txt` and
  `base_r446/built_from.txt` (base SDF `9f4cb95e`, FASM `5753e8cb`).

`research/tools/suite/suite_one.sh` keeps only the first matching error/failed line from the build log. Here it was
just the attempt header. Neither the lane's `build.log` nor nextpnr's `pnr.log` is in the returned files. The actual
nextpnr diagnostic and exit status are unknown; no specific placer, router or sizer defect is established.
