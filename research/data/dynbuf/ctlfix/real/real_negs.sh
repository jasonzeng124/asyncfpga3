#!/usr/bin/env bash
# real_negs.sh -- the audit's broken judges on the REAL GLS of two kept builds (re-runs of dynbuf_ompb 37 matrix x4
# front_val_u4 s1 and 61 test_memory_12 x2 front_val s1 from their request scripts at c29edb7bd8 + ctlfix.patch),
# arm head (dyn_ctl.sh + judge38.py at c29edb7bd8, canary zeroed in the build's in_ files = HEAD exp38.py's) and arm new
# (the patched files). DYN38_STOP=0 unless said. CPUs 25,32.
set -uo pipefail
N=/tmp/bot/tmp/ctlfix/rneg; RT=/tmp/bot/tmp/wt_cfrun; MU=/tmp/bot/tmp/ctlfix/neg/mutate.py
HS=/tmp/bot/tmp/ctlfix/neg/src_head; NS=/tmp/bot/tmp/ctlfix/neg/src_new
B37=/tmp/bot/tmp/ctlfix/real/dynbuf_ompb_37/dyn38/matrix_s1; B61=/tmp/bot/tmp/ctlfix/real/dynbuf_ompb_61/dyn38/test_memory_12_s1
P37=${P37:-6580}; P61=${P61:-4930}
mktree() {   # mktree ARM VARIANT -> $N/t_ARM_VARIANT
  local t=$N/t_$1_$2 s; s=$([ "$1" = head ] && echo $HS || echo $NS); rm -rf "$t"; mkdir -p "$t/research/tools"
  for f in "$RT"/* "$RT"/.git; do b=$(basename "$f"); [ "$b" = research ] || ln -s "$f" "$t/$b"; done
  for f in "$RT"/research/*; do b=$(basename "$f"); [ "$b" = tools ] || ln -s "$f" "$t/research/$b"; done
  for f in "$RT"/research/tools/*; do b=$(basename "$f"); case $b in dyn38|ctl) cp -r "$f" "$t/research/tools/";; *) ln -s "$f" "$t/research/tools/$b";; esac; done
  cp "$s/dyn_ctl.sh" "$t/research/tools/ctl/dyn_ctl.sh"
  python3 -I $MU "$s/judge38.py" "$t/research/tools/dyn38/judge38.py" "$2" || { echo "mutate $2 failed"; return 1; }; }
mkb() {   # mkb NAME BASE ARM: mem/ and est.txt copied, the rest linked; arm head: canary past the array zeroed
  local b=$N/b_$1; rm -rf "$b"; mkdir -p "$b"
  for f in "$2"/*; do case $(basename "$f") in mem|est.txt) cp -r "$f" "$b/";; *) ln -s "$f" "$b/";; esac; done
  [ "$3" = head ] && python3 - "$b" <<'PY'
import os, sys
b = sys.argv[1]
geo = {t.split(":")[0]: int(t.split(":")[1]) for t in open(os.path.join(b, "memgeo")).read().strip().split(",") if t}
for f in os.listdir(os.path.join(b, "mem")):
    if f.startswith("in_"):
        name = f[3:].split("_", 1)[1].rsplit("_", 1)[0]; p = os.path.join(b, "mem", f); w = open(p).read().split()
        open(p, "w").write("".join("%05x\n" % (int(x, 16) if i < geo[name] else 0) for i, x in enumerate(w)))
PY
  return 0; }
bump() {   # bump BUILD FILE INDEX DELTA: add DELTA to word INDEX of BUILD/mem/FILE (low 16 bits for an in_ slice)
  python3 - "$N/b_$1/mem/$2" "$3" "$4" <<'PY'
import sys
p, i, d = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]); w = open(p).read().split()
if "/in_" in p: w[i] = "%05x" % ((int(w[i], 16) & 0x30000) | ((int(w[i], 16) + d) & 0xFFFF))
else: w[i] = "%08x" % ((int(w[i], 16) + d) & 0xFFFFFFFF)
open(p, "w").write("\n".join(w) + "\n")
PY
}
cyc1() { python3 - "$N/b_$1/est.txt" <<'PY'
import re, sys
p = sys.argv[1]; s = open(p).read()
ms = list(re.finditer(r"^(\s*call\s+.*?\s+cycles\s+)(\d+)(\s+result\s+\S+\s+C\s+\S+\s+ok\s*)$", s, re.M)); m = ms[-1]
open(p, "w").write(s[:m.start(2)] + str(int(m.group(2)) + 1) + s[m.end(2):])
PY
}
one() {   # one ARM VARIANT BUILD P STOP LABEL
  local o=$N/o_$1_$6; rm -rf "$o"; local t0=$SECONDS
  local L; L=$(cd /tmp && DYN38_STOP=$5 TMPDIR=/tmp/bot/tmp/cf taskset -c 25,32 "$N/t_$1_$2/research/tools/ctl/dyn_ctl.sh" "$N/b_$3" "$o" "$4" 2> "$o.err" | tail -1)
  printf '%-4s %-24s judge=%-12s build=%-16s STOP=%s -> %s | flip: %s | P run %s | %d s\n' "$1" "$6" "$2" "$3" "$5" "$L" \
    "$(head -1 $o/ctl.txt | grep -oP 'flip: \K.*')" "$(grep "^run P=$4:" $o/ctl.txt | grep -oP 'VERDICT \S+.*?(?= \(row)' | head -1)" $((SECONDS - t0))
}
echo "## real_negs $(date -u +%FT%TZ); head dyn_ctl $(md5sum < $HS/dyn_ctl.sh | cut -c1-12) judge $(md5sum < $HS/judge38.py | cut -c1-12); new dyn_ctl $(md5sum < $NS/dyn_ctl.sh | cut -c1-12) judge $(md5sum < $NS/judge38.py | cut -c1-12)"
for A in head new; do
  for v in real firstarray prefix2 nocycles call0arrays; do mktree $A $v; done
  mkb ${A}_37 $B37 $A; mkb ${A}_37inA5 $B37 $A; bump ${A}_37inA5 in_0_inA_0.hex 5 1; bump ${A}_37inA5 exp_0_inA.hex 5 1
  mkb ${A}_37noexp $B37 $A; bump ${A}_37noexp in_0_inA_0.hex 5 1; bump ${A}_37noexp exp_0_inA.hex 5 1; rm -f $N/b_${A}_37noexp/mem/exp_0_outC.hex
  mkb ${A}_37inA35 $B37 $A; bump ${A}_37inA35 in_0_inA_0.hex 35 1; bump ${A}_37inA35 exp_0_inA.hex 35 1
  mkb ${A}_37cyc $B37 $A; cyc1 ${A}_37cyc
  mkb ${A}_61 $B61 $A; mkb ${A}_61e2 $B61 $A; bump ${A}_61e2 exp_2_a.hex 2 5
  echo "# arm $A: baselines (correct circuit, real judge): must be ok/ok"
  one $A real ${A}_37 $P37 0 base37
  one $A real ${A}_61 $P61 0 base61
  echo "# arm $A: wrong circuit, real judge (the wrong circuit is detectable: P must FAIL)"
  one $A real ${A}_37inA5 $P37 0 w_inA5
  one $A real ${A}_37inA35 $P37 0 w_inA35
  one $A real ${A}_37cyc $P37 0 w_cyc
  one $A real ${A}_61e2 $P61 0 w_tm12e2
  echo "# arm $A: the misses (wrong circuit + judge / vector-dir defect), DYN38_STOP=0"
  one $A firstarray ${A}_37inA5 $P37 0 a_firstarray
  one $A real ${A}_37noexp $P37 0 b_noexp
  one $A real ${A}_37noexp $P37 1 b_noexp_stop1
  one $A prefix2 ${A}_37inA35 $P37 0 c_prefix2
  one $A nocycles ${A}_37cyc $P37 0 d_nocycles
  one $A call0arrays ${A}_61e2 $P61 0 f_call0
  echo "# arm $A: the judge defects on the CORRECT circuit, DYN38_STOP=0 (the controls alone)"
  one $A firstarray ${A}_37 $P37 0 A_firstarray
  one $A prefix2 ${A}_37 $P37 0 C_prefix2
  one $A nocycles ${A}_37 $P37 0 D_nocycles
  one $A call0arrays ${A}_61 $P61 0 F_call0
done
