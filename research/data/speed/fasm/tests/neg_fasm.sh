#!/bin/bash
# neg_fasm.sh -- NEG for part 1 (as run 2026-12-23 07:2xZ): an altered FASM line must change the frames, with the antlr
# parser and with textX alike.  x2_loop_path's FASM (npnr a21 e5015ac1c00ecc25): line 25 LUT INIT bit 63 0->1; line 19145
# (a PIP) deleted.  Output in neg/neg_run.txt.
cd /tmp/bot/tmp/fasm_tmp && F=routes/x2_loop_path/loop_path_bench_gen.fasm && export FASM_ANTLR_PY=$SHARED/research_tc/fasm410/lib/python TMPDIR=/tmp/bot/tmp/fasm_tmp && \
awk 'NR==25 {sub(/64.b0/, "64'"'"'b1")} {print}' $F > neg/lutflip.fasm && diff $F neg/lutflip.fasm | head -4; \
awk 'NR!=19145' $F > neg/pipdel.fasm && diff $F neg/pipdel.fasm | head -3; \
for n in lutflip pipdel; do taskset -c 47 scripts/f2f_one.sh neg/$n.fasm neg/out_${n}_antlr antlr; done; taskset -c 47 scripts/f2f_one.sh neg/lutflip.fasm neg/out_lutflip_textx textx; echo "original frames: $(md5sum < routes/x2_loop_path/loop_path_bench_gen.frames | cut -c1-16)"; cmp neg/out_lutflip_antlr/out.frames routes/x2_loop_path/loop_path_bench_gen.frames | head -2; diff <(tr ',' '\n' < routes/x2_loop_path/loop_path_bench_gen.frames) <(tr ',' '\n' < neg/out_lutflip_antlr/out.frames) | head -6
