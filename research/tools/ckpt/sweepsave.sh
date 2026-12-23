#!/usr/bin/env bash
# sweepsave.sh SWEEP ST ROUTE_ID -- one save of a Dynamatic edge sweep (research/tools/dyn38/edge38.sh's OUT/sweep) into
# a resume state ST (ST/sweep + ST/route.md5), for the resume wrappers' saver loops (research/data/validation/vdynr.sh,
# research/data/unroll8/local_tools/job_dyn.sh). Helper ckpt, 2026-12-23 (owner 2026-12-22 22:10 UTC, item 5).
# Called every poll (15 s); saves only when something changed (the row tables or a simulator checkpoint), and then
# incrementally, so a finished row or a new checkpoint reaches ST within one poll -- the saver it replaces copied the
# whole sweep every 300 s, and a stop lost every row finished since (measured: 8-10 rows of prime s2, 412-495 core-s).
# Safe to kill at any point:
#   - a state of ANOTHER route is never mixed with this one: when ST/route.md5 is not ROUTE_ID (this start's route,
#     research/tools/dyn38c/route_id.sh), ST/sweep is removed and ST/route.md5 written BEFORE any row is copied;
#   - the row tables (sweep.tsv, cache.tsv) are copied first to temp names, then every other file by rsync (each file
#     written to a temp name and renamed), then the tables renamed into place: a row in ST names only runs whose logs,
#     judges and dumps were complete before the copy (sweep38.sh writes them before it appends the row);
#   - the simulator's checkpoints (OUT/sweep/mem_pP_mM.ckpt, research/data/speed/gen/rt.c) are files like the others
#     (temp files *.ckpt.tmp are skipped); one the simulator deleted at its run's end is deleted here too (--delete).
# Disk: ST/sweep mirrors OUT/sweep (at most one checkpoint per run in flight, deleted when the run ends); the wrappers
# remove ST when the task ends with a result.
set -uo pipefail
S=$1; ST=$2; RID=$3; T=$ST/sweep
[ -d "$S" ] && [ -s "$RID" ] || exit 0
mkdir -p "$ST"
sig=$(find "$S" -maxdepth 1 \( -name sweep.tsv -o -name cache.tsv -o -name '*.ckpt' \) -printf '%f %s %T@\n' | sort | md5sum | cut -c1-32)
if cmp -s "$RID" "$ST/route.md5" && [ -d "$T" ] && [ "$(cat "$ST/.savesig" 2>/dev/null)" = "$sig" ]; then exit 0; fi
if ! cmp -s "$RID" "$ST/route.md5"; then
  rm -rf "$T" "$ST/.savesig" && cp "$RID" "$ST/.route.md5.new" && mv -f "$ST/.route.md5.new" "$ST/route.md5" || exit 1
fi
mkdir -p "$T"
for f in cache.tsv sweep.tsv; do [ -f "$S/$f" ] && { cp "$S/$f" "$T/.$f.new" || exit 1; }; done
rsync -a --delete --max-size=200M --exclude sweep.tsv --exclude cache.tsv --exclude '.*.tsv.new' --exclude '*.ckpt.tmp' "$S/" "$T/" || exit 1
for f in cache.tsv sweep.tsv; do [ -f "$T/.$f.new" ] && { mv -f "$T/.$f.new" "$T/$f" || exit 1; }; done
echo "$sig" > "$ST/.savesig"
