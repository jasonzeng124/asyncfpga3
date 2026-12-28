#!/usr/bin/env bash
# collect.sh [NAMES...] -- the results table: route x arm x corner -> verdict, hold_fallback, RAMB18 events, annotate,
# stage monitor least clmin / holdmin / late / open (link + pipe stages), CAP (load capture latch) least min / clmin /
# holdmin / late, kernel window; per route the md5s, kernel elements and RAM lines
S=/tmp/bot/tmp/sof/res
NAMES=${*:-h_lfsrfind_1 p_lfsrfind_1 h_collatz_1 p_collatz_1 h_mul_example_1 p_mul_example_1 h_gather_4 p_gather_4}
for n in $NAMES; do
  d=$S/$n; [ -d $d ] || { echo "== $n: no result dir"; continue; }
  echo "== $n | $(head -1 $d/md5.txt | cut -d' ' -f2-) | $(grep '^kernel elements' $d/md5.txt) | sizer: $(tail -1 $d/sizer_summary.txt 2>/dev/null | cut -d' ' -f1-4,15-16) | build $(head -1 $d/build_time.txt 2>/dev/null)"
  r=$(grep -E "_UMEM[0-9]+_(UCO|USETUP) " $d/sizes.vh 2>/dev/null | awk "{print \$2, \$3}" | sed "s/BD_SZ_BRIDGE_I_UDUT_//; s/_UPORT//" | tr "\n" " "); [ -n "$r" ] && echo "   RAM lines (port A): $r"
  for c in min worst max; do
    g=$d/$c/gate_$c.txt; [ -f $g ] || { echo "   $c: NOT RUN"; continue; }
    v=$(tail -1 $g)
    hf=$(echo "$v" | grep -q hold_fallback && echo HOLD_FALLBACK || echo no-hf)
    rb=$(echo "$v" | grep -o 'RAMB18 timing events [0-9]*' || echo "RAMB18 0")
    an=$(echo "$v" | grep -o 'annotate [A-Z]* sdf-warn/err [0-9]*' || echo "annotate NOT-RUN")
    st=$(grep ' latch: ' $d/$c/sum_$c.txt 2>/dev/null | sed 's/^[a-z]* latch: //; s/; latest late/ | latest late/')
    lt=$(grep ' stages: ' $d/$c/sum_$c.txt 2>/dev/null | grep -o 'late>0 on [0-9]*\|open>0 on [0-9]*\|least min [^ ]* at [^ ]*' | tr '\n' ' ')
    cap=$(sed 's/^[a-z]* cap: //' $d/$c/cap_$c.txt 2>/dev/null)
    kw=$(grep -o 'kwin_call_sum_ps=[0-9]*' $d/$c/env/$c/kwin.txt 2>/dev/null)
    sim=$(cut -c1-24 $d/$c/env/$c.simstamp.txt 2>/dev/null)
    echo "   $c: $(echo "$v" | cut -d'|' -f1 | sed 's/ VERDICT: / bits /') | $hf | $rb | $an | $kw | $sim"
    echo "      stages: $lt| $st"
    [ -n "$cap" ] && echo "      CAP: $cap"
  done
done
exit 0
