#!/usr/bin/env bash
# test_judge38_fc.sh OUT [JUDGE] -- research/tools/dyn38/judge38.py's fail-closed rules (helper ctlfix 2026-12-23, audit
# T272 A3 (b) (e), dynfair's X report), on synthetic vector dirs, logs and dumps; JUDGE defaults to this tree's judge38.py.
# Words past an array come from this tree's exp38.py canary(). Each check names the exit code and verdict it wants:
#   x1 scalar, a correct run                                           PASS (0)
#   x2 call 1 printed cycles=X (a broken circuit at P/2, f22a/2)        FAIL (1), wrong_cycles=1
#   x3 call 0 printed result=0000000X (uppercase, f22b/250)             FAIL (1), wrong_result=1
#   x4 call 0 printed result=0000000x (lowercase, read before too)      FAIL (1), wrong_result=1
#   x5 a DYNRES line without its status field                           ERROR (2)
#   x6 memories: call 1 status=0000000X                                 FAIL (1), collision=1
#   m1 memories, a correct run (dumps 1024 words, canary past the array) PASS (0)
#   m2 call 1's mem/exp_1_a.hex missing, no marker                      ERROR (2)          (A3 (b))
#   m3 the same with exp38.py's mem/none_1_a.txt                        PASS (0), "none expected: call 1 array a" listed
#   m4 every slice-1 dump word 0 (dead bits 31:16; data < 2^16)          FAIL (1)           (A3 (e))
#   m5 call 1's dumps are call 0's (a stale dump; same data each call)  FAIL (1)
#   m6 in_1_a_1.hex missing (in_ files present, this one not)           ERROR (2)
#   m7 in_ files with zeros past the array (an exp38.py before the canary) ERROR (2)
#   m8 the log has the bench's "$readmemh: Unable to open" for an in_ file ERROR (2)
#   m9 one dumped word past the array changed (a store past the array)  FAIL (1)
# At c29edb7bd8's judge38.py, x2 x3 x6 give ERROR and m2 m4 m5 m6 m7 m8 m9 PASS (the checks FAIL there).
# Prints PASS / FAIL per check; exit 1 on any FAIL.
set -uo pipefail
mkdir -p "$1"; OUT=$(cd "$1" && pwd)
R=$(cd "$(dirname "$0")/../../.." && pwd)
J=$(readlink -f "${2:-$R/research/tools/dyn38/judge38.py}")
bad=0
python3 - "$OUT" "$R/research/tools/dyn38" <<'PY'
import os, shutil, sys
out, d38 = sys.argv[1:]
sys.path.insert(0, d38)
from exp38 import canary
def w(p, s):
    os.makedirs(os.path.dirname(p), exist_ok=True); open(p, "w").write(s)
# scalar: 2 calls with results
v = os.path.join(out, "vs"); shutil.rmtree(v, ignore_errors=True)
w(v + "/vec.exp", "00000005\n00001234\n"); w(v + "/memgeo", "\n")
w(v + "/est.txt", "  call x=1 cycles 100 result 00000005 C 00000005 ok\n  call x=2 cycles 101 result 00001234 C 00001234 ok\n")
row = "DYNRES call=%d fclk_ps=5000 args=%08x result=%s cycles=%s status=%s echo=ok DONE\n"
summ = "DYNSUMMARY calls=2 hang=0 echo_bad=0 fclk_ps=5000 t_end=1 aborted=0 ran=2\n"
logs = {"x1": [("00000005", "100", "00000000"), ("00001234", "101", "00000000")],
        "x2": [("00000005", "100", "00000000"), ("00001234", "X", "00000000")],
        "x3": [("0000000X", "100", "00000000"), ("00001234", "101", "00000000")],
        "x4": [("0000000x", "100", "00000000"), ("00001234", "101", "00000000")]}
for k, rs in logs.items():
    w(os.path.join(out, k + ".log"), "".join(row % (j, j, a, b, c) for j, (a, b, c) in enumerate(rs)) + summ)
w(os.path.join(out, "x5.log"), row % (0, 0, "00000005", "100", "00000000") +
  "DYNRES call=1 fclk_ps=5000 args=00000001 result=00001234 cycles=101 echo=ok DONE\n" + summ)
# memories: void, 2 calls, a:4:32, the C leaves 3,1,4,1 after each call (data < 2^16), loaded 9,9,9,9
v = os.path.join(out, "vm"); shutil.rmtree(v, ignore_errors=True)
w(v + "/vec.exp", "-\n-\n"); w(v + "/memgeo", "a:4:32\n")
w(v + "/est.txt", "  call n=0 cycles 200 result - C - ok\n  call n=1 cycles 201 result - C - ok\n")
fin = [3, 1, 4, 1]
for j in range(2):
    w(v + "/mem/exp_%d_a.hex" % j, "".join("%08x\n" % x for x in fin))
    for s in range(2):
        ld = [((9 >> (16 * s)) & 0xFFFF) for _ in range(4)] + [canary(j, "a", s, i) for i in range(4, 1024)]
        w(v + "/mem/in_%d_a_%d.hex" % (j, s), "".join("%05x\n" % x for x in ld))
        dm = [((x >> (16 * s)) & 0xFFFF) for x in fin] + [canary(j, "a", s, i) for i in range(4, 1024)]
        w(out + "/dm/out_%d_a_%d.hex" % (j, s), "".join(("// 0x%08x\n" % i if i % 16 == 0 else "") + "%05x\n" % x
                                                        for i, x in enumerate(dm)))
w(os.path.join(out, "m.log"), "".join(row % (j, j, "d5d5d5d5", 200 + j, "00000079") for j in range(2)) + summ)
w(os.path.join(out, "x6.log"), row % (0, 0, "d5d5d5d5", 200, "00000079") + row % (1, 1, "d5d5d5d5", 201, "0000000X") + summ)
PY
chk() { if eval "$2"; then echo "PASS $1"; else echo "FAIL $1: $3"; bad=1; fi; }
# jr NAME LOG VECDIR [MEMOUT] -> $OUT/NAME.judge, its exit code in rc_NAME
jr() { python3 "$J" "$OUT/$2" "$OUT/$3" "$OUT/$3/est.txt" --memout "$OUT/${4:-dm}" > "$OUT/$1.judge" 2>&1; eval "rc_$1=$?"; }
want() {   # want NAME RC VERDICT [EXTRA_GREP]
  local rc; eval "rc=\$rc_$1"; local h; h=$(head -1 "$OUT/$1.judge")
  chk "$1: exit $rc, '$(echo "$h" | grep -oP 'VERDICT .{0,90}')'" \
    "[ $rc = $2 ] && grep -q 'VERDICT $3' <<< \"\$h\" && { [ -z '${4:-}' ] || grep -q -- '${4:-}' '$OUT/$1.judge'; }" "wanted exit $2, VERDICT $3 ${4:-}"; }
jr x1 x1.log vs; want x1 0 PASS
jr x2 x2.log vs; want x2 1 FAIL "wrong_cycles=1"
jr x3 x3.log vs; want x3 1 FAIL "wrong_result=1"
jr x4 x4.log vs; want x4 1 FAIL "wrong_result=1"
jr x5 x5.log vs; want x5 2 ERROR "1 of them readable"
jr x6 x6.log vm; want x6 1 FAIL "collision=1"
jr m1 m.log vm; want m1 0 PASS
mkv() { rm -rf "$OUT/$1"; cp -r "$OUT/vm" "$OUT/$1"; }
mkd() { rm -rf "$OUT/$1"; cp -r "$OUT/dm" "$OUT/$1"; }
mkv vm2; rm "$OUT/vm2/mem/exp_1_a.hex"; jr m2 m.log vm2; want m2 2 ERROR "neither an expected file nor a none-expected marker"
mkv vm3; rm "$OUT/vm3/mem/exp_1_a.hex"; echo "none expected: test marker" > "$OUT/vm3/mem/none_1_a.txt"; jr m3 m.log vm3; want m3 0 PASS "none expected: call 1 array a"
mkd dm4; for f in "$OUT"/dm4/out_*_a_1.hex; do sed -i -E 's/^[0-9a-f]{5}$/00000/' "$f"; done; jr m4 m.log vm dm4; want m4 1 FAIL
mkd dm5; cp "$OUT/dm/out_0_a_0.hex" "$OUT/dm5/out_1_a_0.hex"; cp "$OUT/dm/out_0_a_1.hex" "$OUT/dm5/out_1_a_1.hex"; jr m5 m.log vm dm5; want m5 1 FAIL
mkv vm6; rm "$OUT/vm6/mem/in_1_a_1.hex"; jr m6 m.log vm6; want m6 2 ERROR "has in_ files but not"
mkv vm7; for f in "$OUT"/vm7/mem/in_*; do python3 -c "import sys; w = open(sys.argv[1]).read().split(); open(sys.argv[1], 'w').write(''.join('%05x\n' % (int(x, 16) if i < 4 else 0) for i, x in enumerate(w)))" "$f"; done
jr m7 m.log vm7; want m7 2 ERROR "no read-back canary"
{ echo "ERROR: /x/dyn38_mem.v:7: \$readmemh: Unable to open /x/mem/in_0_a_0.hex for reading."; cat "$OUT/m.log"; } > "$OUT/m8.log"; jr m8 m8.log vm; want m8 2 ERROR "memory backdoor"
mkd dm9; awk 'BEGIN{n=0} /^\/\//{print; next} {if (n == 5) print "00000"; else print; n++}' "$OUT/dm/out_1_a_0.hex" > "$OUT/dm9/out_1_a_0.hex"; jr m9 m.log vm dm9; want m9 1 FAIL
exit $bad
