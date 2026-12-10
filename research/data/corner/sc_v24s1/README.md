# sc_v24s1: the corner sanity check on flow v24's video_filter s1 (research/cluster/requests/sc_v24s1.sh)

splitcorner.sh on research/data/suite/board/v24/video_filter_s1.spec, 24 GB task:

| point | verdict | cycles | runts <150 / 500 / 1000 ps | x | narrowest pulse |
|---|---|---|---|---|---|
| slow (x 1.0, lines 0.854) | PASS 1/1, EQUIVALENT, arrays right | 4194 | 0 / 0 / 0 | 0 of 1499 nets | 5164 ps |
| fast (x 0.046, lines 0.0) | PASS 1/1, EQUIVALENT, arrays right | 1742 | 0 / 0 / 0 | 0 of 1499 nets | 2080 ps |

The farm's rebuild hit the spec's sdf a61b0305 with trimmed fasm 35ed74a1: the same md5 as the local rebuild that
filled the spec. That is two independent rebuilds (rebuild.txt).
For comparison, v22's video_filter s1 (research/data/corner/sc_v22s1r_vf): its slow point carried x on 2 of 1355 nets
(a link's ack chain), and its farm fast run died with no output. v24's s1 shows neither.
Not shown: seeds 2-4 at the corners (the check is seed 1 only, as for v22), or silicon (item 69).
