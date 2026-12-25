#!/usr/bin/env bash
# rows_stream.sh CPUS ID... -- check 1 (land.sh phase 2) on the IDs, research's Python on CPUS (two corners at once) and the
# drivers on the same CPUS; drivers = runs/m15/npnr/xilinx/rulec (npnr-m15 c082ee83, no define)
D=$HOME/dev2/proj/afpga-npnr; C=$1; shift
CPUS=$C REFCPUS=$C bash $D/scratch/m15pre/land.sh 6b2bd388111 --rows $D/runs/m15/npnr/xilinx/rulec "$@"
