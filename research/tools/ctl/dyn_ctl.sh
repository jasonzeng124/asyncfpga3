#!/usr/bin/env bash
# dyn_ctl.sh BUILD OUT PERIOD_PS -- Dynamatic's side of "every judged route proves its judge can fail" (owner 2026-12-22
# 23:16 item 4: "one must-FAIL point (... Dynamatic: 0.5x STA) and one flipped expected word that must fail exactly that
# call"; PROGRAM 4.3; research/data/speed/held/switch_land/MUSTFAIL.md). EXACTLY the two GLS runs research/tools/dyn38/
# edge38.sh made as its negative controls, now at the period of the route's STATIC figure instead of its edge:
#   BUILD      a build38.sh dir whose gls38.sh image is complete (BUILD/gls/gensim.bin + delays.bin, or run_baked.vvp on
#              the generator's refusal: sweep38.sh's vvp fallback)
#   PERIOD_PS  the static period at the image's own band (research/tools/static/dynsta_cols.sh's sta_meas for gls38.sh's
#              default band), rounded UP to 10 ps by the caller
# Runs research/tools/dyn38/sweep38.sh (META_SEED 0, its default stop at the first wrong call) at PERIOD and at PERIOD/2
# (rounded down to 10 ps) into OUT/sweep, then research/tools/dyn38/judge38.py --flip J on the PERIOD run's own log (no
# third run: edge38.sh's flip). J = the md5 of BUILD/route/route.txt mod the calls, then the next calls (wrapping; call 0
# only with one call) until one is flippable: a result neither it nor its flip (XOR 0x5a5a5a5a, judge38.py's) is 00000000
# / ffffffff, or a void call whose first expected array's element 0 is such a word (judge38.py flips that element).
#   ctl_neg   ok when the PERIOD/2 run FAILS (any call, any reason judge38.py names); BAD(passed_at_P/2_...) when it passes
#   ctl_flip  ok when the PERIOD run PASSES and its --flip J judgment FAILS with right = calls - 1 and exactly call J
#             listed wrong. A FAIL at PERIOD itself is BAD(at_P_FAIL...): the static figure is below a failing period (a
#             missed path, PROGRAM 4.2 "no static figure may be below the route's own GLS edge"), so no flip is judged.
#   A run that did not judge (GENSIM-REFUSED / GENSIM-FAILED / ERROR rows, no row) is BAD(tool:...), never ok.
# Writes OUT/ctl.txt (evidence, wall seconds), OUT/ctl_stamps.tsv (each run's sim / shadow, simagg.sh input) and prints ONE
# line: ctl_neg=ok|BAD(<why>) ctl_flip=ok|BAD(<why>)
set -uo pipefail
B=$(cd "$1" && pwd); mkdir -p "$2"; O=$(cd "$2" && pwd); P=$3
D=$(cd "$(dirname "$0")/../dyn38" && pwd)
blank() { echo "$*" | tr -s ' \t' '__' | tr -d '()' | cut -c1-120; }
note() { echo "$*" >> "$O/ctl.txt"; }
: > "$O/ctl.txt"; : > "$O/ctl_stamps.tsv"
[[ $P =~ ^[0-9]+$ ]] && [ "$P" -ge 20 ] || { echo "ctl_neg=BAD(tool:period_$(blank "$P")) ctl_flip=BAD(tool:period_$(blank "$P"))"; exit 0; }
PN=$(( P / 2 / 10 * 10 ))
N=$(grep -c . "$B/vec.exp" 2>/dev/null); N=${N:-0}
J=$(python3 - "$B" <<'PY'
import hashlib, os, sys
b = sys.argv[1]
exp = open(os.path.join(b, "vec.exp")).read().split()
n = len(exp)
if not n:
    print("NONE no-calls"); sys.exit()
geo = [t.split(":")[0] for t in open(os.path.join(b, "memgeo")).read().strip().split(",") if t] if os.path.exists(os.path.join(b, "memgeo")) else []
ok = lambda v: v not in (0, 0xFFFFFFFF) and (v ^ 0x5A5A5A5A) not in (0, 0xFFFFFFFF)
j0 = int(hashlib.md5(open(os.path.join(b, "route", "route.txt"), "rb").read()).hexdigest()[:8], 16) % n
for k in range(n):
    j = (j0 + k) % n
    if j == 0 and n > 1:
        continue
    if exp[j] != "-":
        if ok(int(exp[j], 16) & 0xFFFFFFFF):
            print("J %d result %s" % (j, exp[j])); sys.exit()
        continue
    for g in geo:   # judge38.py --flip on a void call: element 0 of its first expected array
        f = os.path.join(b, "mem", "exp_%d_%s.hex" % (j, g))
        if os.path.exists(f):
            w = open(f).read().split()
            if w and ok(int(w[0], 16) & 0xFFFFFFFF):
                print("J %d mem:%s:0 %s" % (j, g, w[0])); sys.exit()
            break
print("NONE no-flippable-call(%d)" % n)
PY
)
note "dyn_ctl $(date -u +%FT%TZ) build $B route $(head -1 "$B/route/route.txt" 2>/dev/null) P $P P/2 $PN calls $N flip: $J"
T0=$SECONDS
DYN38_J=2 DYN38_META_SEED=0 "$D/sweep38.sh" "$B" "$O/sweep" "$P" "$PN" > "$O/sweep.log" 2>&1 || note "sweep38.sh rc $?"
row() { awk -F'\t' -v p="$1" '$1 == p && $2 == 0' "$O/sweep/sweep.tsv" 2>/dev/null | tail -1; }
for p in "$P" "$PN"; do r=$(row "$p"); printf 'p%s_m0\t%s\n' "$p" "$(echo "$r" | awk -F'\t' '{print "sim=" $14 " shadow=" $15}')" >> "$O/ctl_stamps.tsv"
  note "run P=$p: $(head -1 "$O/sweep/p${p}_m0.judge" 2>/dev/null) (row: $(echo "$r" | cut -f1-13 | tr '\t' ' '))"; done
vn=$(row "$PN" | cut -f3); vp=$(row "$P" | cut -f3)
case "$vn" in
  FAIL) CN=ok;;
  PASS) CN="BAD(passed_at_P/2_${PN}ps)";;
  "") CN="BAD(tool:no_row_at_P/2)";;
  *) CN="BAD(tool:$(blank "$vn $(head -1 "$O/sweep/p${PN}_m0.judge" 2>/dev/null | cut -c1-80)"))";;
esac
case "$vp" in
  PASS) case "$J" in
          J\ *) j=$(echo "$J" | cut -d' ' -f2)
                python3 "$D/judge38.py" "$O/sweep/p${P}_m0.log" "$B" "$B/est.txt" --memout "$O/sweep/mem_p${P}_m0" --flip "$j" > "$O/flip.judge" 2>&1
                fr=$(grep -oP 'right=\K\d+' "$O/flip.judge" | head -1); nb=$(grep -c '^  call ' "$O/flip.judge")
                note "flip $j on P=$P: $(head -1 "$O/flip.judge"); $(grep '^  call ' "$O/flip.judge" | head -3 | tr '\n' ' ')"
                if grep -q "VERDICT FAIL" "$O/flip.judge" && [ "$fr" = $((N - 1)) ] && [ "$nb" = 1 ] && grep -q "^  call $j " "$O/flip.judge"; then CP=ok
                else CP="BAD(flip_at_call_${j}:_right_${fr:-NA}_of_${N},_${nb}_wrong)"; fi;;
          *) CP="BAD($(blank "${J:-tool:no_flip_choice}"))";;
        esac;;
  FAIL) CP="BAD(at_P_FAIL_${P}ps:$(blank "$(head -1 "$O/sweep/p${P}_m0.judge" 2>/dev/null | grep -oP 'right=\d+|wrong_\w+=[1-9]\d*|hang=[1-9]\d*' | tr '\n' ',')"))";;
  "") CP="BAD(tool:no_row_at_P)";;
  *) CP="BAD(tool:$(blank "$vp $(head -1 "$O/sweep/p${P}_m0.judge" 2>/dev/null | cut -c1-80)"))";;
esac
note "ctl: ctl_neg=$CN ctl_flip=$CP wall $((SECONDS - T0)) s"
rm -rf "$O/sweep"/mem_p* 2>/dev/null
echo "ctl_neg=$CN ctl_flip=$CP"
