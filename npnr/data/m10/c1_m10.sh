#!/usr/bin/env bash
# m10 copy of scratch/m9/c1_m9.sh: runs/m9/ -> runs/m10/ (m10's binaries, outputs in runs/m10); otherwise unchanged.
# m9 copy of scratch/m8/c1_m8.sh (steps run and ref only): m9's rulec_size (runs/m10/npnr), outputs runs/m10/c1; ref also
# compares every file with m8's own c1 outputs (runs/m8/c1/ID).
# c1_m8.sh STEP -- m8 checks 1 and 2 (compat semantics) on M7b's check-1 inputs: the corner SDFs M7b regenerated
# (runs/m7b/c1/in, rulec_round --corner --m36 = corner_sdf.py, unchanged at research c100d8aad5) with runs/m5b/in's routed
# JSON and sizes.vh (byte-equal to the copies M5d's references ref1a read).
#   run   m8's rulec_size, compat (check1_m7b.sh's / cmp_m5d.sh's arguments: --py-round, CPython orders, --mode check
#         --check-every 8, 1 thread), both bands + merge -> runs/m8/c1/ID (IDS: default all 7)
#   ref   check 1: rulec_cmp.py --exact, cmp4.py, verdict.tsv byte for byte against M5d's research references
#         runs/m5d/ref1a (the Python at c100d8aad5; 5 jobs); and every file against M5d's own rc1a outputs (paths masked)
#   neg   the negative control: M7b's outputs (runs/m7b/c1/m7b: a3cb05fa07's Ix code, the same inputs and arguments)
#         against ref1a the same way (must NOT be 2/2)
#   m7b   check 2: every file against M7b's runs/m7b/c1/m7b/ID (route dirs masked); each differing file's lines
#         classified by the rule column (verdict.tsv col 2, negative_sized.tsv col 1): Ix or not
set -u
D=$HOME/dev2/proj/afpga-npnr; C1=$D/runs/m7b/c1; O=$D/runs/m10/c1; S4=$D/scratch/rulec4
M8=$D/runs/m10/npnr/xilinx/rulec/rulec_size; REF=$D/runs/m5d/ref1a; RC=$D/runs/m5d/rc1a
. ~/.venvs/afpga/bin/activate
declare -A J SZ
for t in rv_t0 rv_t1 rv_t2 rv_t3 tm_r1_dead; do J[$t]=$D/runs/m5b/in/$t/pnr/soak_routed.json; SZ[$t]=$D/runs/m5b/in/$t/pnr/sizes.vh; done
for t in tm_r1 tm_r4; do J[$t]=$D/runs/m5b/in/$t/seed1/pnr/soak_routed.json; SZ[$t]=$D/runs/m5b/in/$t/seed1/pnr/sizes.vh; done
IDS=${IDS:-"tm_r1 tm_r4 tm_r1_dead rv_t0 rv_t1 rv_t2 rv_t3"}
A=(--mode check --check-every 8 --threads 1 --py-round --line-order cpython --set-order cpython)
vsref() { # OUTDIR -> one line against ref1a
  local C=$1 id=$2 R=$REF/$2
  { python3 "$S4/rulec_cmp.py" "$R" "$C" --exact -v; python3 "$S4/cmp4.py" "$R" "$C"
    for b in 0.20 0.31; do
      if cmp -s "$R/rule_$b/verdict.tsv" "$C/rule_$b/verdict.tsv"; then echo "VERDICT $b SAME"
      else echo "VERDICT $b DIFF $(diff "$R/rule_$b/verdict.tsv" "$C/rule_$b/verdict.tsv" | grep -c '^>') line(s)"; fi
    done; } > "$C/cmp_ref1a.txt" 2>&1
  echo "$id: $(grep -m1 -oE "OUTCOME=([^ ]+|[^ ]+ [^ ]+\)) EXACT=[^ ]+" "$C/cmp_ref1a.txt") | $(grep -E 'VERIFY=' "$C/cmp_ref1a.txt" | tr '\n' ' ' | cut -c1-80) | $(grep -c 'VERDICT .* SAME' "$C/cmp_ref1a.txt")/2 verdict SAME $(grep 'VERDICT .* DIFF' "$C/cmp_ref1a.txt" | tr '\n' ' ')"
}
same() { # REFDIR NEWDIR -> files compared, differing files (route dirs masked)
  local P=$1 N=$2 n=0 d=""
  for f in $(cd "$P" && find rule rule_0.20 rule_0.31 -type f ! -name timing.txt | sort); do
    n=$((n+1)); cmp -s <(sed -e "s|$P/seed1|<ROUTE>|g" -e "s|$C1/in/[^ ]*/rule_|<CORNER>/rule_|g" -e "s|$REF/[^ ]*/rule_|<CORNER>/rule_|g" "$P/$f") \
                        <(sed -e "s|$N/seed1|<ROUTE>|g" -e "s|$C1/in/[^ ]*/rule_|<CORNER>/rule_|g" "$N/$f" 2>/dev/null) || d="$d $f"
  done
  for f in $(cd "$N" && find rule rule_0.20 rule_0.31 -type f ! -name timing.txt | sort); do [ -f "$P/$f" ] || d="$d +$f"; done
  echo "$n files, differ:${d:- none}"
}
case ${1:-} in
  run)
    for id in $IDS; do
      C=$O/$id; rm -rf "$C"; mkdir -p "$C"
      for b in 0.20 0.31; do
        /usr/bin/time -f "wall %e user %U sys %S maxrss_kb %M" -o "$C/time_$b.txt" \
          nice -n 10 taskset -c ${CPU:-7} "$M8" --sdf "$C1/in/$id/rule_$b/soak.sdf" --json "${J[$id]}" --sizes "${SZ[$id]}" \
          --band $b --out "$C/rule_$b" --route "$C/seed1" --guard-lo 0.90 --guard-hi 1.10 "${A[@]}" > "$C/stdout_$b.err" 2>&1 \
          || echo "$id $b rulec_size FAILED: $(tail -1 "$C/stdout_$b.err")"
      done
      mkdir -p "$C/rule"; "$M8" --merge "$C/rule" "$C/rule_0.20" "$C/rule_0.31" > /dev/null 2>&1
      chk=$(cat "$C"/stdout_*.err | grep -c "CHECK: the incremental")
      ran=$(grep -ho "runs checked against full [0-9]*" "$C"/stdout_*.err | awk '{s+=$5} END {print s}')
      echo "$id m10: wall $(cat "$C"/time_*.txt | awk '{s+=$2} END {print s}') s; CHECK: ${ran:-0} runs compared with FULL, $chk differ"
    done ;;
  ref)
    for id in tm_r1 tm_r4 tm_r1_dead rv_t0 rv_t1; do
      echo "check 1 vs ref1a  $(vsref $O/$id $id)"
      echo "   m9 vs M5d rc1a ($id): $(same $RC/$id $O/$id)"; echo "   m10 vs m9 c1 ($id): $(same $D/runs/m9/c1/$id $O/$id)"
    done ;;
  neg)
    for id in tm_r1 rv_t0; do
      N=$D/runs/m8/negIx/$id; rm -rf "$N"; mkdir -p "$N"; cp -r "$C1/m7b/$id/." "$N/"
      grep -rlF "$C1/m7b/$id/seed1" "$N" | xargs -r sed -i "s|$C1/m7b/$id/seed1|$N/seed1|g"   # the copy's own route dir
      echo "negative control (M7b's rulec_size, a3cb05fa07's Ix code) vs ref1a  $(vsref $N $id)"
    done ;;
  neg2) # the strict_fall negative control: e6eab859's rulec_size (M5d's v34 Ix code, no strict_fall; built from git archive
        # e6eab859 in runs/m8/neg_e6eab), the same inputs and arguments, against ref1a (M5d's negIx1a)
    E=$D/runs/m8/neg_e6eab/xilinx/rulec/rulec_size
    for id in tm_r1 rv_t0; do
      N=$D/runs/m8/negIx1a/$id; rm -rf "$N"; mkdir -p "$N"
      for b in 0.20 0.31; do
        nice -n 10 taskset -c ${CPU:-7} "$E" --sdf "$C1/in/$id/rule_$b/soak.sdf" --json "${J[$id]}" --sizes "${SZ[$id]}" \
          --band $b --out "$N/rule_$b" --route "$N/seed1" --guard-lo 0.90 --guard-hi 1.10 "${A[@]}" > "$N/stdout_$b.err" 2>&1 \
          || echo "$id $b e6eab859 rulec_size FAILED: $(tail -1 "$N/stdout_$b.err")"
      done
      mkdir -p "$N/rule"; "$E" --merge "$N/rule" "$N/rule_0.20" "$N/rule_0.31" > /dev/null 2>&1
      echo "strict_fall negative control (e6eab859's rulec_size) vs ref1a  $(vsref $N $id)"
    done ;;
  m7b)
    for id in $IDS; do
      P=$C1/m7b/$id; N=$O/$id
      echo "== $id vs M7b (c1/m7b): $(same $P $N)"
      for f in rule_0.20/verdict.tsv rule_0.31/verdict.tsv rule_0.20/negative_sized.tsv rule_0.31/negative_sized.tsv rule/negative_sized.tsv; do
        cmp -s "$P/$f" "$N/$f" && continue
        python3 - "$P/$f" "$N/$f" "$f" <<'PY'
import sys, difflib
a=open(sys.argv[1]).read().splitlines(); b=open(sys.argv[2]).read().splitlines(); f=sys.argv[3]
col = 1 if 'verdict' in f else 0
ix=nonix=0; marg=0; ex=[]
sm=difflib.SequenceMatcher(None,a,b,autojunk=False)
for op,i1,i2,j1,j2 in sm.get_opcodes():
    if op=='equal': continue
    for ln in a[i1:i2]+b[j1:j2]:
        c=ln.split('\t')
        if len(c)>col and c[col]=='Ix': ix+=1
        else: nonix+=1; ex.append(ln[:120])
    if op=='replace' and i2-i1==j2-j1:
        for x,y in zip(a[i1:i2],b[j1:j2]):
            cx=x.split('\t'); cy=y.split('\t')
            mc = 2 if col==1 else 1
            if len(cx)>mc and len(cy)>mc and cx[mc]!=cy[mc]: marg+=1
print(f"   {f}: {ix} Ix line(s) differ (old+new), {marg} pair(s) with a margin change, {nonix} non-Ix line(s) differ" + (": "+" | ".join(ex[:4]) if ex else ""))
PY
      done
    done ;;
  *) echo "c1_m8.sh run|ref|neg|m7b"; exit 2 ;;
esac
