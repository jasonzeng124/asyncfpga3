#!/bin/bash
# chainD: after the vvp arm (vvp.done): dg_task.sh at the switched tree on one Dynamatic route
while [ ! -f /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch/tmp/vvp.done ]; do sleep 20; done
/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch/scripts/job_dg.sh > /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch/scripts/job_dg.log 2>&1
echo DONE > /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch/tmp/chainD.done
