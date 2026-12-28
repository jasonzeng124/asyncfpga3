#!/bin/bash
# cmp_vbuild.sh -- the local switched vbuild.sh task 65 ($WD/vbuild/out) against the farm's vvp task results/val_build_s4m/65
# (origin/claude/cluster), file by file, byte compare, no normalization; files whose content names times / paths / the
# checkout (task.txt, summary.txt, log.txt, phases.txt, toolchain.txt, SKIPPED.txt) are listed but not compared.
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch; O=$WD/vbuild/out; REF=origin/claude/cluster:results/val_build_s4m/65
G="git -C /tmp/bot/repo"
for f in $($G ls-tree --name-only origin/claude/cluster results/val_build_s4m/65/ | sed 's|.*/||'); do
  case $f in task.txt|summary.txt|log.txt|phases.txt|toolchain.txt|SKIPPED.txt|auto) echo "$f: not compared (times / paths / checkout)"; continue;; esac
  if [ ! -f $O/$f ]; then echo "$f: MISSING locally"; continue; fi
  $G show $REF/$f | cmp -s - $O/$f && echo "$f: same ($(wc -l < $O/$f) lines)" || { echo "$f: DIFF"; diff <($G show $REF/$f) $O/$f | head -6; }
done
