# ckpt: in-run checkpoint / resume for the Dynamatic edges (PROGRAM 5 item 7; helper ckpt, 2026-12-23)

The main session saved this report from the helper's final message (the harness refused it a REPORT.md).
MANIFEST.txt gives the md5 of every file. m2/kill4.txt had a user path replaced by `$SHARED` / `$HOME` after the copy,
so its md5 no longer matches MANIFEST.txt.

**LANDED 2026-12-23** without the generator hunks: `git apply --exclude='research/data/speed/gen/*' ckpt.patch`.
What landed: research/tools/ckpt/ (sweepsave.sh, gen_ckpt_pin.patch + .sha256, test_ckpt.sh, dieafter.c) and the
wrappers vdyn.sh, vdynr.sh, dynedge38_u8.sh, job_dyn.sh. HEAD's research/data/speed/gen/rt.c and bench_dyn.c are
unchanged, so none of our memo keys moved (gensim KEY, genfast MKEY, stamp column 14, suite_one's AUTO_CKPT memo).
The generator hunks wait for the next re-pin or for the bench.c work.

## Measured
prime s2 x2 at pin ea374ddf62 (tag g0f0c8cdc), J=2, nextpnr 6e5d224472232d5d, toolchain.sh rc 0, gcc 13.3.0. Each stop
is a SIGKILL of the whole task, then a fresh RUNS dir. Lost core-s = rows finished but not saved + runs in flight + the
next start's re-route.

| | stops | total lost (core-s) | rows + in-flight only |
|---|---|---|---|
| Before (today's path) | 3, at +420 / +330 / +540 s | 620, 547, 459 (mean 542) | 365-528 |
| After (same stops) | 3 | 131, 115, 148 (mean 131) | 18-32 |
| After, an extra stop inside the simulator | 1 | 141 | 27 (14 + 13 lost of 114 elapsed) |

- Where the loss was before: rows finished since the last 300-s save 66-80%, runs in flight 5-14%, the re-route 15-20%.
- Results unchanged: after the extra stop the next start resumed both runs at call 7. Before and after both end at
  EDGE 6745, first fail 6720, 86562 cycles; all 69 rows equal in columns 1-12 and 15 (only wall time and stamp differ).

## What it does
- **sweepsave.sh** replaces the 300-s whole-sweep copy in vdynr.sh and job_dyn.sh. Every 15-s poll it saves what changed
  (row tables, simulator checkpoints) incrementally: route id first, files by rsync, the row tables renamed in last,
  so a saved row names only complete runs. It is safe to kill at any point.
- **gen_ckpt_pin.patch** (applied to the pin's generator by vdyn.sh / dynedge38_u8.sh only under DYN38_RESUME=1, then
  checked by sha256; the main session re-checked both at ea374ddf62): at a call boundary, at most every 30 s
  (`CK_PERIOD_S`), the whole simulator state, stdout so far and the array dumps go to `MEMOUT.ckpt`. It is keyed on
  the binary's bytes, the delays file, every argument, the vectors, memories and stop table; anything wrong is refused
  with a message and the run starts from zero. A startup self-check of the symbol table turns checkpointing off if a
  static is not registered. The pin commit does not change, so saved rows of tasks in flight are still reused.
- Rows from patched starts carry the stamp `gensim@<new>/.../ea374ddf62+dirty`: a task resumed across the landing has
  mixed stamps.

## Tests (helper; logs tc_tm12.out, tc_prime.out, ex_prime.out, sw_int.out)
Byte for byte against the unpatched simulator: tm12 killed after each of its 3 checkpoints and twice; prime killed after
each of its 12 checkpoints, plus SIGKILLs at 20 / 30 / 45 / 120 / 200 s and at 60 + 150 s; the real sweep38.sh killed
and resumed. Refused, then right: a flipped bit, a truncated file, a cut header, another period's / seed's / binary's
checkpoint, one changed vector bit, a 1-ps delay change, a partial temp file. Negative controls: one byte deliberately
not restored makes the resume differ (VERDICT FAIL); an unregistered static turns checkpointing off.
test_ckpt.sh needs a generator WITH the checkpoint code (HEAD's is not patched): run it from a checkout with ckpt.patch's
gen hunks, or at the pin with gen_ckpt_pin.patch.

## Footprint
A checkpoint is 5.3 MB (prime) / 2.1 MB (tm12), written in 4.1-4.8 ms; at most J live + J saved copies. The simulator
deletes its own at a run's end; the wrappers delete the saved state when the task ends OK (seen in both runs).

## What it does NOT show
- No farm run. Not re-run by the main session (the helper's build dirs were deleted); the main session checked the
  pin patch + sha256 at the pin, bash -n of every changed script, and read the saver.
- The re-route (~92-120 s per start) remains; rcache in the run38 bodies (as dg_task.sh does) is the lead.
- prime's runs are ~50 s, so the in-simulator saving is small there; it pays on runs much longer than 30 s.
- vvp cannot be checkpointed. Our own bench.c is not done, though 63% of our gensuite time is in runs over 60 s
  (max 9053 s): same per-batch loop, a checkpoint-path argument, a saver in edge_task.sh.
- The self-check covers .data/.bss objects for this gcc/ld only. dieafter.c (CK_DIE_AFTER) is test code only.
- Prediction (PREDICTION.txt, 09:14Z) wrong on the re-route share: expected over 50%, measured 15-20%.

## Separate finding (open)
rcache's key does not hash the generator, but a cached build holds a compiled simulator.
Main session's check (2026-12-23): not a correctness hole. A cached compiled simulator is looked up by gensim.sh as
CACHE/<hash16>_<KEY> (research/tools/eventgraph/gensim.sh), with KEY = md5 of the generated C (net_gen.c / net_tab.c),
rt.c, rt_ext.c, bench.c, bench_dyn.c, gcc --version and the options (model.o: MKEY over model_gen.c, rt.c, gcc, options).
A generator change that changes the C or the runtime misses the stored binary and recompiles; only the entry name is
generator-blind.
