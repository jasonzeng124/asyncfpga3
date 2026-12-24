#!/usr/bin/env bash
# drv14.sh -- m14's driver checks (standalone, npnr-m14's drivers runs/m14/npnr/xilinx/rulec), check 4:
#   refuse: rulec_round (the flow driver) on m14's tm_r1 reference round (runs/m14/ref/tm_r1) with SZ_R = research
#           ea5c9fd7c4c unpatched (runs/s11t/res, clean, read only: rc 3 naming npnr-m13), rw's tree (runs/rw/res, 203da2033c2
#           + v34.1c parts: its REV34 files are ea5c9fd7c4c's, so the same refusal), c2d4f478bc3 (runs/v341b/res: rc 3 naming
#           npnr-m12), c100d8aad5 (runs/m5c2/res1a: rc 3 naming npnr-m10) and the patched tree (runs/m14/res: rc 0);
#   pa:     the parallel-arc control (scratch/m12/pa_route.sh with m14's rulec_size): divmodu r2 (runs/dack/du_py, KEEP),
#           m13's xray SDF of it (runs/m13/ref/du_r2: xray_delay.py 9e772f05, the same file at runs/m14/res) and m13's du_r1
#           dips: the duplicated arc and hook P must refuse, plain rc 0 with the Python's verdict.tsv (runs/m13/ref/du_r2:
#           the rw tree, = ea5c9fd7c4c's rule files; divmodu has no backslash name, so = the patched tree's).
# Out runs/m14/drv/; log runs/m14/drv.log.  CPUs 4,5, nice 10.
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m14/drv; RC=$D/runs/m14/npnr/xilinx/rulec; L=$D/runs/m14/drv.log; mkdir -p $O
log() { echo "$(date -u +%T) $*" >> $L; }
. ~/.venvs/afpga/bin/activate; export PYTHONDONTWRITEBYTECODE=1 XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/m14
P=$D/runs/m14/ref/tm_r1; [ -s $P/status.txt ] || P=$D/runs/rw/ref/tm_r1; rd=$(awk 'NR==1{print $2}' $P/source.txt)
for t in ea5c:$D/runs/s11t/res rw:$D/runs/rw/res v341b:$D/runs/v341b/res m5c2:$D/runs/m5c2/res1a m14:$D/runs/m14/res; do
  n=${t%%:*}; R=${t#*:}; Z=$R/research/data/suite/board/tree/test_memory_10_s2_start.vh
  ST=$O/refuse/$n; rm -rf $ST; mkdir -p $ST/r1; ln -s $rd/routed.json $ST/r1/routed.json; ln -s $rd/arcs.tsv $ST/r1/arcs.tsv
  env SZ_R=$R SZ_START=$Z CA_BENCHCAP=1 CA_PAD_STALL_PS=10 PYTHONHASHSEED=1 nice -n 10 taskset -c 4,5 $RC/rulec_round --dir $ST/r1 --round 1 \
    --json $ST/r1/routed.json --xray $P/route/pnr/soak_xray.sdf > $ST/round.txt 2>&1; rc=$?
  echo "SZ_R=$(echo $R | sed "s#$D/##") ($(git -C $R rev-parse --short=11 HEAD), $(git -C $R status --porcelain -uno | wc -l) files changed) rc=$rc $(head -3 $ST/round.txt | tr '\n' ' ' | cut -c1-900)" | sed "s#$D/#~/dev2/proj/afpga-npnr/#g"
  find $ST -name '*.sdf' -delete
done > $O/refuse.txt
log "refuse (reference $P): $(cut -c1-80 $O/refuse.txt | tr '\n' ';')"
log "  ea5c9fd7c4c message names npnr-m13: $(grep -c 'is research ea5c9fd7c4c (v34.1c), whose rule tools.*npnr-m13 is the build for ea5c9fd7c4c' $O/refuse.txt) line(s); c2d4f478bc3 names npnr-m12: $(grep -c 'npnr-m12 is the build for c2d4f478bc3' $O/refuse.txt); c100d8aad5 names npnr-m10: $(grep -c 'npnr-m10 is the build for c100d8aad5' $O/refuse.txt)"
log "  c2d4f478bc3 / c100d8aad5 lines vs m13's refuse.txt (paths, stage times masked): $(diff <(grep -E 'v341b|m5c2' $D/runs/m13/drv/refuse.txt | sed -E -e 's#~/dev2/proj/afpga-npnr/runs/#runs/#g' -e 's/^SZ_R=runs\/([a-z0-9]+)[^ ]* /SZ_R=\1 /' -e 's/\([0-9a-f]{11}, [0-9]+ files changed\) //' -e 's/[0-9.]+ s (wall|cpu)//g' -e 's#runs/m1[34]/drv#runs/mX/drv#g' -e 's/203da2033c2 \+ v34\.1c part 1 \(rule W, rule code cc78d91194c6\)/PIN/g' -e 's/ea5c9fd7c4c \+ sdf_unescape_all \(rule W, rule code a95eb1adeb50\)/PIN/g') <(grep -E 'v341b|m5c2' $O/refuse.txt | sed -E -e 's#~/dev2/proj/afpga-npnr/runs/#runs/#g' -e 's/^SZ_R=runs\/([a-z0-9]+)[^ ]* /SZ_R=\1 /' -e 's/\([0-9a-f]{11}, [0-9]+ files changed\) //' -e 's/[0-9.]+ s (wall|cpu)//g' -e 's#runs/m1[34]/drv#runs/mX/drv#g' -e 's/203da2033c2 \+ v34\.1c part 1 \(rule W, rule code cc78d91194c6\)/PIN/g' -e 's/ea5c9fd7c4c \+ sdf_unescape_all \(rule W, rule code a95eb1adeb50\)/PIN/g') > $O/refuse.vs13 && echo SAME || echo "DIFFER ($(grep -c '^[<>]' $O/refuse.vs13) lines)")"
sed -e "s|O=\$D/runs/m12/pa|O=\$D/runs/m14/drv/pa|" -e "s|X=\$D/runs/m12/xray/du_r2.sdf; B=\$D/runs/m12/npnr/xilinx/rulec/rulec_size|X=\$D/runs/m13/ref/du_r2/route/pnr/soak_xray.sdf; B=\$D/runs/m14/npnr/xilinx/rulec/rulec_size|" \
    -e "s|PD=\"\"; \[ -s \$D/runs/dack/ref/du_r1/rule/dip.tsv \] && PD=\$D/runs/dack/ref/du_r1/rule/dip.tsv|PD=\"\"; [ -s \$D/runs/m13/ref/du_r1/rule/dip.tsv ] \&\& PD=\$D/runs/m13/ref/du_r1/rule/dip.tsv|" \
    -e "s|\[ -s \$X \] \|\| bash \$D/scratch/m12/xray12.sh du_r2|[ -s \$X ] \|\| { echo \"no \$X\"; exit 2; }|" $D/scratch/m12/pa_route.sh > $O/pa_route14.sh
grep -q 'runs/m14/drv/pa' $O/pa_route14.sh && grep -q 'runs/m14/npnr' $O/pa_route14.sh && grep -q 'runs/m13/ref/du_r1' $O/pa_route14.sh || log "pa: the sed did not apply"
bash $O/pa_route14.sh > $O/pa_route.txt 2>&1
while read -r l; do log "  pa: $(echo "$l" | cut -c1-400)"; done < $O/pa_route.txt
log "  pa vs m13's pa_route.txt: $(diff $D/runs/m13/drv/pa_route.txt $O/pa_route.txt > /dev/null && echo SAME || echo DIFFER)"
cmp -s $D/runs/m13/ref/du_r2/rule_slow/verdict.tsv $O/pa/plain/verdict.tsv && log "  pa plain: verdict.tsv SAME as the Python's (runs/m13/ref/du_r2)" || log "  pa plain: verdict.tsv DIFFER from the Python's"
log "#### drv done"; touch $D/runs/m14/drv.done
