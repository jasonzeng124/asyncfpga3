#!/bin/bash
X=/tmp/bot/runs/gen_x7
until grep -q '^exit' $X/gs_neg.wall 2>/dev/null; do sleep 30; done
J=1 $X/gs.sh stop $X/ref_patched.ref
