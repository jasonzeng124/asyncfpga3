#!/usr/bin/env bash
# size_step_wrap.sh DIR ROUND -- M5b review tests (NEXTPNR_SIZER=<this>, via rebuild_variant_ip_cmd.sh's M5B_SIZER_CMD):
# $SZ_R's own size_step.sh run from another path (review 5: the in-process round must refuse a command that is not
# $SZ_R's size_step.sh), then, by M5B_WRAP (review 13):
#   badchains  a line "garbage" appended to DIR/chains.tsv (nextpnr must take no edits from the file)
#   badstatus  status.txt's first word made "cleanup" (a prefix match of "clean" would read the round as clean)
bash "$SZ_R/research/tools/inplace/size_step.sh" "$@"; rc=$?
case ${M5B_WRAP:-} in
  badchains) echo "garbage" >> "$1/chains.tsv" ;;
  badstatus) sed -i '1s/^[a-z]*/cleanup/' "$1/status.txt" ;;
esac
exit $rc
