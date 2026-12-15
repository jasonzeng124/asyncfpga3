#!/usr/bin/env bash
# T265: bdc/ unit tests only, at a worktree whose build/frontend holds cloud/fixtures/frontend (as the flow's trees do), env -i.
# usage: tests_bdc.sh WT OUT [PYTEST ARGS]
WT=$1; O=$2; shift 2; mkdir -p $(dirname $O)
cd $WT/bdc && env -i PATH=$PATH HOME=$HOME python3 -m pytest -q -rA -p no:cacheprovider "${@:-.}" > $O 2>&1; echo "exit $?" >> $O
