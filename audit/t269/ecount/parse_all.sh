#!/bin/bash
# T269 ecount: parse every route whose six corner runs are done (routes_b.txt) -> b_rows / b_sum / b_check / b_report.md
cd /tmp/bot/t269/ecount
L=""; for x in $(cat routes_b.txt); do n=${x%%:*}; [ -f ca/$n/runs.txt ] && [ $(wc -l < ca/$n/runs.txt) -ge 6 ] && L="$L $x"; done
python3 -I parse_ca.py ca census_lines.tsv b_rows.tsv b_sum.tsv b_check.tsv $L && python3 -I b_report.py b_sum.tsv b_rows.tsv > b_report.md
echo "parsed:$L"
