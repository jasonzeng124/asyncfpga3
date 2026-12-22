#!/bin/bash
# dry_bodies.sh -- other bodies at the storeonly-only head "so" (ce1dacd0f9 + storeonly_landing.patch + v32 re-made, with
# retime's stubs COMMITTED there so a body's private worktree at HEAD carries them): does any guard trip on the landing?
K=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/solanding/keep; DR=/tmp/bot/tmp/solanding/dr
dr() { local c=$1 tag=$2 rqf=$3 t=$4; shift 4; timeout 900 bash $K/scripts/dryrun.sh "$DR/$c" "$rqf" "$t" "$tag" "$@" > "$K/dryrun/$tag.txt" 2>&1; echo "$tag: $(grep -h 'status=' "$K/dryrun/$tag.txt" | tail -1 | cut -c1-220)"; }
dr so so_fofall_a1_t1_branchloop research/data/fofall/requests_NOT_FILED/fofall_a1.sh 1
dr so so_fofall_t273_loop_path_memory research/data/fofall/requests_NOT_FILED/fofall_a1.sh 273
dr so so_divack3_t1_digitdiv research/data/divack3/requests_NOT_FILED/divack3_ab.sh 1
dr so so_pf_ab_t1_ns_search research/cluster/requests/pf_ab.sh 1
dr so so_so_ab_t1 research/cluster/requests/so_ab.sh 1
echo ALLDONE
