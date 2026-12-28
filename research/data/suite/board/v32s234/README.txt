Board item 79: flow v32's routes at seeds 2-4 from their SHIPPED (judged) bits, nruns 64, 100+ random vectors per route.
Assembled by helper board79 2026-12-23 (times from date -u) at research 0d67f4aebb + board79's patch; BUILD= / PIN=
added at 258fcc03cd (pin_spec.py, landed f3eef7a4bb).

*.spec        90 routes, one per shipped route: the source spec (K, SEED, SIZES, TRIMS, MLIR = the form's IR, ENV,
              INPLACE, SDF) with FASM filled from the farm rebuild that made the bits, plus BIT= (the .bit.xz, a repo
              path: research/data/boardtool/bits/item79/K_sS.bit.xz), BITCFG= (bitcfg.py: md5 of the configuration
              payload) and NEXTPNR= (sha256/16 of the nextpnr that made the bits). Named by the source spec (the seed
              SLOT: binary_search_s4 has SEED=1004, lfsrfind_s2 / _s3 SEED=1002 / 1003, retries' placer seeds).
              Forms: x2 59 (48 flow u8m + 11 v32's own: if_convert s2-4, loop_path s3-4, nested_loop / single_loop
              s2-4), p8 14, x4 3, x8 14.
              BUILD= / PIN= (research/tools/suite/pin_spec.py --write, then the npnr field removed): BUILD = the
              commit whose code built the judged route; PIN = md5 of the MLIR / SIZES / TRIMS it read.
              board_rebuild.sh (the rebuild sample) builds with BUILD's code and refuses a spec whose inputs differ
              from PIN. Each BUILD / PIN was checked against an independent record: pin_spec.py on the SOURCE spec in
              its own dir (75; 51 of them also equal to the source spec's own BUILD / PIN from helper repro), the
              source spec's own lines (14 p8 routes of pred8v29, a local part: pin_spec.py needs --build there), or
              the task.txt of research/data/unroll8/local/t5 (countloop_s2 x8).
              NO npnr pin: the desk's nextpnr (tc/x34, sha256 21819bff7136bf7c, items 70-75's toolchain.txt) is not
              the farm's a18 binary (8eb763d9512916cd), though built from the same patch set, and board_rebuild.sh
              refuses a pinned spec on any other binary before building (test_board_rebuild_pin.sh NEG 4). On the
              desk the sample's sdf / trimmed fasm / BITCFG checks compare the binaries, as in items 70-75.
              NEXTPNR= is the nextpnr of the bits' rebuild (ship.txt): a21 for v32's 11 own routes, which so_ab built
              and judged with a18 and v32r_l / v32r_s rebuilt to the same sdf with a21.
              Log: research/data/boardtool/item79_assembly.txt, section "pins".
SHIPPED.tsv   one row per route: route, the farm task (claude/cluster results/REQ/TASK), nextpnr, BITCFG, the
              .bit.xz md5 and bytes, sdf, trimmed fasm, BIT, source spec, tree of the rebuild. 79 routes a18
              8eb763d9512916cd (ship_v32s234 at 9108505565, ship_v32s234x8 at f4539ec726), 11 a21 e5015ac1c00ecc25
              (v32r_l / v32r_s at 63b6bca298, SAME-ROUTE).
LEFT_OUT.tsv  the 24 seed-2-4 routes of the flow NOT here, with the reason: 22 NOT-SHIPPED (the farm rebuild gave
              another sdf), loop_path_s2 ROUTE-DIFFERS on a21 (v32b rebuilds it), fold64_s2 SLOWMAX-FAIL (shipped,
              but kwin_ship task 41 FAILs at SLOW_MAX 8/10: NOT CLEAN). fold64 has no route left in the item.
PART1.txt     65 routes of the 27 kernels with <= 400 array words per call (~1.15 M JTAG accesses).
PART2.txt     25 routes of fir, iir, image_resize, loop_path, nested_loop, share_test_1, single_loop, sumi3_mem,
              vector_rescale, video_filter (900-3000 words per call, ~14.3 M accesses): filed after part 1's time.txt.
vec/          randvec.py for the 37 kernels with a route here:
                python3 research/tools/suite/randvec.py K research/data/suite/board/v32s234/vec --n 100 --nruns 64 --seed 1
              K.hex (vectors: the kernel's own edge vectors first), K.nruns (64; image_resize 65, nondegeneracy),
              K.exp (the generator's C answers: refusing degenerate draws only, NEVER read by a judge: board_suite.sh
              computes the expected values from the C again), K.why (veclint.py ok on every scalar file, runstable.sh
              ok at K.nruns on every memory file, the nondegeneracy step). All 37 .hex / .exp / .nruns regenerated
              here byte-identical to helper boardtool's record (research/data/boardtool/b_randvec_all.txt).
              MD5SUMS lists every file; board_suite.sh refuses a K.hex / K.nruns that is not as listed.
Made by:      git archive origin/claude/cluster results/{ship_v32s234,ship_v32s234x8,v32r_l,v32r_s} | tar -x -C $T
              python3 research/tools/suite/attach_bits.py --bit-ref research/data/boardtool/bits/item79 \
                research/data/suite/board/v32s234 research/data/boardtool/bits/item79 <the 90 task dirs, by route>
              (fold64 s2's task left out; every other shipped seed-2-4 task of the 38 kernels given; 90 ATTACHED).
