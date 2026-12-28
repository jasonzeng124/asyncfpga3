#!/bin/bash
# item 80's real-sample dry run: the desk's command on attached PART1.txt (2 start-test routes), BQ_MOCK=1, the sample rebuilt for real
cd /tmp/bot/tmp/b80_st || exit 1
export TC=$SHARED/npnr/tc/m13 BD_NPNR_REQUIRE=a21 TMPDIR=/tmp/bot/tmp/b80_t BQ_RUNS=/tmp/bot/tmp/b80r_D BQ_LANE=b80D RCACHE_DIR=/tmp/bot/tmp/b80r_D/rcache JOBS=2
mkdir -p $RCACHE_DIR
{ echo "dry run start $(date -u +%FT%TZ) nextpnr $(sha256sum $TC/openxc7/bin/nextpnr-xilinx | cut -c1-16)"
  cells/verify/toolchain.sh > /tmp/bot/tmp/b80w/dry_toolchain.txt 2>&1; echo "toolchain.sh rc=$?"
  (cd research/data/suite/board/v34c/vec && md5sum -c --quiet MD5SUMS) && echo "vec files OK"
  git cat-file -e 31767cc1c38079340292d986ee59cdf857d3fc4b^{commit} && echo "BUILD commit OK"
  RS=$(grep -v '^#' research/data/suite/board/v34c/PART1.txt); [ -n "$RS" ] && \
  BQ_MOCK=1 BQ_OUT=/tmp/bot/tmp/b80w/dry_p1_neg BQ_NRUNS=64 BQ_VEC_DIR=research/data/suite/board/v34c/vec BQ_SAMPLE=test_memory_12_s2 \
    taskset -c 122,124 research/tools/suite/board_suite.sh research/data/suite/board/v34c $RS 2>&1
  echo "exit ${PIPESTATUS[0]} end $(date -u +%FT%TZ)"; } > /tmp/bot/tmp/b80w/dry_p1_neg.log 2>&1
