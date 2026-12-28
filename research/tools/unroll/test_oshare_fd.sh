#!/bin/bash
# test_oshare_fd.sh -- oshare.py places a BDC_FORK_DEDUP link (ulink_<F base>_fd<j>, a value the fixture does not have) as
# one more output of fork F: forkdd_a task 20 (countloop s4)'s x2 critical cycle, against the x2 fixture.  Before the fix:
# "link:no-producer(54_fd0)", unknown=1, and suite_x4.sh never tried x4.
R=$(cd "$(dirname "$0")/../../.." && pwd); cd "$R"
o=$(python3 research/tools/unroll/oshare.py cloud/fixtures/frontend/countloop/comp/handshake_transformed.mlir \
    research/data/tripfuse/forkdedup/local/t20_cyc_1.txt)
echo "$o" | grep -qE '^ +ulink_n54_fd0 +O +[0-9]+ +link<-mux2$' && echo "$o" | grep -q '^oshare=1.000 .* unknown=0 ' \
  && { echo "test_oshare_fd: PASS"; exit 0; }
echo "test_oshare_fd: FAIL"; echo "$o" | tail -3; exit 1
