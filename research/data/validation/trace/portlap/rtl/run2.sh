#!/bin/bash
# as run.sh, with RTL_ROUTE_PS from $PS (portlap)
K=$1; M=$2; T=$3; shift 3
cd /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/portlap/wt; t0=$(date +%s)
line=$(env BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_SHIFT_MASK=1 BDC_MEM_FASTFALL=2 BDC_STORE_LOOPTOKEN=2 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK=1 BDC_MEM_TOKLINK_DEPTH=2 RTL_OPTIN=1 "$@" RTL_MLIR=$M GATE_NRUNS=1 RTL_ROUTE_PS=${PS:-0} TMPDIR=/tmp/bot/tmp/portlap timeout 900 research/tools/suite/rtl_bench.sh $K research/data/suite/vec/$K.hex /tmp/bot/tmp/portlap/rtl/exp/$K.exp /tmp/bot/tmp/portlap/rtl/w/${K}_$T /tmp/bot/tmp/portlap/rtl/exp/$K.mem 2>/tmp/bot/tmp/portlap/rtl/w/${K}_$T.err | tail -1)
echo "$K $T ps=${PS:-0} $(( $(date +%s) - t0 ))s :: $line" >> /tmp/bot/tmp/portlap/rtl/results.txt
