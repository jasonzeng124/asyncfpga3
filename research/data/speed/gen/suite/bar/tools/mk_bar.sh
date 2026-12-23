#!/bin/bash
# mk_bar.sh: keep/BAR.md = tools/bar_head.md + the counts (bar_counts.py on keep/tally/) + tools/bar_notes.md
W=$SHARED/helpers/genbar
{ cat $W/tools/bar_head.md; echo; echo "Counts at $(date -u +%FT%TZ), origin/claude/cluster $(git -C /tmp/bot/tmp/genbar/wt log -1 --format='%h %cI' origin/claude/cluster) (keep/tally/*.tsv = one line per farm task, tools/tally.sh / tally_dyn.sh):"; echo
  (cd /tmp/bot/repo && python3 $W/tools/bar_counts.py); echo; cat $W/tools/bar_notes.md; } > $W/keep/BAR.md.new && mv $W/keep/BAR.md.new $W/keep/BAR.md
echo "BAR.md $(wc -l < $W/keep/BAR.md) lines"
