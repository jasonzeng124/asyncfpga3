#!/usr/bin/env bash
# Audit watcher (cluster): exits on a new claude/board commit, a change to research's BOARD-QUEUE / headline files or a
# research commit naming a headline / board item / v16 result, an npnr READY, a formal commit that is not PROGRAM, or
# after T seconds (default 3300; owner 2026-12-01 18:15 UTC: watchers at most 55 minutes). While waiting it refreshes audit/LOCK every 40 min (commit + push).
# usage: watch_events.sh [T] [SESSION_ID]
set -u
cd /tmp/bot/repo
T=${1:-3300}; SID=${2:-cluster-audit}; t0=$(date +%s); last=$t0
b0=$(git rev-parse origin/claude/board); r0=$(git rev-parse origin/claude/research); n0=$(git rev-parse origin/claude/npnr); f0=$(git rev-parse origin/claude/formal)
while :; do
  sleep 300; git fetch -q origin 2>/dev/null
  b=$(git rev-parse origin/claude/board); r=$(git rev-parse origin/claude/research); n=$(git rev-parse origin/claude/npnr); f=$(git rev-parse origin/claude/formal); ev=""
  [ "$b" != "$b0" ] && ev="$ev | board: $(git log --format=%s -1 $b | cut -c1-100)"
  if [ "$r" != "$r0" ]; then ch=$(git diff --name-only $r0 $r -- research/BOARD-QUEUE.md research/data/fifteen/README.md research/SIM-VS-BOARD.md README.md | tr '\n' ' ')
    g=$(git log --format=%s $r0..$r | grep -iE 'headline|BOARD-QUEUE|board item|item 6[0-9]|v16.*(PASS|%)|v15u2.*(PASS|%)' | head -2 | tr '\n' ';')
    [ -n "$ch$g" ] && ev="$ev | research: $ch $g"; fi
  if [ "$n" != "$n0" ]; then g=$(git log --format=%s $n0..$n | grep -E 'READY' | head -1); [ -n "$g" ] && ev="$ev | npnr: $g"; fi
  if [ "$f" != "$f0" ]; then g=$(git log --format=%s $f0..$f | grep -v -E '^PROGRAM|: lock \(|waiting' | head -1); [ -n "$g" ] && ev="$ev | formal: $g"; fi
  [ -n "$ev" ] && { echo "EVENT $(date -u +%H:%M)$ev"; exit 0; }
  now=$(date +%s)
  if [ $((now-last)) -ge 2400 ]; then echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) $SID" > audit/LOCK
    git add audit/LOCK && git commit -q -m "audit: lock (waiting on events)

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" && { git pull -q --rebase origin claude/audit && git push -q origin claude/audit || echo "LOCK PUSH FAILED $(date -u +%H:%M)"; }; last=$now; fi
  [ $((now-t0)) -ge $T ] && { echo "TIMEOUT $(date -u +%H:%M)"; exit 0; }
done
