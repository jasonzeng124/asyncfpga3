#!/bin/bash
# test_race_disc.sh TREE -- item 1 (helper racehole, 12-23): a latch-fed steer whose request pin race_find.py's patterns
# do not find must give a gating row, never no row. Constructed routes (arcs tables written here; an empty routed JSON:
# race_mc then gives every IC arc its own factor), run through TREE's research/tools/race_find.py and
# research/tools/auto/race_pad.py exactly as size_step.sh / auto_size.sh's race_check call them (z 4.5).
#   A    a latch-fed steer, request through a join that reads the latch's link request line g[1]: a race, margin ~ +700 ps
#        -> no row (the control: the patch must not add rows to a route whose races are all found)
#   NEG  A with the condition net 1500 ps longer: margin < 0 -> an R row (a violated race is still caught)
#   B    the link's request line at DELAY 0 (no rdly chain): the join reads the controller itself -> HEAD: no race, no
#        row (THE HOLE); patched: R! (skipped, request pin not found)
#   C    no join: the steer's request pin is the link's request line g[1] directly -> HEAD: no row; patched: R!
# PASS (exit 0) iff A has 0 rows, NEG has >= 1 R row, B and C have >= 1 R! row each.
set -uo pipefail
T=$(cd "$1" && pwd); W=$(mktemp -d "${TMPDIR:-/tmp}/trd.XXXXXX"); trap 'rm -rf "$W"' EXIT
python3 - "$W" <<'PY'
import os, sys
w = sys.argv[1]
P = "bridge_i.udut."
L, M = P + "ulink_n5_folink", P + "ulink_n6"
ctl, lat, g0, g1 = L + ".ctl.u.u", L + ".lat.odd.u", L + ".rdly.chain.g[0].u", L + ".rdly.chain.g[1].u"
st, j, m0 = P + "ucond_br3.u$LUT6", P + "ucond_br3_j.u.genblk1.g2.u.u", M + ".rdly.chain.g[0].u"
def case(name, ic, io):
    with open(os.path.join(w, name + ".tsv"), "w") as f:
        f.write("kind\tsrc\tdst\tnextpnr_ps\tfast_min_ps\tfast_max_ps\tslow_min_ps\tslow_max_ps\n")
        for k, rows in (("IC", ic), ("IO", io)):
            for s, d, v in rows:
                f.write("%s\t%s\t%s\t%d\t%d\t%d\t%d\t%d\n" % (k, s, d, v, v // 2, v // 2, v, v))
base_io = [(lat + "/A1", lat + "/O6", 400), (st + "/A3", st + "/O6", 200), (st + "/A1", st + "/O6", 200),
           (g0 + "/A1", g0 + "/O6", 400), (g1 + "/A1", g1 + "/O6", 400), (j + "/A2", j + "/O6", 300),
           (j + "/A4", j + "/O6", 300), (m0 + "/A1", m0 + "/O6", 400)]
def ic_a(cond=800):
    return [(ctl + "/O6", lat + "/A1", 600), (lat + "/O6", st + "/A3", cond), (ctl + "/O6", g0 + "/A1", 600),
            (g0 + "/O6", g1 + "/A1", 300), (g1 + "/O6", j + "/A2", 600), (m0 + "/O6", j + "/A4", 600),
            (j + "/O6", st + "/A1", 600)]
case("A", ic_a(), base_io)
case("NEG", ic_a(800 + 3000), base_io)
case("B", [(ctl + "/O6", lat + "/A1", 600), (lat + "/O6", st + "/A3", 800), (ctl + "/O6", j + "/A2", 600),
           (m0 + "/O6", j + "/A4", 600), (j + "/O6", st + "/A1", 600)], base_io)
case("C", [(ctl + "/O6", lat + "/A1", 600), (lat + "/O6", st + "/A3", 800), (ctl + "/O6", g0 + "/A1", 600),
           (g0 + "/O6", g1 + "/A1", 300), (g1 + "/O6", st + "/A1", 600)], base_io)
open(os.path.join(w, "rj.json"), "w").write('{"modules": {"top": {"cells": {}, "netnames": {}}}}\n')
open(os.path.join(w, "cur.vh"), "w").write("`define BD_SZ_BRIDGE_I_UDUT_ULINK_N5_FOLINK 2\n")
PY
bad=0
for c in A NEG B C; do
  cp "$W/cur.vh" "$W/prop_$c.vh"; printf 'rule\tmargin\twhat\tfix\n' > "$W/neg_$c.tsv"
  FL=""; python3 "$T/research/tools/race_find.py" "$W/rj.json" "$W/$c.tsv" "$W/specs_$c" 2000 > "$W/race_$c.txt" 2>&1 || FL="--failed race_find"
  python3 "$T/research/tools/auto/race_pad.py" "$W/race_$c.txt" 4.5 "$W/cur.vh" "$W/prop_$c.vh" "$W/neg_$c.tsv" $FL > "$W/pad_$c.txt" 2>&1 \
    || echo "R!	-1	R! race_pad.py failed	unfixable" >> "$W/neg_$c.tsv"
  nr=$(tail -n +2 "$W/neg_$c.tsv" | awk -F'\t' '$1 == "R"' | grep -c .); nx=$(tail -n +2 "$W/neg_$c.tsv" | awk -F'\t' '$1 == "R!"' | grep -c .)
  case $c in A) ok=$([ "$nr" = 0 ] && [ "$nx" = 0 ] && echo 1);; NEG) ok=$([ "$nr" -ge 1 ] && echo 1);; *) ok=$([ "$nx" -ge 1 ] && echo 1);; esac
  echo "case $c: R rows $nr, R! rows $nx -> $([ "${ok:-}" = 1 ] && echo ok || echo WRONG) | race_find: $(head -c 160 "$W/race_$c.txt" | tr '\n' ' ') | race_pad: $(head -c 200 "$W/pad_$c.txt")"
  [ "${ok:-}" = 1 ] || bad=1
done
[ "$bad" = 0 ] && echo "test_race_disc: PASS ($T)" || echo "test_race_disc: FAIL ($T)"
exit $bad
