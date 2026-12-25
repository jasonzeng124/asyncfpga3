#!/usr/bin/env bash
# waitev.sh SECONDS [ERE] -- block until a new line matching ERE (default: any result) lands in cov34's logs or SECONDS pass
P=${2:-gls |rj |rebuild |slow |fast |ALLDONE|GQ}
timeout "$1" bash -c "tail -n 0 -F /tmp/bot/tmp/cov34/gls/gls.log /tmp/bot/tmp/cov34/rjq.log /tmp/bot/tmp/cov34/q.log /tmp/bot/tmp/cov34/census/cens.log 2>/dev/null | grep -m1 -E '$P'" | cut -c1-300
echo "waited until $(date -u +%T)"
