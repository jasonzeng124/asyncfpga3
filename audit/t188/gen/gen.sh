#!/bin/bash
# T188 gen.sh ARM OUTDIR: regenerate formal's Lean file for quadrec from research/data/autorw/quadrec.mlir with formal's
# own generator (formal/tools-A/rewrite/ringfuse_autoproof.sh, tv_gate.sh's flag set s1 + AP_DEC=1, NSUF=BQ13), run from
# byte-identical scratch copies of wt-r188 (bdc, kernels, dynsrc) and wt-f188 (formal tools) so nothing under wt-* is written.
# ARM: v10      = BDC_AUTO=1 BDC_AUTO_REWRITES=0 + v10 spec ENV (as the item-47 build ran it, audit/t186/build.sh)
#      v10lit   = the v10 spec ENV only (BDC_FORK_OUT_LINK, no BDC_AUTO)
#      v13      = BDC_AUTO=1 BDC_AUTO_REWRITES=0 + v13local spec ENV (bdc does not read BD_DEFINES / TRIM_STAGEFIX)
#      v13full  = v13 + BD_DEFINES=-DBD_SYMTRIM TRIM_STAGEFIX=1 (the spec line verbatim)
#      noknob   = no BDC_* knob at all (control)
set -euo pipefail
ARM=$1; O=$2
G=/tmp/bot/t188/gen; RS=$G/rs; H=$G/fs/formal/tools-A/rewrite
M=${MLIR:-/tmp/bot/wt-r188/research/data/autorw/quadrec.mlir}   # MLIR=... overrides (mutation runs)
FX=$(mktemp -d $G/fx.XXXX); mkdir -p $FX/quadrec/comp; cp $M $FX/quadrec/comp/handshake_transformed.mlir
REL=$(python3 -c "import os,sys; print(os.path.relpath(sys.argv[1], sys.argv[2]))" $FX $RS/cloud/fixtures)
FO="BDC_FORK_OUT_LINK=n20__0,n23__0,n25__0,n27__0"
V13="BDC_LINK_DEPTHS=ulink_n_trueResult_16=2,ulink_n_trueResult_18=2,ulink_n_trueResult_20=2 BDC_SHIFT_MASK=1"
case $ARM in
  v10)     KN="BDC_AUTO=1 BDC_AUTO_REWRITES=0 $FO";;
  v10lit)  KN="$FO";;
  v13)     KN="BDC_AUTO=1 BDC_AUTO_REWRITES=0 $FO $V13";;
  v13full) KN="BDC_AUTO=1 BDC_AUTO_REWRITES=0 $FO $V13 BD_DEFINES=-DBD_SYMTRIM TRIM_STAGEFIX=1";;
  noknob)  KN="";;
  *) echo "bad arm"; exit 2;;
esac
mkdir -p $O
echo "arm $ARM knobs [$KN] mlir $(md5sum < $M | cut -c1-8) fixdir $REL"
env PYTHONDONTWRITEBYTECODE=1 $KN AP_INEQ=1 AP_OPSX=1 CF_MULTIDECL=1 CF_IFTEST=1 AP_DEC=1 FIXDIR=$REL NSUF=BQ13 TAILN=5 \
  $H/ringfuse_autoproof.sh $RS $O quadrec
ls -la $O; md5sum $O/*.lean
