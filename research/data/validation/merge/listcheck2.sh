#!/bin/bash
# listcheck2.sh WT -- listcheck.sh (research/data/validation/merge) with suite_x4.sh's forms loop found by its start
# ('for f in u4:x4', so the x8 landing's 'for f in u4:x4 u8:x8 p8:p8' too) and a stop if it is not found: listcheck.sh's
# grep of 'for f in u4:x4 p8:p8' finds nothing after the x8 landing and then reports forms=x2 for every kernel, silently.
# The list-reading parts of run_suite.sh, suite_x4.sh and local_part.sh, run on the patched worktree WT,
# lines copied from the scripts themselves (sed on their text), nothing built.
WT=$1; cd "$WT" || exit 1; R=$WT
echo "== run_suite.sh: its KS line ($(grep -n 'mapfile -t KS' research/tools/suite/run_suite.sh | cut -d: -f1)), with no arguments"
eval "$(grep -m1 'mapfile -t KS' research/tools/suite/run_suite.sh | sed 's/^KS=("\$@"); \[ \${#KS\[@\]} -gt 0 \] || //')"
echo "kernels: ${#KS[@]}; of the 21: $(for k in "${KS[@]}"; do grep -qP "^$k\tval\t" research/tools/headline38/suite_full.txt && echo $k; done | wc -l);" \
     "of suite_full.txt's 59: $(for k in "${KS[@]}"; do grep -qP "^$k\t" research/tools/headline38/suite_full.txt && echo $k; done | wc -l)"
FL=$(grep -m1 '^for f in u4:x4' research/tools/suite/suite_x4.sh); [ -n "$FL" ] || { echo "STOP: no forms loop in suite_x4.sh"; exit 1; }
echo "== suite_x4.sh: its FORMS line ($(grep -n '^for f in u4:x4' research/tools/suite/suite_x4.sh | cut -d: -f1): $(echo "$FL" | grep -o 'for f in [^;]*')) for each of suite_full.txt's 59 kernels, + fixture"
for K in $(grep -v '^#' research/tools/headline38/suite_full.txt | cut -f1); do
  FORMS=""; eval "$FL"
  fx=no; [ -f cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir ] && fx=yes
  printf '%s\t%s\tx2-fixture=%s\tforms=%s\n' "$K" "$(grep -P "^$K\t" research/tools/headline38/suite_full.txt | cut -f2,3)" $fx "x2${FORMS:+ }$(echo $FORMS | sed 's/[a-z0-9]*://g')"
done
echo "== local_part.sh: its request-parsing lines on a version-part body whose KS is suite_full.txt's 59 (one seed, offset 0)"
B=$(mktemp); { echo "#CLUSTER array=1-59 cores=2 mem=16G time=60"; echo "KS=($(grep -v '^#' research/tools/headline38/suite_full.txt | cut -f1 | tr '\n' ' '))"; echo 'K=${KS[$(( TASK - 1 + 0 ))]}; S=1'; } > $B
RF=$B; ok=0; bad=""
eval "$(sed -n '/^KSL=\$(grep/p; /^OFF=\$(sed/p' research/tools/suite/local_part.sh)"
eval "$KSL"
for K in $(grep -v '^#' research/tools/headline38/suite_full.txt | cut -f1); do
  TASK=""; eval "$(grep -m1 '^TASK=""; for i in' research/tools/suite/local_part.sh)"
  [ -n "$TASK" ] && [ "$TASK" -ge 1 ] && ok=$((ok + 1)) || bad="$bad $K"
done
echo "local_part finds $ok of 59 (offset $OFF, seed $SEED)${bad:+; not found:$bad}"; rm -f $B
