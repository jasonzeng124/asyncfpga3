#!/bin/bash
# chainA: after the switched draws (gen.done): the vvp arm's draws (1 core)
while [ ! -f /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch/tmp/gen.done ]; do sleep 20; done
/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch/scripts/job_vvp.sh > /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch/scripts/job_vvp.log 2>&1
/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch/scripts/job_dg.sh > /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch/scripts/job_dg.log 2>&1
echo DONE > /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch/tmp/chainA.done
