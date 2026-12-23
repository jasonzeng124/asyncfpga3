#!/bin/bash
# mkdb.sh OUT MODE -- symlink overlay of prjxray-db zynq7 with patched delay tuples (auditor sensitivity only)
#   MODE brkh : BRKH_INT L1 pips [0.202,0.105,0.231,0.312] -> FAST_MIN/FAST_MAX swapped [0.105,0.202,...]
#   MODE hrow : CLK_HROW_CK_HCLK_OUT_* ->> BUFHCLK_* [0,0.190,0,0] -> [0,0,0,0]
#   MODE both : both
O=$1; M=$2; S=/home/afpga/dev2/lib/xray/prjxray-db/zynq7
rm -rf $O; mkdir -p $O
for f in $S/*; do ln -s $f $O/$(basename $f); done
if [ $M = brkh ] || [ $M = both ]; then rm $O/tile_type_BRKH_INT.json
  python3 -I -c "
import json,sys
t=json.load(open(sys.argv[1]))
n=0
for k,p in t['pips'].items():
    for dn in ('src_to_dst','dst_to_src'):
        s=p.get(dn) or {}
        d=s.get('delay')
        if d and float(d[1])<float(d[0]): s['delay']=[d[1],d[0],d[2],d[3]]; n+=1
json.dump(t,open(sys.argv[2],'w'),indent=4)
print('brkh patched',n)" $S/tile_type_BRKH_INT.json $O/tile_type_BRKH_INT.json; fi
if [ $M = hrow ] || [ $M = both ]; then for t in CLK_HROW_BOT_R CLK_HROW_TOP_R; do rm $O/tile_type_$t.json
  python3 -I -c "
import json,sys
t=json.load(open(sys.argv[1]))
n=0
for k,p in t['pips'].items():
    for dn in ('src_to_dst','dst_to_src'):
        s=p.get(dn) or {}
        if s.get('delay')==['0.000','0.190','0.000','0.000']: s['delay']=['0.000','0.000','0.000','0.000']; n+=1
json.dump(t,open(sys.argv[2],'w'),indent=4)
print('hrow patched',n)" $S/tile_type_$t.json $O/tile_type_$t.json; done; fi
diff <(python3 -I -c "import json;print(json.load(open('$S/tile_type_BRKH_INT.json'))['pips']['BRKH_INT.BRKH_INT_NL1BEG0->>BRKH_INT_NL1BEG0_SLOW']['src_to_dst'])") <(python3 -I -c "import json;print(json.load(open('$O/tile_type_BRKH_INT.json'))['pips']['BRKH_INT.BRKH_INT_NL1BEG0->>BRKH_INT_NL1BEG0_SLOW']['src_to_dst'])")
