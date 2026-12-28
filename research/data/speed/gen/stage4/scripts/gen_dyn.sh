#!/bin/bash
# gen_dyn.sh B OUT -- the generated simulator for a build38/gls38 route B (B/gls/netlist_baked.v, B/host/dynsil_ps7.v,
# B/gls/dyn38_mem.v), from this worktree's research/data/speed/gen
G=${GEN:-$SHARED/helpers/gen_cover/wt/research/data/speed/gen}
B=$1; O=$2
GENSIM_HOST=dyn38 GENSIM_DYN_HOST=$B/host/dynsil_ps7.v GENSIM_DYN_MEM=${DYNMEM:-$B/gls/dyn38_mem.v} $G/build.sh $B/gls/netlist_baked.v $O
