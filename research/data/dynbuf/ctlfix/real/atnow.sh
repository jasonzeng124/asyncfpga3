#!/bin/bash
# at17.sh -- waits for 17:30Z (CPUs 25,32 from then), then: toolchain.sh (a21), the row re-runs, real-GLS NEGs, (e) on
# real dumps, a vvp shadow of the canary, test_dyn_ctl.sh. Everything logged under /tmp/bot/tmp/ctlfix/real*.
C=/tmp/bot/tmp/ctlfix; T=/tmp/bot/tmp/wt_cfrun; L=$C/at17.log
echo "start $(date -u +%FT%TZ)" >> $L
NT=$SHARED/research_tc/npnr_a21
( cd $T && TC=$NT BD_NPNR_REQUIRE=a21 BD_TOOLCHAIN_LOG=/dev/null taskset -c 25,32 cells/verify/toolchain.sh ) > $C/real/toolchain_a21.txt 2>&1
rc=$?; echo "toolchain.sh rc $rc; nextpnr sha256/16 $(sha256sum $NT/openxc7/bin/nextpnr-xilinx | cut -c1-16) $(date -u +%T)" >> $L
[ $rc = 0 ] || { echo "STOP: toolchain.sh failed" >> $L; exit 1; }
$C/run_rows.sh dynbuf_ompb:37 dynbuf_ompb:61 dynbuf_ompb:1 dynbuf_ompb:32 dynbuf_alta:1 dynbuf_f22b:172 dynbuf_f22b:278 > $C/real/rows.txt 2>&1
echo "rows done $(date -u +%T)" >> $L
pp() { python3 -c "import math,sys; h,r=[l.rstrip('\n').split('\t') for l in open(sys.argv[1])][:2]; print(int(math.ceil(float(r[h.index('sta_meas')])/10.0)*10))" "$1"; }
export P37=$(pp $C/real/dynbuf_ompb_37/cols.tsv) P61=$(pp $C/real/dynbuf_ompb_61/cols.tsv)
echo "P37 $P37 P61 $P61" >> $L
$C/rneg/real_negs.sh > $C/real/real_negs.txt 2>&1; echo "real_negs done $(date -u +%T)" >> $L
$C/rneg/e_dump.sh > $C/real/e_dump.txt 2>&1; echo "e_dump done $(date -u +%T)" >> $L
S=$C/rneg/shadow61; rm -rf $S
( cd /tmp && GENSIM_SHADOW=force DYN38_STOP=0 DYN38_J=1 DYN38_META_SEED=0 TMPDIR=/tmp/bot/tmp/cf taskset -c 25,32 \
  $C/rneg/t_new_real/research/tools/dyn38/sweep38.sh $C/rneg/b_new_61 $S $P61 ) > $C/real/shadow61.log 2>&1
{ echo "# vvp shadow (GENSIM_SHADOW=force) of the tm12 build at P=$P61 with the canary vectors: sweep.tsv"; cat $S/sweep.tsv; head -2 $S/p${P61}_m0.judge; } > $C/real/shadow61.txt 2>&1
echo "shadow done $(date -u +%T)" >> $L
( cd $T && TMPDIR=/tmp/bot/tmp/cf taskset -c 25,32 bash research/tools/ctl/test_dyn_ctl.sh $C/real/dynbuf_ompb_37/dyn38/matrix_s1 $P37 $C/rneg/tdc37 ) > $C/real/test_dyn_ctl_37.txt 2>&1
( cd $T && TMPDIR=/tmp/bot/tmp/cf taskset -c 25,32 bash research/tools/ctl/test_dyn_ctl.sh $C/real/dynbuf_ompb_61/dyn38/test_memory_12_s1 $P61 $C/rneg/tdc61 ) > $C/real/test_dyn_ctl_61.txt 2>&1
echo "all done $(date -u +%FT%TZ)" >> $L
