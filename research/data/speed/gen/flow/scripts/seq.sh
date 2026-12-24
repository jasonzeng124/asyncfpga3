#!/bin/bash
# seq.sh -- at most 3 of my processes: the edge job after job_lfsr, the Dynamatic job after job_hor
( while [ ! -f /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/routes/lfsr/job.done ]; do sleep 20; done; /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/scripts/job_edge.sh > /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/scripts/job_edge.log 2>&1 ) &
( while [ ! -f /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/routes/hor2s/job.done ]; do sleep 20; done; /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/scripts/job_dyn.sh > /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/scripts/job_dyn.log 2>&1 ) &
wait
