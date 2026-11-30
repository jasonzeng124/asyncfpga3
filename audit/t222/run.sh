#!/usr/bin/env bash
# T222: formal A87's new v14 Lean instances (RamV14 GatherS1 / Dot2S1): the audit's own rebuild of each route from the
# farm part's saved sizes / trims (research's mk_board_specs.py --all --stagefix --part-env at the part's commit
# 1749cd199c; build at that commit with audit/t205/build.sh), then the Lean gate list's LUT INITs and INT PIPs against
# the rebuilt fasm (audit/tools/lean_init_check.py, lean_pinorder_check.py).
set -u
A=/tmp/bot/repo/audit; RC=1749cd199c; SP=/tmp/bot/specs_v14_1a
for k in gather_s1 dot2_s1; do bash $A/t205/build.sh v14a_$k $RC $SP/$k.spec > /dev/null 2>&1 & done; wait
for k in gather_s1 dot2_s1; do echo "== $k: $(grep -E '^sdf|^trim|want' $A/t205/v14a_$k.log | tr '\n' ' ')"; done
