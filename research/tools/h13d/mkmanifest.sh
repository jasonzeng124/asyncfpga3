#!/usr/bin/env bash
# mkmanifest.sh -- helper h13d: keep/MANIFEST.txt (file, md5, what) over every file under $SHARED/helpers/h13d
D=$SHARED/helpers/h13d; cd $D || exit 1
what() {
  case "$1" in
    REPORT.md) echo "the report";;
    keep/PREDICTION.txt) echo "prediction, written 2026-12-24T21:03:56Z before any search result";;
    keep/PREDICTION_AB.txt) echo "each A/B's prediction, written before its knob arm was built";;
    keep/PROGRESS.txt) echo "progress notes, date -u stamped";;
    keep/MANIFEST.txt) echo "this file";;
    keep/h13d_tools.patch) echo "scripts/ as research/tools/h13d/ (git diff, base in REPORT.md; git apply --check result there)";;
    keep/tables/*) echo "table: $(basename $1)";;
    keep/analyses/*.s13d.json|keep/analyses/*.s13d.txt) echo "s13d_storage.py output (storage / split rows, greedy logs)";;
    keep/analyses/*.s13d_new.*) echo "s13d_new.py output (pipeline-split row new_all0)";;
    keep/analyses/port/*) echo "s13d_port.py output (memory-port rows P1 / P2)";;
    keep/logs/*) echo "run log";;
    keep/specs/*) echo "board_rebuild.sh / ab spec";;
    keep/scripts/*) echo "script (same as the patch)";;
    *) echo "-";;
  esac
}
find . -type f ! -path ./keep/MANIFEST.txt | sed 's|^\./||' | sort | while read f; do
  printf "%s\t%s\t%s\n" "$f" "$(md5sum "$f" | cut -d' ' -f1)" "$(what "$f")"
done > keep/MANIFEST.txt
wc -l keep/MANIFEST.txt
