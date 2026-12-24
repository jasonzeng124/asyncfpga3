#!/usr/bin/env bash
# prune_s11t.sh -- runs/s11t after its rows are written: outputs.md5 per arm (md5, size, path of every .json / .sdf / .bit /
# .fasm / .v / arcs.tsv), then the bulk goes.  abc9_s1 keeps its route (the backslash-name fixture: routed + synth JSON,
# nextpnr SDF, bit, fasm, the C++ hook's SDF + arcs, the bench Verilog; KEEP); base_s1 / depth_s1 (byte-identical to
# research's npnr_a21 routes, SDF md5 a8ff1969 / 24412846) keep logs and small text only.  tmp/ goes.
set -u
R=$HOME/dev2/proj/afpga-npnr/runs/s11t
for a in abc9 base depth; do
  O=$R/arms/${a}_s1; b=$(du -sm $O | cut -f1)
  find $O -type f \( -name '*.json' -o -name '*.sdf' -o -name '*.bit' -o -name '*.fasm' -o -name '*.v' -o -name '*arcs.tsv' \) -printf '%P\t%s\n' | sort |
    while IFS=$'\t' read -r p s; do printf '%s  %s  %s\n' "$(md5sum < "$O/$p" | cut -c1-32)" "$s" "$p"; done > $O/outputs.md5
  rm -rf $O/gls_cache $O/new $O/old $O/m13t $O/json_res $O/json_arm $O/rules_res $O/rules_arm $O/py_new $O/py_old $O/cli
  find $O/gls -type f ! \( -name '*.log' -o -name '*.txt' -o -name 'kwin_mon.v' -o -name '*.tsv' -o -name 'provenance.txt' \) -delete
  find $O/gls -type f -size +2M -delete
  if [ $a = abc9 ]; then
    echo "s11t: the A1 (abc9) varshift plain seed 1 route, 709 backslash-named LUTs (68 kernel cells): the fixture for SDF-unescape checks" > $O/KEEP
  else
    find $O -maxdepth 1 -type f \( -name '*.json' -o -name '*.sdf' -o -name '*.bit' -o -name '*.fasm' -o -name '*arcs.tsv' -o -name '*.v' \) -delete
  fi
  find $O -type d -empty -delete
  echo "prune_s11t: $O $b MB -> $(du -sm $O | cut -f1) MB"
done
rm -rf $R/tmp $R/kneg
du -sh $R
