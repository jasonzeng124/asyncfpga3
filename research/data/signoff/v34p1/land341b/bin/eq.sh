#!/bin/bash
# eq.sh RCFILE... -- land341b task 3: on our routes (rcache, read only), the full stack's three cells/gls steps of HEAD
# (c0 = 7fb5cbe78b's cells/gls) against HEAD + B1 (c1, dyntool_portb_readfirst b716482e), byte for byte:
#   xray_delay.py --routed hw/D_routed.json --sdf hw/D.sdf --out xray.sdf --arcs arcs.tsv (auto_size.sh's race step);
#   fasm2net.py --ps7 --bit --names --sdf (build_ps.sh "bit"), with the cached r/xray.sdf and with nextpnr's SDF;
#   gen.py on fasm2net's fasm_routed.json + fasm.sdf (build_ps.sh: what the GLS simulates), c0's fasm2net output for both.
# c3 (B1 + B3 = the stack's cells/gls): xray_delay, fasm2net on its own xray.sdf, gen.py on that: INFORMATION only (DI lines
# are carrydi's measurement).
set -uo pipefail
W=/tmp/bot/tmp/l341b; export TMPDIR=$W/tmp PYTHONDONTWRITEBYTECODE=1 COLUMNS=1000
PX=$SHARED/research_tc/npnr_a18/openxc7-src/prjxray
for RC in "$@"; do
  N=$(basename $RC .rc); E=$W/eq2/$N; mkdir -p $E/in; cd $E/in
  zstd -dc $RC | tar -x --wildcards 'hw/*.bit' 'hw/*_routed.json' 'hw/*.sdf' 'hw/build.log' 'r/xray.sdf' 'r/xray_tool.txt' 'MANIFEST.json'
  D=$(cd hw && ls *_routed.json | sed 's/_routed.json$//')
  { echo "route $N design $D; nextpnr sha256 $(grep -oE 'sha256 +[0-9a-f]{16}' hw/build.log | head -1)"; echo "RAMB18 cells: $(grep -c '"type": "RAMB18E1' hw/${D}_routed.json)  WRITE_WIDTH_B=18: $(grep -c '"WRITE_WIDTH_B": "00000000000000000000000000010010"' hw/${D}_routed.json)  CARRY4: $(grep -c '"type": "CARRY4"' hw/${D}_routed.json)"; md5sum hw/* r/*; } > $E/inputs.txt
  for v in c0 c1 c3; do
    mkdir -p $E/$v; t0=$(date +%s)
    PYTHONPATH=$PX taskset -c 16,17 python3 $W/$v/cells/gls/fid/xray_delay.py --routed hw/${D}_routed.json --sdf hw/$D.sdf \
      --out $E/$v/xray.sdf --arcs $E/$v/arcs.tsv > $E/$v/xray.log 2>&1; echo "rc=$? $(( $(date +%s) - t0 )) s" >> $E/$v/xray.log
  done
  for v in c0 c1 c3; do
    for sd in xray npnr; do
      [ $sd = xray ] && SF=r/xray.sdf || SF=hw/$D.sdf
      [ $v = c3 ] && { [ $sd = npnr ] && continue; SF=$E/c3/xray.sdf; }
      mkdir -p $E/$v/f2n_$sd; t0=$(date +%s)
      PYTHONPATH=$PX taskset -c 16,17 python3 $W/$v/cells/gls/fid/fasm2net.py --ps7 --bit hw/$D.bit --out $E/$v/f2n_$sd/fid \
        --names hw/${D}_routed.json --sdf $SF > $E/$v/f2n_$sd/fasm2net.log 2>&1; echo "rc=$? $(( $(date +%s) - t0 )) s" >> $E/$v/f2n_$sd/fasm2net.log
    done
  done
  for v in c0 c1 c3; do
    G=$E/$v/gls; mkdir -p $G; [ $v = c3 ] && S=$E/c3/f2n_xray/fid || S=$E/c0/f2n_xray/fid
    cp $S/fasm_routed.json $G/routed.json; cp $S/fasm.sdf $G/routed.sdf
    t0=$(date +%s); ( cd $G && GLS_WORK=$G taskset -c 16,17 python3 $W/$v/cells/gls/gen.py > $E/$v/gen.log 2>&1; echo "rc=$? $(( $(date +%s) - t0 )) s" >> $E/$v/gen.log )
  done
  {
    cat $E/inputs.txt | head -2
    cmpf() { if cmp -s "$1" "$2"; then echo "IDENTICAL $3 $(md5sum < "$1" | cut -c1-8)"; else echo "DIFFERS $3 c0 $(md5sum < "$1" | cut -c1-8) other $(md5sum < "$2" 2>/dev/null | cut -c1-8)"; fi; }
    echo "# xray_delay c0 vs c1 (B1)"; cmpf $E/c0/xray.sdf $E/c1/xray.sdf xray.sdf; cmpf $E/c0/arcs.tsv $E/c1/arcs.tsv arcs.tsv
    diff <(grep -v ' s$\|nodes in' $E/c0/xray.log) <(grep -v ' s$\|nodes in' $E/c1/xray.log) > /dev/null && echo "IDENTICAL xray.log (but timing lines)" || echo "DIFFERS xray.log"
    echo "# fasm2net c0 vs c1 (B1)"
    for sd in xray npnr; do for f in $(cd $E/c0/f2n_$sd/fid && ls); do cmpf $E/c0/f2n_$sd/fid/$f $E/c1/f2n_$sd/fid/$f f2n_$sd/$f; done
      for f in $(cd $E/c1/f2n_$sd/fid && ls); do [ -e $E/c0/f2n_$sd/fid/$f ] || echo "ONLY-IN-c1 f2n_$sd/$f"; done
      diff <(grep -v '^rc=' $E/c0/f2n_$sd/fasm2net.log | sed 's/[0-9.]* s$//') <(grep -v '^rc=' $E/c1/f2n_$sd/fasm2net.log | sed 's/[0-9.]* s$//') > /dev/null && echo "IDENTICAL f2n_$sd/fasm2net.log (but times)" || echo "DIFFERS f2n_$sd/fasm2net.log"; done
    echo "# gen.py c0 vs c1 (B1), both on c0's fasm2net (xray) fasm_routed.json + fasm.sdf"
    for f in $(cd $E/c0/gls && ls); do cmpf $E/c0/gls/$f $E/c1/gls/$f gls/$f; done
    for f in $(cd $E/c1/gls && ls); do [ -e $E/c0/gls/$f ] || echo "ONLY-IN-c1 gls/$f"; done
    diff <(grep -v '^rc=' $E/c0/gen.log) <(grep -v '^rc=' $E/c1/gen.log) > /dev/null && echo "IDENTICAL gen.log (but rc/time)" || echo "DIFFERS gen.log"
    echo "# rc lines"; for v in c0 c1 c3; do echo "$v xray $(tail -1 $E/$v/xray.log) | gen $(tail -1 $E/$v/gen.log)"; done
    for v in c0 c1 c3; do for sd in xray npnr; do [ -f $E/$v/f2n_$sd/fasm2net.log ] && echo "$v f2n_$sd $(tail -1 $E/$v/f2n_$sd/fasm2net.log)"; done; done
    echo "# info: c0 xray.sdf vs the cached r/xray.sdf (made by xray_delay $(cat r/xray_tool.txt)): $(cmp -s $E/c0/xray.sdf r/xray.sdf && echo IDENTICAL || echo DIFFERS)"
    echo "# info: c3 (B1+B3) xray.sdf: IOPATH DI lines $(grep -c 'IOPATH DI[0-3] ' $E/c3/xray.sdf) (c0 $(grep -c 'IOPATH DI[0-3] ' $E/c0/xray.sdf)); $(grep carry4_di $E/c3/xray.log | tr -s ' ' | tr '\n' ';'); c3 minus DI lines = c0: $(diff -q <(grep -v 'IOPATH DI[0-3] ' $E/c3/xray.sdf) $E/c0/xray.sdf > /dev/null && echo yes || echo no)"
    echo "# info: c3 fasm2net on c3's xray.sdf: fasm.sdf IOPATH DI lines $(grep -c 'IOPATH DI[0-3] ' $E/c3/f2n_xray/fid/fasm.sdf 2>/dev/null); gen.py: $(tail -1 $E/c3/gen.log); annot.sdf IOPATH DI lines $(grep -c 'IOPATH DI[0-3] ' $E/c3/gls/annot.sdf 2>/dev/null)"
  } > $E/compare.txt
  rm -f $E/c*/f2n_*/fid/board.fasm $E/c*/gls/netlist*.v $E/in/hw/*.bit
  echo "$N: $(grep -c ^IDENTICAL $E/compare.txt) identical, $(grep -c '^DIFFERS\|^ONLY' $E/compare.txt) differ"
done
