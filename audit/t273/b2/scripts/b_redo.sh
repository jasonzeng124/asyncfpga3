#!/usr/bin/env bash
# b_redo.sh OUT -- (NOJD=1: keep OUT's joindip.tsv / joindip.rc as they are, do not re-run joindip) signoff_verdict.sh (land tree) lines 48-121 verbatim: the join dip + the token, on an existing OUT (for injections)
set -uo pipefail; O=$(cd "$1" && pwd); R=/tmp/bot/t273/b2/trees/land; VARIANT=b
# the join dip (A114 F2): both corners' twin runs and TSVs, as signoff_joindip.py reads a two-corner signoff_audit result
[ "${NOJD:-0}" = 1 ] || rm -rf "$O/jd" "$O/joindip.tsv" "$O/joindip.rc"
if [ "${NOJD:-0}" != 1 ] && [ "$(cat "$O/slow.rc")" = 0 ] && [ "$(cat "$O/fast.rc")" = 0 ]; then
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
