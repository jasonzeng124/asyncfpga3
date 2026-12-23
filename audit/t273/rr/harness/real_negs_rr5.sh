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
tm12) B=$R/ompb61/dyn38/test_memory_12_s1; P=$2
  echo "## A3 (f) on real GLS with HEAD's tools: test_memory_12 x2 front_val s1 (ompb 61, my re-run), call 2's expected a[2] 2 -> 7 (A3 realneg b_tm12_e2), STOP=0; $(date -u +%FT%TZ)"
  mkb tm12e2 $B; echo salt-tm12 > $R/b_tm12e2/mem/zz_rid_salt.txt
  python3 -c 'import sys; f=sys.argv[1]; w=open(f).read().split(); assert int(w[2],16)==2; w[2]="%08x"%7; open(f,"w").write("\n".join(w)+"\n")' $R/b_tm12e2/mem/exp_2_a.hex
  one tm12_base real $B 0 $P
  one tm12_w_e2 real $R/b_tm12e2 0 $P
  one tm12_f_call0 call0arrays $R/b_tm12e2 0 $P
  one tm12_F_call0_correct call0arrays $B 0 $P;;
esac
