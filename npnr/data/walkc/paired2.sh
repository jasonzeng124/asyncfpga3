#!/usr/bin/env bash
# paired2.sh BASE_CHECKOUT NEW_CHECKOUT [P]: every (route, band) run by both checkouts side by side (the job list
# interleaves them, so each pair starts together and sees the same load); out/qbase, out/qnew; then cmpout + a table
B=$(cd "$1" && pwd); N=$(cd "$2" && pwd); P=${3:-4}; cd ~/dev2/proj/afpga-npnr/scratch/prof
RS="gcd_s1_sz bs1_sz1 binary_search_s2_sz binary_search_s3_sz binary_search_s4_sz collatz_s1_szm fir_s1_sz horner_s1_szm memsum_s1_sz test_stdint_s1_sz xorshift_s1_szm"
rm -rf out/qbase out/qnew
for r in $RS; do for c in 0.31 0.20; do echo "$B qbase $r $c"; echo "$N qnew $r $c"; done; done |
  xargs -P "$P" -L 1 sh -c 'CA_R="$0" nice -n 10 ./ca2.sh in/"$2" out/"$1"/"$2" "$3" > /dev/null'
for r in $RS; do ./cmpout.sh out/qbase/$r out/qnew/$r; done
for r in $RS; do for c in 0.20 0.31; do
  printf "%-22s %s base %7.1f new %7.1f  ratio %.2f\n" $r $c $(awk '{print $3}' out/qbase/$r/time_$c) $(awk '{print $3}' out/qnew/$r/time_$c) \
    $(echo "$(awk '{print $3}' out/qnew/$r/time_$c) / $(awk '{print $3}' out/qbase/$r/time_$c)" | bc -l)
done; done
echo PAIRED DONE
