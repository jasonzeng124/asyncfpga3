#!/bin/bash
# chainC: after the edge job (a FRESH edge.done) and job_misc: Dynamatic (1 core), then vbuild (2 cores)
while [ ! -f /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch/tmp/edge.done ] || [ ! -f /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch/tmp/misc.done ]; do sleep 20; done
/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch/scripts/job_dyn.sh > /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch/scripts/job_dyn.log 2>&1
/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch/scripts/job_vbuild.sh > /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch/scripts/job_vbuild.log 2>&1
echo DONE > /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch/tmp/chainC.done
