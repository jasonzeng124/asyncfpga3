# T269 esplit -- is a rule E row negative under skew.py's guard a real race in the GLS? (INTERIM, 2026-12-22 ~15:00 UTC)

Status: INTERIM. Nothing below is a finding yet unless marked MEASURED.

## What is being done
1. Own rebuild of flow v30's prime s1 x2 route (research/data/validation/specs/x2/prime_s1.spec, INPLACE=1, want SDF
   8a83762f; farm record cluster results/val_build_s1/2 "kernel prime seed 1 form x2 (flow v30 at 00e44cfee)").
   Tree = `git archive 00e44cfee` (no worktree), spec files from research 4c3a1e07df, x2 fixture md5 a15a9076,
   TC = npnr_a18 (toolchain.sh: 10 ok, 0 MISSING, sha256 8eb763d9512916cd). Builder: scripts/build.sh (from t205/build.sh
   + board_rebuild.sh's INPLACE sizer env). RUNNING since 14:45 UTC.
2. Rule E at FAST_MIN on that route (corner_audit.py report-only, run2.sh's knobs, --fast-min), guards 1/1 and
   0.772/1.155; path dump by a patched COPY of skew.py (records the walk's request and select paths; no decision changed).
3. Split replay: own SDF scaler (scripts/sdf_split.py) on the route's prjxray SDF, GLS column FAST_MIN (min), request-only
   instances x kr, select-only x ks (+ the steer pin's last wire on its side); flow v30's GLS (cells/gls/ps, bit mode,
   gsplit harness), audit t83/t104 steer + latch monitors, own C oracle (gcc on the fixture's prime.c).
4. Draw model m50 (research/tools/corner/bench_gate_m50.sh): parameters of the farm's 4 draws reproduced exactly
   (scripts/m50_params.py prime_bench_gen 10101..10104 = the farm's draw lines).
