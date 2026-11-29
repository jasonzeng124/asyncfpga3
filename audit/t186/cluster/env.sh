# T186 on the cluster (session cluster-audit-30912588-1): the cloud scripts' /root and /home/user paths, moved.
export AUD=/tmp/bot/repo/audit          # audit dir of this clone
export WTB=/tmp/bot                     # worktrees: $WTB/wt-t186-$HALF
export G=/tmp/bot/t65                   # GLS work root (was /root/t65)
export OUTB=/tmp/bot/t186_out           # rebuilt routes (was /root/t186_out)
export TCX=${TC:?}                      # the cluster toolchain (fingerprints ok, nextpnr 6e5d224472232d5d)
export XDB=${XRAY_DB:?}
