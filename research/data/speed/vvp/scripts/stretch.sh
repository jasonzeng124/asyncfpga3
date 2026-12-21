#!/bin/bash
# stretch.sh VVPBIN VVPFILE OUTDIR [TEND_NS] [extra plusargs] -- the quadrec ship bench up to TEND (default 9415 ns: 13 s of
# ordinary batches + the first ~15 ns of batch 3's storm), vvp -v event counts, /usr/bin/time -v
B=$1; F=$(readlink -f "$2"); O=$3; T=${4:-9415}; shift 4 2>/dev/null || shift $#
mkdir -p "$O"; cd "$O"
V=/tmp/bot/speed/vvp/vec_quadrec.hex
/usr/bin/time -v -o time.txt "$B" -v "$F" +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$V +TBATCH=36384 +TEND=$T "$@" > run.log 2>&1
echo "$(basename "$O"): user $(grep 'User time' time.txt | awk '{print $4}') s; load $(grep -m1 ' seconds,' run.log | awk '{print $2}') s; sim $(grep ' seconds,' run.log | tail -1 | awk '{print $2}') s; $(grep -E 'time steps|thread schedule|assign events|other events' run.log | awk '{printf "%s ", $1}')"
