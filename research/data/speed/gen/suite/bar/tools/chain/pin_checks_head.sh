#!/bin/bash
# pin_checks.sh -- repin's pin_checks.txt re-run on the RE-CUT chain's trees (no commits exist for them, so pin38_commit is
# not run; pin38_ok / pin38_gen take any tree-ish: git rev-parse T:path). Each stage's own pin38.sh (exported from that tree
# to a temp file) against: 8acc13adfc (the old pin), d8b4c087c4 (HEAD, pre-switch), N2 (switch+repin), N5 (+gen_vcd,
# gen_annot, gen_annot_repin), N6 (+earlystop). Negatives: one pin value off -> N6 must be REFUSED.
cd /tmp/bot/tmp/genbar/wt || exit 1
N2=06003740a62d89e0df2256aa548478a1e9818e60; N5=9891bb312c4bebd471589c4a4b599715e830d2dc; N6=b62e264d7ea03912c75c4a82a1894b922d6656dd
T=/tmp/bot/tmp/genbar/pin; mkdir -p $T
echo "pin38 checks on the re-cut chain applied at HEAD d8b4c087c4 (helper genbar) ($(date -u +%FT%TZ))"
for st in N2:$N2 N5:$N5 N6:$N6; do
  n=${st%%:*}; t=${st#*:}; git show $t:research/tools/dyn38c/pin38.sh > $T/pin38_$n.sh
  (
    . $T/pin38_$n.sh
    echo "pin38.sh of $n: DYN38 $PIN38_DYN38 GLS $PIN38_GLS GEN $PIN38_GEN NEXTPNR $PIN38_NEXTPNR TAG $PIN38_TAG"
    for c in 8acc13adfc d8b4c087c4 $N2 $N5 $N6; do
      pin38_ok $c && r=ok || r=REFUSED
      echo "  pin38_ok $c: $r (dyn38 $(git rev-parse $c:research/tools/dyn38 | cut -c1-10) gls $(git rev-parse $c:cells/gls | cut -c1-10) gen $(pin38_gen $c))"
    done
  )
done
(
  . $T/pin38_N6.sh
  last=${PIN38_GEN: -1}; PIN38_GEN=${PIN38_GEN%?}$(printf %x $(( (0x$last + 1) % 16 )))
  pin38_ok $N6 && echo "negative: PIN38_GEN off by one hex digit ($PIN38_GEN): ok (BAD)" || echo "negative: PIN38_GEN off by one hex digit ($PIN38_GEN) -> pin38_ok N6 REFUSED"
)
(
  . $T/pin38_N6.sh
  PIN38_GLS=$(git rev-parse 8acc13adfc:cells/gls)
  pin38_ok $N6 && echo "negative: PIN38_GLS = 8acc13adfc's: ok (BAD)" || echo "negative: PIN38_GLS = 8acc13adfc's cells/gls -> pin38_ok N6 REFUSED"
)
(
  . $T/pin38_N6.sh
  PIN38_DYN38=$(git rev-parse $N5:research/tools/dyn38)
  pin38_ok $N6 && echo "negative: PIN38_DYN38 = N5's: ok (BAD)" || echo "negative: PIN38_DYN38 = N5's (before earlystop) -> pin38_ok N6 REFUSED"
)
