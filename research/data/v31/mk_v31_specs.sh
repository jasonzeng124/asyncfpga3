#!/bin/bash
# mk_v31_specs.sh PART REQ... -- edge specs for flow v31's shipped routes (research/data/v31/README.md), from the farm
# results of the build requests REQ... (origin/claude/cluster), made as the v30 / validation specs were:
# research/tools/suite/mk_board_specs.py --all --inplace --stagefix --part-env <the build body> --cache <the memo it used>.
#   - which tasks count (research/data/v31/changed.tsv, column built_v31): ffm_ab2's arm tasks ("arm ffm") of the kernels
#     whose v31 netlist ffm_ab2's tree emits (not test_memory_10 / 18, which M3 changes too), and every task of a v31b_*
#     request ("arm v31"); ffm_ab2's ctl tasks are flow v30 and never count;
#   - the shipped route of each (kernel, seed): a suite_x4.sh task's result line names it (form=x2|x4|p8; its run is auto/su,
#     auto/u4 or auto/p8 in ffm_ab.sh's layout); per-form validation tasks (vbuild.sh's layout, auto/) get suite_x4.sh's
#     rule here: another form ships only if the x2 route PASSes with rw=none and the form PASSes with a smaller
#     lat_call_sum_ns, rule-clean where x2 is;
#   - a headline x4 / p8 spec reads cloud/fixtures/frontend_u4 / _p8 (MLIR=, as research/data/tripfuse/mk_cut_specs.sh); a
#     validation spec keeps MLIR=- and research/data/v31/v31_edge.sh puts the form's fixture in build/frontend/K, as
#     research/data/validation/vedge.sh;
#   - SIZES / TRIMS are copied to research/data/v31/specs/FORM/ and the spec points there.
# Writes research/data/v31/specs/FORM/K_sS.spec (+ _start.vh, _trims.txt), specs/log_PART.txt, and appends PART's lines to
# research/data/v31/edge_tasks.txt ("part set form kernel seed spec", replacing PART's old lines), ordered by time class:
# PARTV = validation kernels with long GLS runs (cores 4), PARTL = long headline edges, PARTS = the rest (classes from the
# farm's history: README "Time and cores"). A (kernel, seed) with no PASSING clean route gets no spec (listed in the log).
set -euo pipefail
PART=$1; shift
R=$(cd "$(dirname "$0")/../../.." && pwd); D=$R/research/data/v31
# a part already filed is never rewritten (its task numbers are line numbers): refuse if a request names it
if grep -lE "^PART=${PART}[VLS]\b" "$R"/research/cluster/requests/*.sh 2>/dev/null | grep -q .; then
  echo "mk_v31_specs.sh: part $PART is named by a filed request ($(grep -lE "^PART=${PART}[VLS]\b" "$R"/research/cluster/requests/*.sh | xargs -n1 basename | tr '\n' ' ')): not rewritten"; exit 1
fi
W=$(mktemp -d "${TMPDIR:-/tmp}/v31spec.XXXXXX"); trap 'rm -rf "$W"' EXIT
git -C "$R" fetch -q origin claude/cluster || true
for q in "$@"; do git -C "$R" archive origin/claude/cluster "results/$q" | tar -x -C "$W"; done
python3 - "$W" "$D/changed.tsv" "$PART" "$@" > "$W/picks.txt" <<'PY'
import os, re, sys
W, CH, PART, reqs = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4:]
ok_ab2 = set()          # kernels whose v31 netlist ffm_ab2's arm tree emits (changed.tsv built_v31 = ffm_ab2)
for l in open(CH):
    if l.startswith("#") or not l.strip():
        continue
    f = l.rstrip("\n").split("\t")
    if f[0] == "kernel":
        H = f; continue
    r = dict(zip(H, f))
    if r["built_v31"].startswith("ffm_ab2"):
        ok_ab2.add(r["kernel"])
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
        if ARM == "ffm" and q == "ffm_ab2":
            if K not in ok_ab2:
                print("SKIP %s/%s %s s%s: ffm_ab2's tree does not emit v31's netlist for %s" % (q, t, K, S, K)); continue
        elif ARM != "v31":
            print("SKIP %s/%s %s s%s: arm %s is not v31" % (q, t, K, S, ARM)); continue
        line = last_status(os.path.join(d, "result.txt"))
        if not line:
            print("NOSPEC %s/%s %s s%s: no result line (not landed?)" % (q, t, K, S)); continue
        if F in (None, "step"):                                     # a suite_x4.sh task: its line names the shipped form
            fm = kv(line).get("form", "x2")
            sub = {"x2": "su", "x4": "u4", "p8": "p8"}[fm]
            step.append((K, S, SET, {"x4": "u4"}.get(fm, fm), q, t, os.path.join(d, "auto", sub), line))
        else:                                                       # a per-form task (vbuild.sh's layout)
            perform.setdefault((K, S, SET), {})[F] = (q, t, os.path.join(d, "auto"), line)
for (K, S, SET), fs in sorted(perform.items()):
    x2 = fs.get("x2")
    if not x2:
        print("NOSPEC %s s%s: no x2 task" % (K, S)); continue
    d2 = kv(x2[3]); ship = ("x2",) + x2
    if d2.get("status") == "PASS" and d2.get("rw", "none").startswith("none"):
        for F in ("u4", "p8"):
            if F in fs:
                dF = kv(fs[F][3])
                if dF.get("status") == "PASS" and float(dF.get("lat_call_sum_ns", "inf")) < float(kv(ship[4]).get("lat_call_sum_ns", "inf")) \
                        and (d2.get("rule") != "clean" or dF.get("rule") == "clean"):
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
  case $q in ffm_ab2) BODY=research/data/ffmem/ffm_ab.sh;; *) BODY=research/data/v31/v31_build.sh;; esac
  [ $SET = h ] && CACHE=research/data/autorw/cache_v11.tsv || CACHE=research/data/validation/autorw/cache_val.tsv
  M=$W/specs_${sf}_$q; mkdir -p "$M"
  ( cd "$R" && python3 research/tools/suite/mk_board_specs.py "$M" "$pd" --inplace --all --stagefix --part-env "$BODY" --cache "$CACHE" ) >> "$D/specs/log_$PART.txt" 2>&1
  mkdir -p "$D/specs/$F"
  for s in "$M"/*.spec; do
    [ -f "$s" ] || continue; N=$(basename "$s" .spec); K=$(sed -n 's/^K=//p' "$s"); SS=$(sed -n 's/^SEED=//p' "$s" | head -1)
    cp "$M/${N}_start.vh" "$D/specs/$F/${N}_start.vh"
    TR=-; [ -f "$M/${N}_trims.txt" ] && { cp "$M/${N}_trims.txt" "$D/specs/$F/${N}_trims.txt"; TR=research/data/v31/specs/$F/${N}_trims.txt; }
    ML=-; if [ $SET = h ] && [ $F != x2 ]; then ML=cloud/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir; fi
    grep -q '^MLIR=-$' "$s" || { echo "$F/$N: MLIR is not '-' (a proved rewrite?): refused"; exit 1; }
    sed -e "1s|$W/part/$sf/|results/|" -e "1s|\$| [flow v31, set $SET, form $F; spec made $(date -u +%F) by research/data/v31/mk_v31_specs.sh]|" \
        -e "s|^SIZES=.*|SIZES=research/data/v31/specs/$F/${N}_start.vh|" -e "s|^TRIMS=.*_trims.txt\$|TRIMS=$TR|" \
        -e "s|^MLIR=-\$|MLIR=$ML|" "$s" > "$D/specs/$F/$N.spec"
    echo "$SET $F $K ${N##*_s} research/data/v31/specs/$F/$N.spec" >> "$W/lines.txt"
  done
done
# the time class of each kernel's edge (README "Time and cores": 3x the farm's longest edge of the kernel, cap 720)
cls() { case $1 in
  if_loop_3|edn_fir|countnegative|ns_search|crc32buf) echo V;;
  video_filter|nested_loop|while_loop_3|memsum|loop_path|fir|binary_search|if_loop_2|sumi3_mem) echo L;;
  *) echo S;; esac; }
touch "$D/edge_tasks.txt"
{ grep -v "^$PART[VLS]	" "$D/edge_tasks.txt" || true
  for c in V L S; do sort -k3,3 -k4,4n "$W/lines.txt" | while read -r SET F K SS SP; do if [ "$(cls $K)" = $c ]; then printf '%s%s\t%s\t%s\t%s\t%s\t%s\n' "$PART" $c $SET $F $K $SS "$SP"; fi; done; done; } > "$W/et.txt"
mv "$W/et.txt" "$D/edge_tasks.txt"
for c in V L S; do echo "part $PART$c: $(grep -c "^$PART$c	" "$D/edge_tasks.txt") routes"; done
echo "specs: $(wc -l < "$W/lines.txt") written; mk_board_specs.py's lines in research/data/v31/specs/log_$PART.txt"
