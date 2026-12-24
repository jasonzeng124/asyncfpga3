# Two stores in parallel on the RAM's two ports: fill x2 (2026-12-06; PROGRAM 12-03 22:00, target <= 1.5x Dynamatic)

fill is the headline's worst kernel (2.97x Dynamatic at the GLS edge, flow v16). research/data/storepred built its
predicated x2 form (fill_x2.c: one exit test per two iterations, the second store `a[go ? j1 : j] = go ? x2 : x1`) and
ran it with both stores chained on one arbitrated port (suite13t_s5a_v20fp s1): +16.9 % call latency, because the port
was 24.0 of the 44.9 ns trip -- the two stores' full four-phase cycles in series, and the loop's fork of x waiting for
them. Its README named what would pay: the two stores in parallel on the RAM's two ports. This is that.

## The bdc change: BDC_PSTORE=1 (opt-in; unset byte-identical)
- **pstore_rewrite (bdc/emit.py):** for one controller with exactly two stores in one block, where the second store's
  address and data are each a `select` whose FALSE arm is the first store's own operand (same fork root), whose
  conditions share a root, and where Dynamatic's deps list of the pair names only each other at distance 0: the second
  store becomes a PREDICATED store -- operands (address true arm, data true arm, guard = the address select's condition),
  attr bdc.pstore; both stores' deps are dropped; the selects go, their false arms and the data select's condition are
  sunk. Off the path the second store only repeated the first store's write (same word, same value, same block
  execution, no access between them), so dropping that write changes no memory state.
- **bdc/mem.py `pstore` station:** a store station that joins one more channel, the 1-bit guard g, with `p_we = g_data`.
  With g = 0 the access still runs (request, acknowledge, z) as a read nobody takes, at the TRUE arm's address (j1).
- **The port:** with BDC_MEM_2PORT=1 the pair goes onto bdc/mem.py's two-port port unchained (no token, no store-store
  fork): store0 (and the bench's host slot) on RAM port A, the predicated store on port B; both completions join the
  block's control as any store's (store_completion_rewrite / BDC_STORE_LOOPTOKEN). With BDC_STORE_OPLINK=N both stores'
  operands (the guard too) get N link stages, so the loop's forks are released when the links close, not when the RAM
  write lands. Without BDC_MEM_2PORT a pstore is refused (EmitError): it is built only as that pair.
- **What the knob asserts (not checks): the two ports never write, or write-and-read, one word at once.** For fill:
  store0 writes a[j_t], store1 writes (or, off the path, reads) a[j_t + 7], with j_{t+1} = j_t + 14 (mod 32) on every
  trip but the last. So port A touches only j0 + 14t, port B only j0 + 7 + 14t (mod 32): 14t is even and 7 odd, so the two
  sets have opposite parities and never meet, at any distance in trips, for every n and x (the addresses do not depend
  on the data). Each port serves its own store in program order (one station, one access at a time), which keeps the
  later write of a word winning (fill writes a word again 16 trips later, on the same port). The host slot shares port A
  and is live only between calls (the bench's obligation, checked in simulation as on every port).
  For another kernel the same assertion needs its own proof: the knob is a testbed, not a general rule.
- **BDC_PSTORE_NEG=addr:** the negative control, wrong on purpose -- store1 keeps store0's address, so with the guard on
  both ports write a[j] (x1 and x2) and a[j1] is never written.

## Checks (research/data/twostore/rtl.sh, emitident.sh)
- **RTL against the ORIGINAL C** (kernels/fill/fill.c, oracle_mem.sh: every array after every call; kernels/fill/vec.hex,
  n = 32, 40, 7, 1, 0; flow v21's BDC_ knobs + BDC_AUTO): BDC_PSTORE=1 PASS 5/5 at 0 ps per arc and at 500 ps per arc;
  the chained baseline (storepred) PASS 5/5; the negative control FAIL 2/5, memory wrong in calls 0, 1, 2. rtl_results.txt.
  (The RTL two-port RAM, cells/rtl/optin/bd_mem2p.v, has no collision report; cells/sim's RAMB18E1 model has one, and the
  routed GLS reads every array back after every call.)
- **BDC_PSTORE unset is byte-identical:** every cloud/fixtures/frontend fixture and fill_x2, HEAD's bdc against this one,
  --no-top --host-mem, plain and as the flow emits (bdc/auto.py + v21's knobs): 66 identical, 46 refused by both, in each
  mode. With BDC_PSTORE=1 only fill_x2's Verilog changes.
- Emission with the flow's knobs: "BDC_MEM_2PORT: umem_controller1: the first store on RAM port A, the predicated store on
  port B"; BDC_STORE_OPLINK: 2 stages on the five store operands.

## The A/B: suite13t_s5a_v21ps (fill x seeds 1-4, flow v21 + BDC_PSTORE=1) -- prediction in its header
- **FILED 2026-12-06 03:3x UTC**, after its task 1 ran here to the first routed iteration: fill s1 iteration 0 P = 24411 ps
  per trip (12.2 ns per iteration; v20's fill 17.7, v20fp's chained pair 22.5), EQUIVALENT, ffmux-clean, rule CLEAN. One
  iteration of one seed: not the A/B's number (call latency after the flow's loop and trims, 4 seeds).
- **RESULT (done 2026-12-06 06:1x UTC): the rule is MET.** 4 / 4 PASS, 4/4 m50 draws rule-CLEAN, EQUIVALENT, ffmux-clean
  (rw=none, memo@storepred). Call latency (lat_call_sum_ns, 5 calls), arm / v20's same seed:

  | seed | arm | v20 | change |
  |---|---|---|---|
  | 1 | 1476 (sdf 7a8dcd90, the route the local task 1 made too) | 1884 | -21.7 % |
  | 2 | 1386 | 1794 | -22.7 % |
  | 3 | 1326 | 1752 | -24.3 % |
  | 4 | 1404 | 1698 | -17.3 % |

  Mean -21.5 %; predicted -25 % (-10 .. -45). No seed is worse. fill goes from 2.97x Dynamatic to about 2.3x on this ratio [correction 2026-12-06: 2.97x is v16's headline; v20's partial headline has fill at 2.43x, so about 1.9x]
  (the headline's own figure waits for its table). By the rule, the pair becomes the frontend's store-loop predicated form
  (fe_predicate.py), with BDC_PSTORE as code, by the usual A/B; fill's x2 form is hand-written until then.
  research/data/deadsel tests the next step on it: the holds of x and j are dead on exit.
