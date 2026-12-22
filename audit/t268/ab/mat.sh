#!/bin/bash
# mat.sh REQ DEST -- copy results/REQ of origin/claude/cluster into DEST/results/REQ via git ls-tree + git show (read-only)
REQ=$1; DEST=$2; C=$(git -C /tmp/bot/repo rev-parse origin/claude/cluster)
rm -rf "$DEST/results/$REQ"; mkdir -p "$DEST/results/$REQ"
git -C /tmp/bot/repo ls-tree -r --name-only $C results/$REQ | while read -r f; do
  mkdir -p "$DEST/$(dirname "$f")"; git -C /tmp/bot/repo show "$C:$f" > "$DEST/$f"; done
echo "$C" > "$DEST/results/$REQ.commit"
