#!/bin/bash
# gls_at.sh LABEL W CPUS -- gls38.sh (8acc13adfc) on build dir W, then edge38.sh's STA lines (copied from edge38.sh at
# 8acc13adfc lines 31-40) into $WD/out/LABEL/sta.txt; md5s of the GLS inputs raw and with the build path normalised.
set -uo pipefail
L=$1; W=$2; CPUS=$3
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/dynroute; T=/tmp/bot/tmp/dynroute
export TC=${TC:-$HOME/dev2/lib/fpgatoolchain} TMPDIR=$T/tmp SHARED
O=$WD/out/$L; mkdir -p $O; R=$T/t8; STA=$R/research/tools/suite/dyn_sta.py
( cd $R && taskset -c $CPUS research/tools/dyn38/gls38.sh "$W" "$W/gls" ) > $O/gls.log 2>&1; echo "gls rc=$? $(date -u +%FT%TZ)" > $O/gls_rc.txt
cp $W/gls/provenance.txt $O/gls_provenance.txt 2>/dev/null
P=$(echo "$W" | sed 's|/|_|g; s|^_||')   # sanitize_names' form of the path is checked below too
( cd $W/gls && for f in san.sdf xray.sdf netlist*.v routed.json routed.sdf; do [ -f $f ] && echo "$(md5sum < $f | cut -c1-32) $(sed "s|$W|@W@|g" $f | md5sum | cut -c1-32) $(grep -c "$W" $f) $f"; done ) > $O/gls_md5.txt
echo "# cols: raw md5, md5 with '$W' -> @W@, lines with W, file" >> $O/gls_md5.txt
F=$(grep -oP "(?<=Max frequency for clock 'clk': )[0-9.]+" "$W/route/pnr.log" | tail -1)
pn=$(python3 -c "print('%.1f' % (1e6 / $F))")
sn=$(taskset -c $CPUS python3 "$STA" "$W/route/dynsil_top.sdf" --band 1 --paths 0 | grep -oP '(?<=period_ps )\S+')
sm=$(taskset -c $CPUS python3 "$STA" "$W/gls/xray.sdf" --band 1 --paths 0 | grep -oP '(?<=period_ps )\S+')
ma=$(taskset -c $CPUS python3 "$STA" "$W/gls/xray.sdf" --band 0.2305 --cell CARRY4=0.365,SELMUX2_1=0.32 --paths 0 | grep -oP '(?<=period_ps )\S+')
taskset -c $CPUS python3 "$STA" "$W/gls/xray.sdf" --band 0.2305 --cell CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30 \
    --paths 1 --json "$O/sta_meas_gls.json" > "$O/sta.txt"
mb=$(grep -oP '(?<=period_ps )\S+' "$O/sta.txt" | head -1)
echo "nextpnr $pn ps; dyn_sta: nextpnr SDF $sn, prjxray SLOW_MAX $sm, meas (dyn_corner) $ma, meas (GLS band) $mb" | tee -a "$O/sta.txt"
echo "done $(date -u +%FT%TZ)" >> $O/gls_rc.txt
