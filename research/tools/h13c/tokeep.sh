#!/bin/bash
# tokeep.sh -- refresh $SHARED/helpers/h13c/keep from the run tree (re-runnable; helper h13c)
H=/tmp/bot/tmp/h13c; K=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/h13c/keep
cd $H || exit 1
# v1 leftovers (superseded)
rm -f $K/list1.txt $K/list2.txt $K/list_floor1.txt $K/list_meas.txt $K/ours_list.txt
rm -rf $K/out $K/neg $K/scripts $K/stage
mkdir -p $K/scripts $K/out $K/neg $K/logs $K/draft $K/sens
cp bin/floor.py bin/agg.py bin/reading.py bin/mdtable.py bin/runfloors.py bin/refresh.sh bin/run_all.sh bin/addroutes.py \
   bin/mkroutes.py bin/mkspec.sh bin/rebuild.sh bin/lanes.sh bin/dynrb.sh bin/mkfreq_all.sh bin/rcscan.py bin/after.sh \
   bin/dbg_path.py bin/tokeep.sh bin/mkmanifest.sh bin/collect.py bin/mkpatch.sh bin/mkreport.sh bin/watch.sh $K/scripts/
cp table_all.tsv $K/floor_table.tsv; cp routes_all_out.tsv $K/floor_routes.tsv; cp loops_all.tsv $K/floor_loops.tsv
cp routes_all.tsv $K/routes_in.tsv; cp reading.txt $K/reading.txt; cp list_floor_all.txt $K/list_floor_all.txt
cp freq_all/summary.txt $K/freq_summary.txt
cp out/*.json out/*.txt $K/out/
cp neg/*_plant.* neg/*_drop.* neg/summary.txt neg/table_negx*.tsv neg/routes_negx*.tsv neg/list_v2.txt neg/l_o.txt neg/l_d.txt $K/neg/
cp table_ambfwd.tsv routes_ambfwd_out.tsv $K/sens/; cp out_ambfwd/dyn_collatz_s*.txt $K/sens/
cp dyn/rebuild.log $K/logs/dyn_rebuild.log; cp rblog/lanes.log $K/logs/ours_rebuild_lanes.log
cp draft/floor13c_o.sh draft/floor13c_d.sh $K/draft/
ls $K | tr '\n' ' '; echo; du -sh $K
