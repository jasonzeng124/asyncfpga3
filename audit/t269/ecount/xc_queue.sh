#!/bin/bash
# T269 ecount: run xc_all.sh for each route named on the command line, one at a time
for n in "$@"; do /tmp/bot/t269/ecount/xc_all.sh $n; done
