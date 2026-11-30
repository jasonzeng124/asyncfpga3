#!/usr/bin/env bash
# return on an auditable change (board commit; research headline / queue / corner / sim-vs-board; formal new A-section)
# or after MAXS seconds; print what changed.
cd /tmp/bot/repo; MAXS=${1:-2400}
st() { echo "board $(git log -1 --format=%h origin/claude/board)"; echo "rq $(git log -1 --format=%h origin/claude/research -- research/BOARD-QUEUE.md research/data/fifteen/README.md research/data/corner/README.md research/SIM-VS-BOARD.md)"; echo "fa $(git show origin/claude/formal:formal/FOR-RESEARCH.md | grep -m1 '^## A[0-9]' | cut -c1-100)"; echo "main $(git log -1 --format=%h origin/main -- README.md)"; echo "prog $(git log -1 --format=%h origin/claude/audit -- audit/PROGRAM.md)"; echo "npnr $(git log -1 --format=%h origin/claude/npnr -- npnr/FOR-RESEARCH.md npnr/patches 2>/dev/null)"; echo "npnrready $(git show origin/claude/npnr:npnr/JOURNAL.md 2>/dev/null | grep -c 'READY:')"; echo "pnr $(git log -1 --format=%h origin/claude/research -- research/data/pnr/README.md)"; }
git fetch -q origin; prev=$(st); t0=$(date +%s)
while [ $(( $(date +%s) - t0 )) -lt $MAXS ]; do sleep 30; git fetch -q origin 2>/dev/null; cur=$(st); if [ "$cur" != "$prev" ]; then comm -13 <(echo "$prev" | sort) <(echo "$cur" | sort); git log -1 --format='board: %h %s' origin/claude/board | cut -c1-140; git log -1 --format='research: %h %s' origin/claude/research -- research/BOARD-QUEUE.md research/data/fifteen/README.md research/data/corner/README.md research/SIM-VS-BOARD.md | cut -c1-140; date -u; exit 0; fi; done
echo "timeout (no auditable change) $(date -u)"
