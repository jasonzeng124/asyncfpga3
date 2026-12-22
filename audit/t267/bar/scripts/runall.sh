#!/bin/bash
# runall.sh ENGINE JOBS PARALLEL -- every "period meta" line of JOBS through dynrun.sh
S=$(cd "$(dirname "$0")" && pwd)
xargs -P "$3" -L 1 bash -c "$S/dynrun.sh $1 \$0 \$1" < "$2"
