# the flow's rule environment (signoff_verdict.sh / rule()), plus the specs' CA_BENCHCAP=1
export BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
  CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 TMPDIR=/tmp/bot/tmp/ss COLUMNS=1000 CA_JOBS=1
export TC=$SHARED/research_tc/npnr_a18
