# v34c: the v34 refresh re-run at v34.1c

PREDICTION.txt (written before any result), cost_v34c1.txt / cost_v34c2.txt, and the request files.

Requests (research/cluster/requests): v34c1_{x8,l,m,s} = the 178 wave-1 rows, v34c2_{x8,l,m,s} = the 88 wave-2 rows of
research/data/v34/tasks_v34.txt, all declared reruns (V34_RERUN=1) at v34.1c (rule f21ecea3e632, flow c8694ee0c33b, npnr
m13 9bddef0ae9102339). x8 at mem=64G (fold64 u8 needed it in the refresh). Filed 2026-12-24 by cluster-research-34200543-1.

requests_NOT_FILED/ = the generator's output as drafted (the filed copies differ only in header line 3); *_r1.sh are
templates for resume parts, not filed.

start_test_v34c1_s1.txt: one task run locally before filing (byte-equal to v34.1b's farm row).

The farm submits a request in parts as room frees, and each part runs at the head at ITS submission: nothing that
changes v34_code.sh's pinned files may land until every v34c part shows submitted (v34_check would refuse the rest).
