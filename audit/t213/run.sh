#!/usr/bin/env bash
# T213: GLS of the August collatz bench bitstream (research/board/aug/builds, bit 6f62bf4a) at the measured band, host
# clock 100 MHz as on the board (FCLK_PS 10000), research's GLS host at research head, col18 vectors, own oracle / slope.
# usage: t213_run.sh TAG FIELD [chain rest cellspec]
set -u
TG=$1; FLD=$2; C=${3:-0.2305}; RR=${4:-0.2305}; CS=${5:-CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305}
A=/tmp/bot/repo/audit; source $A/t186/cluster/env.sh
export RWT=/tmp/bot/wt-rhead; HH=t213_aug_collatz
mkdir -p $G/$HH; cp -n /tmp/bot/t213/aug/* $G/$HH/
export PS_MON_GEN=$A/t104/mon_both1.py
HWD=$HH GLS_SDF_FIELD=$FLD VECF=/tmp/bot/wt-rhead/research/data/eventgraph/gate/col18.hex BAND_CHAIN=$C BAND_REST=$RR BAND_CELL_SPEC=$CS SCAT=0 REGION=0 FCLK=10000 TBATCH=4000000 \
  timeout 30000 bash $A/t186/cluster/gate_mem.sh collatz $TG
