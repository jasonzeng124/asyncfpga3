#!/usr/bin/env bash
# T239: board item 53d pre-run -- rebuild every v14_1a_r1 spec at research RC (t205/build.sh), then GLS at the measured
# band (t205/one.sh) on each kernel's GATE vectors as research/tools/suite/suite_one.sh's case block picks them.
set -u
RC=$1; A=/tmp/bot/repo/audit; R=/tmp/bot/wt-r239; SP=$R/research/data/suite/board/v14_1a_r1
ks=$(ls $SP/*.spec | xargs -n1 basename | sed 's/\.spec$//')
echo "$ks" | xargs -P 4 -I{} sh -c "bash $A/t205/build.sh v14a1r1_{} $RC $SP/{}.spec > /dev/null 2>&1"
for k in $ks; do grep -E '^sdf|^fasm|^ff' $A/t205/v14a1r1_$k.log | sed 's/untrimmed fasm [0-9a-f]*//' | tr '\n' ' ' | sed "s/^/$k: /"; echo; done > $A/t239/rebuilds.txt
vec() { case $1 in
  xorshift) echo research/data/eventgraph/gate/xor19.hex;; collatz) echo research/data/eventgraph/gate/col18.hex;;
  collatz64) echo research/data/eventgraph/gate/c6419.hex;; ipow) echo research/data/eventgraph/gate/ipow17.hex;;
  isprime) echo research/data/alltable/isp17.hex;; gcd) echo research/data/suite/vec/gcd8.hex;;
  *) if [ -f $R/kernels/$1/vec.hex ]; then echo kernels/$1/vec.hex; else echo research/data/suite/vec/$1.hex; fi;; esac; }
for k in $ks; do echo "$k $R/$(vec $k) $(vec $k)"; done > $A/t239/vecs.txt
cat $A/t239/vecs.txt | xargs -P 8 -L 1 sh -c "VECO=\$1 bash $A/t205/one.sh v14a1r1_\$0 \$0 meas band > /dev/null 2>&1"
echo DONE > $A/t239/driver.done
