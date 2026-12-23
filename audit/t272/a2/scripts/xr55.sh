#!/bin/bash
# xr55.sh: for each of the 55 BAD entries: copy (read-only source) to scratch, extract r/xray.sdf and the untrimmed route,
# remake xray.sdf with THIS tree's cells/gls/fid code, compare with comments stripped. One line per entry.
R=/tmp/bot/t272/a2/rs; W=/tmp/bot/t272/a2/work/xr55; C=/tmp/bot/t272/a2/rc55
export TC=$SHARED/research_tc/npnr_a18
one() { k=$1; d=$W/$k; mkdir -p $d
  cp $SHARED/rcache/$k.rc $C/ 2>/dev/null || { echo "$k NOCOPY"; return; }
  mt=$(stat -c %Y $SHARED/rcache/$k.rc); mtz=$(date -u -d @$mt +%FT%TZ)
  RCACHE_DIR=$C python3 $R/research/tools/rcache/rcache.py get $k "hw/=$d/hw/" "r/=$d/r/" > $d/get.txt 2>&1 || { echo "$k GETFAIL"; return; }
  K=$(echo $k | sed 's/^o_\(.*\)_s[0-9]*_[0-9a-f]\{8\}_.*/\1/'); D=${K}_bench_gen
  PYTHONPATH=$TC/openxc7-src/prjxray python3 $R/cells/gls/fid/xray_delay.py --routed $d/hw/${D}_routed.json --sdf $d/hw/$D.sdf --out $d/xray_head.sdf > $d/xray_head.log 2>&1 || { echo "$k XRAYFAIL"; return; }
  st=$(cat $d/r/xray_tool.txt); a=$(grep -c FAST_MAX $d/r/xray.sdf); b=$(grep -c FAST_MAX $d/xray_head.sdf)
  s1=$(sed 's|/\*[^*]*\*/||g; s/[ \t]*$//' $d/r/xray.sdf | sed 5d | md5sum | cut -c1-12)
  s2=$(sed 's|/\*[^*]*\*/||g; s/[ \t]*$//' $d/xray_head.sdf | sed 5d | md5sum | cut -c1-12)
  echo -e "$k\tentry_mtime=$mtz\tstamp=$st\tcached_xray_md5=$(md5sum < $d/r/xray.sdf | cut -c1-12)\tFAST_MAX_cached=$a\tFAST_MAX_head=$b\tnumeric_cached=$s1\tnumeric_head=$s2\t$([ $s1 = $s2 ] && echo SAME-NUMBERS || echo NUMBERS-DIFFER)"
  rm -rf $d/hw $d/r/xray.log $C/$k.rc
}
export -f one; export R W C
grep '^BAD' $R/research/data/speed/speed2/restamp_list.txt | awk '{print $2}' | xargs -P 2 -I{} bash -c 'one {}'
