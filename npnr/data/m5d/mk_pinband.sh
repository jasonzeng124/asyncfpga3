#!/usr/bin/env bash
# mk_pinband.sh OUT -- M5d's test tree "pinband": the v34 pin (runs/r34/res) as a symlink farm, with ONE file replaced:
# research/tools/inplace/size_step.sh is npnr-m5b's band-rule step (runs/m5b/resR1's, a3cb05fa07 = f095e385ee's text:
# corner_audit.py --band at AUTO_RULE_CORNERS, merge_rules.py, the race step).  So it is the pin's band rule (corner_audit,
# tighten, skew, ... at 5b6a08845e) driven by the band step: what npnr-m5d's round implements.  Used with --no-rev-check
# (its size_step.sh is not the pin's, so the hash check refuses it, as it must).
set -eu
D=$HOME/dev2/proj/afpga-npnr; P=${PIN:-$D/runs/r34/res}; B=$D/runs/m5b/resR1; O=$1   # PIN: another pin tree (v34.1a: runs/m5d/resQ, a worktree of c100d8aad5)
rm -rf "$O"; mkdir -p "$O/research/tools/inplace"
for x in "$P"/* "$P"/.[!.]*; do [ -e "$x" ] || continue; case $(basename "$x") in research|.git) ;; *) ln -s "$x" "$O/";; esac; done
for x in "$P"/research/*; do [ "$(basename "$x")" = tools ] || ln -s "$x" "$O/research/"; done
mkdir -p "$O/research/tools"
for x in "$P"/research/tools/*; do [ "$(basename "$x")" = inplace ] || ln -s "$x" "$O/research/tools/"; done
for x in "$P"/research/tools/inplace/*; do [ "$(basename "$x")" = size_step.sh ] || ln -s "$x" "$O/research/tools/inplace/"; done
cp "$B/research/tools/inplace/size_step.sh" "$O/research/tools/inplace/size_step.sh"
md5sum "$O/research/tools/inplace/size_step.sh"
