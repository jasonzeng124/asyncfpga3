#!/bin/bash
# compare_e2e.sh -- the end-to-end v32 A/B (fibcall s3, set v, x2): OLD (0d67f4aebb, npnr_a21 = image fasm, textX) vs NEW
# (patched, npnr_a21f = fasm antlr).  Prints the result lines, the shipped route's FASM md5 and .bit payload, every
# route's FASM/SDF md5, auto_size's logs side by side, the bitstream phase, bits made.
E=/tmp/bot/tmp/fasm_tmp/e2e; D=fibcall_bench_gen
pay() { python3 -c 'import sys,hashlib; b=open(sys.argv[1],"rb").read(); i=b.find(bytes.fromhex("aa995566")); print(hashlib.md5(b[i:]).hexdigest()[:16] if i >= 0 else "NOSYNC")' "$1"; }
for a in old new; do
  echo "== $a: $(head -1 $E/$a/info.txt | cut -d' ' -f2-4) / $(tail -1 $E/$a/info.txt)"
  echo "  result: $(cat $E/$a/out/result.txt 2>/dev/null)"
  echo "  auto result: $(tail -1 $E/$a/runs/auto/su_fibcall_3/result.txt 2>/dev/null)"
  echo "  TOTAL (user sys wall maxrss): $(cut -d' ' -f2- $E/$a/total.time | tail -1)"
  awk '/^bitstream|^total|^checks/ {printf "  phase %-10s wall %5s s  cpu %5s s\n", $1, $2, $4}' $E/$a/out/phases.txt
  for h in $E/$a/runs/hw/su_fibcall_3_*; do
    [ -f $h/$D.fasm ] || continue
    printf '  %-16s fasm %s  sdf %s  bit-payload %s  bits/ %s\n' "$(basename $h)" "$(md5sum < $h/$D.fasm | cut -c1-12)" \
      "$(md5sum < $h/$D.sdf 2>/dev/null | cut -c1-12)" "$([ -f $h/$D.bit ] && pay $h/$D.bit || echo none)" "$(ls $h/bits 2>/dev/null | wc -l)"
  done
done
echo "== auto_size log.txt, OLD vs NEW, the date/head line removed"
diff <(tail -n +2 $E/old/runs/auto/su_fibcall_3/log.txt) <(tail -n +2 $E/new/runs/auto/su_fibcall_3/log.txt) && echo "  identical"
echo "== suite result.txt / draws.txt"
for f in result.txt draws.txt exp.txt; do cmp -s $E/old/runs/suite/fibcall_3/$f $E/new/runs/suite/fibcall_3/$f && echo "  $f identical" || echo "  $f DIFFERS"; done
echo "== OLD bitstreams made: lane2 builds (build_bench.sh 'bitstream ->' lines) + trim-step mkbits (auto log 'chain(s) moved' / 're-applied' / 'kept')"
grep -h "^== bitstream\|bitstream ->\|bytes" $E/old/runs/auto/su_fibcall_3/it_*.log 2>/dev/null | wc -l
