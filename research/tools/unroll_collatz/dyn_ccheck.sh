#!/usr/bin/env bash
# dyn_ccheck.sh -- research/data/unroll_collatz/dyn/collatz_x2.c and collatz_x4.c (the predicated sources Dynamatic is
# built from, PROGRAM 2026-12-04 16:00 item 3) and their select variants collatz_x2sel.c / collatz_x4sel.c against kernels/collatz/collatz.c, all three compiled with gcc -O1
# -fwrapv (research/tools/dynsil/oracle.sh's flags), CALL_KERNEL stubbed, main renamed:
#   - every call of research/data/eventgraph/gate/col18.hex and research/data/ouredge/col_wide_rev.hex (n & 0xFFFF, the
#     bench's mask, as our side's kernel_oracle.sh applies it; col18 is inside the mask already);
#   - every n in 1..65535 (the whole masked domain).
# Prints one line per set and exits 1 on any difference. Expected values are collatz.c's, computed here.
set -euo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd)
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
mkdir -p "$T/dynamatic"; echo '#define CALL_KERNEL(f, ...) f(__VA_ARGS__)' > "$T/dynamatic/Integration.h"
for k in collatz:kernels/collatz collatz_x2:research/data/unroll_collatz/dyn collatz_x4:research/data/unroll_collatz/dyn \
         collatz_x2sel:research/data/unroll_collatz/dyn collatz_x4sel:research/data/unroll_collatz/dyn; do
  n=${k%%:*}; d=$R/${k#*:}
  sed -E "s/^int main[[:space:]]*\([[:space:]]*(void)?[[:space:]]*\)/int main_unused_$n(void)/" "$d/$n.c" > "$T/$n.c"
  cp "$d/$n.h" "$T/"
done
cat > "$T/drv.c" <<'C'
#include <stdio.h>
#include <stdlib.h>
#include "collatz.h"
#include "collatz_x2.h"
#include "collatz_x4.h"
#include "collatz_x2sel.h"
#include "collatz_x4sel.h"
int main(int argc, char **argv) {
  unsigned a, b; long bad = 0, n = 0;
  if (argc > 1) {                       /* the whole masked domain */
    for (int x = 1; x <= 0xFFFF; x++) {
      int c = collatz(x), c2 = collatz_x2(x), c4 = collatz_x4(x), s2 = collatz_x2sel(x), s4 = collatz_x4sel(x);
      n++; if (c != c2 || c != c4 || c != s2 || c != s4) { bad++; if (bad < 5) printf("DIFF n=%d collatz %d x2 %d x4 %d x2sel %d x4sel %d\n", x, c, c2, c4, s2, s4); }
    }
  } else {
    while (scanf("%x %x", &a, &b) == 2) {
      int x = (int)(a & 0xFFFF);
      int c = collatz(x), c2 = collatz_x2(x), c4 = collatz_x4(x), s2 = collatz_x2sel(x), s4 = collatz_x4sel(x);
      n++; printf("  n=%-6d collatz %4d x2 %4d x4 %4d x2sel %4d x4sel %4d%s\n", x, c, c2, c4, s2, s4, (c == c2 && c == c4 && c == s2 && c == s4) ? "" : "  DIFF");
      if (c != c2 || c != c4 || c != s2 || c != s4) bad++;
    }
  }
  printf("calls %ld differ %ld\n", n, bad);
  return bad != 0;
}
C
gcc -O1 -fwrapv -I"$T" -o "$T/drv" "$T/drv.c" "$T/collatz.c" "$T/collatz_x2.c" "$T/collatz_x4.c" "$T/collatz_x2sel.c" "$T/collatz_x4sel.c"
rc=0
for v in research/data/eventgraph/gate/col18.hex research/data/ouredge/col_wide_rev.hex; do
  echo "$v (n & 0xFFFF):"; "$T/drv" < "$R/$v" || rc=1
done
echo "every n in 1..65535:"; "$T/drv" all || rc=1
echo "C check: $([ $rc = 0 ] && echo PASS || echo FAIL)"; exit $rc
