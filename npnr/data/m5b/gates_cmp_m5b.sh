#!/usr/bin/env bash
# gates_cmp_m5b.sh OUT [FAULT...] -- M5b check 2, the semantics: each negative-control fault injected into research's
# Python (research/data/signoff/tests/inject_ca.py; icap/tests/s_inject.py for c_cannot) AND into rulec (the harness
# semantics: rulec_size_test = rulec_size built with -DRULEC_TEST_HOOKS, RULEC_INJECT=FAULT, --py-round + CPython
# orders), on test_memory_10 s2 round 3 (runs/m5b/ref/tm_r3, CLEAN), band 0.20, the flow's environment (ref_m5b.sh's),
# sizing on; the C++ reads the corner SDF the Python wrote.  Then verdict.tsv and negative_sized.tsv compared:
# the gating rows must be the same rows (status, rule, margin, key); their why texts may differ only where the
# injected text itself does.  PAUSE_PGID: a process group of mine stopped while this runs (the core budget).
set -u
OUT=$(mkdir -p "$1" && readlink -f "$1"); shift
D=$HOME/dev2/proj/afpga-npnr; RES=${RES_DIR:-$D/runs/m5b/res}; R=$D/runs/m5b/ref/tm_r3   # RES_DIR: research's tree (A115: runs/m5b/res115)
B=$D/runs/m5/npnr/xilinx/rulec/rulec_size_test
P=${PAUSE_PGID:-}; [ -n "$P" ] && kill -STOP -- -$P; trap '[ -n "$P" ] && kill -CONT -- -$P 2>/dev/null' EXIT
. ~/.venvs/afpga/bin/activate
export BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 \
  BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 \
  CA_PAD_STALL_PS=10 CA_JOBS=1 PYTHONDONTWRITEBYTECODE=1 XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
FAULTS=("$@"); [ ${#FAULTS[@]} -eq 0 ] && FAULTS=(none skew_rc2 arb_raise j_neg j_unres f_gap unknown_rule ch_short c_cannot ch_nopath)
for f in "${FAULTS[@]}"; do
  inj=$RES/research/data/signoff/tests/inject_ca.py; [ $f = c_cannot ] && inj=$RES/research/data/signoff/icap/tests/s_inject.py
  fa=$f; [ $f = ch_nopath ] && inj=$D/scratch/m5b/inject_nopath.py fa=   # A115's "hold not checked" (M5b's own injector)
  rm -rf "$OUT/py_$f" "$OUT/c_$f"
  nice -n 10 python3 "$inj" "$RES" $fa "$R/seed1" --prefix bridge_i.udut. --band 0.20 --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' \
    --guard-lo 0.90 --guard-hi 1.10 --out "$OUT/py_$f" > "$OUT/py_$f.txt" 2>&1 < /dev/null
  prc=$?
  ( [ $f != none ] && export RULEC_INJECT=$f
    nice -n 10 "$B" --sdf "$OUT/py_$f/soak.sdf" --json "$R/seed1/pnr/soak_routed.json" --sizes "$R/seed1/pnr/sizes.vh" \
      --band 0.20 --out "$OUT/c_$f" --route "$OUT/c_seed1" --guard-lo 0.90 --guard-hi 1.10 \
      --mode check --check-every 8 --threads 1 --py-round --line-order cpython --set-order cpython > "$OUT/c_$f.txt" 2>&1 )
  crc=$?
  vs=SAME; cmp -s "$OUT/py_$f/verdict.tsv" "$OUT/c_$f/verdict.tsv" || vs=DIFF
  ns=SAME; cmp -s "$OUT/py_$f/negative_sized.tsv" "$OUT/c_$f/negative_sized.tsv" || ns=DIFF
  # the rows without their why (column 5 of verdict.tsv)
  vk=SAME; cmp -s <(cut -f1-4 "$OUT/py_$f/verdict.tsv") <(cut -f1-4 "$OUT/c_$f/verdict.tsv") || vk=DIFF
  echo "$f: python rc $prc, rulec rc $crc | verdict.tsv $vs (rows w/o why: $vk) | negative_sized.tsv $ns | py: $(head -1 "$OUT/py_$f/verdict.tsv" | cut -c3-80) | $(grep -m1 'audits exit' "$OUT/py_$f/report.txt" | sed 's/^ *//') // c: $(grep -m1 'audits exit' "$OUT/c_$f/report.txt" | sed 's/^ *//')"
  [ $vs = DIFF ] && diff "$OUT/py_$f/verdict.tsv" "$OUT/c_$f/verdict.tsv" | head -8 | cut -c1-220 | sed 's/^/    /'
done
