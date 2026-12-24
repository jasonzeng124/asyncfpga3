#!/bin/bash
# assemble.sh -- REPORT.md = report_state.md + report_sum.md + report_head.md + the kernel sections + report_gen.md
WD=$SHARED/helpers/valslow2; cd $WD
{ echo "# valslow2: why ns_search, usqrt, crc32buf, crcu8 are slower than Dynamatic (helper report, 2026-12-22)"; echo
  for f in report_state.md report_sum.md report_head.md report_ns.md report_usqrt.md report_usq_range.md report_crc32.md report_crcu8.md report_gen.md; do
    if [ -f $f ]; then cat $f; echo; fi; done; } > REPORT.md.new
mv REPORT.md.new REPORT.md
