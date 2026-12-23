#!/usr/bin/env bash
# cmp_rd8.sh A B -- cmp_rd.sh on runs/m8/rd: two offline rounds of round_m8.sh (runs/m8/rd/A, rd/B) file by file: every file of the round dir
# and the shared race_lines.txt, each run's own folder in text replaced by "<O>".  Not compared byte for byte (texts
# with times, paths of the binary or its version): inproc.txt, ca_<b>.txt, sizer.log; report.txt / verify.txt are
# compared (rulec's texts; they hold no times).  Prints the count and the differing files.
set -u
D=$HOME/dev2/proj/afpga-npnr/runs/m8/rd; A=$D/$1; B=$D/$2
n=0; d=""
for f in $(cd "$A" && find . -type f ! -name time.txt ! -name out.txt ! -name err.txt ! -name info.txt ! -name inproc.txt ! -name 'ca_*.txt' ! -name sizer.log | sed 's|^\./||' | sort); do
  n=$((n+1)); cmp -s <(sed "s|$A|<O>|g" "$A/$f") <(sed "s|$B|<O>|g" "$B/$f" 2>/dev/null) || d="$d $f"
done
for f in $(cd "$B" && find . -type f ! -name time.txt ! -name out.txt ! -name err.txt ! -name info.txt ! -name inproc.txt ! -name 'ca_*.txt' ! -name sizer.log | sed 's|^\./||' | sort); do
  [ -f "$A/$f" ] || d="$d +$f"
done
echo "$1 vs $2: $n files, differ:${d:- none}"
