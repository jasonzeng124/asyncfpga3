#!/bin/bash
# test_env_check.sh -- env_check.py (main, 2026-12-24): a held-out row's env must equal its placement's seed-1 env in any
# scope's p1 routes files (or that + WRAP38_PORTB=1). Synthetic fixtures + the committed pick2a / pick2b routes files.
cd "$(dirname "$0")/../../.." || exit 1
EC=research/tools/dynbuf/env_check.py; F=0
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
mkdir -p "$T/root/rolled"
H=$'# n\tkernel\tseed\tform\tfront\tmanifest\tenv\tref_sta_ps\tref_edge_ps\ttables'
{ echo "$H"; printf '1\tka\t1\tx2\tfront_milp/front__fpga20_4\t-\tVAL\t-\t-\tdynbuf_f20:fpga20:4\n'
  printf '2\tkb\t1\tx2\tfront_milp/front__fpga20_4\t-\t-\t-\t-\tdynbuf_f20:fpga20:4\n'
  printf '3\tkc\t1\tx2\tfront_milp/front__fpga20_8\t-\t-\t-\t-\tdynbuf_f20:fpga20:8\n'; } > "$T/root/routes_f20.tsv"
{ echo "$H"; printf '1\tkd\t1\trolled\tfront_milp/front__fpl22_8\t-\tWRAP38_PORTB=1\t-\t-\tdynbuf_f22:fpl22:8\n'
  printf '2\tkc\t1\trolled\tfront_milp/front__fpga20_8\t-\tWRAP38_PORTB=1\t-\t-\tdynbuf_alt:fpga20:8\n'; } > "$T/root/rolled/routes_f22r.tsv"
# a pick* and a pb file must NOT count as p1 (their envs differ on purpose)
{ echo "$H"; printf '1\tka\t1\tx2\tfront_milp/front__fpga20_4\t-\tVAL,WRAP38_PORTB=1\t-\t-\tdynbuf_pb\n'; } > "$T/root/routes_pb.tsv"
ok() { echo "ok   $1"; }; bad() { echo "FAIL $1"; F=1; }
# P1: matching envs, a VAL row, a port-B pick (+ WRAP38_PORTB=1), the rolled scope's port B
{ echo "$H"; printf '1\tka\t2\tx2\tfront_milp/front__fpga20_4\t-\tVAL\t-\t-\tdynbuf_pick:fpga20:4,gls\n'
  printf '2\tka\t3\tx2\tfront_milp/front__fpga20_4\t-\tVAL,WRAP38_PORTB=1\t-\t-\tdynbuf_pick:fpga20:4\n'
  printf '3\tkb\t2\tx2\tfront_milp/front__fpga20_4\t-\t-\t-\t-\tdynbuf_pick:fpga20:4\n'
  printf '4\tkd\t2\trolled\tfront_milp/front__fpl22_8\t-\tWRAP38_PORTB=1\t-\t-\tdynbuf_pick:fpl22:8\n'; } > "$T/root/routes_pickok.tsv"
python3 $EC "$T/root/routes_pickok.tsv" "$T/root" > "$T/o1" 2>&1 && ok "P1 matching rows pass ($(tail -1 "$T/o1"))" || { cat "$T/o1"; bad "P1 matching rows refused"; }
# N1: the pick2a slip -- a rolled port-B placement held out with the default wrapper
{ echo "$H"; printf '1\tkd\t2\trolled\tfront_milp/front__fpl22_8\t-\t-\t-\t-\tdynbuf_pick:fpl22:8\n'; } > "$T/root/routes_pickn1.tsv"
python3 $EC "$T/root/routes_pickn1.tsv" "$T/root" > "$T/o2" 2>&1; rc=$?
[ $rc = 1 ] && grep -q "^WRONG  row 1 kd" "$T/o2" && ok "N1 lost port B refused (rc 1)" || { cat "$T/o2"; bad "N1 lost port B not refused (rc $rc)"; }
# N2: seed-1 envs differ between scopes (kc: '-' in routes_f20, port B in rolled) -> AMBIG
{ echo "$H"; printf '1\tkc\t2\tx2\tfront_milp/front__fpga20_8\t-\t-\t-\t-\tdynbuf_pick:fpga20:8\n'; } > "$T/root/routes_pickn2.tsv"
python3 $EC "$T/root/routes_pickn2.tsv" "$T/root" > "$T/o3" 2>&1; rc=$?
[ $rc = 1 ] && grep -q "^AMBIG" "$T/o3" && ok "N2 two seed-1 envs refused (rc 1)" || { cat "$T/o3"; bad "N2 not refused (rc $rc)"; }
# N3: no seed-1 row at all
{ echo "$H"; printf '1\tkz\t2\tx2\tfront_milp/front__fpga20_4\t-\t-\t-\t-\tdynbuf_pick:fpga20:4\n'; } > "$T/root/routes_pickn3.tsv"
python3 $EC "$T/root/routes_pickn3.tsv" "$T/root" > "$T/o4" 2>&1; rc=$?
[ $rc = 1 ] && grep -q "^NO-P1" "$T/o4" && ok "N3 no seed-1 row refused (rc 1)" || { cat "$T/o4"; bad "N3 not refused (rc $rc)"; }
# N4: a VAL row that lost VAL
{ echo "$H"; printf '1\tka\t2\tx2\tfront_milp/front__fpga20_4\t-\t-\t-\t-\tdynbuf_pick:fpga20:4\n'; } > "$T/root/routes_pickn4.tsv"
python3 $EC "$T/root/routes_pickn4.tsv" "$T/root" > "$T/o5" 2>&1; rc=$?
[ $rc = 1 ] && grep -q "^WRONG" "$T/o5" && ok "N4 lost VAL refused (rc 1)" || { cat "$T/o5"; bad "N4 not refused (rc $rc)"; }
# R1 / R2: the committed files -- pick2a as filed has the 12 rows that were withdrawn; pick2b (their refiling) has none
D=research/data/dynbuf
if [ -s $D/routes_pick2.tsv ] && [ -s $D/routes_pick2b.tsv ]; then
  python3 $EC $D/routes_pick2.tsv > "$T/o6" 2>&1; rc=$?
  n=$(grep -c "^WRONG" "$T/o6")
  [ $rc = 1 ] && [ "$n" = 12 ] && ok "R1 pick2a as filed: 12 rows WRONG (image_resize / mul_example / vector_rescale s2-5)" || bad "R1 pick2a: rc $rc, $n WRONG (want 1, 12)"
  python3 $EC $D/routes_pick2b.tsv > "$T/o7" 2>&1 && ok "R2 pick2b: $(tail -1 "$T/o7")" || { grep -v "^ok" "$T/o7"; bad "R2 pick2b refused"; }
else
  echo "skip R1 / R2 (no committed pick2 routes files here)"
fi
[ $F = 0 ] && echo "PASS test_env_check.sh" || { echo "FAIL test_env_check.sh"; exit 1; }
