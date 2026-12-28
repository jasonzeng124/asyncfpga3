# polf brief (main session, 05:5xZ 12-24): rule F's t_back aware of the transition's polarity (speed lead from v341c part 3)

Read $SHARED/helpers/COMMON.txt first, then research/PROGRAM.md sections 2 ("Margin", "Right in principle", "General
first"), 4.1, 4.3, 4.4, 4.5 (the C++ round: a rule change lands in Python AND npnr's C++ at once), CLAUDE.md "Delays", and
research/data/signoff/v34p1c/README.md part 3 (+ evidence/part3*). The flow is v34.1b (rule 9e84d69e6af3), the farm runs
npnr m11 (C++ round, 2dc4edc13efbf58f; research/data/v34/m11switch/). The v34 refresh is in flight: deliver PATCHES, nothing
lands now.

THE FINDING: rule F (fast-fall drain: t_flush + guard <= t_exit + t_back; cells/verify/tighten.py audit_fastfall,
t_back = tighten.shortest_to from the line's tail back to its tap source over the whole graph) walks polarity-blind. On
if_loop_3 x2 s1 it crosses n30's FASTRISE ack line (ULINK_N30_UACK) by its rise-only side tap, but the transition on that
leg of the walk is the ack's FALL, which ripples through every element. So t_back is under-counted (conservative), and
each padded element bought ~1.1 ps against ~505 ps of real delay: the sizer padded 26 -> 1293 elements (FAST) / 451 (SLOW),
and with selline's arm 31 -> 3431 + 64 G S-cut rows. A polarity-aware walk would need ~26 elements (arithmetic only).

GOAL: a polarity-aware t_back (each hop tracks rise / fall through the cells' unateness and the lines' FASTRISE / FASTFALL /
symmetric taps: a rise takes the side tap where the cell has one, a fall the full chain, or as the cells really behave:
read cells/rtl/bd_delay*.v and bd_delay_gated, and the frozen INITs), used by rule F (and anywhere else shortest_to is
used for a MUST-BE-LATER walk where polarity matters: list them; change only where the argument holds).
STEPS (stop and report if a step says no):
1. Read the code paths; write the argument (keep/ARGUMENT.md): which transition each hop of F's back walk carries, why the
   walk may take the slower polarity's path where the cell forces it, and why that cannot shorten a real path (a FAIL-OPEN
   check: where could a polarity-aware walk read LONGER than silicon? e.g. a non-unate LUT on the path: then take the min
   over both polarities there). This is what formal will be asked to check: say exactly what to prove.
2. PREDICTION (keep/PREDICTION.txt, date -u stamped, before any census / routed result): how many F rows' t_back changes
   on the rcache routes and refresh routes you judge, by how much; which kernels' lines shrink; if_loop_3's n30 ack line
   and kernel-only time vs its control.
3. Implement in your worktree (tighten.py; corner_audit if needed); unit test + NEG (a walk that must stay at the full
   chain where the transition is a fall; a non-unate hop that must take the min). run_unit 45/45 = HEAD otherwise.
4. Census: static re-judge (rejudge_rule.sh / --no-size) of rcache routes and a few a21 refresh rebuilds: per F row, t_back
   HEAD vs patched, margin change; rows that change verdict. NEG on a route edit.
5. Routed proof: if_loop_3 x2 s1 sized with the patched rule vs HEAD (control), through research/data/v34/v34_build.sh's
   steps on a private tree (as research/data/heldout5/t2p_v34.sh does), on npnr m11 (TC from research/data/v34/v34_build.sh's
   v34_tc; note the C++ round refuses a changed rule tree by hash and falls back to size_step.sh, which is then the arm's
   sizer: say so in the stamp). Report verdict, CLEAN or gating rows, so_slow / so_fast, the n30 ack line's size,
   kwin_smax_ps / kwin_meas_ps, area, GLS at the SLOW vertices PASS vs the C, ANNOTATE_DONE, fasm_equiv, ffmux. One more
   kernel whose F rows change (from the census) the same way if time allows.
6. Deliver keep/: patch (+ md5, git apply --check at origin/claude/research's head), tests, census, ARGUMENT.md, the
   formal question (keep/FORMAL_ASK.md: what to prove), the routed rows, MANIFEST.txt, README.md (your report).
CPUs 20-27 (taskset), 24 GB. Worktree /tmp/bot/tmp/wt_pf (sparse), TMPDIR=/tmp/bot/tmp/pf.
TIMES (date -u): interim message after step 4's census; final by 14:00Z 12-24, hard stop 16:00Z. The main session waits on
you: keep tool calls efficient, run long work in the background with a timeout.
