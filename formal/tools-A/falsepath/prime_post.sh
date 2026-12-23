#!/bin/bash
# formal A104 Q4: the shipped prime x2 routes (formal's rebuilds) through ackpath_route.py, as A103 did for if_loop_3
set -u
PP=$(cat /tmp/a-work/prime/r1/peerpins.txt)
one() {
  s=$1; H=/tmp/a-work/prime/s$s/bq/hw/bq_prime_$s; O=/tmp/a-work/prime/post$s; mkdir -p $O; cd $O
  RJ=$(ls $H/*_routed.json 2>/dev/null | head -1); SDF=$H/prime_bench_gen.sdf
  [ -f "$RJ" ] && [ -f "$SDF" ] || { echo "s$s: no route files in $H" > summary.txt; return; }
  PYTHONPATH=$TC/openxc7-src/prjxray python3 /tmp/rs/cells/gls/fid/xray_delay.py --routed $RJ --sdf $SDF --out xray.sdf > xray.log 2>&1 || { echo "s$s xray FAILED" > summary.txt; return; }
  for b in 0 0.2305 1; do
    if [ $b = 0.2305 ]; then C="--cell CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40"; else C=""; fi
    python3 /tmp/rs/research/tools/corner_sdf.py xray.sdf $RJ c_$b.sdf --band $b $C > corner_$b.log 2>&1
  done
  { echo "# formal A104: ackpath_route.py on prime s$s x2 (formal's rebuild, board_rebuild.sh on research/data/validation/specs/x2/prime_s$s.spec at research e77100a821; sdf $(md5sum < $SDF | cut -c1-8), spec $(grep '^SDF=' /tmp/rs/research/data/validation/specs/x2/prime_s$s.spec); nextpnr npnr_a18 8eb763d9512916cd, toolchain.sh OK)"
    for f in $(ls /tmp/a-work/prime/wt$s/cells/build/hw/prime_bench_gen/sizes.vh $(ls -d /tmp/a-work/prime/s$s/bq/sizer/bq_prime_$s/r* | sort -V | tail -1)/sizes.vh 2>/dev/null); do echo "# UCMPI4 in $f: $(grep -h 'UCMPI4 ' $f | head -1)"; done
    echo "# corners: research/tools/corner_sdf.py on xray_delay.py's SDF: band 0 (FAST_MIN), meas (0.2305; CARRY4 0.365, SELMUX2_1 0.32, SLICE_FFX 0.40), 1 (SLOW_MAX)"
    echo "# args: --link ulink_n46 --senders ulink_n38__2,ulink_n36__2 --uhold udivui0.uhold --join udivui0.ujoin --peer-pins $PP"
    for b in 0 0.2305 1; do echo; echo "######## band $b"
      python3 /tmp/bot/repo/formal/tools-A/falsepath/ackpath_route.py /tmp/rs c_$b.sdf --link ulink_n46 --senders ulink_n38__2,ulink_n36__2 --uhold udivui0.uhold --join udivui0.ujoin --peer-pins "$PP" 2>&1 | grep -v 'walk() compiled'
    done; } > ackpath_route_prime_s$s.out
  echo "s$s done" > summary.txt
}
for s in 1 2 3 4; do one $s & done; wait
echo POSTDONE
#!/bin/bash
one() {
  s=$1; O=/tmp/a-work/prime/post$s; cd $O; H=/tmp/a-work/prime/s$s/bq/hw/bq_prime_$s; PP=$(cat peerpins.txt)
  f=ackpath_route_prime_s$s.out
  { sed -n 1p $f
    echo "# UCMPI4 in the shipped build's sizes.vh: $(grep -h 'UCMPI4 ' /tmp/a-work/prime/wt$s/cells/build/hw/prime_bench_gen/sizes.vh | head -1 | awk '{print $3}') elements"
    echo "# select pins of cond_br12-15 on this route (the pins that read n49_data, ucmpi4's result, mapped by net from s1's rule E rows): $PP"
    sed -n 2p $f
    echo "# args: --link ulink_n46 --senders ulink_n38__2,ulink_n36__2 --uhold udivui0.uhold --join udivui0.ujoin --peer-pins (above)"
    for b in 0 0.2305 1; do echo; echo "######## band $b"
      python3 /tmp/bot/repo/formal/tools-A/falsepath/ackpath_route.py /tmp/rs c_$b.sdf --link ulink_n46 --senders ulink_n38__2,ulink_n36__2 --uhold udivui0.uhold --join udivui0.ujoin --peer-pins "$PP" 2>&1 | grep -v 'walk() compiled'
    done; } > $f.new && mv $f.new $f
}
for s in 1 2 3 4; do one $s & done; wait; echo POST2DONE
