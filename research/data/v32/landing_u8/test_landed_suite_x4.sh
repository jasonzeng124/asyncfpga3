#!/bin/bash
# the landed suite_x4.sh (u8_landing.patch) on a fake suite_one.sh: which form ships, and which fixture each form's run saw
L=/tmp/bot/tmp/retime/dr/u8land; T=/tmp/bot/tmp/retime/u8test/t
rm -rf $T; mkdir -p $T/research/tools/suite $T/build/frontend/countloop/comp $T/build/frontend/collatz/comp
cp $L/research/tools/suite/suite_x4.sh $T/research/tools/suite/
for K in countloop collatz; do cp $L/cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir $T/build/frontend/$K/comp/; done
mkdir -p $T/cloud/fixtures; cp -r $L/cloud/fixtures/frontend_u4 $L/cloud/fixtures/frontend_u8 $L/cloud/fixtures/frontend_p8 $T/cloud/fixtures/
cat > $T/research/tools/suite/suite_one.sh <<'EOS'
#!/bin/bash
K=$1; S=$2; T=${SUITE_TAG:-x2}; R=$(cd "$(dirname "$0")/../../.." && pwd)
D=$RUNS/suite/${K}_$S; [ -n "${SUITE_TAG:-}" ] && D=${D}_$SUITE_TAG; mkdir -p $D
v=FAKE_$T; echo "$K $S ${!v} fxmd5=$(md5sum < $R/build/frontend/$K/comp/handshake_transformed.mlir | cut -c1-8)" > $D/result.txt
EOS
chmod +x $T/research/tools/suite/*.sh
run() { local name=$1 K=$2; shift 2; rm -rf $T/runs; ( export RUNS=$T/runs "$@"; bash $T/research/tools/suite/suite_x4.sh $K 1 > /dev/null 2>&1 )
  echo "$name: $(cat $T/runs/suite/${K}_1/result.txt | cut -c1-230)"; }
P="status=PASS it=1 rw=none rule=clean"
run "A x8 fastest -> x8" countloop FAKE_x2="$P lat_call_sum_ns=300 sdf=a" FAKE_u4="$P lat_call_sum_ns=200 sdf=b" FAKE_u8="$P lat_call_sum_ns=150 sdf=c"
run "B x8 slower than x4 -> x4" countloop FAKE_x2="$P lat_call_sum_ns=300 sdf=a" FAKE_u4="$P lat_call_sum_ns=200 sdf=b" FAKE_u8="$P lat_call_sum_ns=250 sdf=c"
run "C x8 FAIL -> x4" countloop FAKE_x2="$P lat_call_sum_ns=300 sdf=a" FAKE_u4="$P lat_call_sum_ns=200 sdf=b" FAKE_u8="status=FAIL lat_call_sum_ns=100 sdf=c"
run "D x8 faster but not clean -> x4" countloop FAKE_x2="$P lat_call_sum_ns=300 sdf=a" FAKE_u4="$P lat_call_sum_ns=200 sdf=b" FAKE_u8="status=PASS it=1 rw=none rule=dirty lat_call_sum_ns=100 sdf=c"
run "E x4 FAIL, x8 beats x2 -> x8" countloop FAKE_x2="$P lat_call_sum_ns=300 sdf=a" FAKE_u4="status=BUILD-FAILED" FAKE_u8="$P lat_call_sum_ns=290 sdf=c"
run "F x8 equal to x4 -> x4 (strict)" countloop FAKE_x2="$P lat_call_sum_ns=300 sdf=a" FAKE_u4="$P lat_call_sum_ns=200 sdf=b" FAKE_u8="$P lat_call_sum_ns=200 sdf=c"
run "G no x8 fixture (collatz) -> x2 form, no x8 run" collatz FAKE_x2="$P lat_call_sum_ns=300 sdf=a" FAKE_u4="$P lat_call_sum_ns=1 sdf=b" FAKE_u8="$P lat_call_sum_ns=1 sdf=c"
echo "fixtures: x2 $(md5sum < $L/cloud/fixtures/frontend/countloop/comp/handshake_transformed.mlir | cut -c1-8) u4 $(md5sum < $L/cloud/fixtures/frontend_u4/countloop/comp/handshake_transformed.mlir | cut -c1-8) u8 $(md5sum < $L/cloud/fixtures/frontend_u8/countloop/comp/handshake_transformed.mlir | cut -c1-8); restored after: $(md5sum < $T/build/frontend/countloop/comp/handshake_transformed.mlir | cut -c1-8)"
for t in u4 u8; do echo "the $t run saw: $(grep -o 'fxmd5=[^ ]*' $T/runs/suite/countloop_1_$t/result.txt)"; done
