# Conventions for research/data/speed/rulec/SPEC.md (every part uses these)

Code cited = the tree at /tmp/bot/tmp/rulepar/old (HEAD e1a3615e58; the rule's code is byte-identical at bae54b94a8).
Cite every statement as (file:line), file relative to the repo root, e.g. (cells/verify/tighten.py:992).

Configuration specified = the flow's (size_step.sh / auto_size.sh rule(), flow v30), i.e. env
  BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= (off) BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400
  BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10
  BD_PEERS_CELL unset (=1), CA_TRIM unset in the sizer's rounds (=1 in the trim phase and the knife-edge rule: spec it
  as a second mode where the code branches on it), CA_JOBS irrelevant to results.
  argv: corner_audit.py DIR --prefix bridge_i.udut. --band B (B in {0.20, 0.31}) --inst-rx '\.chain\.g\[\d+\]\.u$:0.20'
  --guard-lo 0.90 --guard-hi 1.10 --out OUT   (other defaults from argparse: --a-frac 0.03 --a-min 50 --floor 1 --slack 0 ...)
Other knob branches: one line "not in the flow (KNOB=...)" and no further spec.
CA_FAST (research/tools/ca_fast.py) is an EXACT memo/fork layer: spec the plain (unmemoized) semantics; mention ca_fast
only where it could change a result (it must not) or where it shows what is reused.

Notation
- Pin p: a string "INSTANCE/PORT" (tighten.pin_split splits it). Instance names are hierarchical with '.'.
- Graph G = (V, E): the corner SDF's arcs; E(u) = the ORDERED list [(v, w)] of u's out-arcs, w an int (ps). List order =
  the parse order; say whenever an order or a tie-break reaches an output (first max wins, strict >, sorted(), set
  iteration order -- set/dict order is insertion order for dicts; for sets it is hash order with PYTHONHASHSEED=1, so
  name the set and flag it as an ORDER HAZARD for a port).
- S: the stop / state-node set the walks do not pass through (define where it comes from).
- Walks: say exactly: single-source, shortest or longest, through which arcs, stopping where, confined to which pins,
  relaxation order and tie-break, what table it returns (pin -> arrival, insertion order).
- Arithmetic: name every rounding: int() truncates toward 0; round() is round-half-to-even; // floors; % ; max/min of
  ints; float products. E.g. "g = max(int(0.03 * t), 50) + SLACK".
- Cost: for each computation say whether it is (a) one forward/backward arrival pass per source or corner, O(V+E) or
  O(E log V), (b) needs a per-pair or per-path enumeration (say why, and bound it: max paths, depth limits), (c) a
  topology-only computation (no weight read: reusable across lines/rounds).
- Outputs: the exact text/row each sub-rule contributes (log line formats that corner_audit.parse_logs reads, rows of
  lines.tsv / negative_sized.tsv / report.txt / verify.txt / sizes.vh).
Write plain markdown, terse, math-like. No prose history. Mark anything you are not sure of with "UNSURE:".
