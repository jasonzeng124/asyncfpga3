#!/bin/bash
# RTL check of the one ifconv x u8m kernel, brhash (research/tools/suite/rtl_bench.sh, BDC_AUTO=1 + flow v30's BDC_* knobs,
# RTL_OPTIN=1, zero wire delay). Vectors kernels/brhash/vec.hex + vec.exp (expected values recomputed from the C = the
# committed vec.exp: research/data/ifconv/README.md "Correctness"). Arms: ifx8 = the x8 fixture under ifconv (834c28a5, the
# new form), ifx4 = ifconv's x4 (6a0e83ac, built by if_ab), basex8 = HEAD's x8 (= HEAD's x4: no form), neg = ifx8 with the
# else arm's xor constant 0x2545F491 changed by +2 in every copy (must FAIL).
W=/tmp/bot/tmp/retime; O=$W/u8rtl; T=$W/dr/rtl; export TMPDIR=$W
while [ ! -f $W/u8chk/done4 ]; do sleep 10; done
cd $T || exit 1
for v in $(compgen -e | grep '^BDC_'); do unset "$v"; done
export RTL_OPTIN=1 BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
  BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
[ -f build/frontend/brhash/comp/handshake_transformed.mlir ] || { mkdir -p build/frontend/brhash/comp; cp cloud/fixtures/frontend/brhash/comp/* build/frontend/brhash/comp/; }
mkdir -p $O/fx; cp $W/u8chk/fx4/if/u8/brhash.mlir $O/fx/ifx8.mlir; cp $W/u8chk/fx4/if/u4/brhash.mlir $O/fx/ifx4.mlir; cp $W/u8chk/fx4/base/u8/brhash.mlir $O/fx/basex8.mlir
# the negative: the first arith.constant that is a large integer (the hash multiplier), +2
python3 - $O/fx/ifx8.mlir $O/fx/neg.mlir <<'PY'
import re, sys
s = open(sys.argv[1]).read()
m = max(re.finditer(r"value = (\d+) : i32", s), key=lambda m: int(m.group(1)))     # 0x2545F491 = 625341585, the else arm's xor
print("neg: constant %s -> %d (%d occurrence(s))" % (m.group(1), int(m.group(1)) + 2, s.count("value = %s : i32" % m.group(1))), file=sys.stderr)
open(sys.argv[2], "w").write(s.replace("value = %s : i32" % m.group(1), "value = %d : i32" % (int(m.group(1)) + 2)))
PY
for a in ${ARMS:-ifx8 neg ifx4 basex8}; do
  echo "$a fixture $(md5sum < $O/fx/$a.mlir | cut -c1-8): $(RTL_MLIR=$O/fx/$a.mlir timeout 3600 bash research/tools/suite/rtl_bench.sh brhash kernels/brhash/vec.hex kernels/brhash/vec.exp $O/rtl/$a 2>&1 | tail -1)"
done > $O/rtl.txt 2> $O/rtl.err
echo done > $O/done
# As run (2026-12-22): this script with the default ARMS ran ifx8 (15:35-15:55 UTC) and neg; ifx4 and basex8 ran beside it
# from a copy writing to rtl_p/ (ARMS="ifx4 basex8"), and this script was stopped after neg. scan/u8/rtl.txt holds the lines.
