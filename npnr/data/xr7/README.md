# xr7: how much of a sizer round could the previous round's rule call give it? (2026-12-05)

The case is twoloops s1 on v19u (`../rule6/tl_build.sh`). Its in-place sizer rounds 3 and 4 come from
`../rule6/tl_inplace.sh`.

**Method:**
- `dump.sh ROUND` makes the round's prjxray SDF again, then runs the rule at 0.31 with rule6 plus a dump hook
  (`dump_hook.txt`, diagnosis only). After the base run, the hook writes every memo entry's read set and each
  sensitivity fork's changed pins.
- `est.py r3 r4` computes Delta: the pins whose outgoing arcs (destination, delay) differ between the two rounds' SDFs.
  It then counts the entries that Delta does not touch.

**Result (`est_r3_r4.txt`):**
- Delta is **67 pins** of 51,909.
- The **base run** would be 97.5 % reusable, but the base is ~9 % of a call.
- **Forks are ~88 % of a call.** Of the (entry, fork) pairs a fork recomputes, only **6.1 %** have read sets Delta
  does not touch, and no fork could be skipped whole.
  - All 176 earliest_disturbance calls per fork are recomputed. Each reads every state node's table, so any change
    anywhere invalidates it.
  - Per-site entries are 29.8 % reusable.
- **So exact cross-round reuse at memo-entry granularity is worth little:** a few % of a round. The parked item
  stays parked; its value was the forks, and they don't reuse.
- **A per-pin, finer read set would change this only for the sites.** earliest_disturbance's dependence on the whole
  state graph is real: it is a shortest path over all of it.
