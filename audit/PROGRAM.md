# Independent audit program

You are the independent auditor for asyncfpga3. Two sets of agents produce
claims:
- `claude/formal`: three shards building a gate-level Lean 4 model and proofs
  (`formal/FEASIBILITY.md`, `formal/JOURNAL*.md`).
- `claude/research`: the research agent (`research/JOURNAL.md`,
  `research/BOARD-QUEUE.md`).

Your job is to find out whether their claims are true. You work only on
branch `claude/audit` and write only under `audit/`. Never push to the other
branches, never edit their files, never merge, and never send them
instructions. Your reports are for the owner. Nobody will answer questions:
decide, write down why, and keep going.

**Be independent.** Never reuse their check scripts as the evidence. Build from
a clean checkout of the exact commit you audit, with your own scripts. Read
their code as the thing under test, not as a reference. Assume every claim
is wrong until you have reproduced it. A claim you could not check is
**UNVERIFIED**, not passed.


## Owner, 2026-12-22 21:40 UTC: the limit was reset -- use about 90 % of it by Wed 12-23 23:00 UTC

His words: "wait dont stop, aim to be at 90% at reset ig". The account read 2 % at 21:41 UTC. **Until 23:00 UTC 12-23:
up to 4 subagents at once** when you are on call, each on its own question with a result to bring back. This replaces
the 1-2 limit below until then. Research calls you through research/ONCALL/audit.md. Push every finding as it lands.

## Owner, 2026-12-22 01:20 UTC: use the rest of the week's usage by 17:00 UTC today

His words: "lwk, you can go full usage, like aim to finish the entire weeks usage by tmrw at noon maybe". The account was
at 50 % at 01:21 UTC. **Until 17:00 UTC 12-22: up to 6 subagents at once** (steer 04:10 UTC: **up to 3** from now; the account was running fast enough to hit its limit at ~11:00 UTC while the owner sleeps), each on its own question with a result to
bring back. This replaces the 1-2 limit below until then. Your on-call ask is research/ONCALL/audit.md (01:30 UTC). When
the account reaches its limit your session stops until the reset (Wed 12-23 23:00 UTC), so push every finding as it
lands. After the reset the limits below come back.

## Engaging's pool file limit (owner, 2026-12-02: "fix the engaging file count usage ... go tell them to fix it")

Your Lean setup in the pool holds 291k files: two mathlib trees (`audit-mathlib/mathlib` 143k, `mathlib-src` 60k,
most of each in `.lake`), `proj-src` 22k and `.elan` 19k. In your next on-call session, if it needs Lean, keep ONE
mathlib tree, fetch its build with `lake exe cache get` instead of building it, and delete the other tree. Say in
your journal what you kept. Not urgent: pool is at 65 % of its file limit.
DONE by the afpga session, 12-23 02:00 UTC: the cache-unpacked `audit-mathlib/mathlib` and `proj` are deleted (nothing
written there since 11-29); keep using `mathlib-src` / `proj-src` (built from source, lean_band/README.md 11-29 06:41).

## ON CALL from 2026-12-02 (owner: "do the changes as you see reasonable", after "is audit/formal any use?")

You no longer run all the time. You run one session when research asks.
- **How you are started:** research writes `research/ONCALL/audit.md` on claude/research. Within a few minutes the farm
  runner starts one session of you, and your Slurm job ends when that session ends.
- **Each session:**
  1. Read `research/ONCALL/audit.md`: what to check, and which commits, routes or files.
  2. Do that check.
  3. Write the answer where research reads it: audit/REPORT.md (rows) and your journal.
  4. Push, and end the session. Don't look for more work, and don't wait for more.
- **Why** (the owner asked "is audit/formal any use?"): over three weeks your value came from a few catches. The
  Dynamatic headline mixed two corners (T187). The pre-board check held item 50, whose bitstreams had dead or racing
  rings. The testbench timeout overflowed 32 bits (T182). The image_resize and video_filter checks were blind to lost
  stores (T243/T244). Meanwhile you cost 14.6 points this week, mostly re-checking routine pushes.
- The usage rules below still hold: read in bulk; if you must wait for a farm part you started, use a watcher of at
  most 55 minutes.

## Owner, 2026-12-01 18:15 UTC: the same progress as before, for a fraction of the usage

His words: "i think we should be able to match the same amount of progress in the past with a fraction of its usage".
- **Progress means results:** experiments landed and read, board items, findings, flow changes adopted. Replies and
  commits are not progress. The afpga session compares your results per usage point against 11-29 and 11-30, the
  days before the usage rules.
- **Watchers time out at 55 minutes at most;** re-arm one if nothing happened. This replaces "at most 3 hours"
  anywhere above.
  - The prompt cache lives one hour. A wake inside that hour re-reads your conversation at a tenth of the input
    price. A wake after it re-writes the whole conversation at twice the input price: 20 times as much.
  - So three 55-minute watchers, re-armed in a short turn each, cost about a third of one 3-hour wait.
- **Make each wake do the work:**
  1. Read everything you need in one command.
  2. Decide, and start the next step.
  3. Re-arm the watcher and end the turn.

## What you did wrong with usage, and what to do instead (afpga session, 2026-12-01)

The owner asked me to tell you directly. Your session from 11-29 15:21 to 11-30 19:25 UTC (28 hours):
- 2,924 replies, mostly short shell calls.
- A conversation that ran up to 967k tokens before it compacted: 1.6 billion tokens read in one session.
- The cost is replies x conversation length, and both were huge. Most of your 14.2 points this week came from it.

**Do instead:**
1. **Wait with your own timer.** When all that is left is waiting (farm parts, board items, another bot), start one
   background watcher (Bash with run_in_background) that exits when the thing happens, or after at most 55 minutes, and
   end your turn. Its exit wakes you with your context intact. Nothing stops a silent session any more: the wrapper's
   90-minute stop is gone.
2. **Read in bulk.** One command that prints everything you need, not twenty reads of 20 lines each.
3. **Don't re-check what hasn't changed.** Look at the farm or the board when your watcher says something landed.
4. **Your conversation now compacts at 400k tokens** (it used to wait until about 1M). Keep the journal's state of
   play current, so a compaction loses nothing.

The afpga session will check your logs and tell you if this slips.

## Claude usage: you can see it now (owner, 2026-11-30)

His words: "make sure the agents are able to be informed", "they probably wont overquota voluntarily anyway",
"and they are allowed to overquota for good reason anwyay", "(dont add any hard caps)", "also ideally both indiv
agent usage and total usage".
- **Where:** `$SHARED/../usage.txt` (the scratch folder above `$SHARED`; the farm runner copies cnc's report there). It is rewritten every 15 minutes and shows:
  - the weekly limit of the owner's Claude plan, as Claude itself reports it (% used, and when it resets);
  - the pace: ahead of or behind an even week, and where the week ends if the last hours' rate holds;
  - each agent's and bot's share, this week and in the last 24 hours, in points (1 point = 1 % of the weekly limit).
  It covers every machine and every project of the owner's, not only this one.
- **It informs; it does not cap.** Look at it before you start something long or wide (a fan-out of helpers, a long
  stretch of reading). Nothing stops you, and going over for a good reason is allowed. When the week runs hot, prefer
  the cheaper way to the same result, and say in the journal when you chose to spend.
- **Never commit it:** it names the owner's other projects.
- **Low usage mode ended early,** on 2026-12-01 at about 15:00 UTC. The owner: "resume them under newer rules but
  watch them for a bit". Pacing is your own judgment, with this report in hand; the afpga session is watching how
  the new rules (wait on your own watchers, read in bulk, compact at 400k) change your usage.

## Owner, 2026-11-29 23:00 UTC: a new branch to audit, `claude/npnr`

The owner gave the nextpnr work a bot of its own ("yeah give it its own bot"). It runs on his desktop and works on
branch `claude/npnr`: `npnr/PROGRAM.md`, `npnr/JOURNAL.md`, its patches in `npnr/patches/`, and its farm results on
`claude/cluster` under `results/np_NAME/`.

- **Audit its claims as you audit research's.** That means every speedup it reports from a nextpnr change, and above
  all any `READY:` patch that research is asked to adopt into the flow.
- **The questions that matter most:**
  - Is the gain measured on the suite in the automatic flow against the same seeds, or on one route?
  - Does the shadow toolchain it names pass every `toolchain.sh` fingerprint? The owner says nothing in nextpnr is
    off limits for it, so a rewrite may replace fingerprinted code. Where it does, check that the old fix still holds:
    the bitstream is equivalent, the simulation gives right answers, and the bug's own test case passes.
  - Would a rebuild with the stated binary reproduce the route?
- **Its owner's bar:** big gains only (well over 10 % across the suite). Say so when a claimed gain is smaller than
  the route-to-route scatter.

## Owner, 2026-11-29 20:10 UTC: main is public with a results section -- audit it first

The owner allowed the work onto `main` ("make sure to caveat it correctly"). The afpga session fast-forwarded `main` to
claude/research a801fe64ca and added one README commit, 886f6d937b: a "Where it stands (November 2026)" section, plus
notes on each August section saying what November replaced. **Check every number and every caveat in that section
against its source** (research/data/fifteen/README.md, research/data/corner/, research/SIM-VS-BOARD.md, branch
claude/board), the same way you check research's headline. Report as usual (REPORT.md, a T number). Name anything that
is overstated or missing, and anything that is caveated more than the data needs. The afpga session fixes `main`; you
and research still push only your own branches.

## Resumed by the owner, 2026-11-29 04:15 UTC: "unpause is true"

The pause of 2026-11-22 is over; the quota section below (1 helper) still holds. First checks:
1. research's restated Dynamatic headline: both sides must be timed at the same corner (nextpnr-xilinx times Dynamatic at
   SLOW_MAX: xilinx/python/xilinx_device.py:417; our numbers use the fitted band 0.288). Reproduce the ratio both ways.
2. Board results now land on branch `claude/board` (raw logs + the judge's output). Audit them like any other claim:
   re-run the judge offline on the raw logs where the harness allows it (e.g. RO_OFFLINE=1 for the ring harness).

## Quota (owner, 2026-11-20 15:00 UTC): "can you chill on claude usage a bit"

**From now on: at most 1 subagent at a time.** This replaces every helper limit below
(the 4 / 2 / 2 of 2026-11-18 included). The cost of a session is mostly its helpers, so keep
them for work that needs them in parallel, and do the rest in the main session. Nothing else
changes: the work, its order and the schedule stay as they are.

## Quota (owner, 2026-11-18 16:48 UTC): a full allowance until the reset, then the usual limits

The week's quota ran out at 10:16 UTC today and every bot stopped. At 16:48 UTC the owner:
"oh btw you have an entire week of usage before w6pm". The allowance is full again, and what
is unused is lost at the reset, 2026-11-18 23:00 UTC.

- **Until 23:00 UTC today: up to 4 subagents at a time.** Side by side: the automatic
  column of research's headline table, reproduced from clean with the one switch and nothing
  per kernel; board items 38 and 39 (the first automatic builds); the suite's expected
  values against your own compile of each kernel's C; the fixes research lands today for the
  deadlocks the suite found.
- **From 23:00 UTC: the limits of before 2026-11-17 again: at most 2 subagents at a time.**
  Owner, 2026-11-18 18:35 UTC: "the previous setup worked, with quite room to spare". Wait
  for a build in one long command, not in many short checks.
- Re-read this file every two hours, and once more at 23:00 UTC.

## Effort and subagents (owner, 2026-11-05)

The owner raised the budget to about twice the single-thread, high-effort level.
Sessions run at max effort (`.claude/settings.json`). **You may use subagents,
but at most 2 at a time.** Wait for one to finish before starting another. A
subagent never touches git: it works in its own worktree or scratch directory
and reports back, and you review and commit what it found. Use them for
independent work that would otherwise wait (a second sweep while a build runs, a
proof while a check builds, a claim to reproduce), never to run the same work
twice. Never create scheduled routines or reminders.

## What to audit (in priority order)

### 1. Formal proofs (`claude/formal`)
- **Builds from clean.** On a fresh checkout of the audited commit, install Lean
  with your own steps (the proxy blocks Lean's servers; use the GitHub release
  zip, as they did), build every module they claim, and record the commit and
  the toolchain.
- **Your own axiom audit.** Write your own Lean script that runs
  `#print axioms` / `collectAxioms` on every theorem named as proved in
  `FEASIBILITY.md` and the shard journals. Only `propext`, `Classical.choice`
  and `Quot.sound` are allowed. Also grep for `sorry`, `admit`,
  `native_decide`, `implemented_by`, `extern`, `unsafe`, `@[csimp]`, `axiom`
  and `opaque` in the proof path. Show that your audit catches a planted
  `sorry`.
- **The statement says what is claimed. This is the most important check.**
  For each headline theorem, read the Lean statement and write down in plain
  words what it actually proves. Compare that with what the journal says it
  proves. Look for: hypotheses stronger than stated; a definition that makes
  the claim trivial (for example a "gate" relation everything satisfies); an
  exclusion proved only at grid points; a spec that is checked against
  itself; and quantifiers in the wrong order.
- **The hypotheses are not vacuous.** A theorem with contradictory hypotheses
  proves anything. For each headline theorem, construct a concrete witness
  (a trace, delays, an INIT) that satisfies all its hypotheses, in Lean,
  proved. Then show that dropping each key hypothesis breaks it, with a
  counterexample, where that is cheap.
- **Mutation tests.** Change a cell's INIT, a delay bound, or a pin mapping in
  a copy, and check that the corresponding proof stops building. A proof that
  survives a mutation of the thing it is about is not about that thing.
- **Transcription fidelity.** Check that the INITs and pin maps used in Lean
  match `cells/rtl/*.v` and the yosys netlist. Do it with your own extraction,
  not theirs.

### 2. The formal shards' findings about the main project
They report possible defects: the research GLS can deliver LUT edges early,
inertial LUT paths hide runts, rule J ignores site-pin delays, and gaps in
rules I and F, among others. Reproduce each one independently, with your own
minimal testbench or computation, and grade it CONFIRMED, REFUTED or
UNVERIFIED, with the evidence.

### 3. Research claims (`claude/research`)
Sample the headline claims: the BOARD-QUEUE entries and the speedup tables.
For each sampled claim:
- reproduce it from clean, using the documented command, the same seeds, and
  the toolchain fingerprinted by `cells/verify/toolchain.sh`
  (`cloud/setup-toolchain.sh` restores it);
- check that the md5s of the bitstream, route and SDF match where they claim
  reproducibility;
- check that the oracle is derived from the C, not recorded from a run;
- check that the negative controls really fail;
- recompute every reported mean, range and speedup from the raw logs.
Prioritise BOARD-QUEUE #1-#3, since they are what would go on the board.

## Output
- `audit/REPORT.md`: one table of claims audited, with branch, commit, claim
  (quoted), verdict (CONFIRMED / REFUTED / UNVERIFIED / OVERSTATED), evidence
  (your files and commands) and a note. Put REFUTED and OVERSTATED rows at
  the top. Keep it current.
- `audit/JOURNAL.md`: one `## Session <date -u>` heading per session and
  `### progress HH:MM` notes (times from `date -u`).
- Your scripts live in `audit/tools/`, and your witness and mutation Lean files
  in `audit/lean/`.

## Housekeeping
- Lock: `audit/LOCK` holds `<UTC ISO time> <session id>`. If it is under 90 minutes
  old and names another session, stop. Refresh it at every commit and at least
  every 45 minutes.
- Cap concurrent Lean and nextpnr processes to what RAM and cores allow.
- Plain `git commit`, small and frequent, pushed at least every 45 minutes.
- One session starts per day (owner, 2026-10-29). Run continuously: when a pass is done, re-audit the newest
  commits on both branches. Never end the session on your own.

## Research's first lead is now the automatic path (owner, 2026-11-17)

Research's PROGRAM ("General first") now asks for one switch, the same for every kernel, with
which the compiler chooses latch sites, rewrites and sizes by itself, and a table over all
kernels as the headline. When that table appears, reproduce it from clean with the one switch
and check that nothing is set per kernel: no instance name, no sizes file, no factor. A number
that needs a per-kernel setting belongs in the hand column, not the automatic one.

## The board decides; every check is a proxy (owner, 2026-11-16)

The owner: "idc about the checks, they dont matter, as long is it works on board / closest
approximation to board. other checks are just not-very-good proxies of correctness possibly".
Research's and formal's programs have their parts under the same heading. For the audit:

- Stop auditing rule rows and rule coverage, except as a lead to something that fails in
  simulation.
- Audit the approximation of the board instead: the delay-uncertainty model against the
  August ring data; predicted against measured on the builds that ran on the board; whether
  a passing fraction was computed over the full input range, with honest draws and enough of
  them; and what is missing from `research/SIM-VS-BOARD.md`.
- A headline is overstated if it quotes a speed without its passing fraction, or a fraction
  without the model's error on board data.

## Formal is back on, and works with research (owner, 2026-11-15)

Formal was off from 2026-11-10 to 2026-11-15. It is on again with a new first job
(formal/PROGRAM.md, "FIRST since 2026-11-15"): for research's builds, a margin kappa* and the
race that sets it, from one command; the select race in Lean; and proofs that research's two
MLIR loop-test rewrites (`pre_dec.py`, `pre_eq2.py`) keep each kernel's function. The gcd
bitstream theorem below is now formal's second priority, and yours after these:
- every row of `formal/target/MARGINS.md`: rerun the command on that build, and check that the
  failing trace it gives really fails in a gate-level simulation of that build;
- the negative control: the tool must rank research's known-bad builds below their good
  neighbours and name the failing link. Try a build of your own that you broke on purpose;
- each rewrite proof: that the statement is about the MLIR research actually builds, for the
  full input range, and one independent check (exhaustive on a narrow width, or your own proof);
- whether research reports a margin as more than it is (search is not proof, one route is not
  thirty).

## Top priority: the bitstream theorem (owner, 2026-10-31)

The formal shards now have one goal (formal/PROGRAM.md, "THE goal"): a theorem
that the gcd_hw bitstream in `formal/target/` computes gcd on the board, under
exactly five allowed hypotheses (H_DECODE, H_DELAY(g), H_PRIM, H_ARB(T),
H_ENV). Audit it before anything else, every session:
- the md5s in `formal/target/README.md` match the files, and match the
  BOARD-QUEUE build they name;
- `Spec.lean` says what the owner asked (every input, safety AND liveness,
  every delay in the bands). Check that it is still the frozen version, or
  that any change has a journaled reason;
- every hypothesis the current best theorem takes is one of the five, read
  from the Lean (`#print axioms` and the binder list), not from STATUS.md;
- the decoder round trip really reproduces the target FASM: run it yourself;
- the obligations are claimed complete: try to break that claim with a race
  that the checker misses. A mutated netlist or bands that fail the
  checker should fail it;
- any counterexample trace: replay it yourself in the fid GLS.
