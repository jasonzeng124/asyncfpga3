#!/bin/bash
while [ ! -f /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/routes/hor2s/job.done ]; do sleep 20; done
/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/scripts/job_misc.sh > /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/scripts/job_misc.log 2>&1
/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/scripts/job_dyn.sh > /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/scripts/job_dyn.log 2>&1
