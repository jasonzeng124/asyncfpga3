# The prjxray delay step: build the part's node model once, not once per route (2026-12-07)

Owner 12-04 19:00 / 12-03 20:35: "measure first", then "is anything rebuilt per draw that could be built once?".

## Where the time went
`gls-delaycalc` (cells/gls/fid/xray_delay.py, the prjxray RC-tree SDF and the `--arcs` table every sizer round, race
check and GLS build reads) as a share of farm task wall time (phase_prof, phases.txt, origin/claude/cluster results):

| request | tasks | gls-delaycalc | gls-sim | rule |
|---|---|---|---|---|
| suite13t_s5a_v21um_a | 40 | 8.6 % | 55.1 % | 19.8 % |
| suite13t_s5a_v21um_b | 35 | 8.6 % | 54.9 % | 18.7 % |
| suite13t_s5a_v21u4 | 48 | 8.3 % | 12.0 % | 53.8 % |
| suite13t_s5a_v22f (fill, local, v22 with the dump split) | 1 | 16.7 % | 18.0 % | 31.7 % |

A profile of one call (fill s1's route): 32.6 s of 33.9 s is `XrayDb.__init__` building prjxray's node model (every wire
of the part grouped into its node: 1,188,449 nodes, 3,568,812 wires, from tileconn.json). That model depends on the part
and the database only, so it is the same for every route. On sobel, most of what is left after it is `dsp()`: 154 k
calls, each rescanning every DSP timing cell with regexes for the same few questions (one per bus bit).

## The change (cells/gls/fid/xray_delay.py; no knob)
- **The node model is cached** as a pickle, keyed by the sha256 of everything it is built from: the fabric's tilegrid /
  tileconn / node_wires json, every tile_type_*.json, prjxray's connections / db / grid / node_model sources, the part,
  and a format tag. Location: `XRAY_NODE_CACHE`, else `<tmp>/afpga_xray_nodes_<uid>`. It is used only if the directory
  is ours and nobody else can write to it, since loading a pickle runs code. Writes are whole files (tmp + rename).
  Any problem (missing, truncated, foreign, wrong key) builds the model as before.
- **`dsp()` answers are memoized** per (timing file, A_INPUT, B_INPUT, D-port choice, input group, output group): a pure
  function of those, so the same answer.

## Exactness
- The loaded model against a fresh build (eq.py): nodes 1,188,449 and wire -> node 3,568,812, **equal including
  order**: `list(a.items()) == list(b.items())` for both dicts. Order matters: xray_delay takes a node's first wire in
  one place.
- Old against new on routes (xrtest.sh, flow DB = research_tc/npnr_a18's prjxray-db): **SDF byte-identical on 4 / 4**:
  fill s1 (v22f), fir s1, sobel s4 and the tree's test_memory_10 s1 (bqfill rebuilds). Old and new were compared both
  on a cache miss (fill) and on hits. **SDF and `--arcs` byte-identical** on sobel s4 and test_memory_10 s1.
- Failure paths (neg.py): a truncated cache file is reported ("node cache not used (UnpicklingError ...)") and the
  model is built; a group-writable directory and an unwritable path are both refused.

## Speed (one call, wall, this node, load ~120)
| route | old | new (cache hit) | x |
|---|---|---|---|
| fill s1 | 29.6 s | 9.3 s | 3.2 |
| fir s1 | 42.3 s | 9.1 s | 4.6 |
| sobel s4 | 61.0 s | 14.0 s | 4.4 |
| test_memory_10 s1 | 27.0 s | 8.8 s | 3.1 |

Peak RSS falls from 1.75 GB to 0.97-1.38 GB. A cache miss costs the old build plus 3.5 s to write 95 MB. Expected task
wall: -6 to -13 % (fill: 219 s of delaycalc -> ~65 s of its 1313 s).

**Not shown yet:** the farm's own numbers. The first flow task that runs this will show them in its phases.txt.
