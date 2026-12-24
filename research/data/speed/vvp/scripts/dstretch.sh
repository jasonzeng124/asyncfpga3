#!/bin/bash
# dstretch.sh VVPBIN VVPFILE OUTDIR TEND_NS -- fold64 s2's Dynamatic bench at FCLK 20200 ps (sweep38.sh's command line) up to
# TEND (ns), vvp -v event counts, /usr/bin/time -v
B=$1; F=$(readlink -f "$2"); O=$3; T=$4; D=/tmp/bot/speed/vvp/dyn/b
mkdir -p "$O/memout"; cd "$O"
TCM=$(python3 -c "print(max(int(x, 16) for x in open('$D/tcall.hex').read().split()))")
/usr/bin/time -v -o time.txt "$B" -v -n "$F" +FCLK_PS=${DFCLK:-20200} +NWORDS=$(cat $D/nwords) +VECFILE=$D/vec.hex +TCFILE=$D/tcall.hex \
  +TCALL=$TCM +MEMDIR=$D/mem +MEMOUT=$O/memout +META_SEED=0 +TEND=$T > run.log 2>&1
echo "$(basename "$O"): user $(grep 'User time' time.txt | awk '{print $4}') s; load $(grep -m1 ' seconds,' run.log | awk '{print $2}') s; sim $(grep ' seconds,' run.log | tail -1 | awk '{print $2}') s; $(grep -E 'time steps|thread schedule|assign events|other events' run.log | awk '{printf "%s ", $1}')"
