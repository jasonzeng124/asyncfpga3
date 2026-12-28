#!/usr/bin/env bash
# simagg.sh [TSV...] -- the simulator stamp of a task's result line, from its runs' stamps (owner 2026-12-22 22:12 UTC:
# "Stamp every result with the simulator that made it"; helper genbar, keep/switch_land). Input (files or stdin): one
# line per run, "LABEL<TAB>sim=<SIM> shadow=<SHADOW>" (bench_gate.sh's simstamp.txt, research/tools/dyn38/sweep38.sh's
# columns 14-15), LABEL naming the run (rung_mMETA, draw_K, pPS_mSEED). Prints ONE line of two fields, no blanks inside:
#   sim=<SIM>                  every run made by the same simulator, e.g. sim=gensim@81c0ba4c/faithful/a5168e0168
#   sim=<SIM1>:<n1>;<SIM2>:<n2>;...   otherwise, in order of first appearance, with run counts (e.g. a vvp fallback)
#   sim=none                   no stamped run
#   shadow=-                   no run was chosen for the shadow check
#   shadow=<CLASS>:<n>[<labels>];...   per class, DIFFERS first, then TOOL-FAILED, CUT, RUNNING, SAME, skipped (a hash-
#                              chosen run over 10 s on the generator: skipped(long), no vvp; SAME / skipped have no labels), e.g.
#                              shadow=DIFFERS:1[ship_m0];SAME:2 -- grep 'shadow=DIFFERS' finds every task one disagreed in.
# A run with no stamp (a missing simstamp.txt: a run that ended before its verdict) is not counted.
awk -F'\t' '
  NF >= 2 && $2 ~ /^sim=/ {
    s = $2; sh = "-"; i = index(s, " shadow="); if (i) { sh = substr(s, i + 8); s = substr(s, 1, i - 1) }
    sub(/^sim=/, "", s)
    if (!(s in n)) o[++k] = s
    n[s]++
    c = sh; sub(/\(.*/, "", c); sub(/ .*/, "", c)
    if (c != "-" && c != "") { m[c]++; if (c != "SAME" && c != "skipped") l[c] = l[c] (l[c] != "" ? "," : "") $1 }
  }
  END {
    if (k == 0) out = "sim=none"
    else if (k == 1) out = "sim=" o[1]
    else { out = "sim="; for (i = 1; i <= k; i++) out = out (i > 1 ? ";" : "") o[i] ":" n[o[i]] }
    sd = ""; split("DIFFERS TOOL-FAILED CUT RUNNING SAME skipped", cl, " ")
    for (i = 1; i <= 6; i++) if (cl[i] in m) sd = sd (sd != "" ? ";" : "") cl[i] ":" m[cl[i]] (cl[i] != "SAME" && cl[i] != "skipped" ? "[" l[cl[i]] "]" : "")
    for (c in m) if (c !~ /^(DIFFERS|TOOL-FAILED|CUT|RUNNING|SAME|skipped)$/) sd = sd (sd != "" ? ";" : "") c ":" m[c] "[" l[c] "]"
    print out " shadow=" (sd != "" ? sd : "-")
  }' "$@"
