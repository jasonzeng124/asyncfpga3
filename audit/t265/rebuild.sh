#!/usr/bin/env bash
# T265: rebuild one BOARD-QUEUE item 75 route with research's board_rebuild.sh (unmodified) in its OWN clean worktree of
# commit C (default: research HEAD 678060fc91, the knob-free flow v29 code), the spec's ENV with the four removed knobs
# STRIPPED (BDC_TRIP_FUSE / BDC_TRIP_SPLIT / BD_SKEW_GATE_LAPS_OFF / X4_ALWAYS), TC = npnr_a18 (toolchain.sh must pass).
# usage: rebuild.sh K [C]  -> /tmp/bot/t265/rb/K.txt (board_rebuild's last line + the spec's SDF / FASM)
K=$1; C=${2:-678060fc91}; WT=/tmp/bot/wr_$K; O=/tmp/bot/t265/rb; mkdir -p $O
git -C /tmp/bot/repo worktree add -f --detach $WT $C -q 2>/dev/null || true
cd $WT || exit 1
[ -e dynamatic ] || ln -s /home/afpga/dynamatic dynamatic
rm -rf build/frontend; mkdir -p build; cp -r cloud/fixtures/frontend build/frontend
SP=research/data/suite/board/v29/${K}_s1.spec
sed -E '/^ENV=/{s/ (BDC_TRIP_FUSE|BDC_TRIP_SPLIT|BD_SKEW_GATE_LAPS_OFF|X4_ALWAYS)=[^ ]*//g}' $SP > $O/${K}_s1.noknob.spec
grep -c "TRIP_FUSE=\|TRIP_SPLIT\|GATE_LAPS\|X4_ALWAYS" $O/${K}_s1.noknob.spec > $O/$K.knobs_left
export TC=$SHARED/research_tc/npnr_a18
echo "head $(git rev-parse --short HEAD) dirty=$(git status --porcelain | grep -v 'dynamatic\|^?? build' | wc -l) toolchain=$(bash cells/verify/toolchain.sh > $O/$K.tc.txt 2>&1; echo $?)" > $O/$K.txt
BQ_RUNS=/tmp/bot/t265/bq_$K bash research/tools/suite/board_rebuild.sh $O/${K}_s1.noknob.spec >> $O/$K.txt 2>&1
echo "exit $? spec SDF=$(sed -n 's/^SDF=//p' $SP) FASM=$(sed -n 's/^FASM=//p' $SP)" >> $O/$K.txt
echo "RBDONE $K" >> $O/done.txt
