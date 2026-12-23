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
mxhi) B=$R/ompb37/dyn38/matrix_s1; P=$2
  echo "## matrix: the CIRCUIT's outC wrong in bits 31:16 only: fill loads inA[1] = 0x10004 (slice-1 word 1 of in_0_inA_1.hex 0 -> 1), expectations unchanged; outC[0][j] += 0x10000*inB[1][j] (low 16 bits unchanged); $(date -u +%FT%TZ)"
  mkb hi $B; python3 -c 'import sys; f=sys.argv[1]; w=open(f).read().split(); assert int(w[1],16)&0xFFFF==0; w[1]="%05x"%(int(w[1],16)|1); open(f,"w").write("\n".join(w)+"\n")' $R/b_hi/mem/in_0_inA_1.hex
  one mx_w_hi real $R/b_hi 0 $P
  one mx_n_lo16_hi_stop0 lo16 $R/b_hi 0 $P
  one mx_n_lo16_hi_stop1 lo16 $R/b_hi 1 $P;;
esac
