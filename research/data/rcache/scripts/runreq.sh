#!/bin/bash
# runreq.sh TREE REQUEST TASK TAG -- runtask.sh with a demo cache (RCACHE_DIR, default $WD/cache_demo)
export RCACHE_DIR=${RCACHE_DIR:-$SHARED/helpers/rcache/cache_demo}
exec "$SHARED/helpers/rcache/scripts/runtask.sh" "$@"
