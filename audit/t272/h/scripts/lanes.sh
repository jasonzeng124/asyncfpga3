#!/bin/bash
# two lanes of 2 cores each
S=/tmp/bot/t272/h/scripts/run_row.sh; D=/tmp/bot/t272/h/rs/research/data/dynbuf
( $S $D/routes_f20.tsv 563 f20d_563; $S $D/routes_f20.tsv 593 f20d_593; $S $D/routes_f20.tsv 312 f20c_312; $S $D/routes_f20.tsv 1 f20a_1; $S $D/routes_om.tsv 101 omb_101; $S $D/routes_f20.tsv 20 f20a_20 ) > /tmp/bot/t272/h/runs/laneA.log 2>&1 &
( $S $D/routes_f22.tsv 312 f22c_312; $S $D/routes_f22.tsv 73 f22b_73; $S $D/routes_f22.tsv 125 f22b_125; $S $D/routes_f22.tsv 101 f22b_101; $S $D/routes_f22.tsv 91 f22b_91; $S $D/routes_f20.tsv 619 f20d_619 ) > /tmp/bot/t272/h/runs/laneB.log 2>&1 &
wait
