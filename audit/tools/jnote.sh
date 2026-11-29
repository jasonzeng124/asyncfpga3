#!/usr/bin/env bash
# append a journal note with the CURRENT UTC time as its heading (stdin = the note's bullet lines)
J=$(dirname "$0")/../JOURNAL.md
{ echo "### progress $(date -u +%H:%M)"; cat; } >> "$J"
