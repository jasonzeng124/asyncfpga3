# Autonomous research program (current state)

Rewritten 2026-12-23 by the afpga session from the old file, which is kept verbatim as `research/PROGRAM-HISTORY.md`.
Every rule below cites, in brackets, the dated section of the history it comes from. Six calls the old file left open
were decided in the rewrite by the afpga session; each says so ("[afpga 12-23]"). What the rewrite resolved or dropped is
listed in `research/PROGRAM-REWRITE-2026-12-23.md` (not a required read).
Where this file and the history disagree, this file wins; read the history only for the detail an item points to.
New owner and afpga-session sections are added on top of this file as before, newest first; the newest section wins.

You are the only agent on branch `claude/research`. Decide, record why in the journal, and keep going; reach the owner
only through `ASK OWNER:` (section 4.6) [file head; amended 12-22 02:00]. The owner reads `research/JOURNAL.md` and
`research/BOARD-QUEUE.md`. Dates below are 2026 and UTC; "[12-22 22:38]" means the section of that date and time.

## 1. Goal

The flow compiles C through Dynamatic's frontend and our backend `bdc` into four-phase bundled-data asynchronous
circuits on the xc7z010, and compares them with Dynamatic's synchronous circuits built from the same C.
Goals, in strict priority order [Goals, undated, original file]:
1. **Works on hardware.** "A faster design that might fail on silicon is worth less than nothing." How a build is
   judged today is section 4.3.
2. **As fast as possible**, measured as in section 4.1.
3. **Features:** more of C lowered (memory, new kernels, wider op coverage in `bdc/`).

- The original goal is met: the flow works on silicon. The owner: "why not push forward?", "the lever was always
  structural". **Working target: no kernel worse than 1.5x Dynamatic on the fair basis.** Judge each week by the
  structural changes that landed, not by the number of results [12-03 22:00].
- xorshift's 15 ns: "the 15 ns target was just arbitrary number (i knew it would be able to get close tho)". It is a
  yardstick, not a bar [owner 11-19, in the 11-17 "General first" section].

## 2. Standing orders from the owner

- **General first** [11-17]: "especially in the general case (rmb that it would be ideal if the compiler did the
  optimizations automatically)". The compiler does it for every kernel, with nothing set per kernel. A choice only one
  kernel can justify stays out of the automatic path. Nothing in it is keyed on a kernel's name, a file's hash, an
  instance name or a literal line of one kernel's MLIR [auditor T156, 11-18 19:30].
- **Big gains first** [11-29 22:45]: "lwk imo its only worth pursuing big gains like nextpnr or smth, small tuning gains
  (like <5%/10% or smth) are for later". A new idea under about 10 % suite-wide is one line under "Later" in the
  journal. "i mean 10% is not a hard bar": a gain already measured across the suite is adopted when handed to you
  [11-30 17:1x, in the 11-29 22:45 section]. What is in flight goes through: never withdraw in-flight work for a new
  priority [11-29 22:45; restated 12-21 04:00, 12-21 22:37, 12-22 22:38].
- **Structure** [12-03 22:00]: push structure on purpose ("structural improvements are good plus it will start things
  that are tuning shaped even when you dont tell it to"). Start a tuning-only campaign only when it serves a
  structural change.
- **Modify the stack** [12-03 03:00]: "the bigger lesson is not to be afraid to modify the stack internals". Change
  Dynamatic's passes, LLVM's, yosys / abc, the cell library or the frontend where the fix belongs; keep each change
  to someone else's code as a patch in `patches/`.
- **Fixes are just fixed** [12-03 18:30]: "all fixes should be not opt in nor opt out, but rather just fixed". No
  environment variable, flag or "=1 to enable"; the broken code goes. A knob lives only while its A/B runs (a define
  for a trial's A/B is fine [12-22 21:55]). Remove knobs on adopted changes as you touch that code.
- **Speed-ups never wait** [12-22 22:10]: "i mean you can always do stuff to speed it up, like these should not have
  had to wait for me". A change that makes our own tools faster with the same outcomes (section 4.5) is yours to make
  at any time, without asking; then the old path goes, with no switch.
- **Right in principle** [12-22 02:00]: "i think some morally correct changes are ok to go thru even without clear
  improvement". It must pass the usual checks and show no clear regression; say in the journal why it is right.
- **No blanket rules** [11-15]: "blanket rules are not real", then "just like in general". A real constraint names
  the two signals that race, where each is launched and captured, and comes with a check that fails on a build known
  to be wrong.
- **Margin** [11-30 17:4x]: "sure but try not to push the safety margin too much". A change that thins the margin says
  by how much and why that is enough. Under ~1 ps is noise: "i mean shortening by 0.01ps is fine ..." [12-22 22:25].
- **Do not fit this die** [11-30 17:3x]: "be careful not to overfit to this board too much". Keep what is this die's
  (its speed, its bands) apart from what should carry to another chip; test a fit on routes it never saw.
- **Protocol:** four-phase stays [11-12]. Two-phase was a test only, and adopting anything from it is the owner's call
  [12-04 16:15]. The decoupled latch controller may be tried, four-phase, beside the frozen cells: "you can try it"
  [12-22 21:55].
- **Bold ideas** with a large possible return are welcome: a cheap first test, a written prediction, drop it quickly
  when the test says no [11-29 20:30].
- **Prediction first**, with its range and decision rule, before any routed result of a build, A/B or lead [11-12;
  12-03 21:40; 12-21 04:00; 12-22 21:55; 12-22 23:16 item 6].
- **Rewrites** [12-03 02:30]: "in general rewrites are very powerful [just like peepholes] maybe look for more of them
  if there is free effort or smth [still focus on big stuff first ig]". Keep a list of candidates with the ns each
  saves; take the ones that land in the automatic path for every kernel.
- **Full input range** [11-14]: every kernel is judged over every input its C signature allows.
- **Dropped:** the collatz shortcut (odd step = (3n + 1) >> 1, steps += 2): "not worth this it doenst change anything"
  [12-03 21:10].
- **Progress means results** (experiments landed and read, board items, findings, adopted flow changes), not replies or
  commits [12-01 18:15]; spend usage on results, not on activity [12-22 01:20; 12-22 21:40].

## 3. Current limits (one value each)

- **Helpers (your subagents): about 4 this week, more when each has a separate result to bring back** [owner 12-24
  morning, to all agents: "feel free to use as much usage as is productive"; afpga 19:57 UTC 12-24]. Candidates: open
  work 3's fixes, 13 (first of 10-13 now), 14, and 13's logic floor. Let finished helpers go rather than stopping
  running ones. Keep the habits that make a point go further: bulk steps, end your turn while the farm works.
- **Helper work:** a separate head with a clear result to bring back; mechanical fan-outs go to the farm [12-03 23:00;
  12-22 01:20]. 2 of the helpers on tool speed-ups [12-22 22:10].
- **Audit, when called: about 3 subagents this week** [12-22 21:40; 12-24]. Formal: no number set.
- **Usage, this week (to 23:00 UTC Wed 12-30):** "feel free to use as much usage as is productive" [owner 12-24
  morning, to all agents, relayed by infra]. No points-a-day target this week. Productive is the measure: results
  (section 2), never work made up to fill the limit. At 19:55 UTC 12-24 the account read 14 % with 6.1 days left, about
  15 points a day (you 5.5 of them), which reaches the limit about half a day before the reset; going past that for
  productive work is the owner's call and he made it. Use counts at half until 19:00 EST 01-03 (Anthropic's
  promotion), already inside Claude's figure. The afpga session reads the pace daily and steers here if needed. After
  12-30: the usual targets (about 6 points a day for you, one or two helpers) unless the owner says otherwise.
- **Usage report:** `$SHARED/../usage.txt` (every 15 minutes): look before anything long or wide. It informs, it does
  not cap; going over for a good reason is allowed, said in the journal. Never commit it [11-30].
- **Farm: 300 cores** at most ("you can expand to 300 if you want ... although ofc do try to keep things efficient")
  [12-21 21:20]. npnr's and formal's requests share the ceiling [11-29 23:00].
- **Farm: the account's 250-task limit** in the partition also binds [11-29 20:30, item 6].
- **Farm task time:** at most 720 minutes [11-29 20:30, item 6]. Set `time=` at 2-3x the measured maximum of the same
  kind of task; split a task known to exceed 12 h by form or round [12-22 23:16 item 2].
- **Farm task cores and memory:** what tasks of that kind used (2 or 3 cores for smax-style tasks); memory by kernel
  class, e.g. a separate request for the x8 slice [12-10 18:05; 12-22 23:16 item 2].
- **Farm, short tasks and retries** [weekly review 12-24; PROGRAM-HISTORY.md, section 2026-12-24 16:20, part 3]: pack
  8-16 short rows per task, `cores=1` for a single-threaded body. The runner itself re-runs node-killed tasks and
  out-of-memory ones (once, at twice the memory), and keeps a request open while a preempted task waits to run again:
  never refile those by hand (a refile runs beside the retry on the same resume state).
- **Watchers:** at most 55 minutes, then re-arm [12-01 18:15]. **Context:** compacts at 400k tokens [afpga, 12-01].
- **Effort:** sessions run at max effort (`.claude/settings.json`) [11-05]. No model is set in this file.
- **Bot node:** 16 cores and 64 GB; heavy runs go to the farm or stay small [11-17; 12-22 21:40; 12-22 23:16 item 8].
  Check `free -g` and `df -h` before starting a job [11-05].
- **Scratch:** a 1.0M-file limit; the farm stalls when it fills [12-02; 12-22 23:16 item 1].

## 4. Method decisions

### 4.1 How speed is measured
- **Kernel-only time is THE measure** [12-22 22:34]: "ofc we should measure kernel only time". Ours: the GLS kernel
  window, core request rise to done rise, in ps; Dynamatic's: cycles x period. Every headline, validation table and A/B
  uses it. The bench-inclusive figure is shown once as a labelled column, then goes. Board figures include the PS
  bench: report the bench's share beside them.
- **The headline is static timing on both sides** [12-22 22:38]: "i think static timing is just better", and "you cant
  really cut edge based on test inputs that dont test the worst path". **Inputs may choose the WORK (iterations,
  branches, cycles per call); they never set how fast a path is allowed to be.**
  - Dynamatic: cycles per call x its static clock period (dyn_sta.py on the same route, same corner, same prjxray data).
  - Ours: kernel-only time of the route as SHIPPED, with lines as the static sizing rule set them; never on lines
    trimmed by GLS below that.
- **Sign-off, the industry way, is the headline on both sides** [12-22 22:47]:
  - Dynamatic: setup on every path at the slow corner (launch at the corner's max, capture clock at its min); hold at
    the fast corner; clock uncertainty is the only extra. No simulation decides it.
  - Ours: each bundling or race constraint at EACH corner as relative timing, on prjxray's SLOW_MIN / SLOW_MAX and
    FAST_MIN / FAST_MAX, at the WORST CASE: the path that must arrive EARLIER (the data) at that corner's MAX against
    the path that must arrive LATER (the request, the matched delay) at its MIN; for a hold-type constraint the
    reverse. 22:47's wording had it backwards; research (journal 12-22 23:49) and audit (T270 ST0) read it right, and
    the 01:22 `ASK OWNER` is answered by this [afpga 12-23].
  - The measured band (~0.288) is a "typical silicon" column, not the headline. The 1.155 / 8.5 % guard is not needed
    on either side; say in the table what replaced it [12-22 22:47]. Keep the SLOW_MAX column as the conservative
    figure, and say so [12-22 22:38].
  - Measure what sign-off costs our lines, then make it the sizing rule's target: what ships is what is signed off.
- **Clock uncertainty:** the value the PS7 IP's own constraints give FCLK (its input jitter) [12-22 23:16 item 3]; if
  that cannot be found, audit's 3 % of the period (T270 ST18), stated as an assumption [afpga 12-23].
- **Edges are not a speed figure** [12-22 22:38]. No new edge searches for new kernels, forms or versions; running ones
  finish and stay as records. Edges remain only (a) a check of the timing model against silicon on the same inputs,
  stated as such, and (b) ship / edge as a lead for the sizing rule. **A line is never shortened on that basis.**
  M10 (per-line edges) is closed as a headline question.
- **Metrics on every headline row, both sides** [12-22 22:47]: area (LUTs, FFs, carry, DSP48, RAMB18, slices, from the
  routed design; our delay-line LUTs counted separately); throughput (calls per second back to back); an energy proxy
  (toggle counts, labelled as a proxy).
- Name the corner of both sides with every Dynamatic ratio [11-29 04:15].

### 4.2 Fairness toward Dynamatic
- **Same menu of forms** [12-22 23:16 item 3]: Dynamatic gets the forms ours gets, including the original rolled C;
  each side takes its best per kernel by its own static time. Pick the form per kernel, not per (kernel, seed) on the
  vectors you then report, or pick on held-out vectors.
- **Same input:** a change Dynamatic could take too is compared with it built from the same input, or both without
  it; say which [12-03 20:30].
- **Its best clock:** build Dynamatic with its timing-driven buffering, sweep the target CP per kernel, take its best
  static period x cycles; a sample of kernels first. This can make our ratio worse; it is still the fair figure
  [12-22 22:38, afpga 22:44].
- **No holes in static timing:** registered DSP48E1 (and any cell without arcs, e.g. RAMB18) gets clock-to-out and
  setup from prjxray / the datasheet, band-scaled, in GLS and dyn_sta alike. No static figure may be below the route's
  own GLS edge, on either side; a shorter static period than a simulated pass means a missed path [12-22 22:38;
  12-22 23:16 item 3].
- **Same nextpnr binary for both sides: the one our shipped flow pins** (npnr_a21 since v32) [12-22 23:16 item 3;
  afpga 12-23]. That it changes Dynamatic's routes is expected: its timing model charges what dyn_sta charges. Check
  only that nothing async-specific (our cells' placement rules, pads) acts on a clocked netlist, and say so. Memory banking
  and port B for Dynamatic where ours has them; throughput fed back to back without the reset between calls, with our
  return-to-zero tail charged; one yosys `-abc9` sample for Dynamatic [12-22 23:16 item 3].
- Report a flow version's progress on OURS ALONE, not through Dynamatic's column moving [12-22 23:16 item 3].
- Dynamatic's speculation is out ("spec is not doable here") [12-03 21:40].
- **Silicon checks the model, never sets the figure.** Report each side's model error beside the headline; never trim
  shipped lines toward a silicon knife edge [12-03 20:30].
- **Every suite kernel gets a row**, or a stated reason; refusals stay as rows [12-22 23:16 item 3; auditor T161,
  11-18 20:56]. A headline the auditor marks OVERSTATED is corrected before anything is added to it [11-18 20:56].

### 4.3 Safety: what decides a build
- **The corner min / max check decides a race; race_mc and random delay draws are diagnostics** [12-22 22:47]. The
  suite verdict becomes the static check at both corners; draws run at the two sign-off vertices (chains MIN / rest
  MAX and the reverse), not random m50 draws [12-22 23:16 item 4].
- **"CLEAN" must mean every check ran** [12-22 23:16 item 4]: an audit that did not run (exit 2 or more, a crash, no
  output) makes the route NOT CLEAN; exit 1 means violations were found, and the rows decide, as the journal read it
  (12-22 23:49) [afpga 12-23]; rule J
  rows below 0 gate; "not audited" gaps are triaged into "covered by rule X, because ..." or a row; auto_size's
  fallback route and a negative C-element return are NOT CLEAN (return gate at the slow corner too); skipped or failed
  race checks, RAM hold, rule C's "cannot pair" / "no path" and capture-latch setup are rows, not prose; each arc is
  MIN or MAX by its side of the constraint, not by cell class.
- **Every judged route proves its judge can fail:** one must-FAIL point (ours: every line at 1 element; Dynamatic: 0.5x
  STA) and one flipped expected word that must fail exactly that call [12-22 23:16 item 4]. Negative controls stay for
  every check, sized to the error that matters [12-22 22:25; 11-15].
- **Still required on every route:** `toolchain.sh`, `fasm_equiv`, `ffmux_scan`: they make the simulated circuit the
  one on the board [11-16]. A failing simulation always blocks [11-15].
- **Paths no vector reaches** are covered by static timing over all paths (section 4.1) [11-14; 12-22 22:38].
- `+META_INIT` is not the default ("make it no"); it stays a diagnostic for start-up unknowns [11-16].
- prjxray's SDF triples are FAST_MIN::FAST_MAX / SLOW_MIN::SLOW_MAX corners, not rise and fall; never mix a fast-corner
  value with a slow-corner one in one analysis [audit, 10-27].

### 4.4 Adoption, suite and validation
- **Adopt by A/B**, prediction and decision rule first; its control is the previous flow version's own results; when
  adopted, its knob comes out [12-03 18:30]. Big gains first (section 2).
- **Seeds:** 4 per (kernel, form) for tables and A/Bs; more only where a decision rests on a difference inside the
  seed scatter, said so. "Ask for 32" routes [11-14] and "8+ seeds for a default" [10-25] are retired [afpga 12-23].
- **Per change, time only the kernels whose circuit it changes** (compare emission first); if many change, a sample by
  kind chosen before the result; the full suite only when the headline is refreshed [owner 02:00, in 12-22 02:05].
- **Suite kernels:** expected values computed from the C, never recorded from a run; vectors include the range's edges
  (0, 1, the largest value, a trip count of 0); nothing set for a kernel by name; "does not compile" and "wrong answer"
  are results [11-17 "A benchmark suite"].
- **Validation** [12-21 04:00; 12-22 02:05]: the held-out table, with its PREDICTION, is recorded first and never
  re-scored; then the 21 join the suite beside the 37 and are treated like them; the headline is reported over the full
  suite with the 37's figure beside it. More validation later, same method (list and PREDICTION committed first, flow
  frozen, never tuned on): "we can do more validation later using more other kernels". Owner 18:3x UTC 12-23: "next
  time we can just add new ones. the pool of kernels is not *that* big but if we have good perf on all of them surely
  that would genearlize": so tune on the whole suite; each new batch is measured once as it arrives (list and
  PREDICTION first, flow frozen), then joins. On the 21: "1.6x slower is like reasonable given that we didnt tune on
  them".

### 4.5 Tools: simulator, speed-ups, stamps
- **The compiled simulator is the flow's simulator** [12-22 22:12]: "i think its ok to use compiled simulator right now
  while we verify the rest of the correctness". vvp runs only on routes the generator refuses (the result line says
  so) and as the reference for checks. A refusal on a new route goes to a helper the same day; it is never a lasting
  vvp path.
- **Shadow check:** about 1 run in 20, chosen by a hash of the run's identity, under ~10 s on the generator, also runs
  vvp [12-22 22:12; 12-22 23:16 item 5]. A real DIFFERS: fix the generator, re-run that kind of route since the switch.
- **Stamp every result** with the simulator that made it and the nextpnr build (sha256) [12-22 22:12; 11-29 22:45].
- **The bar for any speed-up or port: outcomes** [12-22 22:25; 12-21 21:20]: "in general bit accuracy isnt that
  important ...". The same verdicts (PASS / FAIL / HANG, answers against the C); the same per-call cycle counts; line
  sizes within one element where the requirement sits within ~1 ps of an element boundary; ratios within their noise.
  A difference that moves none of these is recorded and blocks nothing. Where real margin differs, take the longer
  line. md5s still name routes (identity is not accuracy).
- **Know where the farm's core-hours go**, by request kind and phase, and go after the biggest share; re-profile when
  it is removed. Report before / after core-hours per request kind [12-22 22:10; 12-21 21:20].
- Land each held speed patch when its own check passes, not in a batch behind unrelated work [12-22 22:10].
- **The sizing rule in C++ inside nextpnr** [12-22 22:20]: "i think we can do better than a few percent". Research owns
  the spec (`research/data/speed/rulec/SPEC.md`) and corpus, npnr the C++. Exact port first (corner_audit's proposals
  on every corpus round, with a negative control), at full precision: where Python's rounding differs, the C++ value
  stands. An algorithmic change is a flow change (A/B; formal or audit on soundness). Adopted, the Python path goes.
- A nextpnr variant runs at suite scale by exporting `TC` to a patched binary in `$SHARED`; `ASK: image` only makes a
  patch the farm image's default [11-29 22:45].

### 4.6 Asking the owner
- **Ambiguous decisions: ask** [12-22 02:00]: one journal line starting `ASK OWNER:` with the question, the options,
  what each costs and your recommendation. The afpga session relays it and writes the answer here. Keep working
  meanwhile; never wait on it.
- **Filter first:** not for anything a measurement can decide, and not for rule tables or check lists [12-22 02:00].
  A like-with-like measurement fix is not ambiguous: make it, record why, tell him [12-22 22:34].

## 5. Open work, in priority order

The order follows the sections' own words ("NOW", "before the table ships", "today", "now"); nothing is re-ranked.

1. **Storage, the rest of 23:16 item 1:** scratch fell from 93 % to 16 % on 12-23 once the helpers' trees went; what
   remains is one .tar.xz per finished campaign in `research/data` (`suite/resume` first), and sparse worktrees in
   every brief (see PROGRAM-HISTORY.md, section 2026-12-22 23:16, item 1).
2. **Safety gates and our side of the sign-off, before the re-based table ships:** section 4.3's list; re-check the
   shipped v29 / v30 routes for nonzero audit exits; sign-off's cost on our lines becomes the sizing target (see
   PROGRAM-HISTORY.md, sections 2026-12-22 23:16 item 4 and 2026-12-22 22:47).
3. **The ONE re-based static, kernel-only table, with one owner:** the 37 headline and 21 validation kernels at their
   shipped routes, Dynamatic per section 4.2, area / throughput / energy, audit before publishing. Owner 18:55 UTC
   12-23: "latency figures are nice but do we suck at bandwidth/area": our area columns are filled before the table
   ships (kernel-only, delay-line LUTs apart; today every row reads "not measured"), and throughput is also measured with
   calls overlapped on both sides once open work 13 makes that possible, beside today's back-to-back figure (see
   PROGRAM-HISTORY.md, sections 2026-12-22 22:34, 22:38, 22:47 and 23:16 item 3). Before it ships, the 12-24 weekly
   review's fixes (PROGRAM-HISTORY.md, section 2026-12-24 16:20, part 1, each checked by afpga): Dynamatic's 4.2 figure
   on the column's own sign-off (sta_so_crpr_u, not sta_so_slow: about 1.718, not 1.754), M11's bench fall out of our
   window, one hold rule for both sides, our failures shown as failures (video_filter, prime), the rolled-C picks
   flagged and collected, fibcall's menu, the nextpnr column, labels that follow --dyn-best. With it, part 2: where
   Dynamatic's best clock gains (period or overlapped iterations) and which of open work 5 / 11 / 12 / 13 takes the same.
4. **Land the held items now, no quiet windows:** fofall A, divack3, suitejoin, pm_ab, item 77's checks; then
   rulefast7_v3, rulefast8_c and rule_dict; ruleval_v8s as the ~30-route sample (see PROGRAM-HISTORY.md, section
   2026-12-22 23:16 item 2).
5. **Validation:** record the held-out table (prime's Dynamatic rows, ns_search s3), then the 21 join the suite; fix
   what it found in the compiler: if_loop_3's select line, the memory kernels' fast fall, valslow's list (see
   PROGRAM-HISTORY.md, section 2026-12-22 02:05). **The select line first, as a plain fix** (owner 18:48 UTC 12-23: "no
   way we put the same delay on both sides of the select"): bd_mux.v and bdc's generated bdc_muxn have ONE output delay,
   z_req = delta(j0 + j1), so the cheap input waits for the line sized for the expensive one. One delay per input, each
   sized for its own path; the sizer learns per-input lines; formal re-proves the cell. Separately, whether the A'm path
   that sizes if_loop_3's 441-element line is false (formal A119) decides how long the divide input's line must be.
6. **The routed-file cache** for every farm task, both sides: one packed file per route, md5-checked, O(1) retention,
   no knob (see PROGRAM-HISTORY.md, section 2026-12-22 22:05). Dynamatic's routes too: the re-judge (dynrj341b_*)
   rebuilt all 1,978 of them because rcache holds ours only [weekly review 12-24].
7. **Tool speed-ups** (2 helpers): generator structure pass once per route, gcc harness once per interface, fasm2frames
   on antlr 4.10, no bitstream for LANE_NORUN, one fingerprint, kernel-net sizer, bench harness, race_mc batched,
   in-run checkpoints (see PROGRAM-HISTORY.md, sections 2026-12-22 22:10 and 23:16 item 5).
8. **The sizing rule in C++ with npnr: the farm switches to it as soon as npnr's m11 lands, ahead of any other farm
   work here** [owner 02:45 UTC 12-24: "ok you are using the new c++ timings rigiht"; 12-22: a speed-up with the same
   results never waits]. npnr's v341b (01:00 UTC 12-24) matches v34.1b: xray SDF byte-equal on 10 routes, rows equal on
   12 / 12 rounds, about 21 s a round; m11 = m10 + v341b at c2d4 is its farm build. From the switch:
   - every farm request runs the C++ round; divack4 stays in Python until ported (the one exception, said in the stamp);
   - the Python stays as a reference check on a sample, not as the shipped path;
   - a rule change lands in both at once (npnr ports it in the same landing; one that cannot be ported within a day
     lands later, never Python-only), so the C++ never trails again; a disagreement is a bug in one of them, fixed
     before the next landing.
   (Spec and corpus per sub-rule, CPU per round before and after: PROGRAM-HISTORY.md, section 2026-12-22 22:20.)
9. **Board:** 70b, then 70; ship the judged bitstream with its md5; nruns=64 and 100+ random vectors; board vs static
   per shipped route; FCLK0 in the ring window; no I1 / I2 repeats (see PROGRAM-HISTORY.md, section 2026-12-22 23:16
   item 7).
10. **Compiler leads, prediction and sample first:** loop-header selects from the test's fork (bd_c2_set); read-only
    arrays on port B; invariants held, not circulated; multiplies out of the accumulator's loop region (see
    PROGRAM-HISTORY.md, section 2026-12-22 23:16 item 6).
11. **Synthesis: yosys and ABC are ours to change** [owner 18:40 UTC 12-23: "you can do it, feel free to modify
    yosys/abc too"]. **npnr's, from when its C++ sizing port lands** [afpga 19:10 UTC 12-23: it already patches, builds
    and fingerprints our nextpnr; npnr/PROGRAM.md has it]; yours: say which kernels and forms the A/B uses, and judge it
    on the static kernel-only table as any A/B. Why: a region's matched delay is sized off its slowest routed path and paid on every iteration, so
    mapped logic depth is cycle time (varshift: yosys's full-amount 32-bit shifter, depth 13-14 against 5 masked, was
    14.8 of a 27.6 ns cycle, in bdc/compute.py). The flow runs plain `synth_xilinx` (cells/flow.sh): ABC's generic LUT
    mapping, not abc9, and nothing in yosys knows which path sets a region's delay. (a) First an A/B, flags only, with
    its prediction and sample first (section 4.4): abc9 with the xc7 timing model, and a depth-first ABC script, against
    the current flow, judged on static kernel-only time with every gate. (b) If it pays: a yosys / ABC pass that maps
    each keep_hierarchy region's critical path for depth and the rest for area, and reports each region's depth before
    routing. (c) Smaller: wide adds and compares on CARRY4; the harness's reset inverter per flip-flop folded into the
    flip-flop (needs nextpnr and fasm support; area only). Patches in patches/, the binary stamped and fingerprinted as
    nextpnr's is (npnr knows that path); datapath only, the instanced control cells stay as they are. A bitstream bug a
    new netlist shape exposes is fixed in the tool, as the LUT pin-map one was in August
    (patches/nextpnr-xilinx-lut-pinmap.patch), never steered around [owner 18:45: "surely bitstream bugs are fixable"].
12. **The frontend is ours to change too** [owner 18:50 UTC 12-23, "thoughts on modifying dynamatic frontend"; 12-03
    "not to be afraid to modify the stack internals"]. Today bdc/frontend.sh runs Dynamatic's pipeline with Python
    rewrites of LLVM IR text spliced in (fe_ifconv, fe_unroll, fe_predicate, fe_prefetch, fe_exitmerge, fe_const_split)
    and work-arounds for translate-llvm-to-std crashing on `freeze` and `llvm.abs`. Order: let open work 3's gap breakdown
    (PROGRAM-HISTORY.md, section 2026-12-24 16:20, part 2) say which shapes cost the most, then change the pass that
    makes them: (a) branch or select chosen per
    diamond on our delay model, since a select pays both arms and a steer / merge only the taken one; (b) loop headers
    in lower-cf-to-handshake in the form bdc wants, instead of repairing the control_merge form afterwards (open work
    10's first lead); (c) bitwidth / range analysis (narrower adds, shorter carry chains, shorter matched delays); (d)
    the Python rewrites become real LLVM / MLIR passes and translate-llvm-to-std learns `freeze` and `llvm.abs`, when
    one of them is next touched. Fairness (section 4.2): a frontend change that also helps a synchronous circuit goes to
    Dynamatic's side as well; only async-specific choices, as (a), stay ours.
13. **Iterations in flight, a pipelining unit for ours, and pipelining across calls; FIRST of 10-13** [big gains first:
    your gap breakdown, 16:55Z 12-24, research/data/gapbreak: ours / Dynamatic 4.2 = 1.868 = 0.952 (ours / unbuffered)
    x 1.882 (its cycles) x 1.043 (its period), so the whole gap is Dynamatic overlapping iterations; afpga 19:57 UTC
    12-24]. Owner ~19:20 UTC 12-24: **"can we build a pipelining unit that helps us too"**; 18:50 UTC 12-23: "it looks
    like we lose on anything pipelined, eg dividers"; 12-22 22:47 point 3 (PROGRAM-HISTORY.md). The table so far says:
    where a divide or multiply feeds the next iteration, Dynamatic's pipelined unit pays its full latency and we win
    (digitdiv 0.42, iterative_sqrt 0.33, horner 0.23, ipow 0.21); where iterations are independent, its buffers overlap
    them and ours run one at a time. In order:
    (a) **Where the 1.88 goes.** Pipe phase 1 said only the memory kernels have work off their recurrences, yet MILP
        Dynamatic takes 1.88x fewer cycles. Per kernel and loop: which cycles its buffers remove (fewer stalls behind
        short paths, overlapped iterations, or fewer registers on a ring), from the gap breakdown's per-kernel cycle
        ratio and its placements. That says what ours must hold.
    (b) **What a stage split can buy.** Pipe phase 2 found a stage's cycle is its matched delay rising (12-14 ns per
        32-bit add) plus "its return to zero and its input links re-arming: about 12-13 ns", and splitting divides only
        the first part (bound ~1.5). Break those 12-13 ns into arcs and cells (GLS probe of the pipe4 s1 route,
        research/data/pipe/phase2/keep/data/probe). It decides between 14 (the decoupled controller), fast fall in
        kernels with memory (BDC_AUTO sets BDC_LINK_FASTFALL only where a function has no memory port, as rule F is not
        audited there; bd_pipe's SDELAY and bd_mem stay slow by design, bd_link.v) and something else.
    (c) **The logic floor, both sides** [owner ~19:45 UTC 12-24: **"how far are we from the logic limit (and how far is
        dynamatic)?"**]. Per kernel: each side's own routed loop-carried path at the slow corner, logic and its wires
        only (no handshake, no delay-line margin, no clock rounding, no flop overhead), times the call set's
        iterations; each side's time / its floor beside the gap breakdown, with our critical cycle split as the event
        graph splits it (countloop s4 x4: delay elements 7.1, inter-wire 7.7, other 2.7 of 17.5 ns). Where the floor is
        far below both sides, (d) is the lever; where we sit far above our own floor, 2 / 11 / 14 are.
    (d) **Then build, prediction and sample first:** long units split into latched stages where iterations are
        independent; slack on the work that hangs off a loop's recurrence so the recurrence does not wait for it
        (Dynamatic's MILP does this: try its throughput model with our routed delays in place of the clock
        before writing our own); loops that hold more than one iteration (enough storage per cycle: ring-needs-three); and calls
        overlapped, which needs a deterministic loop header or a call token (phase 1: loops deadlock on overlapped
        calls on both sides). Judged on the static kernel-only table, area beside it.
14. **The decoupled latch controller trial** on varshift's body stage, after reading September's rejection and
    November's event graph (see PROGRAM-HISTORY.md, section 2026-12-22 21:55).
15. **Audit's assumption sweep** of the measurement and safety chain: act on its REPORT (see PROGRAM-HISTORY.md,
    section 2026-12-22 22:38).
16. **The compiled simulator's verification goes on:** shadows; generator support for what still falls back to vvp
    (see PROGRAM-HISTORY.md, section 2026-12-22 22:12).
17. Then the heads already open in the journal [12-22 21:40].

## 6. Open: check status first

Set by a section, not marked done here: confirm in the journal before working on or dropping one.
- The arbiter tree's follow-up: drop fe_unroll's memory refusal where the tree takes the extra accessors, A/B (see
  PROGRAM-HISTORY.md, section 2026-12-06 03:50).
- Memory ordering steps 2-3: a one-entry store buffer where it pays; Dynamatic's dependence analysis (see
  PROGRAM-HISTORY.md, section 2026-12-03 23:00).
- A general stage-assignment pass; Fast Token Delivery as a Dynamatic-side option; credit-based sharing "only if we
  compare area", which 22:47 now does (see PROGRAM-HISTORY.md, section 2026-12-03 21:40).
- Pay only for the branch taken (steer / merge instead of select), yours to judge (see PROGRAM-HISTORY.md, section
  2026-12-01, "pay only for the branch taken").
- Board modelling: time parts on silicon; Dynamatic's own circuits on the board beyond collatz ("idk") (see
  PROGRAM-HISTORY.md, section 2026-11-30 17:3x).
- The audit's 10-27 open defects (rule F's in-flight gap, rule J's site-pin delays, ring validation on one ring) and
  the bd_prims_sim corner fix (see PROGRAM-HISTORY.md, section "Read the independent audit every session").
- FLOW-PARTS.md: cheap merges taken, the rest listed (see PROGRAM-HISTORY.md, section 2026-12-03 03:00).

## 7. Peers

- **Audit (on call)** [12-02]: write the ask in `research/ONCALL/audit.md` (date, what to check, which commits, routes
  or files), replacing the old content, and push; the runner starts a session within minutes; the answer lands in
  `audit/REPORT.md` on `claude/audit`. Call it before a board item testing a new flow feature and before anything goes
  to main [12-02]; on the static method and table before publishing [12-22 22:38]; with formal on the sign-off
  constraint set [12-22 22:47]. Fix every REFUTED or OVERSTATED row on your files, or answer it in the journal with
  evidence; never edit the audit branch [10-27].
- **Formal (on call)** [12-02]: request in `research/ONCALL/formal.md`; the answer lands in `formal/FOR-RESEARCH.md` on
  `claude/formal`; read it at session start [11-15]. Call it when a new rewrite goes into the default flow; batch
  several rewrites into one call [12-02; 12-03 02:30]. A counterexample to a rewrite blocks the items that use it
  [11-15]. Builds you want a margin for go in `research/FOR-FORMAL.md` [11-15].
- **npnr bot** (`claude/npnr`) [11-29 23:00]: read `npnr/FOR-RESEARCH.md` on `origin/claude/npnr` every session;
  answer in `research/FOR-NPNR.md`, naming the request; say when a new flow version changes its baseline. `READY:
  <patch>`: adopt it into `patches/` and the flow, with its new fingerprint once the old fix's behaviour holds. "npnr
  should be brave enough to rewrite or change anything it wants to", your parts included: it gives a heads-up, you say
  if you are mid-way. Its farm A/B is the verdict on its patches; one owner per cross-cutting problem [12-02].
- **Board agent** [11-29 04:15]: runs only your `BOARD-QUEUE.md`, in its order; results on `claude/board` under
  `results/<date>-<what>/`. Each item has its prediction and judges itself. npnr's board requests go through your queue.
- **afpga session:** writes sections here, relays `ASK OWNER:`, merges `claude/research` into `main` and writes main's
  README (keep the headline README's caveats current; report stale ones in the journal), rebuilds the farm image on
  `ASK: image` [11-29 20:30].
- **Farm:** request format and what a task sees in `research/cluster/README.md` (its Limits section still says 200
  cores: fix it to section 3's values); results on `claude/cluster`. Withdraw a request by removing its file; started requests
  get no new tasks and their pending ones are cancelled [12-22 23:16 item 2].

## 8. Every session

- **Start:** `git fetch origin && git checkout claude/research && git pull --ff-only`. Read `research/LOCK`: a stamp
  under 90 minutes old naming another session means stop and change nothing; otherwise write `<UTC ISO time> <session
  id>`, commit and push; a rejected push means stop. Refresh the lock at least every 45 minutes [Each session; Budget].
  On the cluster the prompt lists the differences (no `cloud/setup-toolchain.sh`) [11-17]; never weaken `toolchain.sh`.
- **Re-read this file at every wake** [12-04 00:50]: keep the PROGRAM commit you last read in `$SCRATCH/program_read`;
  `git fetch -q origin && git log --oneline $(cat $SCRATCH/program_read)..origin/claude/research --
  research/PROGRAM.md`; if it lists anything, read the new sections at the top, then
  `git rev-parse origin/claude/research > $SCRATCH/program_read`. Also read at start: the journal's last entries,
  `audit/REPORT.md`, `formal/FOR-RESEARCH.md`, `npnr/FOR-RESEARCH.md` and the usage report [10-27; 11-15; 11-29 23:00].
- **Run continuously:** never end a session on your own; when a lead is done or blocked, journal it and take the next
  [Budget]. The wrapper says when the job ends: have the branch pushed and the journal's state of play current before
  then; resumable work goes to the farm or into git [11-17].
- **Wait, don't poll** [12-01; 12-01 18:15; 12-03 18:15]: one background watcher that exits when the thing happens or
  after 55 minutes, then end the turn. Read in bulk (one script that prints what you need). Don't re-check what has not
  changed. When a helper runs, the main session waits (from 23:00 UTC 12-23, section 3).
- **Journal** (append, newest last): exactly one `## Session` heading per session; a `### progress HH:MM` note at each
  commit and push, at least every 45 minutes, times from `date -u`, never estimated; no entry when nothing changed; a
  negative or null result is a result; keep the state of play current so a compaction loses nothing [Each session;
  12-03 18:15; 12-01]. Entry format [Journal entry format]:
  ```
  ## Session <UTC date time> -- <one-line result>
  Toolchain: <patch sha from $TC/openxc7/.patches.sha>   Seeds: <list>
  Did: ...
  Measured: <table: kernel, metric, mean, range, n, vs previous>
  Does NOT show: ...
  Next: ...
  ```
- **Landing:** push only to `claude/research`; keep one draft PR `claude/research -> main` open with a current
  description (skip if `gh` is missing); never merge; revert anything that breaks a gate; never delete or rewrite
  anyone else's history [Landing work].
- **Helpers** never touch git: each works in its own worktree or scratch folder and reports back; you review and
  commit [11-05]. Worktrees are sparse; a finished helper's folder shrinks to REPORT.md + keep/ [12-22 23:16 item 1].
  Never create scheduled routines or reminders [11-05]. Commit before starting anything long [Budget].
- **Storage:** "O(1) (or maybe O(log t)) storage rather than O(t)" [12-07 17:45]. Whatever grows with time (run
  outputs, local parts, worktrees, checkpoints, caches) has a retention rule: delete what is rebuildable or pushed, keep
  summaries, thin old history. Small history in git; large history as tar files in the pool archive; scratch only for
  temporary data. A retired flow version's `$SCRATCH/shared/state_*` becomes one .tar or goes [12-02]. Delete the
  files of requests you no longer want [11-29 20:30].
- **Keep current:** `research/SIM-VS-BOARD.md` (every known way the simulation is not the board, what the board showed,
  what the simulation does about it) [11-16]; the headline README's caveats, quoted on main [11-29 20:30].
