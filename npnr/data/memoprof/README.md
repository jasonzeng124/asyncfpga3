# Where a sizing-rule round's forked runs spend their time (12-07, research's offer FOR-NPNR 06:27)
- Run: nest3 s1 round 3 (local in-place sizer, flow tree v19 + race), rule at band 0.31 with research's head
  (752fb344b5, flow v23) as size_step.sh runs it, CA_JOBS=2 (run.sh).
- Plain: 407 s wall, 600 s user, **132 s system**. Profiled (fprof.py: cProfile in the parent and in every forked
  child): 342 children, 899 s summed.
- **Children's own time:** _walkc.walk 164 s (18 %); dict get / getitem 140 s; memo_weight's wrapper 41 s own
  (18.9 M calls); memo_topo's 21 s (14.5 M); _cached 28 s (45 M); fp_set 14 s own (31 M); _valid 11 s (19 M);
  tighten.shortest_to 35 s; G.update 25 s; corner_audit.site 24 s; ca_fast.incremental 21 s; heappop 17 s.
- **The memo layer's own overhead** is ~115-150 s of the 899 (13-17 %), and less without the profiler's per-call
  cost.
  - memo_weight's 196 s cumulative includes the memoized functions' real work on misses; it is not overhead.
  - The largest caller is Timing.late / early / early_fall / early_any -> T.walk: 16.5 M calls (115 s cumulative).
    Each call rebuilds a key from fp_graph(edges) and fp_set(stops) of objects that do not change in a fork, and
    re-validates an entry already validated in that fork.
- **System time, 18 % of the run's CPU:** gc is already frozen before forking and disabled in children. So this is
  copy-on-write from reference-count writes: each forked run copies the parent pages it touches, ~0.4 s per fork.
- **Two exact levers, neither big:**
  1. A fork-local front cache for the Timing walk lookups. In a forked run M.changed is fixed and no composite
     accumulator is open, so a lookup that succeeded once returns the same object. That is ~half of the memo
     overhead, ~5 % of the rule.
  2. Several sensitivity runs per forked child, with the run's state reset between them (M.store's gen-1 entries
     dropped and M.kept restored; every in-place change a run makes undone). Copy-on-write is then paid once per
     child, up to ~15 % of the rule's CPU. The exactness risk is every in-place mutation; it needs a full-output
     SAME check like rule6's.
