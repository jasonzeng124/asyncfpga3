# 6d (an incremental walk redo in a fork): measured, parked

## Premise (`d6.sh`, `d6sum.py`, `d6_instrument.diff`, `nest3_r7_0.31.txt`)
Every walk a fork redoes (skew.walk / walk_floor: from level fs - 1, or in full) was compared, entry by entry, with
the base run's walk.
- Route: nest3 s1, the x34 baseline's round 7, band 0.31.
- Tree: rule6x, instrumented. The rule's outputs are SAME.

Results:
- 341 forks, 10,375 redos (649 from level 0), 51,583 redone levels, 464 M entries.
- Entries whose arrival or predecessor differs from the base run's: **2.90 %** (skew_walk 2.63 %, walk_floor
  8.12 %). Per fork: median 1.82 %, p90 6.5 %, max 18.3 %.
- Key order equals the base's in **every** redone level. First touch is the level's BFS order from its seeds, which
  is topology only.
- **158** entries kept their arrival but changed predecessor.

## Why it is parked
- A level's arrivals are a unique fixpoint, and an incremental redo would get them exactly.
- A predecessor, though, is whichever in-arc first delivered the final arrival in the FIFO relaxation. Where two
  in-arcs tie, that depends on the order of relaxation, which can shift anywhere downstream of a changed arc, even
  where no arrival changes. The 158 above include such flips.
- An incremental redo that recomputes only the arrival cone cannot see them, so it would not be exact.
- Two ways to make it exact, neither cheap:
  - a canonical tie-break in the walk itself (base and fork), which changes the predecessor at tied pins: an output
    change research would have to take;
  - a tie check over the whole structural cone downstream of each change, which gives back much of the saving.
- **Worth:** walk redos are ~12 % of the rule (pf6x), so at best ~0.89 of the rule, below the owner's "big".
