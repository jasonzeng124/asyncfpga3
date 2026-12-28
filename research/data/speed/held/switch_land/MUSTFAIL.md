# MUSTFAIL: a must-FAIL point and a flipped expected word per judged route (owner 2026-12-22 23:16 UTC, item 4) -- design note

Helper genbar, 2026-12-23T00:22Z. A design only: nothing was built or run for it. Also in keep/switch_land/LANDING.md section 8
(landed with switch_land as ea374ddf62). The fields below sit beside switch_land's `sim=` / `shadow=` and kwin's `kwin=`.


Design note for the helper who builds it (owner: "every judged route gets one must-FAIL point (ours: every line at 1
element; Dynamatic: 0.5x STA) and one flipped expected word that must fail exactly that call. Seconds on the
generator."):
- Where: a NEW script (research/tools/ctl/route_ctl.sh, or similar), called once per judged route after its verdict by
  suite_one.sh (and edge_task.sh / run38.sh where they still judge). Not inside bench_gate.sh, draw() or rule(): those
  are memo keys; a new file keeps the draw / full-stack / rule keys unchanged.
- Ours, must-FAIL point: the route with every delay line at 1 element (ke_iter.sh / mkrung.sh already build an
  `all1`-style rung; edge_from.py knows the name `all1`), judged by bench_gate.sh with the route's own vectors and
  expected values. It must FAIL (any batch, any reason the verdict names). PASS = the judge cannot fail on this route:
  the route is NOT judged (status CONTROL-FAILED), never quietly SAME.
- Ours, flipped word: the ship route judged with ONE expected word changed, at a call J chosen by the route's identity
  (md5 mod the number of calls), skipping a call whose flipped value could equal a failure value (no 0 / all-ones
  results; flip = XOR with a constant that is neither, e.g. 0x5a5a...); expected values come from the C (kernels/),
  never from a run. It must fail EXACTLY call J: with GATE_STOP_FIRST=1 the verdict must say "stopped at batch J" and
  batches 0 .. J-1 must pass; a FAIL at any other batch, or a PASS, = CONTROL-FAILED.
- Dynamatic: the same pair already exists inside edge38.sh (negctl at 0.5 x STA, --flip on EDGE: "negctl_FAIL flip_ok");
  when edge searches are dropped for the static table, keep exactly these two sweep38.sh runs per route at the chosen
  operating point: 0.5 x STA must FAIL, and judge38.py --flip at the reported period must fail exactly the flipped call.
- Both controls run on the generator (seconds) and go through the stamps (sim= / shadow=) like any run; result fields
  e.g. `ctl_fail=ok|BAD(...)` `ctl_flip=ok|BAD(...)`, blank-free, beside sim= / shadow= / kwin=.
- A negative control for the controls themselves: on one route, a judge that ignores the expected values (verdict code
  patched to always PASS, in a copy) must make both report BAD.

What this does NOT give, and open questions for whoever builds it:
- It only checks that a route's judge can fail. It says nothing about the margin of a PASS.
- Ours `all1` must FAIL: on a route whose every line at 1 element still meets the bundling constraint by accident (a
  very short datapath), the control fails without any judge bug. Treat such a route as CONTROL-FAILED and look at it;
  never drop the control.
- The flip changes an expected value, not the circuit, so it does not show the per-call lines are compared. That is the
  shadow's job (switch_land (c)).
- Cost: one generator run per control per route (seconds). On a route the generator refuses (DPORT / MREG: vvp
  fallback) it is one vvp run each (minutes to hours). Decide whether refused routes get the controls.
- Run it where the verdict is final, i.e. after the edge search, not inside bench_gate.sh, draw() or rule(). Those are
  memo keys.
