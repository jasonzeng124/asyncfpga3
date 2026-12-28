#!/bin/bash
# cmpstep_v2.sh GS REF FARMTASK O [RCFILE] [MODE] -- gsx's port of audit T268's cmpstep.sh to gs_task.sh v2: run v2's OWN
# compare code (cut verbatim from GS at run time by its comment markers, not line numbers: the helpers log/note/tm,
# tbatch/logok/brform/refusal, gargs, the run selection, and the whole of step 4 + 4' + 5 -- runone, vvprun, pfxcmp, row,
# cmprun, the loops, the stored-row record and the edge replay -- and the status decision) on a copy of a landed farm
# task.  ONLY the two simulators are stubbed, below runone / vvprun, so v2's own code computes every verdict (bench_gate's
# python on the log), benchres, completeness and refusal class:
#   - the generator binary (bin.txt) is gstub: it prints STUB/g/R_mK/run.log and exits 0, or with RCFILE's "R_mK RC [K]"
#     prints the first K BENCHRES lines (default 1) and a refusal line ("x in a vector word: not covered") on stderr for
#     rc 4 / 5, "bad event 7" (rt.c's failure line) for RC 4u (exit 4 without a named refusal), a crash line for any other
#     rc, and exits RC;  STUB_G_EDIT / STUB_G_ONLY: a sed script on one generator log (after it is made)
#   - margin_gate.sh (the fresh vvp of GS_LADDER=1, MODE=fresh) is mstub: it writes STUB/v/R_mK/run.log as meas/env/run.log
#     and prints bench_gate.sh's verdict code on it, as bench_gate.sh does.
# STUB/{g,v}/R_mK/run.log are made from FARMTASK/g/R_mK/benchres.txt (the generator's kept lines; the farm kept no whole
# logs): its BENCHRES / MEMPORT / RUNT lines, N "RAMB18" lines for "RAMB18 lines: N", "BENCHSUMMARY batches=<BENCHRES
# lines>", and a "$finish called" line.  A control edits FARMTASK's copy (the generator side), STUB_V_EDIT (a sed script
# on the vvp side's log), VERDICT_OVERRIDE_<R_mK> (a file whose line replaces the generator's computed verdict), or the
# reference; STUB_V_DROP=<R_mK>: that run's fresh vvp fails (no log).  Traces are not part of this harness (TD = TN = TF = 0), as in audit's cmpstep.sh.
set -uo pipefail
GS=$(readlink -f "$1"); REF=$(readlink -f "$2"); FT=$(readlink -f "$3"); O=$4; RCF=$(readlink -f "${5:-/dev/null}"); MODE=${6:-file}
rm -rf "$O"; mkdir -p "$O/g" "$O/stub/g" "$O/stub/v" "$O/fake/research/tools/margin"; O=$(cd "$O" && pwd)
SU=$(cd "$(dirname "$GS")" && pwd); RR=$(cd "$SU/../../../../.." && pwd)
cutf() { awk -v s="$1" -v e="$2" 'index($0, s) == 1 {f = 1} f && e != "" && index($0, e) == 1 {exit} f {print}' "$GS"; }
cutfn() { awk -v n="$1() {" 'index($0, n) == 1 {f = 1} f {print} f && /^}/ {exit}' "$GS"; }
K=$(sed -n 's/^result .*kernel=\([^ ]*\).*/\1/p' "$REF"); S=$(sed -n 's/^result .*seed=\([^ ]*\).*/\1/p' "$REF")
EXP=$FT/exp.txt; ME=""; VEC=/dev/null; V=stub_vec; J=2; DL=0; LAD=0; [ "$MODE" = fresh ] && LAD=1
R=$O/fake       # margin_gate.sh is looked up under $R: the stub lives there
fin() { echo "== FIN $1 $2"; exit 0; }
eval "$(cutf 'log() {' 'LAD=${GS_LADDER')"
: > "$O/cost.tsv"
awk 'f && /^PY$/ {exit} f {print} /<<.PY.$/ {f = 1}' "$RR/research/tools/eventgraph/bench_gate.sh" > "$O/verdict.py"
eval "$(cutf '# GATE_TBATCH below ship' "# 3'. GS_LADDER=1")"
eval "$(cutfn gargs)"
eval "$(cutf '# the runs this task does' '# 3. the rungs')"
# the logs the stubs print
synth() { python3 - "$1" > "$2" <<'PY'
import re, sys
L = open(sys.argv[1]).read().splitlines(); n = 0; out = []
for l in L:
    m = re.match(r'RAMB18 lines: (\d+)$', l)
    if m: n = int(m.group(1)); continue
    out.append(l)
nb = sum(1 for l in out if l.startswith('BENCHRES '))
print('\n'.join(out + ['RAMB18 stub timing event'] * n + ['BENCHSUMMARY batches=%d hang=0 id_mismatch=0 t_end=0' % nb,
      'stub/ps7_bench.v:452: $finish called at 0 (1ps)']))
PY
}
EQ=$(grep -oh 'VERDICT: [A-Z_ ]*' "$FT/g/ship_m0/verdict.txt" 2>/dev/null | head -1)
for d in "$FT"/g/*_m*/; do
  n=$(basename "$d"); [ -f "$d/benchres.txt" ] || continue
  mkdir -p "$O/stub/g/$n" "$O/stub/v/$n"
  synth "$d/benchres.txt" "$O/stub/g/$n/run.log"
  synth "${FT}.pristine/g/$n/benchres.txt" "$O/stub/v/$n/run.log" 2>/dev/null || cp "$O/stub/g/$n/run.log" "$O/stub/v/$n/run.log"
  if [ -n "${STUB_V_EDIT:-}" ] && [ "$n" = "${STUB_V_ONLY:-}" ]; then sed -i -e "$STUB_V_EDIT" "$O/stub/v/$n/run.log"; fi
  if [ -n "${STUB_G_EDIT:-}" ] && [ "$n" = "${STUB_G_ONLY:-}" ]; then sed -i -e "$STUB_G_EDIT" "$O/stub/g/$n/run.log"; fi
  [ "$n" = "${STUB_V_DROP:-}" ] && rm -f "$O/stub/v/$n/run.log"   # the fresh vvp of that run fails: no log at all
done
cat > "$O/gstub" <<EOF
#!/bin/bash
n=\$(basename "\$PWD"); rc=\$(awk -v k="\$n" '\$1 == k {print \$2}' "$RCF"); kk=\$(awk -v k="\$n" '\$1 == k {print \$3}' "$RCF")
rc=\${rc:-0}
if [ "\$rc" = 0 ]; then cat "$O/stub/g/\$n/run.log"; exit 0; fi
awk -v k="\${kk:-1}" '/^BENCHRES / {c++} c > k {exit} {print}' "$O/stub/g/\$n/run.log"
case \$rc in 4|5) echo "x in a vector word: not covered" >&2;; 4u) echo "bad event 7" >&2; rc=4;; *) echo "Segmentation fault (stub)" >&2;; esac
exit \$rc
EOF
cat > "$O/fake/research/tools/margin/margin_gate.sh" <<EOF
#!/bin/bash
W=\$5; n=\$(basename "\$(dirname "\$W")"); mkdir -p "\$W/env"
cp "$O/stub/v/\$n/run.log" "\$W/env/run.log" 2>/dev/null || { echo "stub: no vvp log for \$n"; exit 1; }
python3 "$O/verdict.py" "\$4" "\$W/env/run.log" "$EQ" "\${GATE_MEMEXP:-}" "" 2>&1 | tail -1
EOF
chmod +x "$O/gstub" "$O/fake/research/tools/margin/margin_gate.sh"
# rungs "built": every rung with a run (bin.txt = the stub, the equivalence line bench_gate.sh reads)
for r in $(sed -n 's/^run \([^ ]*\)_m[0-9] .*/\1/p' "$REF" | sort -u); do
  mkdir -p "$O/g/$r/gen" "$O/g/$r/env/fid" "$O/h/$r"; touch "$O/g/$r/ok" "$O/g/$r/gen/delays.bin"
  echo "$O/gstub" > "$O/g/$r/bin.txt"; echo "${EQ}(stub)" > "$O/g/$r/env/fid/equiv.txt"
done
NC=0; NCF=0; TRR=()
# step 4 (runone .. cmprun, the loops), 4' (stored rows) and 5 (the edge), verbatim
S4=$(cutf '# 4. the runs.' '# 6b. the trace windows')
# VERDICT_OVERRIDE_<R_mK>: the generator's verdict replaced after v2's own runone computed it (stands for a verdict
# that differs while the lines are equal, audit's b1_verdict); hooked in after each runone call
S4=${S4//'  runone "$r" "$m" "$tb"'/'  runone "$r" "$m" "$tb"; ov=VERDICT_OVERRIDE_${r}_m$m; [ -n "${!ov:-}" ] && echo "${!ov}" > "$O/g/${r}_m$m/verdict.txt"'}
eval "$S4"
TI=0; TD=0; TN=0; TF=0
eval "$(cutf 'if [ "$ND" -gt 0 ]' 'RS=""')"
echo "== rows.tsv"; cut -f1-5,8 "$O/rows.tsv" | cut -c1-260
echo "== edge.txt"; cat "$O/edge.txt"
echo "== notes"; cut -c1-300 "$O/notes.txt"
echo "== STATUS $ST (runs same $NS, differ $ND, refused $NN, failed $NF, toolfail ${NT:-NA}, refcut $NX, skipped $NK, edge_same $ES${SR:+;$SR})"
