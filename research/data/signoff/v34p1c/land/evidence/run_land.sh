#!/bin/bash
# v34.1c landing checks: run_unit HEAD vs stack, two start-tests at m13 (stack commit)
cd /tmp/bot/tmp/c || exit 1
U=/tmp/bot/repo/research/data/signoff/v34p1c/tests/run_unit_c.sh
( TESTS_TREE=/tmp/bot/tmp/wt_c UCPUS=20,21 bash $U /tmp/bot/repo head > ru_head.log 2>&1; echo "head rc $?" >> done.txt ) &
( TESTS_TREE=/tmp/bot/tmp/wt_c UCPUS=22,23 bash $U /tmp/bot/tmp/wt_c stack > ru_stack.log 2>&1; echo "stack rc $?" >> done.txt ) &
( bash /tmp/bot/tmp/v34f/bin/st.sh c_tm12 /tmp/bot/tmp/wt_c 84 28,29; echo "st tm12 done" >> done.txt ) &
( bash /tmp/bot/tmp/v34f/bin/st.sh c_tm10 /tmp/bot/tmp/wt_c 83 30,31; echo "st tm10 done" >> done.txt ) &
wait
echo ALLDONE >> done.txt
