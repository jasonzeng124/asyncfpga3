# a21: the strict legaliser places DSP cascades it used to give up on (research's ask, FOR-NPNR 12-20 20:40)

## The failure
- **What fails:** flow v30's x8 form of iterative_sqrt (research 5582a3614d, its fixture through u8run.sh = u8b_v30.sh's
  body) with a18. nextpnr stops at HeAP iteration #9: "Unable to find legal placement for cell
  'bridge_i.udut.ucmpi1.$mul...sliceA[0].mul...'".
- **Reproduced on the desktop** (place.sh, --no-route): placer seeds 1 and 3 fail, 2 and 4 place, as on the farm.
- **The netlist:** 48 DSP48E1 in 16 cascades of three (chains.py; one 32x32 multiply per fused region).
- **The device:** the xc7z010 has two DSP columns of 40 sites, DSP48_X0Y0..39 and X1Y0..39 (bels.py).
- **The cause** (common/placer_heap.cc, legalise_placement_strict):
  - A chain root is tried at random positions within a growing radius of its solver location.
  - A position fails if any member lands on another chain, and a chain never evicts another chain.
  - That is random parking. On seeds 1 / 3 a cascade's random draws found no free run of three before the per-cell
    budget ran out, and the error fired, while 32 sites were free.

## The fix (nextpnr npnr-a21 30f037cb on a18 c5000ecf; patches/a21, sha256 5d2a2f956ffb4977)
- **Where it runs:** only where that error fired. At the point it ran out of attempts, a chain root now takes:
  1. the free fit nearest its solver location over the whole grid (chain_place_scan);
  2. failing that, every chain of its type lifted and packed again column by column, in order of solver row
     (chain_place_compact).
- **What it keeps:**
  - No random draws, so every placement that legalised before is unchanged.
  - Seeds 2 and 4 give identical per-iteration placer logs under a18 and a21.
  - The proof route (v14 binary_search s1) is the farm build's gate.
- **Measured (07:42 UTC 12-21, --no-route):**
  - All four seeds place.
  - On seeds 1 and 3 the scan found a free fit; compaction was never needed.
- **Next:** the full flow (route, sizing, GLS, equivalence) on seeds 1 and 3 with a21 (u8run.sh). Then the farm build
  and its proof, and READY to research.

## Results
- **np_build_a21** (12-21 09:26 UTC): farm binary e5015ac1c00ecc25, toolchain.sh 10 ok. The proof rebuilds a18's
  route to the byte (sdf 27c6fabb, 91.02 MHz).
- **x8 iterative_sqrt seed 1, full flow with tc/a21** (12:10 UTC):
  - PASS, draws 4/4, it 0 clean as sized (5 rounds, 1128 elements), EQUIVALENT, ffmux-clean.
  - lat_call_sum_ns 3882, sdf 27e61d61. P is NA: the flow has no event graph for u8 routes.
- **x8 iterative_sqrt seed 3, with tc/a21** (12-21 12:09-16:2x UTC):
  - It placed; a18 did not.
  - Its in-place sizer ran five rounds: rule short 41 -> 19 -> ... -> 13 -> 1; 1121 elements; bench clock 83.79 MHz.
  - Then the flow's CERET gate found a C-element return below 0 guarded (worst_guarded -9 ps, 2 negative;
    ulink_n_falseResult_107) and moved to seed 1003. That is the flow's own re-seed, which also happens under a18
    (e.g. v29's x4 lfsrfind s3: seed 3 -> 1003). It is not a placement failure.
  - I stopped the run there: the rest is another placer seed, and the desktop's memory was at 5 GB.
