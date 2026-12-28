#!/bin/bash
# assemble.sh -- REPORT.md from the section files (sec_*.md) in $WD; placeholders left as they are.
WD=$SHARED/helpers/trace38; cd $WD
cat sec_title.md <(echo) sec_state.md <(echo) sec_summary.md <(echo) sec_prior.md <(echo) sec_method.md <(echo) sec_varshift.md <(echo) \
    sec_fold64.md <(echo) sec_quadrec.md <(echo) sec_countloop.md <(echo) sec_collatz64.md <(echo) sec_census.md <(echo) \
    sec_general.md <(echo) sec_notshown.md > REPORT.md.new && mv REPORT.md.new REPORT.md
