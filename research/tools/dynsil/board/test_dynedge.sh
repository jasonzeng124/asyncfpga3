#!/usr/bin/env bash
# test_dynedge.sh -- research/tools/dynsil/board/xsdb_dynedge.tcl under tclsh against mock_xsdb_dynedge.tcl (no board):
# the script's PLL arithmetic, its FPGA1_CLK_CTRL writes (checked against an independent enumeration here), its
# comparison of every answer and cycle count, the edge summary, and the pass line -- and that the pass line FAILS what
# it must. The mock's kernel computes collatz itself (not from the vector file), so a right run also checks that the
# vector file's arguments, results and cycle counts line up.
#   research/tools/dynsil/board/test_dynedge.sh [VEC_TCL]   -> one line per check, "test_dynedge: N / N OK"; exit 0 iff all
set -uo pipefail
R=$(cd "$(dirname "$0")/../../../.." && pwd); D=$R/research/tools/dynsil/board
V=${1:-$R/research/data/dynsil/board/dynedge_vec.tcl}
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
n=0; okc=0
check() { n=$((n + 1)); if [ "$2" = "$3" ]; then okc=$((okc + 1)); echo "ok   $1"; else echo "FAIL $1 (got $2, want $3)"; fi; }
run() { local tag=$1; shift; ( cd "$T" && env "$@" tclsh "$D/mock_xsdb_dynedge.tcl" "$D/xsdb_dynedge.tcl" bit.bit 1 "$V" 2 \
        ${XARGS:-} > "$T/$tag.log" 2>&1 ); echo $?; }
summ() { grep -oP "DYNEDGE_SUMMARY .*" "$T/$1.log" | grep -oP "$2=\K\S+"; }

# 1. a right kernel up to 130 MHz, wrong (odd arguments) at and above: PASS, edge 125, first failure 133.33
rc=$(run good MOCK_FAIL_MHZ=130 MOCK_LOG=$T/w_good.log)
check "a kernel right below 130 MHz: exit 0 and DYNEDGE_PASS" "$rc/$(grep -c '^DYNEDGE_PASS' $T/good.log)" "0/1"
check "  edge_mhz" "$(summ good edge_mhz)" "125.0000"
check "  lowest_fail_mhz" "$(summ good lowest_fail_mhz)" "133.3333"
check "  reference right before and after (66/66 twice)" "$(grep -c 'right=66/66 wrong=0 hang=0 .*REF_' $T/good.log)" "2"
python3 - "$T/w_good.log" > "$T/ctrl.txt" <<'PY'
# independent enumeration: PS_CLK x FDIV (IO 30, ARM 40, DDR 32) / (d0 x d1), 85..170 MHz, one per kHz, IO > DDR > ARM
import sys
pll = {"IO": (30, 0), "DDR": (32, 3), "ARM": (40, 2)}
want, seen = set(), set()
for name in ("IO", "DDR", "ARM"):
    fd, sel = pll[name]
    for n in range(1, 64):
        f = 33.333333 * fd / n
        k = round(f * 1000)
        if 85 <= f <= 170 and k not in seen:
            seen.add(k); want.add((1 << 20) | (n << 8) | (sel << 4))
want.add((1 << 20) | (15 << 8))          # the reference, IO / 15
got = set(int(l.split()[2], 16) for l in open(sys.argv[1]) if l.split()[1] == "f8000180")
print("writes %d want %d missing %d extra %d" % (len(got), len(want), len(want - got), len(got - want)))
PY
check "  FPGA1_CLK_CTRL writes = the independent enumeration ($(cat $T/ctrl.txt))" "$(grep -oP 'missing \d+ extra \d+' $T/ctrl.txt)" "missing 0 extra 0"
check "  every FPGA1_CLK_CTRL write inside an SLCR unlock" "$(awk '$2 == "f8000008" {u = 1} $2 == "f8000004" {u = 0} $2 == "f8000180" && !u {b++} END {print b + 0}' $T/w_good.log)" "0"
check "  KRST set before every FPGA1_CLK_CTRL write" "$(awk '$2 == "40000000" {k = $3 + 0} $2 == "f8000180" && k != 1 {b++} END {print b + 0}' $T/w_good.log)" "0"

# 2. hangs above 120 MHz: still PASS, hangs counted, edge 118.52
rc=$(run hang MOCK_HANG_MHZ=120)
check "hangs at and above 120 MHz: exit 0, edge 118.5185" "$rc/$(summ hang edge_mhz)" "0/118.5185"
check "  hang count at 121.21 MHz = 66" "$(grep -oP 'fnom=121.2121 .*hang=\K\d+' $T/hang.log)" "66"
check "  the climb stops after 3 frequencies with nothing right" "$(grep -c '^DYNEDGE seed=1 fnom=1[2-6]' $T/hang.log)" "3"

# 3-7: what must FAIL
rc=$(run allbad MOCK_FAIL_MHZ=0)
check "wrong answers at the reference: exit 1, DYNEDGE_FAIL" "$rc/$(grep -c '^DYNEDGE_FAIL' $T/allbad.log)" "1/1"
rc=$(run clk MOCK_FAIL_MHZ=130 MOCK_FSCALE=1.05)
check "FCLK1 5 % off what was asked (counter): exit 1, reference CLKBAD" "$rc/$(grep -c 'REF_.*CLKBAD\|CLKBAD REF_' $T/clk.log)" "1/2"
rc=$(run clk2 MOCK_FAIL_MHZ=130 MOCK_FSCALE=1.008)
check "FCLK1 0.8 % off: still within 1 %, exit 0" "$rc" "0"
rc=$(run dead MOCK_FAIL_MHZ=130 MOCK_FSCALE=0)
check "FCLK1 not running (count 0): exit 1" "$rc/$(grep -c '^DYNEDGE_FAIL' $T/dead.log)" "1/1"
rc=$(run magic MOCK_MAGIC=0x12345678)
check "not this bench (MAGIC): exit 1, plumbing" "$rc/$(grep -c 'DYNEDGE_FAIL.*plumbing' $T/magic.log)" "1/1"
rc=$(XARGS="85 170 70 5" run flip MOCK_FAIL_MHZ=130)
check "--flip 5: exit 1" "$rc/$(grep -c '^DYNEDGE_FAIL' $T/flip.log)" "1/1"
check "  at the reference exactly call 5 is wrong (2 reps)" \
  "$(grep 'DYNBAD seed=1 fnom=66.6667' $T/flip.log | grep -oP 'call=\K\d+' | sort -u | tr '\n' ,)/$(grep -oP 'fnom=66.6667 .*wrong=\K\d+' $T/flip.log | head -1)" "5,/2"
echo "test_dynedge: $okc / $n OK"
[ "$okc" = "$n" ]
