#!/bin/bash
# corners2/run2.sh RT [K]: the patched rule (divack.patch's corner_audit from the private worktree: v1 0805b05ea3 for if_loop_3 (06:1x), v2 12ea26fb68 for prime (09:29)) on a shipped route, report only
# (--no-size), with the FLOW's rule knobs (auto_size.sh rule(): BD_SKEW_MUXN=1 BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1
# CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1, plus the export
# line's CA_BENCHCAP=1) but EVERY arc at one corner (no chain override) and skew.py's GUARD_LO / GUARD_HI (0.772 / 1.155)
# for rule E / J instead of the flow's AUTO_GUARD_E 0.90 / 1.10; rule A/F/H guard max(0.03 t, 50 ps) as the flow.
# Waits for PID $3 (if given) to exit first (at most 3 cores).
RT=$1; K=${2:-if_loop_3}; WAITPID=${3:-}; RUNS=${RUNS:-/tmp/bot/runs/divack2}; O=/tmp/bot/tmp/divack/corners2/$RT
[ -n "$WAITPID" ] && while kill -0 "$WAITPID" 2>/dev/null; do sleep 10; done
X=$RUNS/r/$RT/xray.sdf; J=$RUNS/hw/$RT/${K}_bench_gen_routed.json; Z=${SIZES:-$RUNS/out_il3_s1/auto/sizes_0.vh}
[ -f "$X" ] && [ -f "$J" ] || { echo "missing $X or $J"; exit 1; }
mkdir -p $O/ca/seed1/pnr; ln -sf $X $O/ca/seed1/pnr/soak_xray.sdf; ln -sf $J $O/ca/seed1/pnr/soak_routed.json
[ -f "$Z" ] && cp $Z $O/ca/seed1/pnr/sizes.vh
cd /tmp/bot/runs/divack_wt2; export TMPDIR=/tmp/bot/tmp/divack
for c in fastmin meas slowmax; do
  case $c in fastmin) A="--fast-min";; meas) A="--band 0.2305 --cell CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305";;
    slowmax) A="--band 1 --cell CARRY4=1,SELMUX2_1=1,SLICE_FFX=1,RAMB18E1_RAMB18E1=1";; esac
  BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
  CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_JOBS=1 \
    python3 research/tools/corner_audit.py $O/ca/seed1 --prefix bridge_i.udut. $A --guard-lo 0.772 --guard-hi 1.155 \
      --no-size --out $O/$c > $O/$c.txt 2>&1
  echo "$c rc=$? $(date -u +%H:%M)"
done
