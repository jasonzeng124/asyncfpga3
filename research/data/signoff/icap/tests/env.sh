# the shipped flow's environment for corner_audit (research/data/signoff/tools/run_ca.sh); sourced by the tests
export TMPDIR=${TMPDIR:-/tmp/bot/tmp/icap_tmp} PYTHONDONTWRITEBYTECODE=1 BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 \
  PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
  CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=1
CA_ARGS=(--prefix bridge_i.udut. --band 0.20 --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --no-size)
