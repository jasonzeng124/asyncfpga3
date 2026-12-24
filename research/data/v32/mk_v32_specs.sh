#!/bin/bash
# mk_v32_specs.sh PART REQ... -- edge specs for flow v32's shipped routes (research/data/v32/README.md), from the farm results
# of the requests REQ... (origin/claude/cluster), made as the v30 / validation / v31 specs were:
# research/tools/suite/mk_board_specs.py --all --inplace --stagefix --part-env <the build body> --cache <the memo it used>.
# research/data/v31/mk_v31_specs.sh with v31 -> v32; the differences:
#   - which tasks count: the A/B arm tasks listed in research/data/v32/reuse_counts.tsv (mk_v32.py: arms whose tree emits
#     v32's netlist and reads v32's fixtures on every form v32 tries, for the ADOPTED set it was run for), and every
#     "arm v32" task of a v32b* request; nothing else (ctl tasks are flow v30 + M3 and never count);
#   - the body / memo of each request (the spec's ENV comes from its export line, byte-identical in all of them but mt_ab's
#     CA_JOBS / DRAW_JOBS, which mk_board_specs.py skips as $-values either way): if_ab -> research/data/ifconv/if_ab.sh +
#     cache_if.tsv, divack_ab -> divack_ab.sh, loopexit_ab -> research/data/exitmerge/em_ab.sh + cache_em.tsv, so_ab ->
#     so_ab.sh, mt_ab -> research/data/memtree/mt_ab.sh, v32b* -> research/data/v32/v32_build.sh (cache_v11 / cache_val by set);
#   - the edge's time class of each kernel from research/data/v32/edge_classes.tsv (mk_v32.py: V = the 21, L / S = the 37
#     by 3x its longest edge > / <= 240 min).
# Every A/B body ran the step (suite_x4.sh) also on validation kernels (their task.txt names no form): the line's form=
# names the shipped route, as for a set-h task.
set -euo pipefail
PART=$1; shift
R=$(cd "$(dirname "$0")/../../.." && pwd); D=$R/research/data/v32
# a part already filed is never rewritten (its task numbers are line numbers): refuse if a request names it
if grep -lE "^PART=${PART}[VLS]\b" "$R"/research/cluster/requests/*.sh 2>/dev/null | grep -q .; then
  echo "mk_v32_specs.sh: part $PART is named by a filed request ($(grep -lE "^PART=${PART}[VLS]\b" "$R"/research/cluster/requests/*.sh | xargs -n1 basename | tr '\n' ' ')): not rewritten"; exit 1
fi
W=$(mktemp -d "${TMPDIR:-/tmp}/v32spec.XXXXXX"); trap 'rm -rf "$W"' EXIT
[ -n "${V32_NOFETCH:-}" ] || git -C "$R" fetch -q origin claude/cluster || true   # V32_NOFETCH=1: read origin/claude/cluster as it is (dry runs)
for q in "$@"; do git -C "$R" archive origin/claude/cluster "results/$q" | tar -x -C "$W"; done
python3 - "$W" "$D/reuse_counts.tsv" "$PART" "$@" > "$W/picks.txt" <<'PY'
import os, re, sys
W, CH, PART, reqs = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4:]
ok = set()              # (req, task) pairs mk_v32.py counted as v32 builds (reuse_counts.tsv)
for l in open(CH):
    if l.startswith("#") or not l.strip():
        continue
    f = l.rstrip("\n").split("\t")
    ok.add((f[0], f[2]))
kv = lambda line: dict(re.findall(r"(\w+)=(\S+)", line))
def last_status(p):
    try:
        L = [x for x in open(p).read().splitlines() if "status=" in x]
    except OSError:
        return ""
    return L[-1] if L else ""
def clean(d, line):
    return d.get("status") == "PASS" and d.get("rule") == "clean" and d.get("bits") == "EQUIVALENT" and "ffmux-clean" in line
step, perform = [], {}
for q in reqs:
    base = os.path.join(W, "results", q)
    for t in sorted(os.listdir(base), key=lambda x: (len(x), x)):
        d = os.path.join(base, t)
        if not os.path.isdir(d):
            continue
        tt = open(os.path.join(d, "task.txt")).read() if os.path.exists(os.path.join(d, "task.txt")) else ""
        m = re.search(r"kernel (\S+) seed (\d+) set ([hv])(?: form (\S+))? arm (\S+)", tt)
        if not m:
            print("SKIP %s/%s: no kernel / set / arm in task.txt" % (q, t)); continue
        K, S, SET, F, ARM = m.groups()
        if q.startswith("v32b"):
            if ARM != "v32":
                print("SKIP %s/%s %s s%s: arm %s is not v32" % (q, t, K, S, ARM)); continue
        elif (q, t) not in ok:
            print("SKIP %s/%s %s s%s arm %s: not in reuse_counts.tsv (not a v32 build for this ADOPTED set)" % (q, t, K, S, ARM)); continue
        line = last_status(os.path.join(d, "result.txt"))
        if not line:
            print("NOSPEC %s/%s %s s%s: no result line (not landed?)" % (q, t, K, S)); continue
        if F in (None, "step"):                                     # a suite_x4.sh task: its line names the shipped form
            fm = kv(line).get("form", "x2")
            sub = {"x2": "su", "x4": "u4", "x8": "u8", "p8": "p8"}[fm]
            step.append((K, S, SET, {"x4": "u4", "x8": "u8"}.get(fm, fm), q, t, os.path.join(d, "auto", sub), line))
        else:                                                       # a per-form task (vbuild.sh's layout)
            perform.setdefault((K, S, SET), {})[F] = (q, t, os.path.join(d, "auto"), line)
for (K, S, SET), fs in sorted(perform.items()):
    x2 = fs.get("x2")
    if not x2:
        print("NOSPEC %s s%s: no x2 task" % (K, S)); continue
    d2 = kv(x2[3]); ship = ("x2",) + x2
    if d2.get("status") == "PASS" and d2.get("rw", "none").startswith("none"):
        for F in ("u4", "u8", "p8"):   # suite_x4.sh's order (x8 tried after x4: u8m)
            if F in fs:
                dF = kv(fs[F][3])
                if dF.get("status") == "PASS" and float(dF.get("lat_call_sum_ns", "inf")) < float(kv(ship[4]).get("lat_call_sum_ns", "inf")) \
                        and (kv(ship[4]).get("rule") != "clean" or dF.get("rule") == "clean"):   # suite_x4.sh: clean where the route shipping SO FAR is
                    ship = (F,) + fs[F]
    F, q, t, a, line = ship
    step.append((K, S, SET, F, q, t, a, line))
for K, S, SET, F, q, t, a, line in sorted(step):
    d = kv(line)
    if not clean(d, line):
        print("NOSPEC %s s%s (%s/%s, form %s): status=%s rule=%s bits=%s" % (K, S, q, t, F, d.get("status"), d.get("rule"), d.get("bits"))); continue
    print("PICK %s %s %s %s %s %s %s" % (K, S, SET, F, q, t, a))
    print("LINE %s" % line)
PY
grep -E '^(SKIP|NOSPEC)' "$W/picks.txt" || true
# one part dir per (set, form, request), with the shipped route's line and its auto run, for mk_board_specs.py
grep '^PICK' "$W/picks.txt" | while read -r _ K S SET F q t a; do
  # a file the farm did not send back (SKIPPED.txt: too big / odd name) that the spec needs: no spec (an absent trims file
  # would silently give the untrimmed route; the edge's rebuild checks the sdf only)
  sub=${a#*/results/$q/$t/}
  if [ -f "$W/results/$q/$t/SKIPPED.txt" ] && grep -oE "$sub/(trim|start|seed|sizes)_[0-9]+\.(txt|vh)\([1-9][0-9]*\)" "$W/results/$q/$t/SKIPPED.txt" | grep -q .; then
    echo "NOSPEC $K s$S ($q/$t): the farm did not return $(grep -oE "$sub/(trim|start|seed|sizes)_[0-9]+\.(txt|vh)\([1-9][0-9]*\)" "$W/results/$q/$t/SKIPPED.txt" | tr '\n' ' ')"; continue
  fi
  P=$W/part/$SET$F/$q/$t; mkdir -p "$P"
  grep -A1 "^PICK $K $S $SET $F $q $t " "$W/picks.txt" | sed -n 's/^LINE //p' > "$P/result.txt"
  [ -d "$a" ] && ln -s "$a" "$P/auto" || echo "NOSPEC $K s$S: no auto dir $a"
done
mkdir -p "$D/specs"; : > "$D/specs/log_$PART.txt"; : > "$W/lines.txt"
for pd in "$W"/part/*/*; do
  [ -d "$pd" ] || continue
  sf=$(basename "$(dirname "$pd")"); SET=${sf:0:1}; F=${sf:1}; q=$(basename "$pd")
  { [ $SET = h ] || [ $SET = f ]; } && CACHE=research/data/autorw/cache_v11.tsv || CACHE=research/data/validation/autorw/cache_val.tsv
  case $q in if_ab) BODY=research/data/ifconv/if_ab.sh; CACHE=research/data/ifconv/cache_if.tsv;; divack_ab) BODY=research/data/divack/divack_ab.sh;;
    loopexit_ab) BODY=research/data/exitmerge/em_ab.sh; CACHE=research/data/exitmerge/cache_em.tsv;; so_ab) BODY=research/data/storeonly/so_ab.sh;;
    mt_ab) BODY=research/data/memtree/mt_ab.sh;; v32b*) BODY=research/data/v32/v32_build.sh;; *) echo "no body known for $q"; exit 1;; esac
  M=$W/specs_${sf}_$q; mkdir -p "$M"
  ( cd "$R" && python3 research/tools/suite/mk_board_specs.py "$M" "$pd" --inplace --all --stagefix --part-env "$BODY" --cache "$CACHE" ) >> "$D/specs/log_$PART.txt" 2>&1
  mkdir -p "$D/specs/$F"
  for s in "$M"/*.spec; do
    [ -f "$s" ] || continue; N=$(basename "$s" .spec); K=$(sed -n 's/^K=//p' "$s"); SS=$(sed -n 's/^SEED=//p' "$s" | head -1)
    cp "$M/${N}_start.vh" "$D/specs/$F/${N}_start.vh"
    TR=-; [ -f "$M/${N}_trims.txt" ] && { cp "$M/${N}_trims.txt" "$D/specs/$F/${N}_trims.txt"; TR=research/data/v32/specs/$F/${N}_trims.txt; }
    ML=-; if { [ $SET = h ] || [ $SET = f ]; } && [ $F != x2 ]; then ML=cloud/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir; fi
    grep -q '^MLIR=-$' "$s" || { echo "$F/$N: MLIR is not '-' (a proved rewrite?): refused"; exit 1; }
    sed -e "1s|$W/part/$sf/|results/|" -e "1s|\$| [flow v32 = v30 + M3 + $(head -1 "$D/ADOPTED"), set $SET, form $F; spec made $(date -u +%F) by research/data/v32/mk_v32_specs.sh]|" \
        -e "s|^SIZES=.*|SIZES=research/data/v32/specs/$F/${N}_start.vh|" -e "s|^TRIMS=.*_trims.txt\$|TRIMS=$TR|" \
        -e "s|^MLIR=-\$|MLIR=$ML|" "$s" > "$D/specs/$F/$N.spec"
    echo "$SET $F $K ${N##*_s} research/data/v32/specs/$F/$N.spec" >> "$W/lines.txt"
  done
done
# the time class of each kernel's edge (README "Time and cores": 3x the farm's longest edge of the kernel, cap 720)
cls() { awk -F'\t' -v k="$1" '$1 == k {print $2; f = 1} END {if (!f) print "S"}' "$D/edge_classes.tsv"; }
touch "$D/edge_tasks.txt"
{ grep -v "^$PART[VLS]	" "$D/edge_tasks.txt" || true
  for c in V L S; do sort -k3,3 -k4,4n "$W/lines.txt" | while read -r SET F K SS SP; do if [ "$(cls $K)" = $c ]; then printf '%s%s\t%s\t%s\t%s\t%s\t%s\n' "$PART" $c $SET $F $K $SS "$SP"; fi; done; done; } > "$W/et.txt"
mv "$W/et.txt" "$D/edge_tasks.txt"
for c in V L S; do echo "part $PART$c: $(grep -c "^$PART$c	" "$D/edge_tasks.txt") routes"; done
echo "specs: $(wc -l < "$W/lines.txt") written; mk_board_specs.py's lines in research/data/v32/specs/log_$PART.txt"
