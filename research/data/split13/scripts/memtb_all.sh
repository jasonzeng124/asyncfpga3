#!/bin/bash
# memtb_all.sh OUTDIR [EXTRA memtb args] -- the 9 kernel-forms the split changes, zero-delay RTL (memtb.py), split 0 and 1,
# v34's bdc environment (v32_emit's BDC_* line + BDC_AUTO=1)
O=$1; shift
cd /tmp/bot/tmp/wt_split13 || exit 1
export TMPDIR=/tmp/bot/tmp/sp13_t
mkdir -p "$O"
run() {
  K=$1 S=$2; shift 2
  V=kernels/$K/vec.hex; [ -f "$V" ] || V=research/data/suite/vec/$K.hex
  ( for v in $(compgen -e | grep '^BDC_'); do unset "$v"; done
    export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
      BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 BDC_AUTO=1 \
      BDC_RING_SPLIT=$S
    timeout 1800 python3 research/tools/suite/memtb.py "$K" "$V" --out "$O/${K}_$S" "$@" > "$O/${K}_$S.log" 2>&1 )
  echo "$K split=$S $(grep -h 'MEMTB SUMMARY' "$O/${K}_$S.log" | tail -1) $(grep -c 'recurrence split: @' "$O/${K}_$S.log")"
}
export -f run; export O
for K in dot2 memsum digitdiv digitsum fir gather if_loop_1 share_test_1 sumi3_mem; do for S in 0 1; do echo "$K $S${*:+ $*}"; done; done | \
  xargs -P 3 -L 1 bash -c 'run "$@"' _ > "$O/summary.txt" 2>&1
sort "$O/summary.txt" -o "$O/summary.txt"
