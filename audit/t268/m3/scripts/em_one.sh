#!/bin/bash
# em_one.sh IDX FIXTURE(abs path) -- emit one fixture with bdc at three checkouts (base = fcb428e871^, m3 = fcb428e871,
# head = 40cb99c87a) under the flow v30 BDC env (identical in mt_ab.sh, vbuild.sh, u8_v30.sh) and the flow's own
# compile commands (research/tools/suite/suite_one.sh:88). Prints: IDX md5_base md5_m3 md5_head tok_base tok_m3 tok_head status
IDX=$1; FX=$2; W=/tmp/bot/t268/m3
export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 BDC_STORE_LOOPTOKEN_MC=1
out=""; toks=""; st=""
for s in base:r_base m3:r_fcb428e871 head:r_40cb99c87a; do
  t=${s%%:*}; R=$W/${s#*:}; O=$W/em/$t/$IDX; rm -rf "$O"; mkdir -p "$O"; cd "$O" || exit 1
  if timeout 600 python3 "$R/bdc/auto.py" "$FX" auto.mlir > log 2>&1 && BDC_AUTO=1 timeout 600 python3 "$R/bdc/emit.py" auto.mlir --no-top -o kernel.v >> log 2>&1; then
    m=$(md5sum < kernel.v | cut -c1-12); k=$(grep -c toklink kernel.v); st="$st ok"
  else
    m=FAIL; k=-; st="$st fail"
  fi
  out="$out $m"; toks="$toks $k"
done
echo "$IDX$out$toks$st"
