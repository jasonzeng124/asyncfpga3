#!/bin/bash
# d7 FULL arm, bare: the exact command bench_gate.sh ran (from /proc/PID/cmdline), line-buffered so a prefix is visible if it is cut off.
cd /tmp/bot/tmp/earlystop/qr/d7_full/meas/env || exit 1
echo "start $(date -u +%FT%TZ)" > /tmp/bot/tmp/earlystop/qr/d7_full/bare_meta.txt
/usr/bin/time -f '%e %U %S' -o /tmp/bot/tmp/earlystop/qr/d7_full/bare_time.txt timeout 8400 stdbuf -oL /tmp/bot/tmp/earlystop/qr/d7/gls_cache/gensim/90a542ef5fa8d3ff_8883291f6a7f/gensim -d /tmp/bot/tmp/earlystop/qr/d7_full/meas/env/delays.bin +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/earlystop/wt/kernels/quadrec/vec.hex +TBATCH=36384 +TEND=2000000000 > /tmp/bot/tmp/earlystop/qr/d7_full/bare_run.log 2> /tmp/bot/tmp/earlystop/qr/d7_full/bare_err.log
echo "rc $? end $(date -u +%FT%TZ)" >> /tmp/bot/tmp/earlystop/qr/d7_full/bare_meta.txt
