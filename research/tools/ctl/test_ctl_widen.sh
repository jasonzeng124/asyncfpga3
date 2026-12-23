#!/usr/bin/env bash
# test_ctl_widen.sh OUT [DYN_CTL] [VECDIRS] -- research/tools/ctl/dyn_ctl.sh's flip choice and its fallback (helper dynbuf3,
# 2026-12-23), on synthetic builds: DYN_CTL (default: this tree's) runs end to end in a scratch tree (OUT/tree) with this
# tree's real research/tools/dyn38/judge38.py and a stub sweep38.sh that writes the logs and memory dumps of a correct run
# (P: every call right; P/2: call 0's cycle count one off, a FAIL), so only the choice and the judging are under test:
#   c1 a result call (today's choice)                    J 2 result 00001234, both controls ok
#   c2 a void call, element 0 of its first array (today) J 1 mem:a:0 00000007, ok
#   c3 only call 0 (skipped today) has a result word     fallback (1): J 0 result 00001234 fallback, ok
#   c4 one void call, element 0 degenerate               fallback (2): E 0 mem:a:1 00000001 fallback, ok
#   c5 the skip list across two arrays                   E 0 mem:b:2 00000009 fallback, ok
#   c6 an 8-bit array: the skip list masked to 8 bits     E 0 mem:c:5 00000107 fallback, ok
#   c7 nothing flippable anywhere                        NONE no-flippable-call(1), ctl_flip=BAD(NONE..)
#   n1 NEG: c4 with a judge38.py whose array check never fires: ctl_flip=BAD(flip_at_call_0_a_1..)
#   q1 / q2 the P/4 step: P/2 passes and P/4 fails -> ok, neg_div 4; both pass -> BAD(passed_at_P/2_.._and_P/4_..)
#   n2 NEG, why the skip list: all-zero arrays and a dead read-back (every dumped word 0000): the P run PASSES vacuously,
#      dyn_ctl.sh says NONE (BAD); judge38.py on a copy with element 0 (a 0, degenerate) flipped FAILS exactly call 0, i.e.
#      a degenerate flip would have reported ok over the dead read-back; c4's data with that read-back: BAD(at_P_FAIL..)
# At HEAD's dyn_ctl.sh (git show HEAD:research/tools/ctl/dyn_ctl.sh as DYN_CTL) c3-c6 FAIL (NONE).
# VECDIRS: a dir of exp38.py outputs, one subdir per kernel/front (vec.exp, memgeo, mem/): the choice program of HEAD's
# dyn_ctl.sh and of DYN_CTL on each, with route.txt "r1", "r2", "r3"; a row FAILs if they differ where HEAD's is not NONE.
# Writes OUT/choice.tsv (kernel/front, route, old, new). Prints PASS / FAIL per check; exit 1 on any FAIL.
set -uo pipefail
mkdir -p "$1"; OUT=$(cd "$1" && pwd)
R=$(cd "$(dirname "$0")/../../.." && pwd)
CTL=$(readlink -f "${2:-$R/research/tools/ctl/dyn_ctl.sh}"); VD=${3:-}
bad=0
chk() { if eval "$2"; then echo "PASS $1"; else echo "FAIL $1: $3"; bad=1; fi; }
TT=$OUT/tree; rm -rf "$TT"; mkdir -p "$TT/research/tools/ctl" "$TT/research/tools/dyn38"
cp "$CTL" "$TT/research/tools/ctl/dyn_ctl.sh"; cp "$R/research/tools/dyn38/judge38.py" "$TT/research/tools/dyn38/"
cat > "$TT/research/tools/dyn38/sweep38.sh" <<'STUB'
#!/usr/bin/env bash
# stub sweep38.sh BUILD OUT P PN (test_ctl_widen.sh): a correct run at P, call 0's cycles one off at PN; BUILD/dead_readback
# makes every dumped word 0000; the verdict column is this tree's judge38.py's
B=$1; O=$2; mkdir -p "$O"; D=$(cd "$(dirname "$0")" && pwd)
# BUILD/fail_below (ps), when present: a run is wrong (call 0's cycles one off) at every period below it instead
for p in "${@:3}"; do
  python3 - "$B" "$O" "$p" "$3" <<'PY'
import os, sys
b, o, p, P = sys.argv[1:]
exp = open(os.path.join(b, "vec.exp")).read().split()
est = [int(l.split()[l.split().index("cycles") + 1]) for l in open(os.path.join(b, "est.txt")) if l.strip().startswith("call")]
geo = [t.split(":") for t in open(os.path.join(b, "memgeo")).read().strip().split(",") if t]
dead = os.path.exists(os.path.join(b, "dead_readback"))
fb = os.path.join(b, "fail_below")
wrong = int(p) < int(open(fb).read()) if os.path.exists(fb) else p != P
md = os.path.join(o, "mem_p%s_m0" % p); os.makedirs(md, exist_ok=True)
L = []
for j, e in enumerate(exp):
    L.append("DYNRES call=%d fclk_ps=%s args=%d result=%s cycles=%d status=00000000 echo=ok DONE" % (
        j, p, j, "00000000" if e == "-" else e, est[j] + (1 if wrong and j == 0 else 0)))
    for name, size, ew in geo:
        f = os.path.join(b, "mem", "exp_%d_%s.hex" % (j, name))
        if os.path.exists(f):
            w = [int(x, 16) & ((1 << int(ew)) - 1) for x in open(f).read().split()]
            for k in range((int(ew) + 15) // 16):
                open(os.path.join(md, "out_%d_%s_%d.hex" % (j, name, k)), "w").write(
                    "".join("%04x\n" % (0 if dead else (v >> (16 * k)) & 0xFFFF) for v in w))
L.append("DYNSUMMARY calls=%d hang=0 echo_bad=0 fclk_ps=%s t_end=1 aborted=0 ran=%d" % (len(exp), p, len(exp)))
open(os.path.join(o, "p%s_m0.log" % p), "w").write("\n".join(L) + "\n")
PY
  python3 "$D/judge38.py" "$O/p${p}_m0.log" "$B" "$B/est.txt" --memout "$O/mem_p${p}_m0" > "$O/p${p}_m0.judge" 2>&1
  printf '%s\t0\t%s\t-\t-\t-\t-\t-\t-\t-\t-\t-\t-\tsim1\tsh1\n' "$p" "$(grep -oP 'VERDICT \K\S+' "$O/p${p}_m0.judge" | head -1)" >> "$O/sweep.tsv"
done
STUB
chmod +x "$TT/research/tools/ctl/dyn_ctl.sh" "$TT/research/tools/dyn38/sweep38.sh"
# mk NAME "RESULTS" "MEMGEO" ["CALL:ARRAY:w w w" ...] -- a synthetic build (est.txt: 100 + call cycles)
mk() { local b=$OUT/b_$1 r=$2 g=$3; shift 3; rm -rf "$b"; mkdir -p "$b/mem" "$b/route"; echo r1 > "$b/route/route.txt"
  echo "$r" | tr ' ' '\n' > "$b/vec.exp"; echo "$g" > "$b/memgeo"; : > "$b/est.txt"; local j=0
  for x in $r; do echo "  call $j args $j cycles $((100 + j)) result $x C $x ok" >> "$b/est.txt"; j=$((j + 1)); done
  for a in "$@"; do echo "${a#*:*:}" | tr ' ' '\n' > "$b/mem/exp_$(echo "$a" | cut -d: -f1)_$(echo "$a" | cut -d: -f2).hex"; done; }
run() { "$TT/research/tools/ctl/dyn_ctl.sh" "$OUT/b_$1" "$OUT/o_$1" 1000 2> "$OUT/o_$1.err" | tail -1; }
choice() { head -1 "$OUT/o_$1/ctl.txt" | grep -oP 'flip: \K.*'; }
mk c1 "00000005 00000000 00001234" ""
mk c2 "- -" "a:3:32" "0:a:00000011 00000001 00000002" "1:a:00000007 00000000 00000000"
mk c3 "00001234 00000000" ""
mk c4 "-" "a:3:32" "0:a:00000000 00000001 00000002"
mk c5 "-" "a:3:32,b:4:32" "0:a:00000000 ffffffff 5a5a5a5a" "0:b:a5a5a5a5 00000000 00000009 00000003"
mk c6 "-" "c:6:8" "0:c:00000000 000000ff 0000005a 000000a5 00000100 00000107"
mk c7 "-" "a:4:32" "0:a:00000000 ffffffff 5a5a5a5a a5a5a5a5"
for c in "c1|J 2 result 00001234|ctl_neg=ok ctl_flip=ok" "c2|J 1 mem:a:0 00000007|ctl_neg=ok ctl_flip=ok" \
         "c3|J 0 result 00001234 fallback|ctl_neg=ok ctl_flip=ok" "c4|E 0 mem:a:1 00000001 fallback|ctl_neg=ok ctl_flip=ok" \
         "c5|E 0 mem:b:2 00000009 fallback|ctl_neg=ok ctl_flip=ok" "c6|E 0 mem:c:5 00000107 fallback|ctl_neg=ok ctl_flip=ok" \
         "c7|NONE no-flippable-call(1)|ctl_neg=ok ctl_flip=BAD(NONE_no-flippable-call1)"; do
  IFS='|' read -r n wc wl <<< "$c"; L=$(run "$n"); C=$(choice "$n")
  chk "$n: choice '$C', '$L'" '[ "$C" = "$wc" ] && [ "$L" = "$wl" ]' "wanted '$wc', '$wl' ($(grep '^flip' "$OUT/o_$n/ctl.txt" | cut -c1-200))"
done
# q1 / q2: the P/4 step (dynbuf_alt 12-23: P/2 passed on 6 rows). q1 fails below 400 ps: P/2 (500) passes, P/4 (250)
# fails -> ok, neg_div 4. q2 fails below 200 ps: both pass -> BAD. c1's neg_div is 2. HEAD's dyn_ctl.sh reads q1 BAD.
mk q1 "00000005 00000000 00001234" ""; echo 400 > "$OUT/b_q1/fail_below"; L=$(run q1)
chk "q1 (P/2 passes, P/4 fails): '$L', neg_div $(cat "$OUT/o_q1/neg_div" 2>/dev/null)" '[ "$L" = "ctl_neg=ok ctl_flip=ok" ] && [ "$(cat "$OUT/o_q1/neg_div" 2>/dev/null)" = 4 ]' "wanted ctl_neg=ok with neg_div 4"
mk q2 "00000005 00000000 00001234" ""; echo 200 > "$OUT/b_q2/fail_below"; L=$(run q2)
chk "q2 (P/2 and P/4 pass): '$L'" '[ "$L" = "ctl_neg=BAD(passed_at_P/2_500ps_and_P/4_250ps) ctl_flip=ok" ]' "wanted ctl_neg=BAD(passed_at_P/2_500ps_and_P/4_250ps)"
chk "c1 neg_div $(cat "$OUT/o_c1/neg_div" 2>/dev/null)" '[ "$(cat "$OUT/o_c1/neg_div" 2>/dev/null)" = 2 ]' "wanted 2"
# n1: a judge whose array comparison never fires (its 'if nd:' -> 'if False:'); the run still PASSES at P, so only the flip can tell
cp "$TT/research/tools/dyn38/judge38.py" "$OUT/judge38.real.py"
sed 's/^                if nd:$/                if False:  # NEG n1: arrays never compared/' "$OUT/judge38.real.py" > "$TT/research/tools/dyn38/judge38.py"
if grep -q 'NEG n1' "$TT/research/tools/dyn38/judge38.py"; then
  cp -r "$OUT/b_c4" "$OUT/b_n1"; L=$(run n1)
  chk "n1 NEG (judge38 never compares arrays): '$L'" '[[ $L == "ctl_neg=ok ctl_flip=BAD(flip_at_call_0_a_1:"*")" ]]' "wanted ctl_flip=BAD(flip_at_call_0_a_1:..)"
else echo "FAIL n1: the NEG edit did not apply"; bad=1; fi
cp "$OUT/judge38.real.py" "$TT/research/tools/dyn38/judge38.py"
# n2: dead read-back; all-zero arrays (degenerate) vs c4's
mk n2 "-" "a:3:32" "0:a:00000000 00000000 00000000"; touch "$OUT/b_n2/dead_readback"; L=$(run n2)
"$TT/research/tools/dyn38/sweep38.sh" "$OUT/b_n2" "$OUT/n2_forced" 1000 500 > /dev/null 2>&1
mkdir -p "$OUT/n2_fv/mem"; cp "$OUT/b_n2/vec.exp" "$OUT/b_n2/memgeo" "$OUT/n2_fv/"; printf '5a5a5a5a\n00000000\n00000000\n' > "$OUT/n2_fv/mem/exp_0_a.hex"
python3 "$TT/research/tools/dyn38/judge38.py" "$OUT/n2_forced/p1000_m0.log" "$OUT/n2_fv" "$OUT/b_n2/est.txt" --memout "$OUT/n2_forced/mem_p1000_m0" > "$OUT/n2_forced.judge" 2>&1
P2=$(head -1 "$OUT/n2_forced/p1000_m0.judge" | grep -oP 'VERDICT \S+'); F2=$(head -1 "$OUT/n2_forced.judge" | grep -oP 'right=\d+|VERDICT \S+' | tr '\n' ' ')
chk "n2 NEG (dead read-back, all-zero arrays): P run '$P2', forced degenerate flip a[0] '$F2'+'$(sed -n 2p "$OUT/n2_forced.judge" | cut -c1-60)', dyn_ctl '$L'" \
  '[ "$P2" = "VERDICT PASS" ] && [ "$F2" = "right=0 VERDICT FAIL " ] && grep -q "^  call 0 .*array a: 1 of 3" "$OUT/n2_forced.judge" && [ "$L" = "ctl_neg=ok ctl_flip=BAD(NONE_no-flippable-call1)" ]' \
  "wanted P PASS, the forced flip FAIL with right=0 (caught: it would read ok), dyn_ctl NONE"
cp -r "$OUT/b_c4" "$OUT/b_n2b"; touch "$OUT/b_n2b/dead_readback"; L=$(run n2b)
chk "n2 NEG (dead read-back, c4's data): '$L'" '[[ $L == "ctl_neg=ok ctl_flip=BAD(at_P_FAIL_1000ps:"*")" ]]' "wanted ctl_flip=BAD(at_P_FAIL_1000ps:..)"
if [ -n "$VD" ]; then
  python3 - "$R" "$CTL" "$OUT" <<'PY'
import subprocess, sys
r, ctl, out = sys.argv[1:]
def prog(s):
    a = s.index("J=$(python3 - \"$B\" <<'PY'\n"); a = s.index("\n", a) + 1
    return s[a:s.index("\nPY\n)", a)] + "\n"
open(out + "/sel_old.py", "w").write(prog(subprocess.run(["git", "-C", r, "show", "HEAD:research/tools/ctl/dyn_ctl.sh"],
                                                         capture_output=True, text=True, check=True).stdout))
open(out + "/sel_new.py", "w").write(prog(open(ctl).read()))
PY
  : > "$OUT/choice.tsv"; nd=0; nb=0; nr=0
  for d in "$VD"/*/; do kf=$(basename "$d"); [ -f "$d/vec.exp" ] || continue
    for rr in r1 r2 r3; do b=$OUT/vb; rm -rf "$b"; mkdir -p "$b/route"; echo "$rr" > "$b/route/route.txt"
      for f in vec.exp memgeo mem; do [ -e "$d/$f" ] && ln -s "$(readlink -f "$d/$f")" "$b/$f"; done
      o=$(python3 "$OUT/sel_old.py" "$b" 2>&1); n=$(python3 "$OUT/sel_new.py" "$b" 2>&1); nr=$((nr + 1))
      printf '%s\t%s\t%s\t%s\n' "$kf" "$rr" "$o" "$n" >> "$OUT/choice.tsv"
      if [ "$o" != "$n" ]; then nd=$((nd + 1)); case $o in NONE*) ;; *) nb=$((nb + 1)); echo "  CHANGED $kf $rr: '$o' -> '$n'";; esac; fi
    done; done
  rm -rf "$OUT/vb"
  chk "VECDIRS: $nr choices ($(ls -d "$VD"/*/ | wc -l) kernel/fronts x 3 route.txt), $nd differ, all where HEAD's is NONE ($(awk -F'\t' '$3 != $4 {print $1}' "$OUT/choice.tsv" | sort -u | tr '\n' ' '))" \
    '[ "$nb" = 0 ]' "$nb changed where HEAD's found a flip"
fi
exit $bad
