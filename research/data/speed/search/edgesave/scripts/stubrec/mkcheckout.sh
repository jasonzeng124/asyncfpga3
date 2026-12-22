#!/bin/bash
# mkcheckout.sh EDGE38 DIR -- a fake checkout: the given edge38.sh + the record stubs (sweep38.sh, judge38.py, dyn_sta.py)
set -eu
S=$(cd "$(dirname "$0")" && pwd); T=$2
mkdir -p $T/research/tools/dyn38 $T/research/tools/suite
cp "$1" $T/research/tools/dyn38/edge38.sh; chmod +x $T/research/tools/dyn38/edge38.sh
cp $S/sweep38.sh $T/research/tools/dyn38/sweep38.sh; chmod +x $T/research/tools/dyn38/sweep38.sh
cp $S/judge38.py $T/research/tools/dyn38/judge38.py; cp $S/dyn_sta.py $T/research/tools/suite/dyn_sta.py
