#!/bin/bash
# mktrees.sh W -- the combination scan's trees (research/data/v32/README.md "The combination check"), under W/trees/:
# bdc/, kernels/ and research/tools/corner_audit.py of this checkout's HEAD (git archive), Dynamatic's build linked in
# (DYN, default $HOME/dynamatic), then the candidates' patches in landing order (git apply). v30 = flow v30's checkout
# (8b5a9d81c4). Prints one fingerprint per tree (md5 over bdc/'s files; corner_audit.py's md5), as recorded in scan/trees.txt;
# FP_ONLY=1: only print the fingerprints of the trees already in W/trees.
W=$1; R=$(cd "$(dirname "$0")/../../../../.." && pwd); D=research/data
IF="$D/ifconv/ifconv.patch $D/v32/ifconv_fix.patch"; DV=$D/divack/divack.patch; EM=$D/exitmerge/fe_exitmerge.patch; SO=$D/storeonly/storeonly.patch
mk() { local t=$1 c=$2; shift 2; rm -rf "$W/trees/$t"; mkdir -p "$W/trees/$t"
  git -C "$R" archive "$c" bdc kernels research/tools/corner_audit.py | tar -x -C "$W/trees/$t"
  ln -s "${DYN:-$HOME/dynamatic}" "$W/trees/$t/dynamatic"
  for p in "$@"; do ( cd "$W/trees/$t" && git apply "$R/$p" ) || { echo "$t: $p does not apply"; return 1; }; done
  fp "$t"; echo " $c + ${*:-nothing}"; }
fp() { echo -n "$1 bdc:$(cd "$W/trees/$1" && find bdc -type f ! -name '*.pyc' | sort | xargs md5sum | md5sum | cut -c1-8) corner_audit:$(md5sum < "$W/trees/$1/research/tools/corner_audit.py" 2>/dev/null | cut -c1-8)"; }
[ "${FP_ONLY:-}" ] && { for t in v30 base if dv em so all; do fp $t; echo; done; exit 0; }
mk v30 8b5a9d81c4
mk base HEAD
mk if HEAD $IF
mk dv HEAD $DV
mk em HEAD $EM
mk so HEAD $SO
mk all HEAD $IF $DV $EM $SO
