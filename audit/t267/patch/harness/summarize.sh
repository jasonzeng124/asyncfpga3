#!/bin/bash
# summarize.sh -- results/summary.tsv: one line per kill sweep (results/t*.tsv): cases, EQUAL, DIFFERS, broken lines, cases with
# 3+ starts, cases whose kill hit each event kind, fliprun runs, redone runs
R=$(cd "$(dirname "$0")/../results" && pwd)
{ echo -e "sweep\tcases\tEQUAL\tDIFFERS\tbroken\tstarts>=3\tkilled_at(awk/cat/vvp/judge/flipjudge/sort)\tfliprun_runs\tredone_runs"
  for f in $R/t*.tsv; do
    b=$(basename $f .tsv)
    awk -F'\t' -v b=$b '
      { n++; if ($2 == "EQUAL") e++; else if ($2 == "DIFFERS") d++; else x++
        if ($3 ~ /starts=[3-9]/) s3++
        for (i = 1; i <= NF; i++) { if ($i ~ /^flipr=/) { split($i, a, "="); fr += a[2] } if ($i ~ /^redo=/) { split($i, a, "="); rd += a[2] }
          if ($i ~ /^killed=/) { k = $i; na += gsub(/\(awk\)/, "", k); nc += gsub(/\(cat\)/, "", k); nv += gsub(/\(vvp_start/, "", k)
            nf += gsub(/\(judge_flip/, "", k); nj += gsub(/\(judge /, "", k); ns += gsub(/\(sort\)/, "", k) } } }
      END { printf "%s\t%d\t%d\t%d\t%d\t%d\t%d/%d/%d/%d/%d/%d\t%d\t%d\n", b, n, e, d, x, s3, na, nc, nv, nj, nf, ns, fr, rd }' $f
  done; } > $R/summary.tsv
cat $R/summary.tsv
