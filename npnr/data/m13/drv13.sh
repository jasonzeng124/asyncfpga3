#!/usr/bin/env bash
# drv13.sh -- m13's driver checks (standalone, npnr-m13's drivers runs/m13/npnr/xilinx/rulec): 
#   refuse: check 5's refusal by name, rulec_round (the flow driver) on rw's tm_r1 reference round with SZ_R = research
#           c2d4f478bc3 (runs/v341b/res: rc 3, the message names npnr-m12), c100d8aad5 (runs/m5c2/res1a: rc 3) and the
#           patched tree (runs/rw/res: rc 0), as rw's runs/rw/refuse.txt;
#   pa:     the parallel-arc control on divmodu r2 (scratch/m12/pa_route.sh with m13's driver, the xray SDF of refdu13.sh's
#           du_r2 at the patched tree): the duplicated arc and hook P refuse, plain rc 0;
#   synth:  scratch/m12/parallel_synth.py on m13's ackcut_cli, against m12's pa_synth_final.txt;
#   ackt:   research's ackcut tests (scratch/dack/ackcut_tests.py, ixd12_tests.py) on m13's ackcut_cli at c2d4f478bc3,
#           against dack's t2.txt / t2ix.txt;
#   wtest:  rw's check 1 (scratch/rw/w_test_cxx.py: test_rule_w.py's cases through rulec_cli) at the patched tree,
#           against rw's runs/rw/chk1/cxx_tests.txt.
# Out runs/m13/drv/; log runs/m13/drv.log.  CPUs 6-7, nice 10.
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m13/drv; RC=$D/runs/m13/npnr/xilinx/rulec; L=$D/runs/m13/drv.log; mkdir -p $O
log() { echo "$(date -u +%T) $*" >> $L; }
. ~/.venvs/afpga/bin/activate; export PYTHONDONTWRITEBYTECODE=1 XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/m9
P=$D/runs/rw/ref/tm_r1; rd=$(awk 'NR==1{print $2}' $P/source.txt)
for t in v341b:$D/runs/v341b/res m5c2:$D/runs/m5c2/res1a rw:$D/runs/rw/res; do
  n=${t%%:*}; R=${t#*:}; Z=$R/research/data/suite/board/tree/test_memory_10_s2_start.vh
  ST=$O/refuse/$n; rm -rf $ST; mkdir -p $ST/r1; ln -s $rd/routed.json $ST/r1/routed.json; ln -s $rd/arcs.tsv $ST/r1/arcs.tsv
  env SZ_R=$R SZ_START=$Z CA_BENCHCAP=1 CA_PAD_STALL_PS=10 PYTHONHASHSEED=1 nice -n 10 taskset -c 6,7 $RC/rulec_round --dir $ST/r1 --round 1 \
    --json $ST/r1/routed.json --xray $P/route/pnr/soak_xray.sdf > $ST/round.txt 2>&1; rc=$?
  echo "SZ_R=runs/$n rc=$rc $(head -3 $ST/round.txt | tr '\n' ' ' | cut -c1-700)" | sed "s#$D/#~/dev2/proj/afpga-npnr/#g"
  find $ST -name '*.sdf' -delete
done > $O/refuse.txt
log "refuse: $(cut -c1-60 $O/refuse.txt | tr '\n' ';')"
log "  c2d4f478bc3 message names npnr-m12: $(grep -c 'npnr-m12 is the build for c2d4f478bc3' $O/refuse.txt)"
log "  vs rw's refuse.txt (npnr-m11 -> npnr-m12, paths and stage times masked): $(diff <(sed -E -e 's/npnr-m11 is the build/npnr-mX is the build/' -e 's#~/dev2/proj/afpga-npnr/runs/#runs/#g' -e 's/[0-9.]+ s (wall|cpu)//g' $D/runs/rw/refuse.txt | grep -v '^  stage') <(sed -E -e 's/npnr-m12 is the build/npnr-mX is the build/' -e 's#~/dev2/proj/afpga-npnr/runs/#runs/#g' -e 's/[0-9.]+ s (wall|cpu)//g' $O/refuse.txt | grep -v '^  stage') > $O/refuse.vsrw && echo SAME || echo "DIFFER ($(grep -c '^[<>]' $O/refuse.vsrw) lines)")"
# pa: m12's pa_route.sh with m13's driver and the patched tree's du_r2 SDF / dips
sed -e "s|O=\$D/runs/m12/pa|O=\$D/runs/m13/drv/pa|" -e "s|X=\$D/runs/m12/xray/du_r2.sdf; B=\$D/runs/m12/npnr/xilinx/rulec/rulec_size|X=\$D/runs/m13/ref/du_r2/route/pnr/soak_xray.sdf; B=\$D/runs/m13/npnr/xilinx/rulec/rulec_size|" \
    -e "s|PD=\"\"; \[ -s \$D/runs/dack/ref/du_r1/rule/dip.tsv \] && PD=\$D/runs/dack/ref/du_r1/rule/dip.tsv|PD=\"\"; [ -s \$D/runs/m13/ref/du_r1/rule/dip.tsv ] \&\& PD=\$D/runs/m13/ref/du_r1/rule/dip.tsv|" \
    -e "s|\[ -s \$X \] \|\| bash \$D/scratch/m12/xray12.sh du_r2|[ -s \$X ] \|\| { echo \"no \$X\"; exit 2; }|" -e "s|CPUS:-4,5|CPUS:-6,7|" $D/scratch/m12/pa_route.sh > $O/pa_route13.sh
bash $O/pa_route13.sh > $O/pa_route.txt 2>&1
while read -r l; do log "  pa: $(echo "$l" | cut -c1-400)"; done < $O/pa_route.txt
log "  pa vs m12's pa_route_final.txt (npnr-m12 -> m12 / m13 wording masked): $(diff <(sed 's/npnr-m12 does not match it/X/; s/npnr-m12 and npnr-m13 do not match it/X/' $D/runs/m12/pa_route_final.txt) <(sed 's/npnr-m12 does not match it/X/; s/npnr-m12 and npnr-m13 do not match it/X/' $O/pa_route.txt) > /dev/null && echo SAME || echo DIFFER)"
cmp -s $D/runs/m13/ref/du_r2/rule_slow/verdict.tsv $O/pa/plain/verdict.tsv && log "  pa plain: verdict.tsv SAME as the patched tree's Python (refdu13 du_r2)" || log "  pa plain: verdict.tsv DIFFER from the patched tree's Python"
nice -n 10 taskset -c 6,7 python3 $D/scratch/m12/parallel_synth.py $D/runs/v341b/res $RC/ackcut_cli $O/pa_synth > $O/pa_synth.txt 2>&1
log "synth: rc=$?; vs m12's pa_synth_final.txt (wording masked): $(diff <(sed 's/npnr-m12 does not match it/X/; s/npnr-m12 and npnr-m13 do not match it/X/; s#runs/m1[23]/#runs/X/#g' $D/runs/m12/pa_synth_final.txt) <(sed 's/npnr-m12 does not match it/X/; s/npnr-m12 and npnr-m13 do not match it/X/; s#runs/m1[23]/drv/#runs/X/#g; s#runs/m1[23]/#runs/X/#g' $O/pa_synth.txt) > $O/pa_synth.vsm12 && echo SAME || echo "DIFFER ($(grep -c '^[<>]' $O/pa_synth.vsm12) lines)")"
nice -n 10 taskset -c 6,7 python3 $D/scratch/dack/ackcut_tests.py $D/runs/v341b/res $RC/ackcut_cli $O/t2 > $O/t2.txt 2>&1
nice -n 10 taskset -c 6,7 python3 $D/scratch/dack/ixd12_tests.py $D/runs/v341b/res $RC/ackcut_cli $O/t2ix > $O/t2ix.txt 2>&1
log "ackt: $(tail -n1 $O/t2.txt); $(tail -n1 $O/t2ix.txt); vs dack's t2.txt / t2ix.txt: $(cmp -s $D/runs/dack/t2.txt $O/t2.txt && echo SAME || echo DIFFER) / $(cmp -s $D/runs/dack/t2ix.txt $O/t2ix.txt && echo SAME || echo DIFFER)"
rm -rf $O/t2 $O/t2ix
nice -n 10 taskset -c 6,7 python3 $D/scratch/rw/w_test_cxx.py $D/runs/rw/res $RC/rulec_cli $O/wtest > $O/wtest.txt 2>&1
log "wtest: rc=$?; $(tail -n2 $O/wtest.txt | tr '\n' ' ' | cut -c1-300); cxx_tests.txt vs rw's: $(cmp -s $D/runs/rw/chk1/cxx_tests.txt $O/wtest/cxx_tests.txt && echo SAME || echo DIFFER)"
log "#### drv done"; touch $D/runs/m13/drv.done
