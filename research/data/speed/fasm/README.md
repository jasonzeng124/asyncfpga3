# Helper fasm: bitstream-step speed-ups (PROGRAM 5 item 7; 2026-12-23)
This report was saved by the main session from the helper's final message (the harness refused it a REPORT.md).
MANIFEST.txt has the md5s. Base: origin/claude/research 0d67f4aebb. All three patches apply on b8c5b8baaf and at
48caa244e2.

| patch | md5 | what it does | status |
|---|---|---|---|
| p1_fasm_antlr.patch | d279f409 | cloud/build_fasm_antlr.sh builds fasm's C++ parser with the ANTLR 4.10 jar (maven central, sha1-checked) plus a 4-line source fix. setup-toolchain.sh tries it and, if it fails, falls back to textX with a message | LANDED 12-23 |
| p3_toolchain_once.patch | d2be5f3f | toolchain.sh runs once per build instead of twice (build_bench.sh, build_hw.sh). Its report is printed and written to toolchain.txt; a refusal exits with its own code before anything is built | LANDED 12-23 |
| p2_no_unread_bits.patch | 00d98d18 | no bitstream from LANE_NORUN builds or trim steps. research/tools/auto/mkbit.sh makes the bitstream from the FASM where it is read (auto_size's l2run, 4 dctl / steerrunt scripts) | NOT landed: between flow versions |

## Why fasm2frames was slow
fasm's setup.py generates the parser with its bundled 4.9.3 jar, which does not compile against the image's 4.10 C++
runtime. It still exits 0 and falls back to the pure-Python textX parser, and setup-toolchain.sh hid the message.

## Results
- **Part 1, 9 routes** (2 x2, 4 x4, 1 x8, 2 memory; 6 on npnr_a18 8eb763d9512916cd, 3 on npnr_a21 e5015ac1c00ecc25):
  CPU per bitstream 20.6-58.4 s (textX, n=1) -> 3.43-8.58 s (antlr, n=3), -83..-85 % on every route.
  - Frames byte-identical between the parsers on 9 / 9 routes, and equal to the production frames on 8 / 8 (the x8 route
    has none). The .bit payload is identical.
  - NEG: one LUT INIT bit flipped, or one PIP line deleted, changes the frames, and both parsers give the same altered
    frames.
- **End to end** (v32, fibcall s3 x2, a21), old code vs all three patches: identical result line, auto log, suite
  result, draws, expected values, shipped FASM (8e7d0842e94a) and .bit payload (2a3253e25f65fe9f). Bitstream-phase CPU
  48 -> 10 s (-79 %, short of the predicted >= 85 %).
- **Farm projection:** 4,635 profiled tasks spent 157 of 8,724 core-h on bitstreams; part 1 saves about 132 core-h.
- **Part 2 is mostly a negative result:**
  - -67 % of bitstreams across 7,858 farm auto logs, but 0-12 % on current one-build-per-loop flows. That is about 4.5
    core-h once part 1 is in.
  - Its value is that no stale .bit can sit beside a changed FASM.
  - Behaviour change: a trimmed FASM that fasm2frames cannot assemble fails at the next l2run ("BITSTREAM FAILED")
    instead of reverting the step. The farm history has 0 such cases.
- **Part 3:** 2 -> 1 runs per build, with identical stdout, stderr and toolchain.txt. NEG: a binary with a corrupted
  REG_INIT_FF fingerprint is refused by old and new code alike (exit 1, yosys never reached).

## ASK (owner / afpga): put the antlr parser into the toolchain
The .sif already has libantlr4-runtime.so.4.10. Copy 3 files from $SHARED/research_tc/fasm410/lib/python/fasm/parser/
into $TC/openxc7/lib/python/fasm/parser/:
- libparse_fasm.so (031b6e6f9cc8c027ebff7def5e539dbe)
- antlr_to_tuple.cpython-312-x86_64-linux-gnu.so (51cfd3bb50b8538fa398ac605b1067f2)
- tags.py (2bd61db391d6e746ab8c9a33184b3580)

Check: `cd / && PYTHONPATH=$TC/openxc7-src/prjxray:$TC/openxc7/lib/python python3 -c 'import fasm.parser as p;
print(p.available)'` prints ['antlr', 'textx']. All 10 research_tc / npnr/tc toolchains share $TC's lib through a
symlink. Until then, $SHARED/research_tc/npnr_a21f is the same a21 binary with the antlr fasm.

## Does NOT show
- No board run and no farm A/B: the savings are projected from farm history.
- Parser identity is measured on 9 routes and 1 flow, not proven.
- x8 is measured standalone only.
- Part 2 was not run on multi-iteration flows, edge tasks or the dctl / steerrunt scripts (syntax-checked only).
