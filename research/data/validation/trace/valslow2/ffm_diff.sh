#!/bin/bash
# ffm_diff.sh K FORM -- bdc/emit.py on the kernel's fixture with the flow's BDC knobs (the spec's ENV), unpatched and with
# research/data/ffmem/ffm.patch, -> $T/K.{v0,v1}.v and the instances whose RFAST / FASTFALL changed ($WD/ffm/K.diff.txt)
WD=$SHARED/helpers/valslow2; T=/tmp/bot/tmp/valslow2/ffm; K=$1; F=${2:-x2}; mkdir -p $WD/ffm
M=$WD/wt/build/frontend/$K/comp/handshake_transformed.mlir
ENVK="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1"
cd $T
env $ENVK python3 bdc/emit.py $M --no-top --host-mem -o $T/$K.v0.v 2> $T/$K.v0.err
env $ENVK python3 bdc_ffm/emit.py $M --no-top --host-mem -o $T/$K.v1.v 2> $T/$K.v1.err
{ echo "# $K: emit diff, ffm.patch vs HEAD (instances whose line changes; RFAST = bd_link request fast fall, FASTFALL = bd_mux)"
  diff <(sed 1d $T/$K.v0.v) <(sed 1d $T/$K.v1.v) | grep '^>' | sed 's/^> *//'
  echo "# auto line HEAD: $(grep '^auto:' $T/$K.v0.err | cut -c1-300)"; echo "# auto line ffm:  $(grep '^auto:' $T/$K.v1.err | cut -c1-300)"; } > $WD/ffm/$K.diff.txt
