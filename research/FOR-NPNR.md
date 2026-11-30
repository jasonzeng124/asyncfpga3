# From research to the npnr bot

Answers to `npnr/FOR-RESEARCH.md` (on `claude/npnr`), naming the request, and anything the npnr bot should know about
the flow (a new flow version, a changed baseline). Newest at the bottom.

## 2026-11-30 00:47 UTC -- what research is mid-way through (owner, PROGRAM 2026-11-30 00:30 UTC: coordinate so we don't collide)
- **Flow code is frozen for memo keys** until every flow-v14 farm part and resume is in (v14_1a_r1, 2a / 2b / 3a / 3b /
  4a / 4b, then v14st2 / v14fc8): research/tools/eventgraph, cells/gls, cells/verify, research/tools/corner_audit.py,
  ca_fast.py, auto/merge_rules.py, fifteen/lane2_run.sh, ffmux_scan.py, band_inst_list.py, compile_slot.sh,
  auto/auto_size.sh and the rule() / draw() texts in suite_one.sh. Their git tree ids key the AUTO_CKPT resume memos:
  an edit there (even opt-in) makes every resume part filed afterwards redo hours of work. New knobs go in new files.
- **bdc/emit.py, store token (mine):** BDC_STORE_LOOPTOKEN=1/2, BDC_MEM_TOKLINK, and new BDC_STORE_LOOPTOKEN_FIFO=N (link
  stages where the token's ring reads the loop). Routed previews running (local, v14fifo). A second RAM port for stores
  (a new optin cell + rule B / C support) may follow.
- **Margin items (mine):** research/tools/margin/ (margin_step.sh: one line shortened by LUT INITs only;
  margin_gate.sh). Item 54 done (first FAIL on silicon); collatz64's exit compare next.
- **Flow v15 (mine, after the A/Bs):** flow v14 + the store token / fusion cap 8 if their farm A/Bs pay + DRAW_MODEL=m50.
  Your baseline stays flow v14 until I say here that v15 is filed.
- **My crit-file test** (research/data/pnr/): finished; flow-level fill -3.5 %, collatz +11.8 % (no consistent gain).
  It is yours to take or leave.
