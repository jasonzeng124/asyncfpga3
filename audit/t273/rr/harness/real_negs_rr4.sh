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
fill2) B=$R/ompb17/dyn38/fill_s1; P=$2; SALT=${3:-salt1}
  echo "## fill (ompb 17) re-run with mem/zz_rid_salt.txt ($SALT): changes sweep38's run ID so the 1-in-20 vvp shadow is not drawn at P. The first fill set drew it, and vvp's log names the original build's host/ path while gensim's names b_X/host (my symlinked build), so the shadow said DIFFERS(log_line_1) and the row became vvp's, unstopped. That is a harness artifact. $(date -u +%FT%TZ)"
  for x in r0 r16; do mkb s$x $B; echo "$SALT" > $R/b_s$x/mem/zz_rid_salt.txt; done
  python3 -c 'import sys; f=sys.argv[1]; w=open(f).read().split(); w[0]="%08x"%(int(w[0],16)^1); open(f,"w").write("\n".join(w)+"\n")' $R/b_sr0/vec.exp
  python3 -c 'import sys; f=sys.argv[1]; w=open(f).read().split(); w[1]="%08x"%(int(w[1],16)^0x10000); open(f,"w").write("\n".join(w)+"\n")' $R/b_sr16/vec.exp
  for c in "fill2_w_r0 real sr0 0" "fill2_n_skip0_stop0 skipcall0 sr0 0" "fill2_n_skip0_stop1 skipcall0 sr0 1" "fill2_w_r16 real sr16 0" "fill2_n_res16_stop0 res16 sr16 0" "fill2_n_res16_stop1 res16 sr16 1"; do
    set -- $c; one $1 $2 $R/b_$3 $4 $P; echo "   stamps: $(tr '\n' ' ' < $R/o_$1/ctl_stamps.tsv | grep -oP 'p\d+_m0\tsim=\S+ shadow=\S+' | tr '\t\n' '  ')"; done;;
esac
