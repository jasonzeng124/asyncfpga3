#!/bin/bash
# archive_campaign.sh -- one .tar.xz per finished campaign folder of research/data (PROGRAM 8 "Storage": small history
# in git, large history as tar files in the pool archive; PROGRAM-HISTORY 2026-12-22 23:16 item 1).
#
# usage: research/tools/archive_campaign.sh [-o DIR] [-S] [-k PATH]... FOLDER
#   FOLDER  a folder of research/data, e.g. converge, corner/data, suite/resume/suite6 (relative to research/data, or a
#           path starting with research/data/)
#   -o DIR  where the tar goes. Default: research/data/archive (in git: the 2026-12-23 campaign tars were 0.5 MB in all;
#           the pool archive is for large ones, given with -o). A DIR inside this repository puts the tar in git
#           (as suite/resume did on 12-22; -o set to the folder's parent gives <basename>.tar.xz beside it);
#           the printed commands then git-add the tar and its .md5 list.
#   -S      keep the folder's summary in git: its top-level README*, *.md and *.tsv files under 64 KB (KEEP-SUMMARY)
#   -k PATH keep this file in git too (relative to FOLDER); repeatable. README.md is always kept when present.
#
# What it does, in order, and stops at the first failure without writing anything into the tree:
#   1. checks: run from a checkout of the repo; FOLDER tracked, clean (no modified / untracked files), not hidden by
#      sparse-checkout, not yet in research/data/ARCHIVE.tsv, no ARCHIVED.md tracked in it, no file name with a newline
#   2. tars exactly the tracked files of FOLDER (paths from the repo top, sorted, owner 0, mtime = HEAD's commit time)
#      through xz -9 into DIR/NAME.tar.xz.partial
#   3. verifies: xz -t; the tar's member list equals git ls-files; every member extracted to a temp dir has the md5 of
#      the working-tree file AND the git blob id of HEAD's tree (git hash-object --no-filters; symlinks by target) AND
#      git's executable bit; then renames .partial to .tar.xz and writes DIR/NAME.tar.xz.md5 (per-file md5 list)
#   4. writes research/data/ARCHIVE.tsv (one row: folder, tar, tar_md5, files, bytes, commit, utc, kept) and the stub
#      FOLDER/ARCHIVED.md (what it was, where the tar is, how to restore)
#   5. PRINTS the git commands for the main session (git rm of everything but the kept files, git add of the stub and
#      ARCHIVE.tsv). It never runs a git command that writes: only rev-parse, ls-files, ls-tree, show, status
#      (--no-optional-locks), hash-object without -w.
# Restore: tar -xJf DIR/NAME.tar.xz -C <repo top>   or, without the pool:   git archive COMMIT FOLDER | tar -x -C <top>
set -euo pipefail
export LC_ALL=C
OUT=research/data/archive; SUMMARY=0; KEEP=()
usage() { sed -n '5,12p' "$0" >&2; exit 2; }
while getopts "o:Sk:h" o; do
  case $o in o) OUT=$OPTARG;; S) SUMMARY=1;; k) KEEP+=("$OPTARG");; *) usage;; esac
done
shift $((OPTIND - 1)); [ $# -eq 1 ] || usage
die() { echo "archive_campaign: $*" >&2; exit 1; }
G() { git --no-optional-locks "$@"; }

TOP=$(G rev-parse --show-toplevel 2>/dev/null) || die "not inside a git checkout"
cd "$TOP"
F=${1#research/data/}; F=${F#/}; F=${F%/}
[[ "$F" =~ ^[A-Za-z0-9_+-][A-Za-z0-9_.+/-]*$ ]] && [[ "$F" != *..* ]] || die "bad FOLDER '$1' (letters, digits, _ . + - / only)"
P=research/data/$F
[ -d "$P" ] || die "$P: no such folder in this checkout"
COMMIT=$(G rev-parse HEAD); CT=$(G show -s --format=%ct HEAD); NOW=$(date -u +%FT%TZ)
TSV=research/data/ARCHIVE.tsv

# --- 1. checks ---
if [ -f "$TSV" ] && awk -F'\t' -v p="$P" '$1==p {f=1} END {exit !f}' "$TSV"; then die "$P is already in $TSV"; fi
[ -z "$(G ls-files -- "$P/ARCHIVED.md")" ] || die "$P/ARCHIVED.md is tracked: this folder was archived before"
[ ! -e "$P/ARCHIVED.md" ] || die "$P/ARCHIVED.md exists (untracked): remove it first"
dirty=$(G status --porcelain --untracked-files=all -- "$P")
[ -z "$dirty" ] || die "$P has uncommitted or untracked files (commit or remove them first):"$'\n'"$(printf '%s\n' "$dirty" | sed 5q)"
skip=$(G ls-files -t -- "$P" | grep -c '^S ' || true)
[ "$skip" = 0 ] || die "$P: $skip files are hidden by sparse-checkout (git sparse-checkout add /$P/ first)"
ign=$(G status --porcelain --ignored --untracked-files=all -- "$P" | grep -c '^!! ' || true)

T=$(mktemp -d "${TMPDIR:-/tmp}/archive_campaign.XXXXXX"); trap 'rm -rf "$T"' EXIT
G ls-files -z -- "$P" | sort -z > "$T/list0"
tr '\0' '\n' < "$T/list0" > "$T/list"
N=$(tr -cd '\0' < "$T/list0" | wc -c)
[ "$N" -gt 0 ] || die "$P: no tracked files"
[ "$(wc -l < "$T/list")" = "$N" ] || die "a file name in $P contains a newline"
G ls-tree -r -l --full-tree HEAD -- "$P" > "$T/tree"     # mode type blob size<TAB>path
[ "$(wc -l < "$T/tree")" = "$N" ] || die "index and HEAD differ in $P"
awk '$1=="160000"{exit 1}' "$T/tree" || die "$P holds a submodule"
BYTES=$(awk '{s+=$4} END{print s+0}' "$T/tree")

# kept files (paths from the repo top); README.md always when present
: > "$T/keep"
[ -n "$(G ls-files -- "$P/README.md")" ] && echo "$P/README.md" >> "$T/keep"
if [ "$SUMMARY" = 1 ]; then
  awk -F'\t' -v p="$P/" '{split($1, m, " "); f=$2; r=substr(f, length(p) + 1)
       if (index(f, p) == 1 && r !~ /\// && (r ~ /^README/ || r ~ /\.md$/ || (r ~ /\.tsv$/ && m[4] < 65536))) print f}' \
      "$T/tree" >> "$T/keep"
fi
for k in "${KEEP[@]+"${KEEP[@]}"}"; do
  k=${k#"$P"/}; [ -n "$(G ls-files -- "$P/$k")" ] || die "-k $k: not a tracked file of $P"
  G ls-files -- "$P/$k" >> "$T/keep"
done
sort -u -o "$T/keep" "$T/keep"
K=$(wc -l < "$T/keep")

# --- 2. tar ---
case "$OUT" in /*) ;; *) OUT=$TOP/$OUT;; esac
mkdir -p "$OUT"; OUT=$(cd "$OUT" && pwd -P)
INGIT=0; case "$OUT/" in "$(cd "$TOP" && pwd -P)/"*) INGIT=1;; esac
# names: beside the folder in git (suite/resume style) <basename>.tar.xz; elsewhere in git research_data__A__B.tar.xz;
# in the pool research_data__A__B__<commit12>.tar.xz (a later cut of a same-named folder does not collide)
if [ "$INGIT" = 1 ] && [ "$OUT" = "$(cd "$(dirname "$P")" && pwd -P)" ]; then NAME=$(basename "$F")
elif [ "$INGIT" = 1 ]; then NAME=research_data__${F//\//__}
else NAME=research_data__${F//\//__}__${COMMIT:0:12}; fi
TAR=$OUT/$NAME.tar.xz
[ ! -e "$TAR" ] && [ ! -e "$TAR.partial" ] || die "$TAR (or .partial) exists already"
[ "$INGIT" = 0 ] || case "$TAR" in "$(pwd -P)/$P/"*) die "-o inside $P: the tar would be removed with it";; esac
tar --null --no-recursion -T "$T/list0" --sort=name --owner=0 --group=0 --numeric-owner --mtime="@$CT" \
    --format=gnu -cf - | xz -9 -T1 -c > "$TAR.partial"

# --- 3. verify ---
fail() { rm -f "$TAR.partial"; die "VERIFY FAILED: $*"; }
xz -t "$TAR.partial" || fail "xz -t"
tar -tJf "$TAR.partial" | sort > "$T/members"
cmp -s "$T/members" "$T/list" || fail "member list differs from git ls-files ($(wc -l < "$T/members") vs $N)"
mkdir "$T/x"; tar -xJf "$TAR.partial" -C "$T/x"
# md5: extracted vs working tree (regular files); symlinks: same target
awk -F'\t' '{split($1, m, " "); print m[1] "\t" $2}' "$T/tree" > "$T/modes"
awk -F'\t' '$1!="120000"{print $2}' "$T/modes" > "$T/reg"; awk -F'\t' '$1=="120000"{print $2}' "$T/modes" > "$T/lnk"
(cd "$T/x" && tr '\n' '\0' < "$T/reg" | xargs -0 -r md5sum) > "$T/md5.tar"
tr '\n' '\0' < "$T/reg" | xargs -0 -r md5sum > "$T/md5.tree"
cmp -s "$T/md5.tar" "$T/md5.tree" || fail "md5 of a member differs from the working tree"
while IFS= read -r l; do
  [ -L "$T/x/$l" ] && [ "$(readlink "$T/x/$l")" = "$(readlink "$l")" ] || fail "symlink $l"
done < "$T/lnk"
# blob ids: extracted vs HEAD's tree
sed "s|^|$T/x/|" "$T/reg" | G hash-object --no-filters --stdin-paths > "$T/ids.reg"
paste -d'\t' "$T/ids.reg" "$T/reg" > "$T/ids"
while IFS= read -r l; do printf '%s\t%s\n' "$(printf '%s' "$(readlink "$T/x/$l")" | G hash-object --stdin)" "$l"; done \
  < "$T/lnk" >> "$T/ids"
sort -k2 -t$'\t' "$T/ids" > "$T/ids.s"
awk -F'\t' '{split($1, m, " "); print m[3] "\t" $2}' "$T/tree" | sort -k2 -t$'\t' > "$T/ids.git"
cmp -s "$T/ids.s" "$T/ids.git" || fail "a member's git blob id differs from HEAD's tree"
# executable bit as git records it
awk -F'\t' '$1=="100755"{print $2}' "$T/modes" | while IFS= read -r l; do [ -x "$T/x/$l" ] || echo "$l"; done > "$T/xbad"
awk -F'\t' '$1=="100644"{print $2}' "$T/modes" | while IFS= read -r l; do [ ! -x "$T/x/$l" ] || echo "$l"; done >> "$T/xbad"
[ ! -s "$T/xbad" ] || fail "executable bit differs from git on $(wc -l < "$T/xbad") files, e.g. $(head -1 "$T/xbad")"
mv "$TAR.partial" "$TAR"
{ cat "$T/md5.tree"; while IFS= read -r l; do printf 'symlink  %s -> %s\n' "$l" "$(readlink "$l")"; done < "$T/lnk"; } \
  > "$TAR.md5"
TMD5=$(md5sum < "$TAR" | cut -d' ' -f1); TSZ=$(stat -c %s "$TAR")
if [ "$INGIT" = 1 ]; then TARREF=${TAR#"$(cd "$TOP" && pwd -P)/"}; else TARREF=$TAR; fi

# --- 4. ARCHIVE.tsv and the stub ---
printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$P" "$TARREF" "$TMD5" "$N" "$BYTES" "$COMMIT" "$NOW" "$K" > "$T/row"
{
  echo "# $P: archived $NOW"
  echo
  if [ -f "$P/README.md" ]; then
    echo "What it was (the first lines of its README.md, which stays here):"; echo
    awk 'NF { print "> " substr($0, 1, 200); if (++n == 6) exit }' "$P/README.md"
  else
    echo "What it was: no README.md. Its first files: $(awk -v p="$P/" 'NR <= 5 { printf "%s ", substr($0, length(p) + 1) }' "$T/list")"
  fi
  echo
  echo "Archived by research/tools/archive_campaign.sh (PROGRAM 8, Storage): $N files, $BYTES bytes, cut from commit"
  echo "$COMMIT; the row is in research/data/ARCHIVE.tsv."
  echo
  echo "- Tar: \`$TARREF\` ($TSZ bytes, md5 $TMD5); every file's md5 in \`$TARREF.md5\`."
  echo "- Verified when cut: member list = git ls-files; every member's md5 = the tree's, its blob id = the commit's."
  if [ "$K" -gt 0 ]; then echo "- Kept in git ($K): $(sed "s|^$P/||" "$T/keep" | tr '\n' ' ')"; fi
  echo
  echo "Restore (into a scratch folder if you only need to read it; do not commit the restored files):"
  echo
  echo '```'
  echo "tar -xJf $TARREF -C \"\$(git rev-parse --show-toplevel)\"                    # from the archive"
  echo "git archive $COMMIT $P | tar -x -C \"\$(git rev-parse --show-toplevel)\"   # from git history"
  echo '```'
} > "$T/stub"
[ -f "$TSV" ] || printf 'folder\ttar\ttar_md5\tfiles\tbytes\tcommit\tutc\tkept\n' > "$TSV"
cat "$T/row" >> "$TSV"
cp "$T/stub" "$P/ARCHIVED.md"

# --- 5. the commands for the main session ---
q() { printf "'%s'" "$1"; }     # paths are [A-Za-z0-9_.+/-] (checked), so plain single quotes
echo "archive_campaign: $P -> $TAR ($N files, $BYTES bytes -> $TSZ bytes xz; md5 $TMD5; kept $K; ignored files left: $ign)"
echo "VERIFIED: members = git ls-files ($N); md5 = working tree; blob ids = $COMMIT; exec bits = git"
echo "# --- main session, at $TOP on claude/research (HEAD $COMMIT, or $P unchanged since) ---"
ex=""; while IFS= read -r k; do ex+=" $(q ":(exclude,literal)$k")"; done < "$T/keep"
echo "git rm -r -q -- $(q "$P")$ex"
add="$(q "$TSV") $(q "$P/ARCHIVED.md")"
[ "$INGIT" = 0 ] || add+=" $(q "$TARREF") $(q "$TARREF.md5")"
echo "git add -- $add"
echo "git status --short -- $(q "$P") | grep -c '^D '    # expect $((N - K))"
