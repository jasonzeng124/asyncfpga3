#!/bin/bash
# queue3.sh WAITPID -- after the pilot queue (WAITPID) exits: pilot_report.py over every pilot into pilots/report.txt
W=$1; WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/fofall
while kill -0 $W 2>/dev/null; do sleep 60; done
{ echo "# pilot_report.py $(date -u +%FT%TZ)"; python3 $WD/keep/scripts/pilot_report.py $WD/pilots; } > $WD/pilots/report.txt 2>&1
