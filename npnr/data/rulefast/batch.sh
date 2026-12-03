#!/usr/bin/env bash
# batch.sh TAG RULE_CHECKOUT [P]: the rule at both bands on the 11 routes' last rounds (inputs in in/NAME, made once),
# outputs in out/TAG/NAME; P jobs at a time (default 7)
TAG=$1; export CA_R=$(cd "$2" && pwd); P=${3:-7}; cd ~/dev2/proj/afpga-npnr/scratch/prof
RS="bs1_sz1 binary_search_s2_sz binary_search_s3_sz binary_search_s4_sz collatz_s1_szm fir_s1_sz gcd_s1_sz horner_s1_szm memsum_s1_sz test_stdint_s1_sz xorshift_s1_szm"
for r in $RS; do
  [ -f in/$r/xray.sdf ] && continue
  l=$(ls -d ../../runs/sz/sizer_$r/r[0-9]* | sort -t r -k3 -n | tail -1)
  echo "$r $l"
done | xargs -P "$P" -L 1 sh -c 'nice -n 10 ./prep.sh "$1" in/"$0" && echo "prep $0 ok"'
# gcd first (the long pole)
for c in 0.31 0.20; do echo "gcd_s1_sz $c"; done > ${TMPDIR:-/tmp}/jobs_$TAG.$$
for r in $RS; do [ $r = gcd_s1_sz ] && continue; for c in 0.20 0.31; do echo "$r $c"; done; done >> ${TMPDIR:-/tmp}/jobs_$TAG.$$
xargs -P "$P" -L 1 sh -c 'nice -n 10 ./ca2.sh in/"$0" out/'"$TAG"'/"$0" "$1"' < ${TMPDIR:-/tmp}/jobs_$TAG.$$
rm -f ${TMPDIR:-/tmp}/jobs_$TAG.$$
echo "BATCH $TAG DONE"
