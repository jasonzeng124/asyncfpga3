#!/usr/bin/env bash
# drv_m15b.sh -- m15b check e (scratch/m15pre/drv15.sh with its outputs in runs/m15b/drv, log runs/m15b/drv.log, and each
# output compared with m15pre's, masked). drv15.sh: m15pre check 4, the driver checks (standalone, npnr-m15's drivers runs/m15/npnr/xilinx/rulec, built with the
# combined tree's RULEC_TEST_TREE_TIGHTEN as the pre-builds are):
#   refuse: rulec_round (the flow driver) on a tm_r1 reference round (runs/m15/ref/tm_r1, else rw's) with SZ_R = research
#           ea5c9fd7c4c unpatched (runs/s11t/res: rc 3 naming npnr-m13), rw's tree (runs/rw/res: its REV34 files are
#           ea5c9fd7c4c's, the same refusal), c2d4f478bc3 (runs/v341b/res: npnr-m12), c100d8aad5 (runs/m5c2/res1a:
#           npnr-m10), m14's tree (runs/m14/res: npnr-m14, new in m15), polf's res2 (runs/polf/res2: polf, no un-escape: by
#           hash) and the combined tree (runs/m15/res: rc 0).  All read only.
#   pa:     the parallel-arc control (scratch/m12/pa_route.sh's, rewritten here for m15's rulec_size): divmodu r2
#           (runs/dack/du_py, KEEP), m13's xray SDF of it, m13's du_r1 dips: the duplicated arc and hook P must refuse with
#           the new words; plain rc 0 (polf / F' / elem_arc on), and plain with --no-polf --no-fprime --no-elem-arc must
#           give the step's verdict.tsv (m14's pa check, whose plain run equalled it).
# Out runs/m15b/drv/; log runs/m15b/drv.log.  CPUs (CPUS, default 6,7), nice 10.
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m15b/drv; RC=$D/runs/m15/npnr/xilinx/rulec; L=$D/runs/m15b/drv.log; C=${CPUS:-6,7}; mkdir -p $O
log() { echo "$(date -u +%T) $*" >> $L; }
. ~/.venvs/afpga/bin/activate; export PYTHONDONTWRITEBYTECODE=1 XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/m14
P=$D/runs/m15/ref/tm_r1; [ -s $P/status.txt ] || P=$D/runs/rw/ref/tm_r1; rd=$(awk 'NR==1{print $2}' $P/source.txt)
for t in ea5c:$D/runs/s11t/res rw:$D/runs/rw/res v341b:$D/runs/v341b/res m5c2:$D/runs/m5c2/res1a m14:$D/runs/m14/res polfres2:$D/runs/polf/res2 m15:$D/runs/m15/res; do
  n=${t%%:*}; R=${t#*:}; Z=$R/research/data/suite/board/tree/test_memory_10_s2_start.vh
  ST=$O/refuse/$n; rm -rf $ST; mkdir -p $ST/r1; ln -s $rd/routed.json $ST/r1/routed.json; ln -s $rd/arcs.tsv $ST/r1/arcs.tsv
  env SZ_R=$R SZ_START=$Z CA_BENCHCAP=1 CA_PAD_STALL_PS=10 PYTHONHASHSEED=1 nice -n 10 taskset -c $C $RC/rulec_round --dir $ST/r1 --round 1 \
    --json $ST/r1/routed.json --xray $P/route/pnr/soak_xray.sdf > $ST/round.txt 2>&1; rc=$?
  echo "SZ_R=$(echo $R | sed "s#$D/##") ($(git -C $R rev-parse --short=11 HEAD), $(git -C $R status --porcelain -uno | wc -l) files changed) rc=$rc $(head -3 $ST/round.txt | tr '\n' ' ' | cut -c1-900)" | sed "s#$D/#~/dev2/proj/afpga-npnr/#g"
  find $ST -name '*.sdf' -delete
done > $O/refuse.txt
log "refuse (reference $(echo $P | sed "s#$D/##")): $(cut -c1-70 $O/refuse.txt | tr '\n' ';')"
log "  ea5c9fd7c4c names npnr-m13: $(grep -c 'is research ea5c9fd7c4c (v34.1c), whose rule tools.*npnr-m13 is the build for ea5c9fd7c4c' $O/refuse.txt) line(s) (ea5c, rw); c2d4f478bc3 names npnr-m12: $(grep -c 'npnr-m12 is the build for c2d4f478bc3' $O/refuse.txt); c100d8aad5 names npnr-m10: $(grep -c 'npnr-m10 is the build for c100d8aad5' $O/refuse.txt); m14's tree names npnr-m14: $(grep -c 'is research ea5c9fd7c4c + sdf_unescape_all (v34.1c + the un-escape), whose rule F.*npnr-m14 is the build for ea5c9fd7c4c + sdf_unescape_all' $O/refuse.txt)"
log "  rc per tree: $(sed -E 's/^SZ_R=([^ ]*) .* rc=([0-9]+) .*/\1:\2/' $O/refuse.txt | tr '\n' ' ')"
mask() { sed -E -e 's#~/dev2/proj/afpga-npnr/runs/#runs/#g' -e 's/^SZ_R=runs\/([a-z0-9]+)[^ ]* /SZ_R=\1 /' -e 's/\([0-9a-f]{11}, [0-9]+ files changed\) //' -e 's/[0-9.]+ s (wall|cpu)//g' -e 's#runs/m1[45]b?/drv#runs/mX/drv#g' \
  -e 's/ea5c9fd7c4c \+ sdf_unescape_all \(rule W, rule code a95eb1adeb50\)/PIN/g' -e 's/a TEST tree: ea5c9fd7c4c \+ sdf_unescape_all with tighten.py \/ corner_audit.py named at build time \(RULEC_TEST_TREE_\*; npnr-m15 pre-build\)/PIN/g' "$1"; }
log "  ea5c / rw / v341b / m5c2 lines vs m14's refuse.txt (paths, times, pin masked): $(diff <(mask $D/runs/m14/drv/refuse.txt | grep -E '^SZ_R=(s11t|rw|v341b|m5c2) ') <(mask $O/refuse.txt | grep -E '^SZ_R=(s11t|rw|v341b|m5c2) ') > $O/refuse.vs14 && echo SAME || echo "DIFFER ($(grep -c '^[<>]' $O/refuse.vs14) lines)")"
# the parallel-arc control
PA=$O/pa; mkdir -p $PA; prd=$D/runs/dack/du_py/lane/sizer/bq_divmodu_1/r2
X=$D/runs/m13/ref/du_r2/route/pnr/soak_xray.sdf; B=$RC/rulec_size; JP='bridge_i.udut.udivui0.uhold$LUT5/A4'
PD=""; [ -s $D/runs/m13/ref/du_r1/rule/dip.tsv ] && PD=$D/runs/m13/ref/du_r1/rule/dip.tsv
python3 - "$X" "$PA/du_r2_dup.sdf" "$JP" > $PA/dup.txt <<'PY'
import re, sys
src, dst, jp = sys.argv[1:4]
un = lambda s: re.sub(r"\\(.)", r"\1", s)
n = 0
with open(src) as f, open(dst, "w") as g:
    for ln in f:
        g.write(ln)
        m = re.match(r"\s*\(INTERCONNECT (\S+) (\S+) ", ln)
        if m and un(m.group(2)) == jp:
            g.write(ln); n += 1
            print("duplicated: " + ln.strip())
print("INTERCONNECT lines into %s duplicated: %d" % (jp, n))
PY
run() { # TAG SDF EXTRA_ARGS [VAR=VAL]
  local t=$1 x=$2 xa=$3; shift 3; rm -rf $PA/$t; mkdir -p $PA/$t
  env "$@" nice -n 10 taskset -c $C $B --signoff slow --xray $x --json $prd/routed.json --sizes $prd/ca/seed1/pnr/sizes.vh \
    --out $PA/$t --netsplit $prd/ca/rule_slow/netsplit.json --py-round --line-order cpython --set-order cpython --route $prd/ca/seed1 \
    --prefix bridge_i.udut. --pad-stall 10 ${PD:+--dip $PD} $xa > $PA/$t.err 2>&1; local rc=$?
  echo "$t: rc=$rc; $(grep -m1 -E 'parallel arc|rulec_size:' $PA/$t.err | cut -c1-500); verdict.tsv $( [ -s $PA/$t/verdict.tsv ] && echo written || echo 'not written')"
}
{ cat $PA/dup.txt
  run dup $PA/du_r2_dup.sdf ""
  run hookP $X "" RULEC_NEG_ACKCUT=P
  run plain $X ""
  run plain_m14 $X "--no-polf --no-fprime --no-elem-arc"
  cmp -s $prd/ca/rule_slow/verdict.tsv $PA/plain_m14/verdict.tsv && echo "plain_m14 (--no-polf --no-fprime --no-elem-arc): verdict.tsv SAME as the step's" || echo "plain_m14: verdict.tsv DIFFER from the step's"
  cmp -s $prd/ca/rule_slow/verdict.tsv $PA/plain/verdict.tsv && echo "plain (polf on): verdict.tsv SAME as the step's" || echo "plain (polf on): verdict.tsv DIFFER from the step's ($(diff $prd/ca/rule_slow/verdict.tsv $PA/plain/verdict.tsv | grep -c '^[<>]') lines)"
} > $O/pa_route.txt 2>&1
rm -f $PA/du_r2_dup.sdf; find $PA -name 'signoff_m*.sdf' -delete
while read -r l; do log "  pa: $(echo "$l" | cut -c1-420)"; done < $O/pa_route.txt
log "  old words 'npnr-m12 and npnr-m13 do not match it' in pa output: $(grep -c 'npnr-m12 and npnr-m13' $O/pa_route.txt); new words 'this port does not match it': $(grep -c 'this port does not match it' $O/pa_route.txt); m12's literal 'parallel arc(s) into the joined pin': $(grep -c 'parallel arc(s) into the joined pin' $O/pa_route.txt)"
# m15b: every output against m15pre's (runs/m15/drv), masked as above (+ m15b's own folder)
log "  m15b: refuse.txt vs m15pre's (masked): $(diff <(mask $D/runs/m15/drv/refuse.txt) <(mask $O/refuse.txt) > $O/refuse.vs15 && echo SAME || echo "DIFFER ($(grep -c '^[<>]' $O/refuse.vs15) lines)")"
log "  m15b: pa_route.txt vs m15pre's (masked): $(diff <(mask $D/runs/m15/drv/pa_route.txt | sed 's#runs/m15b\?/#runs/mX/#g') <(mask $O/pa_route.txt | sed 's#runs/m15b\?/#runs/mX/#g') > $O/pa.vs15 && echo SAME || echo "DIFFER ($(grep -c '^[<>]' $O/pa.vs15) lines)")"
log "#### drv done"; touch $D/runs/m15b/drv.done
