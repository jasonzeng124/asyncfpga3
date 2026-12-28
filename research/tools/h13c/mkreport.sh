#!/bin/bash
# mkreport.sh STAGE_DIR VERSION -- assemble REPORT.md from report_head/mid/tail + mdtable.py's tables (helper h13c)
H=/tmp/bot/tmp/h13c; cd $H || exit 1; ST=$1; V=$2
RO=$ST/research/data/h13c/routes_o.tsv; RD=$ST/research/data/h13c/routes_d.tsv
nO=$(grep -vc '^#' $RO); u8=$(awk -F'\t' '!/^#/ && $4=="u8"{print $1; exit}' $RO)
nD=$(grep -vc '^#' $RD); pa=$(awk -F'\t' '!/^#/ && $4=="dynbuf_picka"{print $1; exit}' $RD)
[ -n "$u8" ] && { OX="$((u8-1))"; OU="$u8-$nO"; } || { OX=$nO; OU="(none)"; }
[ -n "$pa" ] && { DX="$((pa-1))"; DP="$pa-$nD"; } || { DX=$nD; DP="(none)"; }
PH=$(git -C /tmp/bot/tmp/wt_h13c rev-parse --short=11 origin/claude/research)
python3 bin/mdtable.py table_all.tsv > report_tables.md
n1=$(grep -n '^$' report_tables.md | head -1 | cut -d: -f1)
STAMP=$(date -u +%FT%TZ)
{ sed "s/STAMP/$STAMP/; s/REPORT v2/REPORT $V/" report_head.md; sed -n "1,$((n1-1))p" report_tables.md; cat report_mid.md
  sed -n "$((n1+1)),\$p" report_tables.md
  sed "s/PATCHHEAD/$PH/; s/ROWSO_X/$OX/; s/ROWSO_U8/$OU/; s/ROWSD_X/$DX/; s/ROWSD_P8/$DP/" report_tail.md; } > REPORT_$V.md
echo "REPORT_$V.md $(wc -l < REPORT_$V.md) lines; ours rows 1-$OX + $OU, dyn rows 1-$DX + $DP, patch head $PH"
