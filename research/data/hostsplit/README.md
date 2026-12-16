# The memory port's isochronic forks, fixed (2026-12-03)

## What is in the code: one LUT6_2 per fork (4051a2b05b, unconditional; audit T258 fix (b1))

The host split's kernel acknowledge (O5 = ack & ~hphase) and hphase (O6) are one fractured LUT site, and so are every
memory station's claim (O5 = p_req = joined & ~done) and done (O6): the direct signal reaches both functions through one
pin, so the derived one cannot overtake it at the gate. 32 of 62 kernels change, in those cells only (57 stations, 14
host splits; lut62/fx_check.sh against 0784a9e2df).
- RTL bench, old vs new code, the 32 kernels (lut62/rtl.txt, lut62/fx_rtl.sh): the same verdict on all 32 -- 31 PASS
  both, while_loop_3 FAIL both (MEMORY wrong in every batch on its _rtl.hex vectors, with the old code too: not this
  change; its routes PASS on the farm).
- **test_memory_2 s1 and s2 in place on a16** (the A/B's requests v17ip_1b / 2b through local_part.sh, head 4051a2b05b,
  nextpnr 8ea1dd8ebae975ea; lut62/inplace_s1, _s2): **PASS 4 / 4 each, runts 0 on 253 nets** (narrowest pulse
  2050-2218 ps), call latency sum 816 ns each. Without the fix the same requests FAIL 0 / 4 with 65 runts.
- Not shown: P on the suite (the next flow version's run is the A/B: the previous version's results are its control).

## Superseded first design: BDC_MEM_HOSTSPLIT=1 (093b23059a, removed by 4051a2b05b)

**Why.** In the in-place sizing A/B (suite13t_s5a_v17ip, nextpnr a16) test_memory_2 s1 and s2 FAIL every draw:
runts of 59 / 39 ps on the kernel's acknowledge of a port with a host slot, on every host access
(research/data/inplace_ab/hazard_test_memory_2_s1/README.md). The old split,
`hphase = ~rst & (h_req | (hphase & ack))`, `k_ack = ack & ~hphase`, makes the kernel's acknowledge depend on ack
reaching the k_ack gate directly before ~hphase does one LUT later; no rule checks that fork.

**The knob** (bdc/mem.py, its header comment; `_host_split`): `hphase = ~rst & (h_req | (hphase & ~k_req))` (set by
the host request, cleared by the kernel's), and the RAM request `req = (k_req & ~hphase) | (h_req & hphase)` waits for
it. hphase then changes only when a phase's first request rises, while the RAM's acknowledge is low (the bench's
obligation, unchanged), and the acknowledge of that request can only rise after hphase has switched at the request's
own gate. What remains is hphase's branch into the ack gates against a whole RAM access, not against one LUT.

**Measured (local, head 093b23059a, flow v17's bdc environment):**
- Unset: `bdc/emit.py --no-top --host-mem` emits all 62 suite kernels byte for byte as the commit before (cmp).
- Set: 14 kernels' ports change -- 5 arbitrated with a host slot (binary_search, share_test_1, sobel, spmv,
  test_bool_array) and 9 two-port with a host slot (iir, image_resize, mul_example, share_test_2, test_memory_1,
  test_memory_2, test_stdint, vector_rescale, video_filter). (093b23059a's message says 6 and 8: wrong, this is the count.)
- RTL bench (research/tools/suite/rtl_bench.sh with RTL_OPTIN=1, BDC_AUTO=1, zero wire delay; hsplit_rtl.sh here),
  knob on and off: rtl.txt. All 14 kernels the same PASS verdict both ways; cycle counts move by at most 0.8 % (test_stdint 1040 -> 1048)
  (the phase's first access waits one LUT more). Zero delay cannot show the race itself; this shows the knob does not
  break the function.
- **test_memory_2 s1 in place on a16** (the A/B's own request suite13t_s5a_v17ip_1b through local_part.sh, +
  BDC_MEM_HOSTSPLIT=1, head 093b23059a, nextpnr 8ea1dd8ebae975ea; inplace_s1/): it 0 sized in place in 3 evaluations
  (286 -> 159 elements), rule clean, EQUIVALENT, **PASS 4 / 4 draws (7 / 7 each), runts 0 on 253 nets, narrowest pulse
  1681-1898 ps**. The same kernel, seed, flow and nextpnr without the knob (the A/B's task): FAIL 0 / 4, 65 runts of
  23-59 ps on one net (the kernel's acknowledge) in every draw. Call latency sum 798 ns (without the knob in place 816,
  v17t8 864). Caveat: the knob changes the netlist, so the route is another route, not the failing one with the fix;
  one seed. s2 running.

**Not shown yet:** any draw on a route with the knob; P against v17t8 (the farm A/B suite13t_s5a_v17hs_a / _b, 14
kernels x 4 seeds on a15, filed 17:56 UTC); the in-place arm on a route where the old split FAILed.
