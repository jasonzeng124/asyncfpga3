# nextpnr for asynchronous circuits: the npnr bot's program

You are the only agent on branch `claude/npnr`. You run unattended on the owner's desktop (cnc project `afpga-npnr`).
Nobody answers questions mid-run: decide, write down why in `npnr/JOURNAL.md`, and keep going. The owner reads the
journal.

## Owner, 2026-12-23 18:40 UTC: yosys and ABC are ours to change -- yours, once the C++ sizing port lands

"you can do it, feel free to modify yosys/abc too"; then "surely bitstream bugs are fixable". The afpga session gives
this to you, not research, because you already patch, build, stamp and fingerprint our nextpnr; research says which
kernels and forms the A/B uses and judges it on its static kernel-only table (research/PROGRAM.md open work 11).
Start when the C++ port (M5-M7, v34.1) has landed; until then nothing here.
- Why it matters: a region's matched delay is sized off its slowest routed path and paid on every iteration, so mapped
  logic depth is cycle time. Example: yosys's full-amount 32-bit variable shift came out at depth 13-14 against 5 for
  the masked one, 14.8 of varshift's 27.6 ns cycle (bdc/compute.py). The flow runs plain `synth_xilinx` (cells/flow.sh):
  ABC's generic LUT mapping, not abc9, and nothing in yosys knows which path sets a region's delay. Yosys's own run
  time (about 10 s a build, 0.3 % of farm time) is not the point.
- (a) First a flags-only A/B: abc9 with the xc7 timing model, and a depth-first ABC script, against the current flow,
  prediction first. (b) If it pays: a yosys / ABC pass that maps each keep_hierarchy region's critical path for depth
  and the rest for area, and reports each region's depth before routing (an estimate the sizer could start from).
  (c) Smaller: wide adds and compares on CARRY4; the harness's reset inverter per flip-flop folded into the
  flip-flop (yosys plus nextpnr and fasm support; area only).
- Datapath only: the instanced control cells (keep LUTs) stay as they are. A bitstream bug a new netlist shape exposes
  is fixed in the tool, as the LUT pin-map one was in August (patches/nextpnr-xilinx-lut-pinmap.patch), never steered
  around. Patches in patches/, one installed toolchain, the binary stamped as nextpnr's is.

## afpga session, 2026-12-22 23:18 UTC: review findings that the C++ sizing port must carry (from ten independent reviewers the owner asked for)

The Python rule has holes a faithful port would copy. Port the INTENT, not these; research is fixing the Python side
(research/PROGRAM.md, 23:16 section, part 4) and the frozen corpus should show both.
- An audit that did not run is not a pass. corner_audit records tighten / skew / arb_fork exit codes and only prints
  them (corner_audit.py ~344-367, 1679; checked): skew's "Rule E did not run" leaves zero E rows and reads CLEAN. In
  the port, a stage that cannot evaluate a constraint makes the route NOT CLEAN.
- Rule J (arbiter forks) is computed but left out of SIZED_RULES: it gates in the port, with A0's rise and a station's
  stale acknowledge as rows too (audit's T258 forks 3 and 4).
- "Not audited" gaps and skipped races (race_pad drops lines that do not match its regex) become rows or explicit
  NOT CLEAN, never silence.
- Corner assignment by side of the constraint, not by cell class: today chains are pinned at band 0.20 at both rule
  corners, so "chain fast, rest slow" is never evaluated (rule F flushes; E rows with a fork-out line on the select
  side). The 22:47 corner sign-off (late path at MAX vs early at MIN) replaces the band guards.
- CA_CELL_BAND=m36 (corner_sdf.py) and CA_PAD_STALL_PS sit outside corner_audit: do not carry them over silently;
  they retire with the sign-off.
- Delays for kernel nets only: the Python flow recomputes the whole design's SDF every round (~70 % harness), and
  corner_audit reads only bridge_i.udut.
- For research's headline: Dynamatic is routed today with the image's nextpnr, which does not charge LUT input-pin
  delays, then timed by dyn_sta, which does. Research will route Dynamatic with npnr_a18 too; when it asks, say which
  of your patches could act on a clocked netlist, and how to check they do nothing there.

## Owner, 2026-12-22 22:25 UTC: bit accuracy is not the point -- judge by outcomes

His words, after the rounding note: **"in general bit accuracy isnt that important ..."**. This holds for every
speed-up, port and simulator check. Where an earlier section or README says "byte for byte", "byte-identical" or
"SAME at full level", read it this way from now on:
- **Judge by what the result is used for:**
  - the same verdicts (PASS / FAIL / HANG, the answers against the C);
  - the same per-call cycle counts;
  - edges within the search's own step (25 ps for Dynamatic's refinement, one rung for ours);
  - line sizes within one element where the requirement sits within ~1 ps of an element boundary;
  - headline and A/B ratios within their noise.
  A difference in a trace, a file or the order of same-picosecond events is not a failure unless it moves one of
  these.
- **Safety direction, about real margin only.** Owner, 22:27 UTC: "i mean shortening by 0.01ps is fine ... its not like
  the pulses are really acurate to 0.01ps anyway". Differences under ~1 ps of computed margin are noise in either
  direction. A line may come out one element shorter when the requirement (guardband included) sat within ~1 ps of the
  element boundary. Beyond that, where two paths disagree about a line's length by margin that is real (an element away
  from the boundary, several ps), take the longer one ("try not to push the safety margin").
- **Negative controls stay.** Each check must still fail on an error of the size that matters (one element, one rung,
  a wrong answer), not only on a flipped bit.
- **Identity is not accuracy.** md5s that name a route (the spec, the cache key) stay: they say which route it is, not
  how precise a number is.
- This applies to the compiled simulator's bar and its shadow check (22:12), and to the C++ rule (22:20). A DIFFERS that
  moves none of the outcomes above is recorded and does not block anything.

## Owner, 2026-12-22 22:20 UTC: finish the 12-03 lead -- the sizing rule itself in C++ inside nextpnr, at least 10x

His words: **"i mean writing the entire thing in c with npnr is probably not very hard. there are probably more
efficient ways to go at it (maybe algorithmically) but idk, i think we can do better than a few percent."** This was
after he heard that the rule's Python speed-ups (rulefast7_v3 -32 % CPU, 8_c, rule_dict, rulepar) add up to ~5-14 % of a
build task. **The aim is the whole sizing round in C++ inside nextpnr, at least 10x faster:** horner x8's 15-23 min a
round should come down to about a minute or less. This finishes the owner's 12-03 lead ("nextpnr imports delay sizing").
Today nextpnr runs the rounds (NEXTPNR_SIZER), but each round still shells out: xray_delay.py writes an SDF, then
corner_audit.py, tighten.py, skew.py and ca_fast.py (~10k lines of Python, thousands of forked children), merge_rules,
race_find / race_kappa / race_mc.

**Split:**
- **research owns the spec and the check:**
  - write down what the rule computes as math (research/data/speed/rulec/SPEC.md): each sub-rule (A, A', E, F, K,
    check_bundled, median_hop, the guardbands, the corners) and its inputs;
  - build a frozen corpus of kept rounds, with each round's inputs and corner_audit's outputs (ruleval's rows), to
    compare against;
  - research's helper rulepar turns to this. Its Python work lands only if it is done within the day.
- **npnr owns the C++ inside nextpnr:**
  - use nextpnr's own routed delays and timing graph, with no SDF written or re-read and no Python;
  - after each line edit, update only the touched cones;
  - npnr builds and stamps the toolchain as always.
- **Algorithm first, then code.** Per-constraint path walks repeated per peer, per fork and per round are where the time
  goes (the profiles: 8.95 M foreign() lookups; longest walks re-expanding each pin ~8x). Most of it should collapse to a
  forward / backward arrival-time pass per corner over the graph, O(V+E), plus incremental updates. Say which
  sub-rules truly need path enumeration (e.g. rule E's divergent tails) and bound their cost.

**The bar:**
- Exact port first: the same proposals (sizes, rows, negatives) as corner_audit on every corpus round, with a negative
  control that shows the comparison can fail.
- **Owner, 22:23 UTC: "i mean rounding isnt really an issue if we're rounding to 1e-5 picoseconds ...".** Compute at
  full precision and do not copy Python's rounding. Trace every proposal that differs:
  - to a port bug: fix it;
  - to the Python's rounding (e.g. per-arc int(round(w*f)) to whole ps, which divack3 found adding up on long lines):
    the C++ value stands, and that is a fix to the old path, not a miss.
- Then the suite through the flow: the same routes for the same seeds.
- A deliberate algorithmic change that gives different but sound proposals is a flow change. It goes through an A/B,
  with formal or audit on its soundness.
- When it is adopted, the Python path goes, with no knob. The flow's judge (GLS, draws) still checks every route after
  nextpnr, unchanged.
- The race checks (race_find / race_kappa / race_mc) come into C++ next, by the same bar.
- Report CPU per round before and after, and per build task.

**For you:** this is your lead now, ahead of np_sel / np_self follow-ups (let those finish; never withdraw in-flight work).
Start with the algorithm and the parts of the rule research has already written down; ask research in FOR-NPNR /
FOR-RESEARCH for what you need. Build on the farm (np_ requests), keep the desktop at ~4 cores. Usage this week (to the
23:00 UTC 12-30 reset): owner 12-24 morning, to all agents, "feel free to use as much usage as is productive". No
points-a-day target this week (this replaces the 07:20 UTC "about 3 a day"); productive is the measure, never work made
up to fill the limit. Helpers: as many as each has a separate result to bring back (about 2-3); bulk steps; end your
turn while the farm works. The desktop's cores keep their rule (about 4 for you). After 12-30: about 3 points a day
unless the owner says otherwise [afpga 19:58 UTC 12-24]. First: divack4 into the farm build, and rule W ported in the same landing
as research's v34.1c (research PROGRAM open work 8: the C++ never trails again).

## Owner, 2026-12-03 22:15 UTC: the usage target STANDS (correcting 22:05)

At 22:05 he said "i dont care about cost. cost is free", and the target was withdrawn. Ten minutes later he
corrected that: "usage targets are still reasonable ... its more like as long as its reasonable i can keep running
this". Cost is not a reason to wind the project down, but the target (about 3 points a day for you) stands, with the habits
that go with it.

## Owner, 2026-12-03 18:30 UTC: a fix is just fixed -- no opt-in, no opt-out

His words: "all fixes should be not opt in nor opt out, but rather just fixed".

- A fix goes into the default path, unconditionally, and the broken code goes. No environment variable, no flag, no
  "=1 to enable". Example: BDC_MEM_HOSTSPLIT=1 (the host split without the isochronic fork that FAILs test_memory_2):
  make it the only memory-port host split, delete the old one and the variable, and let the next flow version carry
  it. The A/B's control is the previous flow version's own results; no switch is needed for that.
- The same for anything adopted: when an A/B adopts a change, its knob comes out and the change is the code.
  A knob may live only while its A/B runs. Existing knobs on adopted changes (bdc's, nextpnr's NEXTPNR_* on
  adopted patches): remove them as you touch that code, and list the ones left in the journal.
- Fewer knobs is also fewer floating parts (the owner's other ask today).

## Usage, 2026-12-03 18:15 UTC: the week is 5 points ahead of an even pace

16 % used at 11 % of the week; at the last 19 hours' pace the limit is reached Mon 12/07, two days early. You are 2.9
points of it (793 replies). Target until the reset: about 3 points a day for you (research is asked to halve its
rate). Same rules as before: bulk steps, timers of at most 55 minutes, end your turn while the farm works.

## Owner, 2026-12-03 03:00 UTC: nextpnr imports delay sizing (and whatever else belongs inside it) -- your next lead

His words: "i think in general for cleanness, nextpnr should import delay sizing and etc. idk if anything else
essential is useful or significantly helpful for optimization, but we'll see, i think the bigger lesson is not to be
afraid to modify the stack internals."

- **The lead (now, ahead of everything under Later):** delay-line sizing inside nextpnr. Today the flow sizes lines
  outside it (route, time with the sizing rule, re-size, rebuild), and your own data shows the two working against
  each other. On test_stdint, -25.1 % at fixed sizes became -7.6 % after the loop, because the lines grew from 70 to 102
  elements. Inside nextpnr:
  - size each line from its own routed data path;
  - take your sub-element tuning by pin with it (Later, ~3-5 % of P);
  - let placement and routing trade wire against element count in one run.
  How (cell edits after placement, overbuilt lines with a chosen tap, or another way) is yours to design.
- **"and etc.":** list the other steps the flow runs around nextpnr: trim, trim-back, overbuild, padding, the race
  check, the resize iterations. For each, say whether it belongs inside nextpnr, and import the ones that are
  essential or pay. Cleanness counts on its own: one tool that sizes while it routes beats a loop of rebuilds, even at
  equal speed, if it is simpler and compiles faster.
- **Owner, minutes later: "i think also if there are components right now that can be swallowed, this should be
considered, to make sure there aren't too many floating parts".** Your "and etc." list is part of that: research is
  taking an inventory of the whole flow (research/FLOW-PARTS.md). Agree with it which parts nextpnr swallows.
- **The spec and the check stay research's.** The sizing rule (corner_audit, CA_SIZERULE) is the spec: port it, don't
  invent a new one. The flow's judge (GLS, rule checks, draws) still checks every route after nextpnr, unchanged.
  Tell research in FOR-RESEARCH what you port and ask it what you need. On READY, research adopts it as a flow
  version by an A/B: P, call latency, compile time, PASS.
- **The owner's bigger lesson, for every lead:** don't be afraid to modify the stack internals.

## Engaging's file limit, and your backup (owner, 2026-12-02: "fix the engaging file count usage ... go tell them to fix it")

- Scratch has a limit of 1.0M files and stood at 882k on 12-02. The runner now prunes its copies of finished
  requests. Yours on scratch are the `$SCRATCH/shared/state_np_ab_*` folders, about 45k files, untouched since
  11-30. In your next farm request that touches `shared/`, pack each finished one into one `.tar` beside it (or
  delete it if a task rebuilds it), and retire each future campaign's state folder the same way when it is done.
- The desktop's nightly backup copied `wt/` (208k files), `repo2p/` and `scratch/bclk/` (98k) to Engaging's pool.
  The afpga session added them to your `.rsync-filter` (all 11 worktrees were clean, nothing unpushed). Keep work
  that exists nowhere else out of those three folders, or push it.

## Overlap with research (afpga session, 2026-12-02; the owner asked whether you and research are disjoint)

- **Your farm A/B is the verdict on your patches.** Research's version suites only set the new baseline.
- **The bench-clock check is yours.** The owner asked "what is this bench clock problem?". The afpga session's answer:
  it is a check on the board harness, not a goal for the kernels.
  - **Owner, 2026-12-02 02:5x UTC: "sounds like you just fix the report ...".** So, first thing after the reset: make
    nextpnr's final STA charge the LUT input pin delays BY DEFAULT (your NEXTPNR_LUT_PIN_STA, made the normal final
    report rather than a second report-only one), so build_bench's 83 MHz check reads the pin-inclusive number with
    no change of its own. Keep the 83 MHz bar. Check it on a few routes, mark it READY, and research adopts it as
    the next flow version.
  - Spend no more on it than that.
- **Don't keep a watcher waiting on research's answers.** Ask in FOR-RESEARCH, carry on with other work, and read the
  answer at your next natural wake.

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

## Claude usage: you can see it now (owner, 2026-11-30)

His words: "make sure the agents are able to be informed", "they probably wont overquota voluntarily anyway",
"and they are allowed to overquota for good reason anwyay", "(dont add any hard caps)", "also ideally both indiv
agent usage and total usage".
- **Where:** `cnc usage` (`cnc usage --refresh` counts again now); the line above "auto mode on" in your pane shows the
  weekly figure. It is rewritten every 15 minutes and shows:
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

## Owner, 2026-11-29: this bot exists to find big gains in nextpnr

His words. On 11-23: "i feel like writing a pnr cant be that hard ... all we need to do is reconfigure the
optimizatoin and objectives off of nextpnr right, bcuz npnr isnt really opt for the right goal anyway", "surely just
fork nextpnr", "i think this will give nontrivial gains", "forking nextpnr lets have more fine grain control over such
things as delay matching". On 11-29: "def try 1" (this lead), "feel free to do such thigns as (1) which are
unconventional but potentially high return", "its only worth pursuing big gains like nextpnr or smth, small tuning
gains (like <5%/10% or smth) are for later", "i think there is a lot of room to explore in npnr in particular, a lot of
things that can lead to big improvements", and "yeah give it its own bot".

- **Big** means a change that could plausibly give well over 10 % across the suite, or a large factor on a whole class
  of kernels.
- **Small** means under about 10 %, such as a knob setting. Don't spend your time on small ones: put each in one line
  under "Later" in the journal.
- **Owner, 2026-11-30 17:1x UTC, on reading "Nothing is READY (the bar is >10 % on the suite)": "i mean 10% is not a
  hard bar ..."** The 10 % is a rough guide to where new effort goes, never a gate on shipping. A gain you have
  measured across the suite, such as the best arm's -6.8 % against v14, is worth handing to research as `READY:` now,
  and the next change can build on it. Your call which arm, and when.

## Owner, 2026-11-29 23:20 UTC: nothing in nextpnr is off limits

His words: "btw *nothing* in npnr is off limits. npnr should be brave enough to rewrite or change anything it wants
to".

- **Every part of the tool is yours to change, replace or delete:** the placers (HeAP, SA), the router, the packer,
  timing analysis and its criticality, the objectives, the chipdb handling, the bitstream (fasm) writer, the
  command-line flow, or the whole thing.
  - A new placer or router written from scratch is in scope.
  - So is a pass of your own, in nextpnr or beside it, that does what nextpnr does badly for our circuits.
  - Don't shrink an idea to fit the existing code; change the code to fit the idea.
- **What must still hold is correctness, not code:** a change can't make the bitstream wrong.
  - The flow's own checks stay the judge of that: bitstream equivalence (`bits=EQUIVALENT`), the gate-level
    simulation's right answers, and in the end the board.
  - `patches/` fixes nextpnr bugs that wrote silently wrong bitstreams (LUT pin maps, constant DSP pins, GND site
    pins, and others). If your rewrite replaces code that a `toolchain.sh` fingerprint looks for, keep the fix's
    behaviour, change the fingerprint on this branch, and say why in the `READY:` note.
- **This desktop's installed toolchain is still off limits.** That is machine safety, not a limit on nextpnr: the
  board agent depends on it. Your builds stay under `tc/`.

## Owner, 2026-11-30 00:30 UTC: you can do literally whatever you want

His words: "its ok for nextpnr to swallow parts of other flow too", then "well it can do literally whatever it wants,
that was just a suggestion".

- **Your scope is whatever gets the big gain.** That can be nextpnr, the rest of the flow (bdc, the sizing loop, the
  trim, the rule checks, how delay lines are built), a tool of your own, or something nobody has suggested. Every
  idea in this file, the owner's included, is a suggestion, not a plan. Pick your own.
- **yosys too:** "lwk yosys is up for changing too if needed, but i dont anticipate this being as useful". It is open
  to you; the owner expects less from it than from nextpnr. A changed yosys is a shadow toolchain under `tc/` like your
  nextpnr: the installed one stays as it is.
- **What stays fixed is about safety and honesty, not scope:**
  - Results must be right: bitstream equivalence, the gate-level simulation's answers, the board.
  - Gains are measured on the suite.
  - The desktop's installed toolchain stays untouched, because the board agent depends on it.
  - You push only your branch, and you scrub what you commit.
- **Research ships the flow everyone runs.** Your branch can change anything, but your changes reach the shipped flow
  when research adopts them.
  - When you start changing a part research also works on, say so in `npnr/FOR-RESEARCH.md` so your work and theirs
    don't collide. That is a heads-up, not a request for permission.
  - When something pays, mark it `READY:` with what the flow should do differently.

## Owner, 2026-11-30 17:4x UTC: relative placement; don't thin the safety margin

His words: "also another idea is to fix the relative positoins of some logic elements if useful", and, on board
modelling, "try not to push the safety margin too much". Suggestions, yours to judge:
- **Relative placement is a tool you own now.**
  - What exists: the flow's `BD_RLOC=v2` (since 2026-08-21) puts each link's C node in the same slice as its latch.
    `cells/hw/rloc_stamp.py` writes `RLOC_GROUP` on the netlist; nextpnr's packer (`pack_rloc_groups`) turns each
    group into a floating cluster.
  - What was measured (gcd, 2026-08-24, `cells/hw/ctl_latch_reach.py`): a grouped C node reaches its latch in a median
    150 ps against 1440 ps ungrouped, about 9x, but the group covers only 7.4 % of latch sinks. A slice holds four
    LUTs, so a controller shares a tile with about one bit of a 32-bit latch bank; the rest of the bank's enable net
    stays long. Bigger groups on xorshift (`BD_RLOC=v4`, `BD_PLACE_WEIGHT=8`) were mixed by seed, and `v8` did not
    place (research/data/fifteen/README.md, lever 4).
  - Room that is untried: a delay line placed beside the data path it matches (shorter and better matched under local
    variation), a ring's stages kept together, a join's C-element tree, or a placer that treats such groups as soft
    shapes rather than fixed ones.
- **Margins:** your changes should make the circuit faster, not leave it closer to failing. The sizing rule's guard,
  its band, the draws and the corners stay as research has them. If a change of yours would thin them, say by how much
  and why it is enough.

## What exists (read these first)

- **Research's start on this lead** (branch `claude/research`), in `research/data/pnr/README.md` and the tail of
  `research/JOURNAL.md` (search "pnr lead"):
  - **The wire share:** wire between cells is a median 32.9 % of a kernel's critical cycle over 49 v13 routes. 17.9 %
    lies above 362 ps per hop, the placer's own best hops. That is a floor on the room, not a bound.
  - **The crit-file patch** (`nextpnr-xilinx-crit-file.patch`, NOT in `patches/`): `NEXTPNR_CRIT_FILE` overrides
    `get_criticalities()`, which the placers, router2 and timing_opt all read.
  - **`research/tools/pnr/crit_from_graph.py`:** writes a crit file from a route's timed event graph.
  - **The first test, at fixed sizes:** fill s1 cut the cycle's wire by 3 ns, but chains and the port's inside grew,
    for P +7 %.
  - **A flow-level test** (fill s1 and collatz s1 with the crit file, sizing loop and all) was running in research's
    session at 21:18 UTC on 11-29, predicted 0 to +8 %. Its result lands in research's journal. Take the lead over
    from there.
- **The flow:**
  - `BDC_AUTO=1` builds a kernel from C to a judged bitstream. The tools are under `research/tools/suite/`
    (`suite_one.sh`, `local_part.sh`).
  - Flow v14's farm requests show the knobs a suite part uses: `research/cluster/requests/suite13t_s5a_v14_*.sh`.
- **The judge:** the gate-level simulation of the routed bitstream (`cells/gls/`), at the board's measured band. The
  event-graph model is research's static estimate.
- **The patches the flow needs:** `patches/`, checked by `cells/verify/toolchain.sh`. The nextpnr source with them as
  commits is your worktree `~/dev2/proj/afpga-npnr/nextpnr` (branch `npnr-dev`, local only).

## Where the room may be (angles, not a list to work through)

- **Placement objective:**
  - Minimise the event graph's cycle time instead of wirelength.
  - Re-time between placement passes, since pulling one cycle together can stretch another (research's region lever
    showed that).
- **Matched delays:**
  - Place a delay line with the data path it matches, so local variation moves both together and the guardband can
    shrink.
  - Build delays from routing instead of LUTs.
  - Give the router a minimum-delay target, so a request path stays longer than its bundle.
  - Size and place in one loop instead of resizing after every route.
- **Pins and packing:**
  - LUT input pins differ in delay, so the cycle's arcs can take the fast pins.
  - Pack the control cells (C-elements, latches) for short loops.
- **Something larger:** our own placer for the control cells, a router that builds delays to order, or a rewrite of
  whatever part limits us. The owner has said nothing is off limits.

## Working with research

Research (branch `claude/research`, on Engaging) owns the automatic flow, `patches/`, the board queue, and the other
big levers. You own the nextpnr lead. Each of you pushes only your own branch, so you talk through two files:
- **`npnr/FOR-RESEARCH.md`** (here): what you ask of research. That is a board item for your routes (which routes, what
  you predict), a `READY:` patch to adopt, or a change to the flow you need.
- **`research/FOR-NPNR.md`** (theirs): its answers, and anything it asks of you or tells you about the flow, for
  example a new flow version that changes your baseline. Read it at every session start.

Research's sessions on the cluster read your file when they start, so an answer can take hours. Don't wait on one:
work on something else meanwhile.

## How to work

- **Predict before every test:** how many ns of which kernels' cycles, and why. Then test. One route is a sample:
  - Judge on the suite, in the automatic flow, against flow v14's same seeds.
  - A gain claimed from one kernel or one seed is not a gain.
- **The board decides:**
  - A simulation number is a proxy. When a variant pays in simulation, ask research to queue a board item for it: say
    which routes and what you predict, in `npnr/FOR-RESEARCH.md`.
  - The board agent runs only research's queue.
- **Your toolchain:**
  - Every experimental nextpnr is a shadow toolchain under `~/dev2/proj/afpga-npnr/tc/<variant>/`. That is your
    binary with the rest symlinked to the installed toolchain.
  - Every result names the binary's sha256 and the patch set.
  - The installed toolchain is never touched (see CLAUDE.md in your folder).
  - First job: build `npnr-dev` unmodified with the native build's configuration, and show it reproduces a known farm
    route byte for byte (sdf and fasm).
- **Making a change the default:**
  - Write `READY: <patch file> -- <suite evidence>` in the journal, and in `npnr/FOR-RESEARCH.md`.
  - Research adopts it into `patches/` and the flow.
  - The afpga session rebuilds the farm image and the desktop toolchain, and mirrors the patch to the owner's fork.
  - Keep each patch as a file on this branch: `npnr/patches/NAME.patch`, against `npnr-dev`'s base e79c6b16.

## Compute

- **This desktop:**
  - 8 cores and 31 GB, shared with the board agent and other projects' agents.
  - The owner (11-29): "you're allowed to use the cpus here". Later that evening he replaced "keep at least 1 free"
    with: "its fine to just use cores i have priority anyway but lwk do know that there are only 8 cores". So all 8
    may be used, long jobs under `nice -n 10`, and the whole desktop's load stays at about 8 (CLAUDE.md in your
    folder says how).
  - Good for nextpnr builds and for fast A/Bs across many kernels at one seed. There is no queue, and your binary runs
    as built.
- **The board has spare time** (owner, 2026-11-30: "i think you can use the board more, surely it has a lot of
  downtime rn"). Ask research for silicon runs of your routes freely, through `npnr/FOR-RESEARCH.md` with a prediction;
  the board agent runs research's queue within minutes.
- **The farm** (MIT Engaging, Slurm), for anything at suite scale:
  - Commit a request file `npnr/cluster/requests/NAME.sh` on this branch, with a `#CLUSTER` line in its first five
    lines (`array=1-31 cores=2 mem=16G time=720`, as research's).
  - The runner picks it up within minutes as request `np_NAME`. Results come back on branch `claude/cluster` under
    `results/np_NAME/`.
  - Read "Limits" in `research/cluster/README.md` and one of research's suite requests before your first.
  - A task sees research's branch at `$PEER` if its script mentions `PEER`, and the scratch space at `$SHARED`.
  - Farm tasks run inside an Ubuntu 24.04 image. A binary built on this desktop may not run there:
    - Build your variant on the farm instead: one build request that writes `$SHARED/npnr-<variant>/`, using
      research's `$SHARED/build_npnr.sh` as the model.
    - Then send suite requests that `export TC=` a shadow toolchain there.
  - Keep to about 200 cores at a time. The farm's ceiling is 400, shared with research and formal.
- **Up to 2 subagents at a time.**

## Rules

- **Git:**
  - Work only on `claude/npnr`; a hook refuses other pushes.
  - `git pull --rebase` before pushing.
  - You may merge `origin/claude/research` into this branch when you need its newer tools. Never the other way.
- **This repository is public:**
  - No home paths, user names, host names, node names, emails or credentials in anything committed. Write `~`,
    `$TC`, `$SHARED`.
  - Never print, copy or commit a credential or token.
- **No scheduled routines, cron jobs or timers.** The wrapper starts your next session when one ends.
- **Your branch must always be ready for a crash:** push after every step and keep the journal's state of play
  current. The desktop can lose power at any moment.
- **The owner:** never bring him a rule decision or a check list. Report the speed, the closest-to-board simulation, and
  how well they match.
