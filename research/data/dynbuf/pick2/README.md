# Pick round 2 (main, 2026-12-24 16:11Z): the rolled-C waves joined, held-out wave dynbuf_pick2a

Inputs: origin/claude/cluster bd3fcc86d73 (71 Dynamatic result dirs: result.txt / cols.tsv / status.txt archived to a
scratch results/), pass2.py --results <scratch> research/data/dynbuf (42 p1 dirs incl. dynbuf_f20ra / f22ra / altra and
the first next1a / next1b rows; cols_p1 1852 -> 2239 rows; the 16 port-B held-out rows now in cols_p2_pb.tsv).
PLC / ARMS / refused = research/data/dynbuf/{placements,arms_all,refused}.tsv + rolled/'s (headers dropped), md5
09be1507b28e / f17f09cfe257 / 8fa2ea2e6176:

    python3 research/tools/dynbuf/pick.py pick PLC research/data/dynbuf/cols_p1.tsv --refused research/data/dynbuf/refused_p1.tsv \
        --arms ARMS --portb-cols research/data/dynbuf/cols_pb.tsv --portb-refused research/data/dynbuf/refused_pb.tsv \
        > research/data/dynbuf/picks.txt 2> research/data/dynbuf/picks_decision.txt
    python3 research/tools/dynbuf/pick.py table PLC cols_p1 cols_p2 --refused refused_p1 --refused refused_p2 --arms ARMS \
        --portb-cols cols_pb --portb-cols cols_p2_pb --portb-refused refused_pb --portb-refused refused_p2_pb > table_all.tsv

9 picks moved (vs c512a/round-2 picks): countnegative (front_v32__fpl22_32 -> fpl22_24, a next1b placement), fill (on-merges
front+portb -> rolled front__fpl22_32), horner, image_resize, ipow, iterative_sqrt, mul_example, vector_rescale,
video_filter (all -> rolled MILP placements). Each needs held-out seeds 2-5 before table_all.tsv reports it (n_pick 0
until then: those kernels leave the 4.2 geomean meanwhile; reporting the old picks' figures would favour ours).

dynbuf_pick2a (24 rows, REQ_TIME=30: 3 x the seed-1 rows' max 114 s + GLS, as dynbuf_picka's 30) = the 6 kernels with missing
0 and no next1 row. countnegative / iterative_sqrt / video_filter have next1 rows: their held-out wave follows next1a / next1b.
Start-test: row 5 (horner rolled fpga20_2 s2, GLS) OK (starttest_row5_*.txt). Manifest: 259 lines rc 0, NEG rc 1.
