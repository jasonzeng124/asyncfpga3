#!/usr/bin/env bash
# test_board_vs_static.sh -- board_vs_static.py's arithmetic and call matching against synthetic board logs made from the
# farm's own GLS numbers (helper board80, BOARD-QUEUE item 80). Needs origin/claude/cluster (results/v34c3_x8/1,
# results/v34c2_s/17) and research/data/suite/board/v34c/{ROUTES.tsv,vec/}. Two routes: lfsrfind_s2 (scalar, u8) and
# test_memory_12_s2 (memory, x2). For each, a board.log whose call i has the GLS's own op0 / op1 and
#   CONTROL  latmin = the GLS's latmin at the measured band (kwin_meas.tsv latmin_ns / 12 ns) on every GLS call:
#            bench/meas must be 1.0000, k-only/meas 1.0000 (the bench share cancels), slower-than-SLOW_MAX 0/n, n = the
#            GLS calls whose inputs the board's file repeats, counted here by a split of its own (a memory file's random
#            calls are re-drawn: test_memory_12's call 0)
#   NEG 1    latmin doubled: bench/meas 2.0000, k-only/meas > 1.5, slower-than-SLOW_MAX > 0
#   NEG 2    the first common call's op0 changed: it is skipped (n one less, the note names it)
#   NEG 3    the board ran another vector file (the first common call's first input word changed): n one less
#   XVAL     item 79 part 1's real board logs against helper boardcmp's model_error.tsv (an independent computation)
# Prints one line per case; exit 1 if any case fails.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); cd "$R" || exit 1
T=$(mktemp -d "${TMPDIR:-/tmp}/tbvs.XXXXXX"); trap 'rm -rf "$T"' EXIT
D=research/data/suite/board/v34c; bad=0
mk() {  # mk ROUTE SRC MODE OUTDIR -- a synthetic board dir (MODE: control | x2 | op0); prints "C F": the number of GLS
        # calls whose inputs the board's file repeats (C, counted here by its own text split) and the first of them (F)
  python3 - "$1" "$2" "$3" "$4" "$R/$D/vec" <<'PY'
import os, re, subprocess, sys
route, src, mode, out, vec = sys.argv[1:]
k = re.sub(r"_s\d+$", "", route)
def show(p):
    return subprocess.run(["git", "show", "origin/claude/cluster:results/%s/%s" % (src, p)], capture_output=True, text=True).stdout
def blocks(t):   # one string per call: a v2 file's data lines between '// call' headers, else each data line
    if t.startswith("// benchvec"):
        return [" ".join(l for l in b.split("\n")[1:] if l.strip() and not l.startswith("//")).split() for b in t.split("\n// call")[1:]]
    return [l.split()[:2] for l in t.split("\n") if l.strip() and not l.startswith("//")]
task = show("task.txt"); build = re.search(r"flow v34 refresh at ([0-9a-f]+);", task).group(1)
case = re.search(r"^case \$K in$.*?^esac$", open("research/tools/suite/suite_one.sh").read(), re.S | re.M).group(0)
gvf = subprocess.run(["bash", "-c", 'K=$1; R=$2; V=""; OR=""; PV=""\n' + case + '\necho "$V"', "x", k, os.getcwd()], capture_output=True, text=True).stdout.strip()
gv = blocks(subprocess.run(["git", "show", "%s:%s" % (build, gvf)], capture_output=True, text=True).stdout)
km = {int(l.split("\t")[0]): int(l.split("\t")[6]) for l in show("kwin_meas.tsv").splitlines() if l and not l.startswith("#")}
gb = {}
for l in show("benchres_v1.txt").splitlines():
    g = dict(re.findall(r"(\w+)=(\S+)", l))
    if l.startswith("BENCHRES") and "batch" in g:
        gb[int(g["batch"])] = g
txt = open(os.path.join(vec, k + ".hex")).read()
bv = blocks(txt); n = len(bv)
com = [i for i in sorted(km) if i < len(gv) and i < n and gv[i] == bv[i]]
os.makedirs(os.path.join(out, route))
with open(os.path.join(out, route, "board.log"), "w") as f:
    for i in range(n):
        lat = km[i] // 12 if i in km else 50
        if mode == "x2" and i in km:
            lat *= 2
        op0, op1 = (gb[i]["op0"], gb[i]["op1"]) if i in gb else ("00000000", "00000000")
        if mode == "op0" and i == com[0]:
            op0 = "%08x" % (int(op0, 16) ^ 1)
        f.write("BENCHRES batch=%d fclk_ps=12000 mode=1 op0=%s op1=%s n=64 completed=64 latmin=%d latmax=%d DONE\n" % (i, op0, op1, lat, lat))
open(os.path.join(out, route, "judge.txt"), "w").write("PASS %d/%d\n" % (n, n))
print(len(com), com[0])
PY
}
for rs in "lfsrfind_s2 v34c3_x8/1" "test_memory_12_s2 v34c2_s/17"; do
  set -- $rs; r=$1; s=$2
  { head -1 "$D/ROUTES.tsv"; awk -F'\t' -v r="$r" '$1 == r' "$D/ROUTES.tsv"; } > "$T/routes_$r.tsv"
  [ "$(awk -F'\t' -v r="$r" '$1 == r {print $5}' "$D/ROUTES.tsv")" = "$s" ] || { echo "FAIL $r: ROUTES.tsv does not name $s"; bad=$((bad + 1)); continue; }
  for m in control x2 op0 vec; do
    mm=$m; [ "$m" = vec ] && mm=control
    read -r ng f0 < <(mk "$r" "$s" "$mm" "$T/b_${r}_$m")
    V=$R/$D/vec
    if [ "$m" = vec ]; then   # the board's file: the first common call's first input word changed
      V=$T/vec_$r; mkdir -p "$V"; k=${r%_s*}
      python3 - "$R/$D/vec/$k.hex" "$V/$k.hex" "$f0" <<'PY'
import sys
L = open(sys.argv[1]).read().split("\n"); f0 = int(sys.argv[3]); v2 = L[0].startswith("// benchvec"); c = -1
for j, l in enumerate(L):
    if v2 and l.startswith("// call"):
        c += 1
    elif l.strip() and not l.startswith("//"):
        if not v2:
            c += 1
        if c == f0:
            w = l.split(); w[0] = "%08x" % (int(w[0], 16) ^ 0x10); L[j] = " ".join(w); break
open(sys.argv[2], "w").write("\n".join(L))
PY
    fi
    python3 research/tools/suite/board_vs_static.py "$T/routes_$r.tsv" "$V" "$T/b_${r}_$m" --out "$T/o.tsv" > "$T/o.txt" 2>&1
    row=$(awk -F'\t' -v r="$r" '$1 == r' "$T/o.tsv")
    IFS=$'\t' read -r _ _ _ _ nb nc _ _ _ _ _ _ _ _ rkm _ _ rks rbm slow note <<< "$row"
    case $m in
      control) ok=$([ "$nc" = "$ng" ] && [ "$rbm" = 1.0000 ] && [ "$rkm" = 1.0000 ] && [ "${slow%%/*}" = 0 ] && echo y);;
      x2)      ok=$([ "$nc" = "$ng" ] && [ "$rbm" = 2.0000 ] && python3 -c "import sys; sys.exit(0 if float('$rkm') > 1.5 else 1)" && [ "${slow%%/*}" != 0 ] && echo y);;
      op0)     ok=$([ "$nc" = "$((ng - 1))" ] && [[ $note == *"call $f0: same file inputs, other op0/op1"* ]] && echo y);;
      vec)     ok=$([ "$nc" = "$((ng - 1))" ] && echo y);;
    esac
    echo "$([ "$ok" = y ] && echo ok || echo FAIL) $r $m: n $nc/$nb (common by the test's own split $ng, first $f0), bench/meas $rbm, k-only/meas $rkm, k-only/SLOW_MAX $rks, slower $slow, note: $note"
    [ "$ok" = y ] || bad=$((bad + 1))
  done
done
# XVAL: real board logs -- item 79 part 1 (claude/board results/2026-12-23-item79-seeds234-p1) against helper boardcmp's
# independent computation (research/data/boardcmp/model_error.tsv): its 54 item-79 routes x 3 ratios (k-only / meas,
# k-only / SLOW_MAX, bench / meas) and the common-call count must be equal to 4 decimals
X=$T/xval; mkdir -p "$X"
git archive origin/claude/board results/2026-12-23-item79-seeds234-p1/kernels | tar -x -C "$X"
awk -F'\t' 'BEGIN {OFS = "\t"; print "#route", "kernel", "seed", "form", "source", "it", "placer_seed", "sdf", "fasm", "emits", "build", "trims", "search", "verdict"}
  $7 == "item79" && $3 ~ /^konly_meas/ {match($18, /claude\/cluster:results\/[^ ]*\/kwin_meas/); s = substr($18, RSTART + 23, RLENGTH - 33)
    print $4 "_s" $5, $4, $5, $6, s, "-", "-", "-", "-", "-", "-", "-", "-", "SPEC"}' research/data/boardcmp/model_error.tsv > "$X/routes.tsv"
python3 research/tools/suite/board_vs_static.py "$X/routes.tsv" research/data/suite/board/v32s234/vec \
  "$X/results/2026-12-23-item79-seeds234-p1/kernels" --out "$X/out.tsv" > "$X/out.txt" 2>&1
xv=$(python3 - "$X/out.tsv" <<'PY'
import csv, re, sys
mine = {r["route"]: r for r in csv.DictReader(open(sys.argv[1]), delimiter="\t")}
n = same = 0
for r in csv.DictReader(open("research/data/boardcmp/model_error.tsv"), delimiter="\t"):
    key = {"konly_meas": "r_konly_meas", "konly_smax": "r_konly_smax", "bench_meas": "r_bench_meas"}.get(r["basis"].split(":")[0])
    if r["item"] != "item79" or r["row_type"] != "route" or not key:
        continue
    m = mine.get("%s_s%s" % (r["kernel"], r["seed"]), {})
    n += 1; same += m.get(key) == r["ratio"] and m.get("n_common") == re.match(r"\d+", r["n_calls"]).group(0)
print(n, same)
PY
)
read -r xn xs <<< "$xv"
echo "$([ "${xn:-0}" -ge 150 ] && [ "$xn" = "$xs" ] && echo ok || echo FAIL) XVAL item 79 part 1 vs boardcmp: $xs of $xn ratios equal; $(tail -1 "$X/out.txt" | cut -c1-160)"
[ "${xn:-0}" -ge 150 ] && [ "$xn" = "$xs" ] || bad=$((bad + 1))
echo "test_board_vs_static: $([ $bad = 0 ] && echo "ALL PASS" || echo "$bad FAILED")"
[ $bad = 0 ]
