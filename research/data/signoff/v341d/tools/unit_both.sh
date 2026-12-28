#!/bin/bash
# run_unit.sh (polf's, paths moved) on HEAD (69707e22fee archive) and on the patched worktree; test files from HEAD.
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared TESTS_TREE=/tmp/bot/tmp/v341d/ut_tests UCPUS=30,31
cd /tmp/bot/tmp/v341d
nice -n 3 bash keep_tools/run_unit.sh /tmp/bot/tmp/v341d/ut_head head
nice -n 3 bash keep_tools/run_unit.sh /tmp/bot/tmp/wt_v341d patched
echo UNIT_BOTH_DONE
