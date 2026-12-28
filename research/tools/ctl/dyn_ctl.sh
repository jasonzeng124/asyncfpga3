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
# Only when that finds none (5 of the 77 dynbuf kernel/fronts, 2026-12-23: every call void, element 0 of the first array
# degenerate or the only call skipped), one fixed fallback, nothing keyed on a kernel: (1) the first call, 0 included, whose
# result is such a word ("J j result W fallback", judge38.py --flip j); else (2) the first element, scanning calls, then
# arrays in memgeo order, then elements, whose value masked to the array's width is none of 0 / all ones / 5a5a5a5a /
# a5a5a5a5 masked ("E j mem:ARRAY:I W fallback"). (2) is judged by the unchanged judge38.py, without --flip, against a copy
# of BUILD's expected data with that one element XORed 0x5a5a5a5a (OUT/flipvec; judge38.py's --flip reaches only element 0
# of a void call's first array, and judge38.py is in rcache's DYN_TOOLS key); ok only if exactly call j is wrong, through
# that array alone, in exactly that element. No such value anywhere: NONE, ctl_flip BAD, as before.
# Audit T272 A3 (2026-12-23), fail closed, nothing keyed on a kernel:
#   * every array element above (main choice and fallback (2)) must be one the call CHANGES: its expected value differs
#     from what dyn38_mem.fill loaded (BUILD/mem/in_J_M_K.hex; missing reads as 0, as in a synthetic test build; a real
#     run without them is refused by judge38.py, which reads the bench's "Unable to open" message). A flip of an
#     element the call never writes shows only that the judge reads that array (A3-2: 68 of 152 farm array flips).
#   * coverage (A3 (a) (c) (d) (f)): after the flip above, the same passing P run is re-judged once per compared class,
#     each against a copy of BUILD's expected data with one class corrupted, and each must FAIL exactly its call for
#     exactly that one reason: the result word of the last call that has one (XOR 0x5a5a5a5a), the last call's
#     estimator cycle count (+1), and per array the last element(s) on the last call that has its expected file (one
#     element per 16-bit slice, from the end: [S-1] in bits 15:0, [S-2] in bits 31:16; XOR 0x5a5a masked to the
#     width). So a judge that skips an array, compares a prefix, a slice, call 0 only, or no cycle counts makes ctl_flip
#     BAD(cover_<class>_call_J:...), with or without the host's stop rule (DYN38_STOP). No GLS run is added.
#   * judge38.py itself refuses a (call, array) with neither an expected file nor exp38.py's none-expected marker (A3
#     (b)), and FAILs a read-back that does not return exp38.py's canary past the array (A3 (e)).
#   ctl_neg   ok when the PERIOD/2 run FAILS (any call, any reason judge38.py names); BAD(passed_at_P/2_...) when it passes
#   ctl_flip  ok when the PERIOD run PASSES, its --flip J judgment FAILS with right = calls - 1 and exactly call J
#             listed wrong, and every coverage re-judge (above) FAILS exactly its own call and class. A FAIL at PERIOD
#             itself is BAD(at_P_FAIL...): the static figure is below a failing period (a missed path, PROGRAM 4.2
#             "no static figure may be below the route's own GLS edge"), so no flip is judged.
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
wd = {t.split(":")[0]: int(t.split(":")[2]) for t in open(os.path.join(b, "memgeo")).read().strip().split(",")
      if len(t.split(":")) == 3} if os.path.exists(os.path.join(b, "memgeo")) else {}
def loaded(j, g):   # what dyn38_mem.fill(j) loads into array g (exp38.py's in_J_G_K.hex; none: 0, as a synthetic build's)
    v = [0] * 1024
    for s in range((wd.get(g, 32) + 15) // 16):
        f = os.path.join(b, "mem", "in_%d_%s_%d.hex" % (j, g, s))
        for q, y in enumerate(open(f).read().split()[:1024] if os.path.exists(f) else []):
            v[q] |= (int(y, 16) & 0xFFFF) << (16 * s)
    return v
def changed(j, g, i, x):   # audit T272 A3-2: only an element the call CHANGES (expected value != what fill loaded)
    m = (1 << wd.get(g, 32)) - 1
    return int(x, 16) & m != loaded(j, g)[i] & m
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
            if w and ok(int(w[0], 16) & 0xFFFFFFFF) and changed(j, g, 0, w[0]):
                print("J %d mem:%s:0 %s" % (j, g, w[0])); sys.exit()
            break
# fallback, only when the choice above found nothing: one fixed order, nothing keyed on a kernel
for j in range(n):   # (1) the first call (0 included) whose result is a flippable word
    if exp[j] != "-" and ok(int(exp[j], 16) & 0xFFFFFFFF):
        print("J %d result %s fallback" % (j, exp[j])); sys.exit()
for j in range(n):   # (2) else the first flippable element: calls, then arrays (memgeo order), then elements
    for g in geo:
        f = os.path.join(b, "mem", "exp_%d_%s.hex" % (j, g))
        if g not in wd or not os.path.exists(f):
            continue
        m = (1 << wd[g]) - 1
        ini = loaded(j, g)
        for i, x in enumerate(open(f).read().split()):
            if int(x, 16) & m not in (0, m, 0x5A5A5A5A & m, 0xA5A5A5A5 & m) and int(x, 16) & m != ini[i] & m:
                print("E %d mem:%s:%d %s fallback" % (j, g, i, x)); sys.exit()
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
          E\ *) j=$(echo "$J" | cut -d' ' -f2); g=$(echo "$J" | cut -d' ' -f3 | cut -d: -f2); i=$(echo "$J" | cut -d' ' -f3 | cut -d: -f3)
                FV=$O/flipvec; rm -rf "$FV"; mkdir -p "$FV/mem"; cp "$B/vec.exp" "$B/memgeo" "$FV/"; ln -s "$B"/mem/* "$FV/mem/"
                rm -f "$FV/mem/exp_${j}_${g}.hex"
                python3 -c 'import sys; w = open(sys.argv[1]).read().split(); i = int(sys.argv[2]); w[i] = "%08x" % (int(w[i], 16) ^ 0x5A5A5A5A); print("\n".join(w))' \
                  "$B/mem/exp_${j}_${g}.hex" "$i" > "$FV/mem/exp_${j}_${g}.hex"
                python3 "$D/judge38.py" "$O/sweep/p${P}_m0.log" "$FV" "$B/est.txt" --memout "$O/sweep/mem_p${P}_m0" > "$O/flip.judge" 2>&1
                fr=$(grep -oP 'right=\K\d+' "$O/flip.judge" | head -1); nb=$(grep -c '^  call ' "$O/flip.judge")
                na=$(grep -oP 'array \S+: \d+ of \d+ elements differ' "$O/flip.judge" | wc -l)
                note "flip $j array $g element $i on P=$P ($(diff <(tr -s ' \n' '\n\n' < "$B/mem/exp_${j}_${g}.hex") "$FV/mem/exp_${j}_${g}.hex" | grep -c '^>') word changed): $(head -1 "$O/flip.judge"); $(grep '^  call ' "$O/flip.judge" | head -3 | tr '\n' ' ')"
                if grep -q "VERDICT FAIL" "$O/flip.judge" && [ "$fr" = $((N - 1)) ] && [ "$nb" = 1 ] && [ "$na" = 1 ] \
                   && grep -qP "^  call $j args=\S+: array \Q$g\E: 1 of \d+ elements differ \(first \[$i\] " "$O/flip.judge"; then CP=ok
                else CP="BAD(flip_at_call_${j}_${g}_${i}:_right_${fr:-NA}_of_${N},_${nb}_wrong)"; fi
                rm -rf "$FV";;
          *) CP="BAD($(blank "${J:-tool:no_flip_choice}"))";;
        esac
        # coverage: one re-judge of the same passing P run per compared class (audit T272 A3 (a) (c) (d) (f)), no re-run
        CV=$(python3 - "$D/judge38.py" "$O/sweep/p${P}_m0.log" "$B" "$O/sweep/mem_p${P}_m0" "$O/cover" "$O/ctl.txt" <<'PY'
import os, re, shutil, subprocess, sys
judge, log, b, mo, cv, note = sys.argv[1:]
exp = open(os.path.join(b, "vec.exp")).read().split()
n = len(exp)
geo = [t.split(":") for t in open(os.path.join(b, "memgeo")).read().strip().split(",") if t] \
    if os.path.exists(os.path.join(b, "memgeo")) else []
def nt(s):
    open(note, "a").write(s + "\n")
def fv(name, files):   # a copy of BUILD's expected data (vec.exp, memgeo, mem/* linked) with `files` replaced
    d = os.path.join(cv, name)
    shutil.rmtree(d, ignore_errors=True); os.makedirs(os.path.join(d, "mem"))
    for f in ("vec.exp", "memgeo", "est.txt"):
        if os.path.exists(os.path.join(b, f)):
            shutil.copy(os.path.join(b, f), d)
    if os.path.isdir(os.path.join(b, "mem")):
        for f in os.listdir(os.path.join(b, "mem")):
            os.symlink(os.path.join(b, "mem", f), os.path.join(d, "mem", f))
    for rel, txt in files.items():
        if os.path.lexists(os.path.join(d, rel)):
            os.remove(os.path.join(d, rel))
        open(os.path.join(d, rel), "w").write(txt)
    return d
def check(cls, d, j, want):   # ok iff exactly call j is wrong, for exactly one reason, matching `want`
    r = subprocess.run([sys.executable, judge, log, d, os.path.join(d, "est.txt"), "--memout", mo],
                       capture_output=True, text=True)
    out = (r.stdout + r.stderr).splitlines()
    h = out[0] if out else ""
    calls = [l for l in out if l.startswith("  call ")]
    m = re.search(r"right=(\d+)", h)
    rs = calls[0].split(": ", 1)[1].split("; ") if len(calls) == 1 and ": " in calls[0] else []
    good = ("VERDICT FAIL" in h and m is not None and int(m.group(1)) == n - 1 and len(calls) == 1
            and calls[0].startswith("  call %d " % j) and len(rs) == 1 and re.match(want, rs[0]) is not None)
    nt("cover %s call %d: %s; %s -> %s" % (cls, j, h[:150], " ".join(calls)[:250], "ok" if good else "BAD"))
    return [] if good else ["cover_%s_call_%d:right_%s_of_%d,%d_wrong" % (cls, j, m.group(1) if m else "NA", n, len(calls))]
bad = []
rj = [j for j in range(n) if exp[j] != "-"]
if rj:   # the result word of the last call that has one
    j = rj[-1]; e2 = list(exp); e2[j] = "%08x" % (int(exp[j], 16) ^ 0x5A5A5A5A)
    bad += check("result", fv("result", {"vec.exp": "\n".join(e2) + "\n"}), j, r"result ")
est = open(os.path.join(b, "est.txt")).read()
ms = list(re.finditer(r"^(\s*call\s+.*?\s+cycles\s+)(\d+)(\s+result\s+\S+\s+C\s+\S+\s+ok\s*)$", est, re.M))
if n and len(ms) == n:   # the last call's estimator cycle count, + 1
    m = ms[-1]
    bad += check("cycles", fv("cycles", {"est.txt": est[:m.start(2)] + str(int(m.group(2)) + 1) + est[m.end(2):]}), n - 1, r"cycles ")
else:
    bad.append("cover_cycles:tool:%d_estimator_lines,%d_calls" % (len(ms), n))
for name, size, ew in geo:   # per array: its last element(s), one per 16-bit slice, on the last call it is expected on
    js = [j for j in range(n) if os.path.exists(os.path.join(b, "mem", "exp_%d_%s.hex" % (j, name)))]
    if not js:
        nt("cover array_%s: none expected on any call (exp38.py's markers): not compared, no flip" % name); continue
    j = js[-1]; w = open(os.path.join(b, "mem", "exp_%d_%s.hex" % (j, name))).read().split()
    mask = (1 << int(ew)) - 1; fl = {}
    for k in range((int(ew) + 15) // 16):
        i = max(len(w) - 1 - k, 0)
        fl[i] = fl.get(i, 0) ^ ((0x5A5A << (16 * k)) & mask or (0xFFFF << (16 * k)) & mask)
    if not w:
        bad.append("cover_array_%s_call_%d:tool:empty_expected_file" % (name, j)); continue
    w2 = ["%08x" % (int(x, 16) ^ fl[i]) if i in fl else x for i, x in enumerate(w)]
    bad += check("array_%s" % name, fv("array_" + name, {"mem/exp_%d_%s.hex" % (j, name): "\n".join(w2) + "\n"}), j,
                 r"array %s: %d of %d elements differ \(first \[%d\] " % (re.escape(name), len(fl), len(w), min(fl)))
shutil.rmtree(cv, ignore_errors=True)
print("ok" if not bad else "BAD(%s%s)" % (bad[0], ",+%d_more" % (len(bad) - 1) if len(bad) > 1 else ""))
PY
)
        note "coverage re-judges: ${CV:-nothing printed}"
        [ "$CP" = ok ] && CP=${CV:-BAD(tool:coverage_printed_nothing)};;
  FAIL) CP="BAD(at_P_FAIL_${P}ps:$(blank "$(head -1 "$O/sweep/p${P}_m0.judge" 2>/dev/null | grep -oP 'right=\d+|wrong_\w+=[1-9]\d*|hang=[1-9]\d*' | tr '\n' ',')"))";;
  "") CP="BAD(tool:no_row_at_P)";;
  *) CP="BAD(tool:$(blank "$vp $(head -1 "$O/sweep/p${P}_m0.judge" 2>/dev/null | cut -c1-80)"))";;
esac
note "ctl: ctl_neg=$CN ctl_flip=$CP wall $((SECONDS - T0)) s"
rm -rf "$O/sweep"/mem_p* 2>/dev/null
echo "ctl_neg=$CN ctl_flip=$CP"
