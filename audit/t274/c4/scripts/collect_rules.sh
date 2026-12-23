#!/usr/bin/env bash
# collect_rules.sh -- auditor c4: per rule run, the out0 operator's rows (report / verify), the verdict and negative rows
cd /tmp/bot/t274/c4; mkdir -p out/rules
declare -A OP=([prime_s1]=umux3 [crc32buf_s1]=uxori4 [fold64_s2]=utrunci1)
for d in rules/*/; do n=$(basename $d)
  case $n in prime*) op=umux3;; crc32*) op=uxori4;; *f64*|fold64*) op=utrunci1;; esac
  for c in slow fast; do [ -f $d/ca_$c.rc ] || continue; r=$d/rule_$c; o=out/rules/${n}_$c.txt
    { echo "# $n corner $c: $(cat $d/ca_$c.rc); op $op"; echo "## report.txt rows of $op"; grep -h "udut\.$op[ .]" $r/report.txt | grep -E "joined|links  " | cut -c1-700
      echo "## verify.txt rows of $op"; grep -h "udut\.$op " $r/verify.txt
      echo "## negative_sized.tsv: $(($(grep -c . $r/negative_sized.tsv)-1)) row(s); rows naming $op or a clocked capture: $(grep -ciE "$op|clocked" $r/negative_sized.tsv)"
      head -8 $r/negative_sized.tsv; echo "## ca_$c.txt tail"; tail -5 $d/ca_$c.txt | cut -c1-300; } > $o
  done
done
ls -la out/rules
