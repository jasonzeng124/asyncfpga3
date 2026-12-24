#!/bin/bash
# test_race_unset.sh TREE -- item 2 (helper racehole, 12-23): with AUTO_RACE_Z unset the race check does not run, and that
# must be a gating row (R!), never "clean". Two paths, each with TREE's own code and stubs for the steps around it:
#   size_step.sh  (the in-place sizer's round): TREE's size_step.sh in a stub tree (xray_delay / corner_audit /
#                 merge_rules / size_io stubbed: the rule finds 0 rows); TREE's race_find.py / race_pad.py / race_mc.py.
#   rejudge       (the static table's verdict): TREE's rejudge_rule.sh race line, with race_check() taken from TREE's
#                 auto_size.sh by the same sed rejudge_rule.sh uses, on a rule with 0 rows.
# Cases per path: unset (must give >= 1 R! row / status short), set + a clean race (control: 0 rows / clean 0), set + a
# race below z (NEG: an R row / short; the constructed NEG of test_race_disc.sh); rejudge padfail (race_pad.py fails on a
# short race: R!); every trim-bypass grep (AUTO_OVERBUILD, AUTO_SEARCH_OVERBUILD) on an R!-only neg file.  PASS (exit 0)
# iff all hold.
set -uo pipefail
T=$(cd "$1" && pwd); W=$(mktemp -d "${TMPDIR:-/tmp}/tru.XXXXXX"); trap 'rm -rf "$W"' EXIT
D=$(cd "$(dirname "$0")" && pwd)
# the constructed race tables (A: margin ~ +880 ps, 6.5 sd; NEG: < 0), as test_race_disc.sh writes them
python3 - "$W" <<'PY'
import os, sys
w = sys.argv[1]
P = "bridge_i.udut."
L, M = P + "ulink_n5_folink", P + "ulink_n6"
ctl, lat, g0, g1 = L + ".ctl.u.u", L + ".lat.odd.u", L + ".rdly.chain.g[0].u", L + ".rdly.chain.g[1].u"
st, j, m0 = P + "ucond_br3.u$LUT6", P + "ucond_br3_j.u.genblk1.g2.u.u", M + ".rdly.chain.g[0].u"
io = [(lat + "/A1", lat + "/O6", 400), (st + "/A3", st + "/O6", 200), (st + "/A1", st + "/O6", 200),
      (g0 + "/A1", g0 + "/O6", 400), (g1 + "/A1", g1 + "/O6", 400), (j + "/A2", j + "/O6", 300),
      (j + "/A4", j + "/O6", 300), (m0 + "/A1", m0 + "/O6", 400)]
for name, cond in (("A", 800), ("NEG", 3800)):
    ic = [(ctl + "/O6", lat + "/A1", 600), (lat + "/O6", st + "/A3", cond), (ctl + "/O6", g0 + "/A1", 600),
          (g0 + "/O6", g1 + "/A1", 300), (g1 + "/O6", j + "/A2", 600), (m0 + "/O6", j + "/A4", 600),
          (j + "/O6", st + "/A1", 600)]
    with open(os.path.join(w, name + ".tsv"), "w") as f:
        f.write("kind\tsrc\tdst\tnextpnr_ps\tfast_min_ps\tfast_max_ps\tslow_min_ps\tslow_max_ps\n")
        for k, rows in (("IC", ic), ("IO", io)):
            for s, d, v in rows:
                f.write("%s\t%s\t%s\t%d\t%d\t%d\t%d\t%d\n" % (k, s, d, v, v // 2, v // 2, v, v))
open(os.path.join(w, "rj.json"), "w").write('{"modules": {"top": {"cells": {}, "netnames": {}}}}\n')
open(os.path.join(w, "start.vh"), "w").write("`define BD_SZ_BRIDGE_I_UDUT_ULINK_N5_FOLINK 2\n")
PY
# the stub tree S: TREE's size_step.sh and race scripts, stubs for the rest
S=$W/S; mkdir -p "$S/research/tools/inplace" "$S/research/tools/auto" "$S/cells/gls/fid"
cp "$T/research/tools/inplace/size_step.sh" "$S/research/tools/inplace/"
cp "$T/research/tools/race_find.py" "$T/research/tools/race_mc.py" "$T/research/tools/race_kappa.py" "$S/research/tools/"
cp "$T/research/tools/auto/race_pad.py" "$S/research/tools/auto/"
cat > "$S/cells/gls/fid/xray_delay.py" <<'PY'
import shutil, sys
a = sys.argv; out, arcs = a[a.index("--out") + 1], a[a.index("--arcs") + 1]
open(out, "w").write("(DELAYFILE)\n"); shutil.copy(__import__("os").environ["TRU_ARCS"], arcs)
PY
cat > "$S/research/tools/corner_audit.py" <<'PY'
import os, shutil, sys
o = sys.argv[sys.argv.index("--out") + 1]; os.makedirs(o, exist_ok=True)
shutil.copy(os.path.join(sys.argv[1], "pnr", "sizes.vh"), os.path.join(o, "sizes.vh"))
open(os.path.join(o, "negative_sized.tsv"), "w").write("rule\tmargin\twhat\tfix\n"); print("proposal stub")
PY
# the sizing rule since the v34 rule set (signoff_size.py at the sign-off corners; size_step.sh also runs its --dip-gate):
# the same stub as corner_audit.py's; the dip gate passes and writes no dip
cat > "$S/research/tools/signoff_size.py" <<'PY'
import os, shutil, sys
if "--dip-gate" in sys.argv:
    open(sys.argv[sys.argv.index("--dip-gate") + 3], "w").write(""); sys.exit(0)
o = sys.argv[sys.argv.index("--out") + 1]; os.makedirs(o, exist_ok=True)
shutil.copy(os.path.join(sys.argv[1], "pnr", "sizes.vh"), os.path.join(o, "sizes.vh"))
open(os.path.join(o, "negative_sized.tsv"), "w").write("rule\tmargin\twhat\tfix\n"); print("proposal stub")
PY
cat > "$S/research/tools/auto/merge_rules.py" <<'PY'
import os, shutil, sys
o = sys.argv[1]; os.makedirs(o, exist_ok=True)
shutil.copy(os.path.join(sys.argv[2], "sizes.vh"), os.path.join(o, "sizes.vh"))
shutil.copy(os.path.join(sys.argv[2], "negative_sized.tsv"), os.path.join(o, "negative_sized.tsv"))
PY
cat > "$S/research/tools/inplace/size_io.py" <<'PY'
import shutil, sys
if sys.argv[1] == "cur":
    shutil.copy(sys.argv[4], sys.argv[5])
PY
bad=0
chk() {   # chk LABEL WANT(short|clean) RROWS R!ROWS GOT_STATUS NROWS_R NROWS_X
  local ok=""
  case $2 in
    unset) [ "$4" -ge 1 ] && [[ $5 == short* || $5 == NOT-CLEAN* ]] && ok=1;;
    clean) [ "$3" = 0 ] && [ "$4" = 0 ] && [[ $5 == "clean 0" || $5 == CLEAN ]] && ok=1;;
    neg)   [ "$3" -ge 1 ] && [[ $5 == short* || $5 == NOT-CLEAN* ]] && ok=1;;
  esac
  echo "$1: status '$5', R rows $3, R! rows $4 -> $([ -n "$ok" ] && echo ok || echo WRONG)"; [ -n "$ok" ] || bad=1
}
rows() { tail -n +2 "$1" | awk -F'\t' -v k="$2" '$1 == k' | grep -c .; }
# path 1: size_step.sh, round 1 (rule clean -> the race check is due)
for c in unset clean neg; do
  X=$W/ss_$c/r1; mkdir -p "$X"; cp "$W/rj.json" "$X/routed.json"; echo > "$X/nextpnr.sdf"
  arcs=$W/A.tsv; [ $c = neg ] && arcs=$W/NEG.tsv
  if [ $c = unset ]; then
    ( unset AUTO_RACE_Z AUTO_RACE_KAPPA AUTO_RACE_KEEP; TRU_ARCS=$arcs SZ_R=$S SZ_START=$W/start.vh bash "$S/research/tools/inplace/size_step.sh" "$X" 1 ) > "$W/ss_$c.log" 2>&1
  else
    ( unset AUTO_RACE_KAPPA AUTO_RACE_KEEP; TRU_ARCS=$arcs SZ_R=$S SZ_START=$W/start.vh AUTO_RACE_Z=4.5 bash "$S/research/tools/inplace/size_step.sh" "$X" 1 ) > "$W/ss_$c.log" 2>&1
  fi
  G=$X/ca/rule/negative_sized.tsv
  chk "size_step $c" $c "$(rows "$G" R)" "$(rows "$G" 'R!')" "$(cat "$X/status.txt" 2>/dev/null || echo none)"
done
# path 2: the rejudge verdict's race line with TREE's race_check() (padfail: a short race whose race_pad.py run fails --
# the sizes file it reads is missing -- must still give a row)
for c in unset clean neg padfail; do
  RUNS=$W/rj_$c/runs; N=rjt; i=0; O=$W/rj_$c/auto; CA=$RUNS/ca/${N}_$i
  mkdir -p "$CA/rule" "$O" "$RUNS/hw/${N}_$i"; printf 'rule\tmargin\twhat\tfix\n' > "$CA/rule/negative_sized.tsv"
  cp "$W/start.vh" "$CA/rule/sizes.vh"; cp "$W/start.vh" "$O/sizes_$i.vh"
  cp "$W/rj.json" "$RUNS/hw/${N}_$i/k_bench_gen_routed.json"; echo > "$RUNS/hw/${N}_$i/k_bench_gen.sdf"
  arcs=$W/A.tsv; [ $c = neg ] || [ $c = padfail ] && arcs=$W/NEG.tsv
  [ $c = padfail ] && rm -f "$O/sizes_$i.vh"
  line=$(grep -E '^\[ "\$rrc" = 0 \] .*race_check' "$T/research/tools/static/rejudge_rule.sh")
  [ -n "$line" ] || { echo "rejudge $c: no race line in rejudge_rule.sh -> WRONG"; bad=1; continue; }
  (
    unset AUTO_RACE_KAPPA AUTO_RACE_KEEP; [ $c = unset ] && unset AUTO_RACE_Z || export AUTO_RACE_Z=4.5
    export TRU_ARCS=$arcs RUNS
    R=$S; T=$S/research/tools/auto; D=k_bench_gen; Z=$O/sizes_$i.vh; rrc=0; TC=/nonexistent
    eval "$(sed -n '/^race_check() {/,/^}/p' "$1/research/tools/auto/auto_size.sh")"
    eval "$line"
  ) > "$W/rj_$c.log" 2>&1
  G=$CA/rule/negative_sized.tsv; n=$(tail -n +2 "$G" | grep -c .)
  cw=$c; [ $c = padfail ] && cw=unset
  chk "rejudge $c" $cw "$(rows "$G" R)" "$(rows "$G" 'R!')" "$([ "$n" = 0 ] && echo CLEAN || echo "NOT-CLEAN $n")"
done
# path 3: auto_size.sh's trim bypasses (AUTO_OVERBUILD in the main loop, AUTO_SEARCH_OVERBUILD in the search) must not
# clear a race gating row: each one's grep on a neg file whose only row is R! (a race step failed / skipped / not run)
# must match (the bypass is then not taken).  Every such line is checked; none found is a failure too.
printf 'rule\tmargin\twhat\tfix\nR!\t-1\tR! the race check did not run\tunfixable\n' > "$W/neg_rx.tsv"
ng=0
while IFS= read -r GL; do
  ng=$((ng + 1))
  pat=$(echo "$GL" | sed -n "s/.*grep -qE\{0,1\} '\([^']*\)'.*/\1/p")
  if echo "$GL" | grep -q 'grep -qE'; then grep -qE "$pat" "$W/neg_rx.tsv"; else grep -q "$pat" "$W/neg_rx.tsv"; fi \
    && { echo "trim bypass guard $ng ('$pat'): blocks an R!-only route -> ok"; } \
    || { echo "trim bypass guard $ng ('$pat'): an R!-only route can be made clean by the trim step -> WRONG"; bad=1; }
done < <(grep -E "grep -qE? '\^R.*trim_check" "$T/research/tools/auto/auto_size.sh")
[ "$ng" -ge 1 ] || { echo "no trim bypass guard found in auto_size.sh -> WRONG"; bad=1; }
[ "$bad" = 0 ] && echo "test_race_unset: PASS ($T)" || echo "test_race_unset: FAIL ($T)"
exit $bad
