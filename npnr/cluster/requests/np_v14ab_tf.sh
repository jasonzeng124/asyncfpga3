#!/bin/bash
#CLUSTER array=1-46 cores=1 mem=1G time=5
# npnr A/B, arm TF: SUPERSEDED before it started (2026-11-30) by arm TFC (npnr/cluster/requests/np_v14ab_tfc.sh: the
# same plus NEXTPNR_ASYNC_CTRL=0.95, toolchain a10). Template-free DPATH without a weight on the handshake arcs built
# collatz s1 locally at an untrimmed P of 19517 ps against v14's 16384 (+19 %): the falling edges and acknowledges,
# which no line is sized against, were left to wirelength while the data paths pulled hard. Each task only says so.
echo "npnr A/B arm tf: superseded by np_v14ab_tfc before it ran; nothing was built" > "$OUT/task.txt"
exit 0
