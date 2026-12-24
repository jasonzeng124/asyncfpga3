#!/bin/bash
# manifest.sh -- keep/MANIFEST.txt (written LAST): file, md5, what it is
K=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/divack4/keep
desc() { case $1 in
  divack4_main.patch) echo "THE LANDING PART (last part of v34.1b, after carrydi): rebased divack_recut + ack_cut() checks J/X/R/A (formal A119) + hrows worst-per-label fix + v33 fingerprints + tests/ackcut_checks_test.py";;
  divack4_d12.patch) echo "SEPARATE part on top of main: formal A119 D12, row Ix's data leg takes the cut (corner_audit.py + tests/ix_d12_test.py); rebased so it applies on n6 and n7";;
  PREDICTION.txt) echo "prediction 19:07Z + addendum 19:52Z (before any rejudge)";;
  README.md) echo "the report (REPORT.md is refused for helpers)";;
  tests/ackcut_checks_test.py) echo "constructed test (inside divack4_main.patch): POS + one NEG per check, 16 cases";;
  tests/ix_d12_test.py) echo "constructed D12 test (inside divack4_d12.patch)";;
  results/final7/log.txt) echo "final chain log: rule codes, patch md5s, unit comparisons, FINALDONE";;
  results/final7/ackcut_*) echo "ackcut_checks_test.py on n7+main, n7+main+D12, R1 rebased-only (NEG), n7 alone";;
  results/final7/ix_d12_*) echo "ix_d12_test.py on n7+main+D12, n7+main (NEG), n7 alone";;
  results/final7/mutants.txt) echo "8 mutants of the patched code, each failing its NEG";;
  results/final7/realneg.txt) echo "real-route injected NEGs (probe_neg.py) on il3 slow/fast, pr slow";;
  results/final7/u_*|results/final7/unit_*) echo "land34 run_unit.sh (45) exit codes / full outputs on n7, n7+main, n7+main+D12, and diffs vs unit_v341a";;
  results/n6_wip/*) echo "earlier results on 8cca605118d + n6 with the pre-fix patches (same checks)";;
  results/emitcmp.tsv) echo "v32_emit of every frontend fixture, HEAD+n6 vs +main";;
  results/v33_check.txt) echo "v33_check on n7 / n7+main, and its NEG";;
  results/toolchain_a18.txt) echo "cells/verify/toolchain.sh with npnr_a18 (8eb763d9512916cd): rc 0";;
  results/rule_code*) echo "rule_code.sh codes / --detail";;
  results/apply_check.txt) echo "git apply (scratch index) of main and D12 on 8cca605118d, 754cda21975, n6, n7; NEG old D12 on n7";;
  results/hdup_check.txt) echo "duplicate H label: R1's reading +20 (fail open) vs patched -50";;
  results/rejudge/SUMMARY.txt) echo "one result.txt line per rejudge arm and route (n6 arms 0/R/P/Pf/D, n7 arms N70/N7M/N7D)";;
  results/rejudge/*) echo "rejudge_rule.sh outputs (arm_route): result / gating / verdict / negative per corner / ACKCUT decision lines";;
  scripts/*) echo "helper scripts used (not for landing)";;
  *) echo "-";; esac; }
cd $K && find . -type f ! -name MANIFEST.txt | sed 's#^\./##' | sort | while read -r f; do printf '%s\t%s\t%s\n' "$f" "$(md5sum < "$f" | cut -c1-32)" "$(desc "$f")"; done > /tmp/bot/tmp/dv4/MANIFEST.tmp
{ echo "# divack4 keep/ MANIFEST (written LAST, $(date -u +%FT%TZ)): file, md5, what it is. main + D12 apply at claude/research 8cca605118d / 754cda21975 and on land341b stacks/n6 (a916bd82) and n7 (d255e44a) as the last parts."; cat /tmp/bot/tmp/dv4/MANIFEST.tmp; } > /tmp/bot/tmp/dv4/MANIFEST.new && mv /tmp/bot/tmp/dv4/MANIFEST.new $K/MANIFEST.txt; rm -f /tmp/bot/tmp/dv4/MANIFEST.tmp
