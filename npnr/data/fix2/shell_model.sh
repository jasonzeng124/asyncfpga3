#!/usr/bin/env bash
# shell_model.sh NEW_DIR -- fix2: what /bin/sh -c (nextpnr's system()) really runs for the step-command forms of
# rulec_unit_test stepcmd, with a fake size_step.sh that prints $0, its H=$(cd "$(dirname "$0")" && pwd) (the folder
# it would take size_io.py from) and whether bash arrays work.  Checks rulec_stepcmd.h's model of the shell.
set -u
mkdir "$1" || exit 2; cd "$1" || exit 2
mkdir -p res/research/tools/inplace res/research/tools/sub other emptybin
cat > res/research/tools/inplace/size_step.sh <<'EOF'
#!/usr/bin/env bash
H=$(cd "$(dirname "$0")" && pwd)
arr=(a b); echo "\$0=$0 H=$H physical=$(cd "$H" 2>/dev/null && pwd -P) arrays=${arr[1]}"
EOF
chmod +x res/research/tools/inplace/size_step.sh
D=$PWD; R=$D/res/research/tools/inplace
ln -s "$R/size_step.sh" other/size_step.sh; ln -s "$D/res/research/tools/sub" lnk; ln -s "$R" pathin
for c in "a_path_word|$D|$D/pathin:/usr/bin:/bin|size_step.sh" "r_word_path_elsewhere|$R|$D/other:/usr/bin:/bin|size_step.sh" \
         "r_word_not_on_path|$R|$D/emptybin:/usr/bin:/bin|size_step.sh" "r_bash_bare_via_path|$D|$D/pathin:/usr/bin:/bin|bash size_step.sh" \
         "a_bash_bare_in_cwd|$R|/usr/bin:/bin|bash size_step.sh" "r_sh|$D|/usr/bin:/bin|sh $R/size_step.sh" \
         "r_link_other_folder|$D|/usr/bin:/bin|$D/other/size_step.sh" "r_dotdot|$D|/usr/bin:/bin|$D/lnk/../inplace/size_step.sh" \
         "a_relative|$D|/usr/bin:/bin|res/research/tools/inplace/size_step.sh" "MKDIR|$D|-|$D/inplace" \
         "r_dotdot_textual_folder_exists|$D|/usr/bin:/bin|$D/lnk/../inplace/size_step.sh"; do
  IFS='|' read -r n cwd p cmd <<< "$c"
  if [ "$n" = MKDIR ]; then mkdir "$cmd"; continue; fi
  echo "--- $n: sh -c '$cmd x 1' (cwd $cwd, PATH $p)" | sed "s|$D|\$D|g"
  (cd "$cwd" && env PATH="$p" /bin/sh -c "$cmd x 1" 2>&1 | sed "s|$D|\$D|g")
done
