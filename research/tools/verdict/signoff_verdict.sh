#!/usr/bin/env bash
# signoff_verdict.sh ROUTED_JSON XRAY_SDF OUT -- the static check of one judged route at both corners: research/tools/
# signoff_audit.py (PROGRAM 4.1, the corner sign-off: at each prjxray corner the must-be-later leg at the corner's MIN,
# the must-be-earlier leg at its MAX, guards 0) once at SLOW and once at FAST (two invocations, so a corner that cannot
# run does not take the other's result with it), then the join dip of the two (research/tools/signoff_joindip.py,
# formal A114 F2). PROGRAM 4.3 (owner 2026-12-22 23:16 item 4): "The suite verdict becomes the static check at both
# corners"; research/tools/suite/suite_one.sh calls this on its judged route.
# Prints ONE line "so_slow=V so_fast=V", V one of
#   CLEAN(aN/W,bN,cN,gG,dipD)      every audit ran (exits 0 or 1: 1 = violations found, the rows decide) and the corner
#                                  has no gating row of the gating variant: G = 0
#   NOT-CLEAN(aN/W,bN,cN,gG,dipD)  some gating row (N rows below 0 per variant (a) / (b) / (c), W the worst (a), ps)
#   NO-CHECK(why)                  signoff_audit.py failed (a crash; at FAST: an xray.sdf without "/* FAST_MAX n */"),
#                                  an audit exit of 2 or more / none, no summary line, no "B gate rows" in it (an older
#                                  signoff_audit), 0 gating rows, or signoff_joindip.py failed. CLEAN means every check
#                                  ran, so a NO-CHECK is no CLEAN.
# THE GATING VARIANT is (b) (VARIANT=b; formal A113 Q-S2: CRPR on bridge arcs, the sound form; A114 F1, A115, A117), the
# same computation as the sizer's target (research/tools/signoff_size.py; research/data/signoff/sosize/LANDING.txt). G,
# the corner's gating rows, is signoff_audit's "B gate rows" (its DIR/<corner>_gate.tsv: corner_audit's negative_sized.tsv
# on the twin run at (b) -- the sized rows below 0, rule J / Ch below 0, a rule J row not resolved at the corner's MIN and
# MAX (-1, not measured), U, the uncovered gaps G (A115's "hold not checked" among them), Ix, X: what the sizer's base run
# finds short), plus D, the A'j rows whose gate value in signoff_joindip's published column b_dip ((b) at the worse corner
# minus the join dip) is below 0 or empty (failed closed), each counted at the corner whose (b) is the smaller (both on
# a tie or failed closed), once per key. The dip needs both corners: with one corner NO-CHECK it is not run (dip-), and
# a NO-CHECK is no CLEAN anyway. (a) and (c) are reported beside it; VARIANT=a / c (a define, for the NEG) gate on their
# count of rows below 0 alone.
# NOT HERE (separate gates, suite_one.sh): the C-element return gate and the latch-fed steer race (auto_size.sh's rule:
# RULE=clean), and the two vertex simulations.
# The audits' environment is the one research/tools/auto/auto_size.sh's rule() gives research/tools/signoff_size.py (the
# same knobs and defaults, a caller's value wins as there; CA_FAST=1 is inert here: signoff_audit drops it); CA_JOBS audit
# runs at a time (signoff_audit --jobs). Writes OUT/{slow,fast}/ (signoff_audit's corner TSVs, <corner>_gate.tsv and
# summary.txt), OUT/{slow,fast}.log, OUT/jd/ + OUT/joindip.tsv (the dip), OUT/time.txt (wall and CPU per step).
set -uo pipefail
RJ=$(readlink -f "$1"); XS=$(readlink -f "$2"); O=$3
R=$(cd "$(dirname "$0")/../../.." && pwd)
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}
VARIANT=b
mkdir -p "$O/route/pnr"; O=$(cd "$O" && pwd); ln -sfn "$RJ" "$O/route/pnr/soak_routed.json"; : > "$O/time.txt"
for c in slow fast; do
  rm -f "$O/$c/summary.txt" "$O/$c/${c}_gate.tsv"
  BD_SKEW_MUXN=${BD_SKEW_MUXN-1} BD_SKEW_E_JOIN=${BD_SKEW_E_JOIN:-} BD_SKEW_E_JOIN_DEPTH=${BD_SKEW_E_JOIN_DEPTH:-1} \
  PYTHONHASHSEED=${PYTHONHASHSEED:-1} CA_FAST=1 \
  BD_SKEW_STEER_SELF=${BD_SKEW_STEER_SELF:-1} CA_JOINAWARE=${CA_JOINAWARE:-1} BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
    /usr/bin/time -o "$O/$c.time" -f "%e %U %S" python3 "$R/research/tools/signoff_audit.py" "$O/route" --out "$O/$c" \
      --corners "$c" --xray "$XS" --jobs "${CA_JOBS:-1}" --prjxray "$TC/openxc7-src/prjxray" > "$O/$c.log" 2>&1
  echo $? > "$O/$c.rc"
  read -r w u s < <(tail -1 "$O/$c.time"); echo "$c wall ${w:-?} s cpu $(python3 -c "print(round(${u:-0} + ${s:-0}, 1))") s (user+sys, audit children included)" >> "$O/time.txt"
done
# the join dip (A114 F2): both corners' twin runs and TSVs, as signoff_joindip.py reads a two-corner signoff_audit result
rm -rf "$O/jd" "$O/joindip.tsv" "$O/joindip.rc"
if [ "$(cat "$O/slow.rc")" = 0 ] && [ "$(cat "$O/fast.rc")" = 0 ]; then
  mkdir -p "$O/jd"
  for c in slow fast; do ln -s "$O/$c/$c" "$O/jd/$c"; ln -s "$O/$c/$c.tsv" "$O/jd/$c.tsv"; done
  /usr/bin/time -o "$O/joindip.time" -f "%e %U %S" python3 "$R/research/tools/signoff_joindip.py" "$O/jd" --out "$O/joindip.tsv" \
    > "$O/joindip.log" 2>&1
  echo $? > "$O/joindip.rc"
  read -r w u s < <(tail -1 "$O/joindip.time"); echo "joindip wall ${w:-?} s cpu $(python3 -c "print(round(${u:-0} + ${s:-0}, 1))") s" >> "$O/time.txt"
fi
python3 - "$O" "$VARIANT" <<'PY'
import csv, os, re, sys
o, var = sys.argv[1], sys.argv[2]
RE = re.compile(r"^(slow|fast): (\d+) gating rows; below 0: \(a\) (\d+) \(worst (\S+)\) \(b\) (\d+) \(worst (\S+)\) "
                r"\(c\) (\d+) \(worst (\S+)\).*audit exits min \[([^]]*)\] max \[([^]]*)\] twin \[([^]]*)\]")
RE_G = re.compile(r"; B gate rows (\d+) ")
def tok(s):
    return re.sub(r"[^A-Za-z0-9_.:/+-]+", "_", s.strip())[:90]
def iv(x):
    return None if x in (None, "", "None") else int(x)
# the dip: A'j rows whose published gate value b_dip is below 0 or empty (failed closed), at the corner(s) binding it
dip, dipnote = {"slow": set(), "fast": set()}, None
if os.path.exists("%s/joindip.rc" % o):
    rc = open("%s/joindip.rc" % o).read().strip()
    if rc != "0" or not os.path.exists("%s/joindip.tsv" % o):
        log = [l for l in open("%s/joindip.log" % o).read().splitlines() if l.strip()] if os.path.exists("%s/joindip.log" % o) else []
        dipnote = "joindip_exit_%s:%s" % (rc, tok(log[-1] if log else "no output"))
    else:
        for r in csv.DictReader(open("%s/joindip.tsv" % o), delimiter="\t"):
            g, bs, bf = iv(r["b_dip"]), iv(r["b_slow"]), iv(r["b_fast"])
            if g is not None and g >= 0:
                continue
            if g is None or bs is None or bf is None or bs == bf:
                dip["slow"].add(r["key"]); dip["fast"].add(r["key"])
            else:
                dip["slow" if bs < bf else "fast"].add(r["key"])
out = []
for c in ("slow", "fast"):
    rc = open("%s/%s.rc" % (o, c)).read().strip()
    try:
        summ = open("%s/%s/summary.txt" % (o, c)).read().splitlines()
    except OSError:
        summ = []
    m = next((RE.match(l) for l in summ if RE.match(l)), None)
    if rc != "0" or m is None:
        log = [l for l in open("%s/%s.log" % (o, c)).read().splitlines() if l.strip()]
        why = next((l for l in log if l.startswith("signoff_audit:")), log[-1] if log else "no output")
        out.append("so_%s=NO-CHECK(signoff_audit_exit_%s:%s)" % (c, rc, tok(why)))
        continue
    line = next(l for l in summ if RE.match(l)) + " "
    n, an, aw, bn, bw, cn, cw = m.group(2), m.group(3), m.group(4), m.group(5), m.group(6), m.group(7), m.group(8)
    ex = {k: [x.strip() for x in m.group(i).split(",")] for k, i in (("min", 9), ("max", 10), ("twin", 11))}
    badx = ["%s:%s" % (k, "/".join(v)) for k, v in ex.items() if any(x not in ("0", "1") for x in v)]
    mg = RE_G.search(line)
    gkeys = set()
    if mg and os.path.exists("%s/%s/%s_gate.tsv" % (o, c, c)):
        gkeys = {r["key"] for r in csv.DictReader(open("%s/%s/%s_gate.tsv" % (o, c, c)), delimiter="\t")}
    nd = len(dip[c] - gkeys)                         # a key already among the corner's gate rows counts once
    ran = os.path.exists("%s/joindip.rc" % o) and dipnote is None
    g = (int(mg.group(1)) + nd) if mg else None
    d = "a%s/%s,b%s,c%s,g%s,dip%s" % (an, aw, bn, cn, "?" if g is None else g, nd if ran else "-")
    if badx:
        out.append("so_%s=NO-CHECK(audit_exit_%s;%s)" % (c, "_".join(badx), d))
    elif int(n) == 0:
        out.append("so_%s=NO-CHECK(0_gating_rows)" % c)
    elif var == "b" and mg is None:
        out.append("so_%s=NO-CHECK(no_B_gate_rows_in_the_summary:older_signoff_audit;%s)" % (c, d))
    elif var == "b" and dipnote is not None:
        out.append("so_%s=NO-CHECK(%s;%s)" % (c, dipnote, d))
    else:
        below = {"a": int(an), "b": g, "c": int(cn)}[var]
        out.append("so_%s=%s(%s)" % (c, "CLEAN" if below == 0 else "NOT-CLEAN", d))
print(" ".join(out))
PY
