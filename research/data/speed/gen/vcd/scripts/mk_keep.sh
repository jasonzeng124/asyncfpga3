#!/usr/bin/env bash
# mk_keep.sh -- $WD/keep: gen_vcd.patch (mkpatch.sh), a plain copy of research/data/speed/gen/vcd/, the Stage 7 section, MANIFEST
set -euo pipefail
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_vcd; WT=$WD/wt; K=$WD/keep
rm -rf "$K.new"; mkdir -p "$K.new"
/tmp/bot/runs/gen_vcd/patch/mkpatch.sh "$K.new/gen_vcd.patch" > /dev/null
cp -r "$WT/research/data/speed/gen/vcd" "$K.new/vcd"
sed -n '/^## Stage 7 (2026-12-22/,$p' "$WT/research/data/speed/gen/README.md" > "$K.new/gen_README_stage7.md"
P=$K.new/gen_vcd.patch
{
echo "gen_vcd helper deliverables (2026-12-22). Each file -> its repo path. Nothing here is applied or committed; the research agent commits."
echo "Base: HEAD 2106402e04 + research/data/speed/held/{gen_s6,gen_dyn_wide,gen_dyn_portb,gendyn_campaign}.patch applied in that order"
echo "(local commit 0db540a73b in the helper's worktree). gen_vcd.patch is independent of helper gen_switch's gensim_switch.patch"
echo "(md5 6e9f072a): no common file, both orders apply and give the same tree (checked on a scratch index)."
echo
echo "gen_vcd.patch  (md5 $(md5sum < "$P" | cut -c1-8), $(grep -c '^+++ ' "$P") files)  -> research/data/speed/held/gen_vcd.patch"
echo "    \`git apply --index gen_vcd.patch\` at the base: the code (research/data/speed/gen/{gen_sim.py,rt.c},"
echo "    research/tools/eventgraph/{fullstack_dump.sh,gensim_dump.sh (new)}, research/tools/corner/fullstack_bands.sh,"
echo "    research/tools/auto/auto_size.sh), the Stage 7 section of research/data/speed/gen/README.md, and the new"
echo "    directory research/data/speed/gen/vcd/ (README.md, vcd_cmp.py, scripts/, evidence/) -- the copies below."
echo "    MEMO KEYS: changes research/tools/eventgraph's tree (auto_size stk_key, suite_one dck_key + m36/m36s/m50) and"
echo "    the generator's sources (stk_key; with gensim_switch also dck_key): land when no AUTO_CKPT flow is in flight"
echo "    and no farm request is filed-but-not-submitted (vcd/README.md 'Landing')."
echo "gen_README_stage7.md -> research/data/speed/gen/README.md  (the section the patch appends; for reading)"
(cd "$K.new" && find vcd -type f | sort) | while read -r f; do echo "$f -> research/data/speed/gen/$f"; done
} > "$K.new/MANIFEST.txt"
rm -rf "$K.old"; [ -d "$K" ] && mv "$K" "$K.old"; mv "$K.new" "$K"; rm -rf "$K.old"
echo "keep: $(find "$K" -type f | wc -l) files, patch md5 $(md5sum < "$K/gen_vcd.patch" | cut -c1-8)"
