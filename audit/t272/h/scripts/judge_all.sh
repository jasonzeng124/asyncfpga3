#!/bin/bash
# judge_all.sh: hold_mine.py on every finished rebuild under runs/ (+ the A4 helper's row 670 build, read only);
# compare my worst exact / nfail with the farm's result.txt and my rebuild's fasm md5 with the farm's
H=/tmp/bot/t272/h; CL=/tmp/bot/t272/cl/results
declare -A FARM=( [f20d_563]=dynbuf_f20d/563 [f20d_593]=dynbuf_f20d/593 [f20c_312]=dynbuf_f20c/312 [f20a_1]=dynbuf_f20a/1
  [omb_101]=dynbuf_omb/101 [f20a_20]=dynbuf_f20a/20 [f22c_312]=dynbuf_f22c/312 [f22b_73]=dynbuf_f22b/73 [f22b_125]=dynbuf_f22b/125
  [f22b_101]=dynbuf_f22b/101 [f22b_91]=dynbuf_f22b/91 [f20d_619]=dynbuf_f20d/619 [f22d_670]=dynbuf_f22d/670 )
for tag in "${!FARM[@]}"; do
  if [ "$tag" = f22d_670 ]; then O=/tmp/bot/t272/a4/st/out; else O=$H/runs/$tag/out; fi
  [ -f "$O/result.txt" ] || continue
  B=$(ls -d $O/dyn38/*_s1 2>/dev/null | head -1); [ -n "$B" ] || continue
  F=$CL/${FARM[$tag]}/result.txt
  m=$(python3 -I $H/scripts/hold_mine.py "$B" "$O/crpr.json" "$H/out/pins/$tag.tsv" 2>&1)
  fm=$(grep -o 'fasm_md5=[^ ]*' $O/result.txt); ff=$(grep -o 'fasm_md5=[^ ]*' $F)
  echo "$tag farm=${FARM[$tag]} rebuild_${fm} farm_${ff} $( [ "$fm" = "$ff" ] && echo SAME_ROUTE || echo ROUTE_DIFFERS) farm:$(grep -o 'hold_exact_ps=[^ ]*' $F) $(grep -o 'hold_nfail_exact=[^ ]*' $F) $(grep -o 'hold_same_ps=[^ ]*' $F)"
  echo "   $m"
done
