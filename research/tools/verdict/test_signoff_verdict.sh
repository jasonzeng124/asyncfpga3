#!/usr/bin/env bash
# test_signoff_verdict.sh -- research/tools/verdict/signoff_verdict.sh's reading of research/tools/signoff_audit.py and
# research/tools/signoff_joindip.py, on stubs of both (a copy of the tree made of symlinks; the signoff_audit stub writes
# the summary line STUB_<CORNER> names, in signoff_audit's format, and <corner>_gate.tsv, or fails as STUB_<CORNER>_RC
# says; the joindip stub writes the rows STUB_JD names, or fails as STUB_JD_RC says):
#   1  (a) 0, (b) 0, B gate rows 0, exits min [1, 0, 0] twin [1, 0, 0]  -> CLEAN(a0/248,b0,c0,g0,dip0)
#   2  (a) 5, (b) 4, (c) 0, B gate rows 4                               -> NOT-CLEAN(a5/-337,b4,c0,g4,dip0)  ((c) 0 does
#                                                                          not make it CLEAN)
#   3  signoff_audit.py exits 1 ("no FAST_MAX comment")                  -> NO-CHECK(signoff_audit_exit_1:..FAST_MAX..)
#   4  an audit exit of 2 in the twin run                                -> NO-CHECK(audit_exit_twin:2/0/0;..)
#   5  an audit exit None (no output)                                    -> NO-CHECK(audit_exit_min:None/0/0;..)
#   6  0 gating rows                                                     -> NO-CHECK(0_gating_rows)
#   7  slow and fast read separately: slow CLEAN + fast NO-CHECK in one line (the dip not run: dip-), signoff_audit
#      called with --corners slow then --corners fast, the caller's SDF and the route's JSON (ROUTE/pnr/soak_routed.json)
#   8  (a) 3 below 0, (b) 0, B gate rows 0                               -> CLEAN (LANDING 1: the gating variant is (b))
#   9  (b) 0 below 0, B gate rows 1 (a rule J row not resolved at MIN and MAX, -1)    -> NOT-CLEAN(..g1..) (LANDING 3)
#  10  (b) 0 below 0, B gate rows 2 (an uncovered gap G, a "hold not checked" G)      -> NOT-CLEAN(..g2..) (LANDING 4)
#  11  a summary without "B gate rows" (an older signoff_audit)          -> NO-CHECK(no_B_gate_rows..)
#  12  the dip: an A'j row with (b) +50 SLOW / +80 FAST, dip 120, b_dip -70 -> so_slow NOT-CLEAN(..g1,dip1), so_fast
#      CLEAN(..dip0) (LANDING 5: B gates on the published column b_dip at the corner whose (b) is the smaller)
#  13  an A'j row the dip fails closed (b_dip empty)                     -> NOT-CLEAN at both corners (dip1)
#  14  the dip row already a gate row of its corner (its (b) < 0 there)  -> counted once (g1, dip0)
#  15  signoff_joindip.py fails                                          -> NO-CHECK(joindip_exit_1..) at both corners
#  16  an A'j row passing the dip (b_dip +170)                           -> CLEAN, dip0
# Prints PASS / FAIL per case; exit 1 on any FAIL.
# NEG: signoff_verdict.sh with its gating variant set to (c) (made here) must FAIL case 2.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd)
T=$(mktemp -d "${TMPDIR:-/tmp}/tsv.XXXXXX"); trap 'rm -rf "$T"' EXIT
mkdir -p "$T/research/tools"
for f in "$R"/* "$R"/.git; do b=$(basename "$f"); [ "$b" = research ] || ln -s "$f" "$T/$b"; done
for f in "$R"/research/*; do b=$(basename "$f"); [ "$b" = tools ] || ln -s "$f" "$T/research/$b"; done
for f in "$R"/research/tools/*; do b=$(basename "$f"); case $b in verdict|signoff_audit.py|signoff_joindip.py) ;; *) ln -s "$f" "$T/research/tools/$b";; esac; done
mkdir -p "$T/research/tools/verdict"; cp "$R/research/tools/verdict/signoff_verdict.sh" "$T/research/tools/verdict/"
cat > "$T/research/tools/signoff_audit.py" <<'EOF'
#!/usr/bin/env python3
import os, sys
a = sys.argv[1:]
c = a[a.index("--corners") + 1]; out = a[a.index("--out") + 1]
open(os.environ["STUB_LOG"], "a").write(" ".join(a) + " | json=%s\n" % os.path.realpath(os.path.join(a[0], "pnr", "soak_routed.json")))
rc = int(os.environ.get("STUB_%s_RC" % c.upper(), "0"))
if rc:
    sys.stderr.write("signoff_audit: x.sdf has no FAST_MAX comment on: (IOPATH A1 O6 (45:100:124)) (xray_delay.py's FAST_MAX patch)\n")
    sys.exit(rc)
os.makedirs(os.path.join(out, c, "twin"), exist_ok=True)
n, a_, aw, b_, c_, ex = os.environ.get("STUB_%s" % c.upper(), "119 0 248 0 0 [1, 0, 0]|[1, 0, 0]|0").split(" ", 5)
ex, g = ex.split("|")[:2], ex.split("|")[2] if ex.count("|") >= 2 else "0"
gl = "" if g == "none" else "; B gate rows %s (%s)" % (g, "A %s" % g if g != "0" else "-")
open(os.path.join(out, "summary.txt"), "w").write(
    "signoff_netsplit: 21 pair(s)\n%s: %s gating rows; below 0: (a) %s (worst %s) (b) %s (worst 12) (c) %s (worst 248); "
    "today 0.20: 0 below 0; CRPR credit > 0 on 17 row(s) (max 436 ps); twin arcs not in the MIN map: 0; audit exits min "
    "%s max [0, 0, 0] twin %s%s\n  by rule (rule, a<0, c<0): A 0 0: 11\n" % (c, n, a_, aw, b_, c_, ex[0], ex[-1], gl))
keys = [k for k in os.environ.get("STUB_%s_GATEKEYS" % c.upper(), "").split(",") if k]
with open(os.path.join(out, "%s_gate.tsv" % c), "w") as f:
    f.write("rule\tmargin\tkey\twhy\n")
    for i in range(0 if g == "none" else int(g)):
        f.write("A\t-%d\t%s\tstub\n" % (i + 1, keys[i] if i < len(keys) else "A bridge_i.udut.g%d" % i))
open(os.path.join(out, "%s.tsv" % c), "w").write("key\trule\tstatus\ta_nocrpr\tb_crpr\n")
EOF
cat > "$T/research/tools/signoff_joindip.py" <<'EOF'
#!/usr/bin/env python3
import os, sys
a = sys.argv[1:]
out = a[a.index("--out") + 1]
for c in ("slow", "fast"):           # what signoff_joindip reads: both corners' twin dirs and TSVs under SO_DIR
    if not (os.path.isdir(os.path.join(a[0], c, "twin")) and os.path.exists(os.path.join(a[0], c + ".tsv"))):
        sys.exit("signoff_joindip: stub: %s has no %s twin run / TSV" % (a[0], c))
rc = int(os.environ.get("STUB_JD_RC", "0"))
if rc:
    sys.exit("signoff_joindip: stub failure")
H = "key\tdip\ta_slow\ta_fast\tb_slow\tb_fast\ta_dip\tb_dip\tverdict_a\tverdict_b\tpair\tmode\td_capture\td_credit\tpairs\tmax_pair_dip\tnote\n"
with open(out, "w") as f:
    f.write(H)
    for r in [r for r in os.environ.get("STUB_JD", "").split(";") if r]:
        k, dip, bs, bf, bd = r.split("|")
        f.write("%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\tx > y\tcross\t0\t0\t1\t0\t\n" % (
            k, dip, bs, bf, bs, bf, bd, bd, "FAIL" if bd == "" or int(bd) < 0 else "pass",
            "FAIL" if bd == "" or int(bd) < 0 else "pass"))
print("signoff_joindip stub: %d row(s)" % len([r for r in os.environ.get("STUB_JD", "").split(";") if r]))
EOF
chmod +x "$T/research/tools/signoff_audit.py" "$T/research/tools/signoff_joindip.py"
echo '{"modules": {}}' > "$T/r.json"; echo '(DELAYFILE)' > "$T/x.sdf"
run() { rm -rf "$T/o"; : > "$T/log"; env STUB_LOG=$T/log "$@" bash "$T/research/tools/verdict/signoff_verdict.sh" "$T/r.json" "$T/x.sdf" "$T/o" 2>/dev/null | tail -1; }
bad=0
chk() { if eval "$2"; then echo "PASS $1"; else echo "FAIL $1: $3"; bad=1; fi; }
J="A'j bridge_i.udut.r1"
cases() {
L=$(run STUB_SLOW="119 0 248 0 0 [1, 0, 0]|[1, 0, 0]|0")
chk "1: (a) 0, (b) 0, g 0 -> CLEAN" '[[ $L == "so_slow=CLEAN(a0/248,b0,c0,g0,dip0) "* ]]' "$L"
L=$(run STUB_SLOW="119 5 -337 4 0 [1, 0, 0]|[1, 0, 0]|4")
chk "2: (b) 4 -> NOT-CLEAN, (c) 0 does not clear it" '[[ $L == "so_slow=NOT-CLEAN(a5/-337,b4,c0,g4,dip0) "* ]]' "$L"
L=$(run STUB_FAST_RC=1)
chk "3: signoff_audit exit 1 -> NO-CHECK" '[[ $L == *" so_fast=NO-CHECK(signoff_audit_exit_1:"*"FAST_MAX"* ]]' "$L"
L=$(run STUB_SLOW="119 0 248 0 0 [1, 0, 0]|[2, 0, 0]|0")
chk "4: audit exit 2 -> NO-CHECK" '[[ $L == "so_slow=NO-CHECK(audit_exit_twin:2/0/0;a0/248,b0,c0,g0,dip0) "* ]]' "$L"
L=$(run STUB_SLOW="119 0 248 0 0 [None, 0, 0]|[1, 0, 0]|0")
chk "5: audit exit None -> NO-CHECK" '[[ $L == "so_slow=NO-CHECK(audit_exit_min:None/0/0;a0/248,b0,c0,g0,dip0) "* ]]' "$L"
L=$(run STUB_SLOW="0 0 None 0 0 [0, 0, 0]|[0, 0, 0]|0")
chk "6: 0 gating rows -> NO-CHECK" '[[ $L == "so_slow=NO-CHECK(0_gating_rows) "* ]]' "$L"
L=$(run STUB_FAST_RC=1); G=$(cat "$T/log")
chk "7: slow CLEAN and fast NO-CHECK in one line (dip not run)" '[[ $L == "so_slow=CLEAN(a0/248,b0,c0,g0,dip-) so_fast=NO-CHECK("* ]]' "$L"
chk "7: two calls, --corners slow then fast, on the caller's SDF and the route's JSON" \
  '[ "$(grep -c . <<< "$G")" = 2 ] && [[ $(head -1 <<< "$G") == *"--corners slow "*"--xray $T/x.sdf "*"json=$T/r.json" ]] && [[ $(tail -1 <<< "$G") == *"--corners fast "* ]]' "$G"
L=$(run STUB_SLOW="119 3 -259 0 0 [1, 0, 0]|[1, 0, 0]|0" STUB_FAST="119 1 -3 0 0 [1, 0, 0]|[1, 0, 0]|0")
chk "8: (a) 3, (b) 0, g 0 -> CLEAN at both (the gating variant is (b))" '[[ $L == "so_slow=CLEAN(a3/-259,b0,c0,g0,dip0) so_fast=CLEAN(a1/-3,b0,c0,g0,dip0)" ]]' "$L"
L=$(run STUB_SLOW="119 0 248 0 0 [1, 0, 0]|[1, 0, 0]|1")
chk "9: (b) 0 but a J row not measured (g 1) -> NOT-CLEAN" '[[ $L == "so_slow=NOT-CLEAN(a0/248,b0,c0,g1,dip0) "* ]]' "$L"
L=$(run STUB_FAST="119 0 248 0 0 [1, 0, 0]|[1, 0, 0]|2")
chk "10: (b) 0 but two gap rows (g 2) -> NOT-CLEAN" '[[ $L == *" so_fast=NOT-CLEAN(a0/248,b0,c0,g2,dip0)" ]]' "$L"
L=$(run STUB_SLOW="119 0 248 0 0 [1, 0, 0]|[1, 0, 0]|none")
chk "11: no B gate rows in the summary -> NO-CHECK" '[[ $L == "so_slow=NO-CHECK(no_B_gate_rows_in_the_summary:older_signoff_audit;a0/248,b0,c0,g?,dip0) "* ]]' "$L"
L=$(run STUB_JD="$J|120|50|80|-70")
chk "12: dip 120 on (b) +50 / +80 -> SLOW NOT-CLEAN, FAST CLEAN" '[[ $L == "so_slow=NOT-CLEAN(a0/248,b0,c0,g1,dip1) so_fast=CLEAN(a0/248,b0,c0,g0,dip0)" ]]' "$L"
L=$(run STUB_JD="$J||40|60|")
chk "13: the dip failed closed -> NOT-CLEAN at both" '[[ $L == "so_slow=NOT-CLEAN(a0/248,b0,c0,g1,dip1) so_fast=NOT-CLEAN(a0/248,b0,c0,g1,dip1)" ]]' "$L"
L=$(run STUB_JD="$J|30|-5|90|-35" STUB_SLOW="119 0 248 1 0 [1, 0, 0]|[1, 0, 0]|1" STUB_SLOW_GATEKEYS="$J")
chk "14: a dip row already a gate row of its corner counts once" '[[ $L == "so_slow=NOT-CLEAN(a0/248,b1,c0,g1,dip0) so_fast=CLEAN(a0/248,b0,c0,g0,dip0)" ]]' "$L"
L=$(run STUB_JD_RC=1)
chk "15: joindip fails -> NO-CHECK at both" '[[ $L == "so_slow=NO-CHECK(joindip_exit_1:"*") so_fast=NO-CHECK(joindip_exit_1:"*")" ]]' "$L"
L=$(run STUB_JD="$J|30|200|210|170")
chk "16: a row passing the dip -> CLEAN" '[[ $L == "so_slow=CLEAN(a0/248,b0,c0,g0,dip0) so_fast=CLEAN(a0/248,b0,c0,g0,dip0)" ]]' "$L"
}
cases
echo "NEG (gating variant (c)):"
sed 's/^VARIANT=b$/VARIANT=c  # NEG/' "$R/research/tools/verdict/signoff_verdict.sh" > "$T/research/tools/verdict/signoff_verdict.sh"
grep -q '^VARIANT=c  # NEG' "$T/research/tools/verdict/signoff_verdict.sh" || { echo "FAIL NEG: the patch did not apply"; exit 1; }
mb=$bad; out=$(cases); echo "$out" | sed 's/^/  /'
if echo "$out" | grep -q '^FAIL 2:'; then echo "NEG PASS: case 2 fails"; else echo "NEG FAIL: case 2 passed"; mb=1; fi
exit $mb
