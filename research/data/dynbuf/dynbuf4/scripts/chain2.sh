#!/bin/bash
# chain2.sh -- after the row-4 start-test: HEAD rebuilds of f22b 137 (p8) and omb 162 (x4); the constant-LUT test with
# HEAD's and the patched fasm2net.py on the four builds; then the patch applied in the B worktree and f20a 7 / f22b 180
# re-run with it (full GLS + controls), CPUs 16-17.
S=/tmp/bot/tmp/dynbuf4/scripts; T=/tmp/bot/tmp/dynbuf4; L=$T/chain2.log; WB=/tmp/bot/tmp/wt_dynbuf4_b; WD=/tmp/bot/tmp/wt_dynbuf4
until grep -q '^rc=' $T/st_dynbuf_edn22_4/st.txt 2>/dev/null; do sleep 10; done
echo "chain2 start $(date -u +%FT%TZ)" >> $L
$S/rebuild_b.sh b_f22b_137 dynbuf_f22b 137 >> $L 2>&1
$S/rebuild_b.sh b_omb_162 dynbuf_omb 162 >> $L 2>&1
# the test: HEAD's decoder (the B worktree's fasm2net.py = HEAD's) and the patched one (dev worktree), same script
for b in b_f20a_7/out/dyn38/countloop_s1 b_f22b_180/out/dyn38/crcu8_s1 b_f22b_137/out/dyn38/collatz64_s1 b_omb_162/out/dyn38/horner_s2; do
  [ -d $T/$b/gls ] || { echo "no build $b" >> $L; continue; }
  for arm in head patched; do
    F=$WB/cells/gls/fid/fasm2net.py; [ $arm = patched ] && F=$WD/cells/gls/fid/fasm2net.py
    echo "== test $arm $b $(date -u +%FT%TZ) fasm2net md5 $(md5sum < $F | cut -c1-12)" >> $L
    TC=$SHARED/research_tc/npnr_a21 TMPDIR=/tmp/bot/tmp/db4t taskset -c 16-17 bash $WD/research/tools/dynsil/test_fasm2net_constlut.sh $T/$b $F >> $L 2>&1
    echo "rc=$?" >> $L
  done
done
echo "chain2 tests end $(date -u +%FT%TZ)" >> $L
