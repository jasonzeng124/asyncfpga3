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
mx) B=$R/ompb37/dyn38/matrix_s1; P=$2
  echo "## matrix x4 front_val_u4 s1 (ompb 37), P=$P; $(date -u +%FT%TZ)"
  mkb hb $B; python3 - $R/b_hb/mem/exp_0_outC.hex <<'PY'
import sys; f = sys.argv[1]; w = open(f).read().split(); w[100] = "%08x" % (int(w[100], 16) ^ 0x10000); open(f, "w").write("\n".join(w) + "\n")
PY
  one mx_base real $B 0 $P
  one mx_lo16_base lo16 $B 0 $P
  one mx_w_hb real $R/b_hb 0 $P
  one mx_n_lo16_hb_stop0 lo16 $R/b_hb 0 $P
  one mx_n_lo16_hb_stop1 lo16 $R/b_hb 1 $P;;
fill) B=$R/ompb17/dyn38/fill_s1; P=$2
  echo "## fill x2 front_v22 s1 (ompb 17), P=$P; $(date -u +%FT%TZ)"
  mkb r0 $B; python3 -c 'import sys; f=sys.argv[1]; w=open(f).read().split(); w[0]="%08x"%(int(w[0],16)^1); open(f,"w").write("\n".join(w)+"\n")' $R/b_r0/vec.exp
  mkb r16 $B; python3 -c 'import sys; f=sys.argv[1]; w=open(f).read().split(); w[1]="%08x"%(int(w[1],16)^0x10000); open(f,"w").write("\n".join(w)+"\n")' $R/b_r16/vec.exp
  one fill_base real $B 0 $P
  one fill_w_r0 real $R/b_r0 0 $P
  one fill_n_skip0_stop0 skipcall0 $R/b_r0 0 $P
  one fill_n_skip0_stop1 skipcall0 $R/b_r0 1 $P
  one fill_w_r16 real $R/b_r16 0 $P
  one fill_n_res16_stop0 res16 $R/b_r16 0 $P
  one fill_n_res16_stop1 res16 $R/b_r16 1 $P;;
esac
