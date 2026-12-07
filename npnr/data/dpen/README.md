# DPEN: the latch enable is the largest piece of the data paths that set the lines (12-07)

## Measured (control finals: flow tree v19 + race every round, a18 = tc/x34, local in-place, one seed each)
On the near-binding rule-A rows (margin <= 300 ps, band 0.31, final clean round), the longest path in the corner SDF
from the row's launch C node to its data endpoint (dpsplit.py). It is 2-3 % below the rule's own data number; the
difference is the endpoint cell's own arc.

| kernel | rows | first wire (C node -> latch enable) | latch | mid wires | LUT + CARRY4 + MUXF | last wire |
|---|---|---|---|---|---|---|
| fold64 s2 | 15 | 41.1 % | 2.0 | 25.1 | 10.2 | 21.5 |
| lfsrfind s2 | 5 | 28.5 % | 3.0 | 32.2 | 12.6 | 23.6 |
| nest3 s1 | 36 | 39.5 % | 3.2 | 16.8 | 7.8 | 32.7 |
| twoloops s1 | 17 | 32.9 % | 3.2 | 15.2 | 12.2 | 36.6 |

- About 90 % of a binding data path is wire.
- The first wire is a median 0.6-1.8 ns over 6-12 CLBs. It sits on the C node's enable net: fanout 12-67, sink
  box up to 5 x 17 CLBs (dpdist.py).
- The critical latch is off the line from C node to endpoint: the path covers a median 16-20 CLBs where the direct
  distance is 5-12. The C node's distance to its farthest enable sink is a median 16 where 10 is possible
  (dpgeo.py).
- **Why the placer leaves it:** every handshake connection gets one uniform criticality, 0.95. That includes every
  C node -> latch enable, so the placer cannot tell the latch that sets a line's length from the 30-60 others on
  its net. DPATH's cones start at the latch outputs and leave the enable out. A latch straight into another
  unit's latch (a mux's data path) has no cone at all.
- **Geometric what-if** (dpwhatif.py: each wire replaced by the route's median wire at the new distance):
  - C node at the minimax point of its enable box: binding data D -9 .. -24 %.
  - And the critical latch on the line from C node to endpoint: -16 .. -32 %.
  - An upper bound: it moves cells with no cost to their other paths.

## Variant tc/x36 (dpen_x36.diff on npnr-dev c5000ecf = a18)
- Each C node -> latch enable takes the criticality of its own data path (DPATH, launched at the enable), not the
  flat 0.95.
- A latch straight into another unit's latch (.udat. / .lat.) is timed as a path of the capturing unit.
- Screen: run.sh (prediction in npnr/data/rule6/PREDICT.txt, 12-07).

## x36 partial (12-07 03:4x UTC): the geometry did not move
- **P:** lfsrfind s2 31143 -> 29956 (-3.8 %); twoloops s1 15501 -> 15682 (+1.2 %).
- **Geometry:** on x36's finals the first wire's share of binding D is 34-44 % (control 28-41 %). The C node's
  farthest enable sink is no closer (fold64: 16 -> 28 CLBs).
- **Why** (common/placer_heap.cc): HeAP's bound2bound model ties each pin only to the net's two extreme pins, at
  1 / fanout. So a criticality on one sink of a 30-60 sink net barely moves the C node. Dropping the flat 0.95 only
  let the banks spread.

## x37 = x36 + springs (dpen_springs_x37.diff)
- Each critical connection of a C node's net is also a two-pin HeAP spring: timingWeight x crit^2 / distance, not
  divided by the fanout.
- Screen: run37.sh.
