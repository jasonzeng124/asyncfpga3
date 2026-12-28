Board item 80: flow v34.1c's reported routes (the re-based table's ours) on silicon from the farm's judged bits, nruns 64,
100+ random vectors per route, board vs static per route. Assembled by helper board80 2026-12-25 (times from date -u) at
research 98ec5b0f1ee; the table made at 522afa5ac30 (v34.1c rule code f21ecea3e632) against claude/cluster 4a7ee47e4ae.

ROUTES.tsv    every REPORTED row of the table (one-form kernels: seeds 1-4; multi-form: the picked form's seeds 2-5):
              route, kernel, seed, form, the farm task that judged it (results/REQ/TASK), it, placer seed, sdf, trimmed
              fasm, emits md5, BUILD, trims (yes/no), search ENV, verdict (SPEC = a spec was made). 212 rows, 196 SPEC.
LEFT_OUT.tsv  the 16 reported rows with no spec, with the reason: 13 NOT-CLEAN (iir s1-4, prime s1-4, ns_search s1-4,
              crcu8 s5), 3 WAITING (countnegative s4, video_filter s2 / s4: v34c1_l tasks 127 / 113 / 115, resumed as
              v34c1_l_r3 / _r2 / _r1). attach.sh appends a "NOT-SHIPPED (...)" row for every route the ship did not return.
src/          196 source specs K_sS.spec (+ K_sS_start.vh, K_sS_trims.txt), research/tools/suite/mk_v34_specs.py from each
              route's farm task: SEED = auto/seed_I.txt, SIZES = auto/start_I.vh, TRIMS = auto/trim_I.txt at the result's
              it=I (= auto/result.txt's last CLEAN it=I), MLIR = the form's fixture at BUILD (x2: cloud/fixtures/frontend/K,
              p8 / u4 / u8: frontend_F/K), ENV = rj/spec.txt's + the CLEAN line's search ENV, SDF / FASM = result.txt's.
              Checked against the table row, result.txt (PASS, CLEAN, rule code, dirty 0, nextpnr), auto/, rj/spec.txt,
              rj/trims.txt, status.txt (BUILD = "refresh at"); research/tools/suite/v34_emit_check.sh: the MLIR at BUILD,
              emitted by BUILD's bdc, = task.txt's emits (50 / 50 kernel-form pairs). BUILD= / PIN= by pin_spec.py
              --write, then the npnr field removed (the desk's nextpnr is its own m13 build; README of v32s234: "NO npnr
              pin"). BUILD 31767cc1c3 x189, 99c53e1ce5 x7. Forms: x2 113, p8 32, u4 23, u8 28.
ship_v34c_list.txt / ship_v34cx8_list.txt   the ship requests' rows (task<TAB>route; mk_ship_lists.py: snake order of the
              farm's LUT count; 21 tasks x 8 x2 / p8 / u4 routes, 7 x 4 u8 routes).
PART1-6.plan  the board parts (mk_parts.py; est.tsv: every route's estimate and its source). attach.sh writes PART<n>.txt
              = the plan less the routes that did not ship (no PART<n>.txt when none shipped).
vec/          randvec.py for the 50 kernels with a route:
                python3 research/tools/suite/randvec.py K research/data/suite/board/v34c/vec --n 100 --nruns 64 --seed 1
              the 36 kernels of item 79 are v32s234/vec's files byte for byte (same MD5SUMS lines); 14 new (bit_count,
              countnegative, crc32buf, crcu8, edn_fir, fibcall, fold64, if_loop_3, modul64, test_memory_10 / 12 / 18,
              usqrt, xbingcd). K.why: veclint ok (20 scalar files), runstable at K.nruns (memory files that write their
              arrays; test_memory_18 and image_resize 65), the returns line. MD5SUMS lists all 200 files.
After the ship (attach.sh, ONE command): K_sS.spec (the source spec + BIT= / BITCFG= / NEXTPNR=), SHIPPED.tsv, attach.log,
              research/data/boardtool/bits/item80/K_sS.bit.xz.
Made by:      mk_specs.sh TABLEDIR WORKDIR (TABLEDIR = mk_kernel_table.sh's OUTDIR at 522afa5ac30): extract, specs, the
              emission check, pins, lists; then python3 research/data/suite/board/v34c/mk_parts.py (reads
              origin/claude/board's item 79 time.txt files).
Tests:        test_attach.sh (attach.sh on real ship outputs: POS + 4 NEG); research/tools/suite/test_board_vs_static.sh
              (board_vs_static.py: synthetic control / NEGs + item 79 part 1 against helper boardcmp's model_error.tsv).
