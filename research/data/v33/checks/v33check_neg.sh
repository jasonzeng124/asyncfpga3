#!/bin/bash
# v33check_neg.sh V32COMMIT -- (land4gh) v33_check's positive and negative controls, run from a flow-v33 checkout's root on a
# scratch copy of it (nothing in the checkout changes). V32COMMIT: the commit the landing applies on (v32's code, fixtures and
# memo rows are taken from it with git show). Prints one line per case: the case, v33_check's rc and its first reason.
# Each N case must give rc=1; P cases rc=0. Also v32_check on the v33 tree (rc=1 expected: v33 is not v32).
set -u
B=$1; R=$(pwd); W=$(mktemp -d "${TMPDIR:-/tmp}/v33neg.XXXXXX")
tar --exclude=./.git --exclude=./dynamatic --exclude=./build -cf - . | tar -x -C "$W"; cd "$W"
chk() { local r; r=$(bash -c '. research/data/v33/v33_code.sh; v33_check'); echo "rc=$? :: $r"; }
v32() { git -C "$R" show "$B:$1" > "$1"; }
fresh() { cp "$R/$1" "$1"; }
FX="cloud/fixtures/frontend/binary_search/comp/handshake_transformed.mlir research/data/validation/fixtures/frontend/ns_search/comp/handshake_transformed.mlir research/data/validation/fixtures/frontend/prime/comp/handshake_transformed.mlir research/data/validation/fixtures/frontend/expint/comp/handshake_transformed.mlir"
MEMO="research/data/autorw/cache_v11.tsv research/data/validation/autorw/cache_val.tsv"
echo "P0 the v33 tree: $(chk)"
echo "P0b v32_check on the v33 tree (must fail): $(bash -c '. research/data/v32/v32_code.sh; v32_check'; echo " rc=$?")"
v32 bdc/frontend.sh; rm -f bdc/fe_prefetch.py bdc/fe_exitmerge.py; for p in $FX $MEMO; do v32 $p; done
echo "N1 v32's head (frontend.sh, no 4g / 4h, v32's fixtures and memo) + v33's check files: $(chk)"
for p in $FX $MEMO; do fresh $p; done
echo "N2 v32's frontend, v33's fixtures and memo: $(chk)"
for p in bdc/frontend.sh bdc/fe_prefetch.py bdc/fe_exitmerge.py; do fresh $p; done
for p in $FX; do v32 $p; done
echo "N3 v33's code and memo, v32's four fixtures (code landed, fixtures not regenerated): $(chk)"
for p in $FX; do fresh $p; done
for p in $FX; do v32 $p; echo "N4 only $(echo $p | awk -F/ '{print $(NF-2)}') at v32's fixture: $(chk)"; fresh $p; done
grep -v "^eca61def" research/data/validation/autorw/cache_val.tsv > x.tsv && mv x.tsv research/data/validation/autorw/cache_val.tsv
echo "N5 ns_search's memo row removed: $(chk)"; fresh research/data/validation/autorw/cache_val.tsv
mkdir -p cloud/fixtures/frontend_u4/binary_search/comp && cp cloud/fixtures/frontend/binary_search/comp/handshake_transformed.mlir cloud/fixtures/frontend_u4/binary_search/comp/
echo "N6 a binary_search u4 form dir (v33 has none): $(chk)"; rm -rf cloud/fixtures/frontend_u4/binary_search
sed -i 's/^echo "== $KERNEL: 4g\/8 prefetch the next trip.s load =="/if [ "${FE_PREFETCH:-0}" = 1 ]; then echo 4g; fi/' bdc/frontend.sh
echo "N7 the FE_PREFETCH opt-in test back in frontend.sh: $(chk)"; fresh bdc/frontend.sh
echo "P1 restored: $(chk)"
cd "$R"; rm -rf "$W"
