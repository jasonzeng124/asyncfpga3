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

## x36 out; x37 geometry worse than control; x38 = a18 + springs (12-07 04:1x UTC)
- **x36, fold64 s2:** P 28337 -> 32251 (+13.8 %). With lfsrfind -3.8 % and twoloops +1.2 %, x36 is out.
- **Route-wide slowest enable wire per C node** (enwire.py, summed over C nodes with >= 3 latch sinks, final round):

  | kernel | control | x36 | x37 |
  |---|---|---|---|
  | lfsrfind s2 | 25.2 ns | 34.1 ns | 30.1 ns |
  | fold64 s2 | 120.5 ns | 154.5 ns | - |
  | nest3 s1 | 155.0 ns | 234.6 ns | 188.4 ns (round 1) |
  | twoloops s1 | 94.1 ns | 133.0 ns | - |

- The flat 0.95 on every enable keeps the banks compact. Per-path enable criticality (x36) loosens them; the springs
  (x37) win part of that back.
- **x38 = x34 + the springs, enables kept at 0.95** (springs_x38.diff). Every enable is pulled toward its C node,
  not divided by the fanout. Screen: run38.sh (lfsrfind, twoloops, fold64).

## lfsrfind s2, all arms (12-07 04:4x UTC): the C node trades its enables against its own handshake arcs
| arm | P | line elements | enable sum (enwire) | binding D (0.31) | cycle: chain hops | cycle: other |
|---|---|---|---|---|---|---|
| control (x34) | 31143 | 138 | 25.2 ns | 12.3 ns | 42 hops, 12.5 ns | 18.7 ns |
| x36 | 29956 | 153 | 34.1 ns | 15.7 ns | 48 hops, 14.2 ns | 15.8 ns |
| x37 | 30353 | 141 | 30.1 ns | 13.0 ns | - | - |
| x38 | 31016 | 131 | 22.3 ns | 11.7 ns | 29 hops, 9.8 ns | 21.2 ns |

- x38 does what it was built for: enables -11 %, binding data D -5 %, and the cycle's delay-line hops -2.7 ns.
- But the cycle's other arcs grow by +2.5 ns. The springs pull the C node into its bank, so the C node's own request
  and acknowledge arcs (on the cycle directly, sized against nothing) get longer. P is flat (-0.4 %).
- a18's flat 0.95 on every C-node connection already balances the two. The geometric what-if (C node centred,
  -9 .. -24 % of data D) left out the handshake side; it was not a bound on P.
- P does not follow the enable geometry across arms: x36 has the longest enables and the best P. One seed of
  in-place placement moves P by several percent.
- twoloops s1 and fold64 s2 on x38 are still running, to check the trade on two more kernels.

## x38 = a18 + springs: fold64 -12.2 %, twoloops -6.9 %, lfsrfind -0.4 % (12-07 05:4x UTC; one seed each, local)
| kernel | P control -> x38 | call latency (sum of latmax, harness cycles) | enable sum (enwire) | cycle: line hops / other |
|---|---|---|---|---|
| fold64 s2 | 28337 -> 24873 (-12.2 %) | 483 -> 435 (-9.9 %) | 120.5 -> 85.6 ns (-29 %) | 16.4 -> 13.8 / 11.9 -> 11.1 ns |
| twoloops s1 | 15501 -> 14430 (-6.9 %) | 483 -> 458 (-5.2 %) | 94.1 -> 83.0 ns (-12 %) | - / - (control graph unreadable by cycle_split) |
| lfsrfind s2 | 31143 -> 31016 (-0.4 %) | 631 -> 629 (-0.3 %) | 25.2 -> 22.3 ns (-11 %) | 12.5 -> 9.8 / 18.7 -> 21.2 ns |

- Geomean P -6.6 % over 3, all EQUIVALENT with the control's outputs, all CLEAN in 4 rounds.
- On fold64 the handshake side does not pay for the shorter lines; on lfsrfind it does, 1 : 1.
- nest3 s1 running (run38n.sh).
- The patch for the farm is npnr/patches/a19/npnr-async-timing.patch (e79c6b16 -> npnr-dev branch npnr-spr c5279d5c).
- **nest3 s1 on x38** (no steady period: P NA in both arms): enable sum 155.0 -> 116.1 ns (-25 %); call latency 703 -> 712
  harness cycles (+1.3 %); outputs the same, EQUIVALENT. Call latency over the 4 kernels: geomean -3.6 %, none worse than
  +3 %.

## 4 more kernels at seed 1 (run38w.sh, 12-07 10:5x UTC): the early gain was mostly noise
| kernel | P x34 -> x38 |
|---|---|
| horner s1 | 29322 -> 30812 (+5.1 %) |
| varshift s1 | 32927 -> 32223 (-2.1 %) |
| xorshift s1 | 14672 -> 15808 (+7.7 %) (x34 = the farm's v20c route, P 14672) |

- Over the 6 kernels with a period: geomean -1.7 %, spread -12 .. +8 %. One seed of placement moves P by more than
  the effect.
- Multi-seed check running (run38m.sh: xorshift s2-4, lfsrfind s1/s3/s4) before any farm A/B. np_build_a19 is still
  queued.

## Verdict (12-07 12:3x UTC): DROPPED
| kernel | seeds | P mean x34 -> x38 |
|---|---|---|
| lfsrfind | 1-4 | 30485 -> 30273 (-0.7 %) |
| xorshift | 1-4 | 14675 -> 15541 (+5.9 %; s4 14300 -> 16399) |
| quadrec | 1 | 23001 -> 22562 (-1.9 %) |

- Over the 9 kernel-seed pairs that are not part of the 4-seed sets above as well, the springs move P by -12 .. +15 %
  per placement, with no consistent sign.
- They do shorten the enables everywhere (enwire -11 .. -29 %). But the C node gives the gain back on its own
  handshake arcs: on lfsrfind 1 : 1 (line hops -2.7 ns, other arcs +2.5 ns). a18's flat 0.95 on every C-node
  connection is already near the balance.
- np_build_a19 was submitted before the verdict and cannot be withdrawn. It runs once; nothing uses $SHARED/npnr/tc/a19.
- What is left of the lead: the C node -> latch enable wire is 28-45 % of the data paths that set the lines. Moving
  the C node trades it against the handshake, so shortening it needs a structural change, not a placement weight.

## Fusing the last LUT into the latch LUT: an upper bound (fusew.py, 12-07 20:xx UTC)
- The latches are LUTs that hold their own output (`lat.pair[i].u$LUT6`). So the last wire of a data path runs between
  two LUTs, and same-slice packing would only bring it down to the floor hop.
- Fusing the operator's last LUT into the latch LUT removes the wire and one LUT delay. One LUT6 computes
  Q = EN ? f(a,b,c,d) : Q. While EN is low, every truth-table entry equals Q, so data inputs cannot glitch the hold.
- Upper bound per kernel: a row counts as fusable when the last-hop source is a LUT with at most 4 inputs. The bound
  assumes the next-worst path into the line does not take over, and the same wire into the fused LUT.

| kernel (control final, band 0.31) | rows by last-hop source: latch / carry / fusable LUT | last wire, share of binding D | sum of line D |
|---|---|---|---|
| fold64 s2 | 10 / 4 / 10 | 22.4 % | -10.5 % |
| lfsrfind s2 | 3 / 1 / 6 | 23.8 % | -15.5 % |
| nest3 s1 | 34 / 4 / 14 | 31.8 % | -7.6 % |
| twoloops s1 | 17 / 8 / 11 | 29.5 % | -8.3 % |

- **What it means:**
  - At most -8 .. -16 % of line D. Chains are 40-66 % of P, so roughly -3 .. -10 % of P at best.
  - It needs a change to the frozen latch cell (or a netlist pass), and the rule tools must accept data pins on a latch
    LUT.
  - Small by the program's measure: it goes under Later.
- Half the binding rows are latch-to-latch: a mux's data path, with nothing to fuse.
