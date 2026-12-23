#!/usr/bin/env bash
# real_negs_rr.sh -- T273 rr NEGs on REAL GLS (gensim, the kept builds of my own re-runs of dynbuf_ompb 37 / 17 at research HEAD
# 3b2977bb53 + dynsta patches, no git): tree t_VARIANT (mktree_real.sh), build b_NAME = the kept build with mem/ and vec.exp copied
# and edited (everything else symlinked). One line per case.
R=/tmp/bot/t273/rr/real; cd $R
mkb() { local n=$1 src=$2 b=$R/b_$1; rm -rf $b; mkdir -p $b; for e in $src/*; do case $(basename $e) in mem|vec.exp) cp -a $e $b/;; *) ln -s $e $b/;; esac; done; }
one() { local tag=$1 t=$2 b=$3 stop=$4 P=$5 o=$R/o_$1; rm -rf $o
  local line=$(DYN38_STOP=$stop $R/t_$t/research/tools/ctl/dyn_ctl.sh $b $o $P 2> $o.err | tail -1)
  printf '%-22s judge=%-10s build=%-14s STOP=%s -> %s | flip: %s | P run %s | P/2 %s\n' "$tag" "$t" "$(basename $b)" "$stop" "$line" \
    "$(head -1 $o/ctl.txt | grep -oP 'flip: \K.*')" "$(grep "^run P=$P:" $o/ctl.txt | grep -oP 'VERDICT \S+( GENSIM-FAILED)?|right=\d+' | tr '\n' ' ')" \
    "$(grep "^run P=$((P / 2 / 10 * 10)):" $o/ctl.txt | grep -oP 'VERDICT \S+|hang=\d+' | tr '\n' ' ')"; }
case "$1" in
mxa3) B=$R/ompb37/dyn38/matrix_s1; P=$2
  echo "## A3-1's real-GLS misses (realneg/HOW.txt designs) re-run with HEAD's tools, matrix ompb 37, STOP=0; $(date -u +%FT%TZ)"
  mkb inA5 $B; python3 - $R/b_inA5/mem <<'PY'
import sys
d = sys.argv[1]
for f, k in (("in_0_inA_0.hex", 5), ("exp_0_inA.hex", 5)):
    w = open(d + "/" + f).read().split(); w[k] = ("%05x" if f.startswith("in_") else "%08x") % (int(w[k], 16) + 1); open(d + "/" + f, "w").write("\n".join(w) + "\n")
PY
  mkb inA35 $B; python3 - $R/b_inA35/mem <<'PY'
import sys
d = sys.argv[1]
for f in ("in_0_inA_0.hex", "exp_0_inA.hex"):
    w = open(d + "/" + f).read().split(); w[35] = ("%05x" if f.startswith("in_") else "%08x") % (int(w[35], 16) + 1); open(d + "/" + f, "w").write("\n".join(w) + "\n")
PY
  mkb cyc $B; rm $R/b_cyc/est.txt; python3 - $B/est.txt $R/b_cyc/est.txt <<'PY'
import re, sys
t = open(sys.argv[1]).read()
t2 = re.sub(r"^(\s*call\s+.*?\s+cycles\s+)(\d+)", lambda m: m.group(1) + str(int(m.group(2)) + 1), t, flags=re.M)
assert t2 != t; open(sys.argv[2], "w").write(t2)
PY
  mkb noexp $B; rm $R/b_noexp/mem/exp_0_outC.hex
  one a3_w_inA5 real $R/b_inA5 0 $P
  one a3_a_firstarray firstarray $R/b_inA5 0 $P
  one a3_c_prefix2 prefix2 $R/b_inA35 0 $P
  one a3_d_nocycles nocycles $R/b_cyc 0 $P
  one a3_b_noexp real $R/b_noexp 0 $P;;
esac
