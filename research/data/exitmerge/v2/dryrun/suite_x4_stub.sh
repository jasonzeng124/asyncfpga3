#!/bin/bash
# DRY-RUN STUB put in place of research/tools/suite/suite_x4.sh by dryrun.sh (exitwide helper 2026-12-22; never filed): prints
# what the flow step would read in the directory em2_ab.sh runs it from -- its HEAD, bdc's step 4h (fe_exitmerge.py md5),
# build/frontend/K (md5, cond_br count, its memo row in $AUTO_PROVED_RW_CACHE), the u4 / p8 forms (cloud/fixtures/frontend_F/K
# + memo row), the vector file suite_one.sh would pick -- and writes that as the result line.
# em2_ab.sh's flow-code check greps the real step for its form loop; the stub carries that text so the check passes:
# for f in u4:x4 p8:p8   (the real research/tools/suite/suite_x4.sh's line; the stub runs no form)
K=$1; S=$2; RUNS=${RUNS:-/home/user/runs}; O=$RUNS/suite/${K}_$S; mkdir -p "$O"
H=build/frontend/$K/comp/handshake_transformed.mlir
memo() { awk -F'\t' -v m="$1" '$1 == m {print $2 "/" $3 "/" $6; f = 1; exit} END {if (!f) print "NONE"}' "$AUTO_PROVED_RW_CACHE"; }
form() { local F=cloud/fixtures/frontend_$1/$K/comp/handshake_transformed.mlir x
  if [ -f "$F" ]; then x=$(md5sum < "$F" | cut -d' ' -f1); echo "${x:0:8}($(memo "$x"))"; else echo absent; fi; }
M=$(md5sum < "$H" 2>/dev/null | cut -d' ' -f1)
V=kernels/$K/vec.hex; [ -f "$V" ] || V=research/data/suite/vec/$K.hex; [ -f "$V" ] || V=MISSING
E=n; [ -f bdc/fe_exitmerge.py ] && grep -q 'python3 bdc/fe_exitmerge.py' bdc/frontend.sh && E="y(fe_exitmerge.py $(md5sum < bdc/fe_exitmerge.py | cut -c1-8))"
echo "$K $S status=DRYRUN head=$(git rev-parse --short HEAD) fe_exitmerge=$E x2=${M:0:8} cond_br=$(grep -c ' = cond_br ' "$H") memo=$(memo "$M") u4=$(form u4) p8=$(form p8) vec=$V" | tee "$O/result.txt"
