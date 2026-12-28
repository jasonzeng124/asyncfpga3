#!/bin/bash
# mut_s4.sh BASE_TREE OUT -- ixrow v2 checks on a base tree that has ixrow_v2.patch applied (here R1 stack 1-4 + v2):
# ix_onedge_test.py on the tree (must PASS), on the same stack WITHOUT v2 (TREE_NOV2, must FAIL), and the 8 mutants of
# v2's corner_audit.py (each must FAIL; failing cases listed).  CPU: taskset $CPU.
B=$1 NOV2=$2 OUT=$3 CPU=${CPU:-16}; W=/tmp/bot/tmp/ixv2/mut4; T=$B/research/data/signoff/tests/ix_onedge_test.py; SRC=$B/research/tools/corner_audit.py
export TMPDIR=/tmp/bot/tmp/ixr2 PYTHONDONTWRITEBYTECODE=1
run() { name=$1; pyexpr=$2; rm -rf $W/t; mkdir -p $W/t/cells $W/t/research; cp -r $B/cells/verify $W/t/cells/; cp -r $B/research/tools $W/t/research/; cp $SRC $W/t/research/tools/corner_audit.py; python3 - $W/t/research/tools/corner_audit.py "$pyexpr" <<'PY'
import sys
p, e = sys.argv[1], sys.argv[2]
s = open(p).read(); o, n = e.split("@@@")
assert s.count(o) == 1, o
open(p, "w").write(s.replace(o, n, 1))
PY
out=$(timeout 300 taskset -c $CPU python3 $T $W/t 2>&1)
echo "$name: $(echo "$out" | grep '^  FAIL' | sed 's/:.*//;s/  FAIL //' | tr '\n' ' ')-> $(echo "$out" | tail -1)"; }
{ echo "# ixrow v2 checks on $B ($(git -C $B rev-parse --short=10 HEAD) + $(cd $B && git diff --stat | tail -1 | sed 's/^ //')), $(date -u +%FT%TZ)"
echo "v2 tree: $(timeout 300 taskset -c $CPU python3 $T $B 2>&1 | tail -1)"
o=$(timeout 300 taskset -c $CPU python3 $T $NOV2 2>&1); echo "same stack without v2 ($NOV2): $(echo "$o" | grep '^  FAIL' | sed 's/:.*//;s/  FAIL //' | tr '\n' ' ')-> $(echo "$o" | tail -1)"
echo "# mutants of the v2 corner_audit.py on this stack: each must FAIL"
run "M1 rst not held at 0" '            elif b in rst:@@@            elif False:'
run "M2 X_ORIG_PORT permutation ignored" '        ports = T.orig_ports(c)
        logical@@@        ports = {"I%d" % k: "A%d" % (k + 1) for k in range(6)}
        logical'
run "M3 no select-pin rule" '        if pin in side:
            return side[pin]@@@        pass'
run "M4 no chain-element fall fact" '(T.RE_LINK.match(inst) and conj)@@@False'
run "M5 v1 skip set (udone skipped)" 'skip = {c for c in lat_ctl.values() if RE_LINK_C.search(c)} |@@@skip = set(lat_ctl.values()) |'
run "M6 own state not held" '            elif b == q:
                state.add(k)@@@            pass'
run "M7 every step accepted" '        why = waits(p, o, not falls)@@@        why = None'
run "M8 no walk -> v1 one-edge fallback" '            why.append("%s leg: no walk avoids the other link controllers and latches" % leg)@@@            return _reach_one_edge(timing, up, falls, ctl)'
} > $OUT 2>&1
