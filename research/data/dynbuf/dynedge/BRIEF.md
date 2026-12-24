# dynedge brief (main session, 12:4xZ 12-24): the Dynamatic column's open steps -- rolled MILP waves, the edge rule's CP
# sweep, and pass2.py's port-B held-out gap

Read $SHARED/helpers/COMMON.txt first, then research/PROGRAM.md 4.2 (Dynamatic fairness: its best clock, the same menu of
forms incl. the original rolled C), 4.3, 4.4, research/data/dynbuf/README_all.md (stage2, mkreq, pick, edge rule, rolled C),
research/data/dynbuf/dyncol/README.md (rounds 1-2: restart/rolled_stage2 was a SCRATCH stage2), research/data/dynbuf/
heldout/README.md (today's held-out table and the port-B gap), CLAUDE.md. Flow v34.1b (rule 9e84d69e6af3); the Dynamatic
bodies name npnr_a21 (m11 = a21 byte for byte on a Dynamatic route: dyncol round 2 D). Deliver DRAFTS and a patch; file
nothing, commit nothing (main files; the farm takes a request's head at submission).
Timeline: the job ends 2026-12-25T22:30Z; each farm round (MILP solve, route wave, pick wave) takes hours, so drafts that
can be filed by ~16:00Z today matter most. Order the work so the first draft comes early.

GOAL 1 (first): the rolled MILP placements routed. Run stage2 FOR REAL (into $SHARED/dyn38/front_milp, as README_all says;
it only adds dirs and refuses to rewrite one) for the rolled scope (research/data/dynbuf/rolled/, milp_r's 496 ok arms);
check its placements / arms match dyncol's scratch run (rolled_stage2/: 391 MILP placements, 346 reps = f20r 145 + f22r 201)
or explain any difference; mkreq.py the f20r / f22r waves (<= 240 tasks per part; time / mem by the same rows' history x3,
max 720, max 64G); start-test ONE row of each wave through its body (wall time, verdict, controls). Cost in core-hours.
GOAL 2: the edge rule's next steps (README_all: pick.py --next -> next_p1.tsv, mk_milp_tasks.py --cps -> milp_tasks_next.tsv,
a dynbuf_milp-style request). Use today's picks (research/data/dynbuf/picks.txt, PLC / ARMS as dyncol round 2 joins them).
Say how many (kernel, front, algo, CP) solves, which kernels, and the request draft (start-test one task). Include the rolled
scope's edge steps if pick.py can say them (after GOAL 1's stage2) -- or say why not yet.
GOAL 3: pass2.py's port-B held-out gap as a tool fix: pick-wave rows of a picks.txt 'portb' pick must reach pick.py table
as port-B rows (e.g. pass2.py writes cols_p2_pb.tsv / refused_p2_pb.tsv by the picks' wrapper, and README_all's table
command names them), with a test (test_pass2.sh or new) that FAILS on today's pass2.py; the table it gives on today's
results must equal research/data/dynbuf/table_all.tsv (made by a hand split) byte for byte, or explain each line that
differs.
Deliver keep/: drafts + start-test rows, the patch (git apply --check at origin/claude/research's head), PREDICTION.txt
(date -u stamped before each run), MANIFEST.txt, README.md (report: what it shows and does not).
CPUs 20-27 (taskset), 32 GB (the node has 64 GB; main uses little). Worktree /tmp/bot/tmp/wt_de (sparse), TMPDIR=
/tmp/bot/tmp/de (short: yosys-abc hangs on a long TMPDIR). Results to read: archive origin/claude/cluster results/ into a
scratch dir (1.3 GB, ~240k files for all Dynamatic dirs: take only what you need; delete when done).
TIMES (date -u): message main (SendMessage) when GOAL 1's drafts are start-tested (interim), final by 17:00Z, hard stop
19:00Z. The main session waits on you: keep tool calls efficient (~30 an hour), long work in the background with a timeout.
