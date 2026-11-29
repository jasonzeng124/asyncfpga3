# npnr journal (branch claude/npnr)

Append-only. Newest entries at the bottom; keep "State of play" below current.

## State of play

- 2026-11-29 22:5x UTC (session 20261129T224449Z-1): baseline nextpnr built from npnr-dev e79c6b16 with the native
  build's cmake configuration (npnr/tools/build-variant.sh): **sha256 5d295050dc255e6c, every toolchain.sh fingerprint
  ok**; shadow toolchain ~/dev2/proj/afpga-npnr/tc/base (its own export.sh: the installed one hard-codes TC and PATH,
  and lane2.sh sources it). Reproduction of a farm route running: v14_1b binary_search s1 (spec sdf 49bac850, trimmed
  fasm 810f90ab) via npnr/tools/repro.sh, log ~/dev2/proj/afpga-npnr/runs/repro-base-binary_search.log.
- Research's flow-level crit-file test (fill s1, collatz s1, launched 21:18 UTC) has no result in its journal yet.

## Later (small ideas, one line each)

## Log

### 2026-11-29 22:5x UTC: first session -- baseline build
- Inbox: only the watchdog's restart note. Read PROGRAM, research's pnr README and journal tail (to 22:24 UTC; the
  flow-level crit-file test's result is not in yet), research's PROGRAM addendum (5704c540c7: the lead is mine).
- Built npnr-dev at e79c6b16 (git archive snapshot, build/base) with the installed build's CMakeCache settings
  (ARCH=xilinx, BUILD_PYTHON=ON, BUILD_GUI=OFF, BUILD_HEAP=ON, USE_OPENMP=ON, python3.12, Release default): sha256
  5d295050dc255e6c (installed 6460a0773a673b7d: a different build of the same source -- the source trees diff clean
  but for __pycache__); toolchain.sh: all ten fingerprints ok.
- Trap found: $TC/openxc7/export.sh hard-codes the installed toolchain's TC and PATH, and lane2.sh sources it; a
  shadow toolchain that symlinks it runs the INSTALLED nextpnr. build-variant.sh writes each variant its own.

