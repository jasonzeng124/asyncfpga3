# research/tools/rcache -- the routed-file cache

Owner, 2026-12-22 22:05 UTC (research/PROGRAM.md): "cache the routed files -- stop re-routing every route in every farm
task". Every farm task's step 1 re-ran synthesis and place-and-route from the spec, byte for byte (gensuite_a task 86:
rebuild 1010 of 1446 CPU s). With this, the first task to route a spec fills ONE packed file for that route on scratch,
and every later task unpacks it instead of routing. There is no setting that turns it off for a flow.

## What an entry holds
One file per route, `$SHARED/rcache/<name>.rc` (`$RCACHE_DIR` overrides the directory, for tests only): a zstd tar
whose first member, MANIFEST.json, gives the name, the key's parts, who filled it (host, time, commit, the build inputs'
git tree ids) and every member's size and md5.

- **Ours** (`research/tools/suite/board_rebuild.sh`, so every caller: edge_task.sh, gs_task.sh, gs_task_keep.sh,
  rebuild_prefix.sh, the corner / glsfast / gsplit / rulefast / regionmon tools, the request bodies): what lane2.sh
  leaves for the route -- the untrimmed routed json, untrimmed fasm, untrimmed bit, the SDF, kernel_bench.v, build.log,
  ffmux.txt, the prjxray SDF (r/xray.sdf) -- and, for INPLACE=1 specs, the in-place sizer's result: its top-level files
  and its last round's small files (sizes.vh, the route's line lengths, which edge_task / gs_task read; status, log,
  chains, race files). Not the sizer's intermediate rounds (routed.json / nextpnr.sdf / arcs.tsv / ca/ of each round,
  ~130 MB per round). Plus the compiled simulators (gensim.sh's `<structure hash>_<code key>/gensim`) that gs_task.sh
  and edge_task.sh built for the route's rungs: restored into the task's gensim cache before the rungs, added after.
- **Dynamatic** (`research/data/speed/gen/suite/dyn/dg_task.sh`): step 1's whole build dir (build38.sh + gls38.sh:
  the route, the netlist decoded from its bits, the delays, the annotation gate's outputs, gls38's compiled simulator),
  and step 2's binary when it had to compile one.

## The key
- Ours, `rcache.py key-ours SPEC`: `o_<K>_s<SEED>_<SDF>_<FASM>_<nextpnr 8>_<inputs 8>` -- the SDF and trimmed-fasm md5s
  the spec names, the fingerprint (sha256, 16) of `$TC`'s nextpnr-xilinx, and the md5 of the spec's inputs (the
  contents of its SIZES / TRIMS / MLIR files, its ENV and INPLACE lines). The inputs digest matters where the spec's
  FASM is the placeholder 00000000 (205 of the 235 current routes): there the SDF md5 alone does not name the bits.
- Dynamatic, `rcache.py key-dyn PART N`: `d_<K>_s<SEED>_<FORM>_<nextpnr 8>_<id 8>` -- the staged export's manifest
  lines for K, the row's front and env, the reference's route identity (route.txt without its bit field, sta.txt,
  the gls provenance lines; the result line's STA numbers when the reference kept no sta.txt), and the contents of the
  code that makes the build dir besides yosys / nextpnr (research/tools/dyn38, research/tools/dynsil, cells/gls,
  research/data/speed/gen/annot_gate.py): the dir holds that code's products (the netlist decoded from the bits, the
  baked delays, the annotation gate), so a change there is a new entry (a Dynamatic build is ~1-3 CPU min).
- Ours holds one product of repo code made after the route: r/xray.sdf (cells/gls/fid/xray_delay.py). The entry keeps
  the md5 of cells/gls/fid/*.py beside it (r/xray_tool.txt); a hit under other code makes xray.sdf again (as lane2.sh
  does, from the untrimmed route), says so in rebuild.txt and puts it, with its code md5, into the entry (rcache.py addfile:
  the route's members untouched), so later hits under that code do not make it again. Everything else in our entries is
  the build's own output.
- The tree that builds is NOT in the key: a spec's route is the one its md5s name, whichever checkout reproduces it.
  On a hit, rebuild.txt says whether this checkout's build inputs (bdc, cells/rtl, cells/hw, the lane / sizer / trim
  tools) are the filler's ("rcache: build inputs same as the filler's" / "DIFFER ... in bdc").

## The checks (the same as a rebuild's)
1. `rcache.py get` refuses the whole entry, placing no file, unless the manifest names the entry asked for, the member
   set is the manifest's and every member's md5 is the manifest's (exit 2, "rcache: REFUSED <name>: <why>").
2. Then the caller checks the route exactly as after a build. board_rebuild.sh: the spec's SDF md5, every recorded trim
   applied by LUT INIT, the trimmed-fasm md5 (or, with FASM=00000000 and BQ_FASM_REPORT=1, the md5 reported, as today),
   the bitstream made again from that fasm, ffmux_scan. dg_task.sh: the route check against the reference (route.txt
   without bit, sta.txt, gls provenance) -- the filler's build path, which yosys keeps in some names, replaced by this
   task's in text files first (two roots built from scratch are identical after that, but for the bit header and logs).
3. An entry that fails (1) or (2) is moved aside (`<name>.rc.refused.<epoch>` + `.why`, kept 2 days), the route is
   built, checked, and the entry replaced. rebuild.txt prints the failing check on the entry:
   `board_rebuild: rcache entry <name> REFUSED by the spec's check: sdf X, not Y: NOT the route judged ...`.
4. Writes are temp file + rename in the cache directory (concurrent tasks: the last complete file wins; a reader never
   sees a partial file), and a packed file is re-read and checked before it is renamed into place.

`board_rebuild.sh --fresh SPEC` builds even when an entry exists (and replaces it): for a check that THIS checkout
rebuilds a spec, which a hit cannot answer (adoption checks, verify_specs.sh-style runs), and for bodies that read the
sizer's intermediate rounds (research/data/speed/unseen/racefind/rf_task.sh). No farm task body of the flow passes it.

## Lines in the task outputs
- board_rebuild.sh, the line before its last: `board_rebuild: rcache hit <name> (...)` / `rcache miss <name>; filled
  <name> (N members, X MB -> Y MB, s)` / `rcache REFUSED ...; filled ...` / `rcache not cached (<why>)`.
- gs_task.sh / edge_task.sh / dg_task.sh result.txt: `rcache=hit|filled|refused+filled|notfilled|nokey|none`;
  gs_task.sh also `bins_reused=N` (rungs whose gcc was skipped); cost.tsv items rcache_getbin / rcache_addbin
  (gs_task), rcache_get / rcache_put (dg_task).

## Retention (O(1) in history)
`research/data/rcache/current.txt` names the routes that are current: the headline and validation routes
(routes.tsv's spec column: 235), Dynamatic's routes_dyn.tsv parts a and v (226), and any in-flight A/B or edge request
on other specs (added while it runs). `rcache.py prune research/data/rcache/current.txt --apply` deletes every other
entry, temp files older than 6 h and refused entries older than 2 days; without --apply it lists them. The cache's size
is then bounded by the current route count times the entry size, whatever the history.

## Commands
`rcache.py ls` (name, MB, members, binaries, filled), `check NAME`, `key-ours SPEC`, `key-dyn PART N`, `current LIST`,
`prune LIST [--apply]`; the callers use `get`, `put`, `refuse`, `addbin`, `getbin`, `addfile` (rcache.py's header).
Tests: `test_rcache.sh` (21 cases on synthetic entries, every corruption refused), `test_board_rebuild_negctl.sh` (a
real route: an entry holding another route's SDF passes rcache.py's checks and is refused by the spec's check).
