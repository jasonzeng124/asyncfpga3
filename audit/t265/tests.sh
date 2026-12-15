#!/usr/bin/env bash
# T265: research's unit tests at a worktree: bdc/ (pytest, every test file) and cells/verify/ (pytest), one line per test
# (pytest -rA), env -i (no stray knobs).  usage: tests.sh WT OUT
WT=$1; O=$2; mkdir -p $O
cd $WT/bdc && env -i PATH=$PATH HOME=$HOME python3 -m pytest -q -rA -p no:cacheprovider . > $O/bdc.txt 2>&1; echo "bdc exit $?" > $O/exit.txt
cd $WT/cells/verify && env -i PATH=$PATH HOME=$HOME python3 -m pytest -q -rA -p no:cacheprovider . > $O/verify.txt 2>&1; echo "verify exit $?" >> $O/exit.txt
echo TESTSDONE >> $O/exit.txt
