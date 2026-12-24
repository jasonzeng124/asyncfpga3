#!/bin/bash
# mkexp.sh OUTDIR -- (land4gh) the expected values of v33's RTL runs, from the C: research/tools/suite/oracle.sh (one call per
# vector line, scalar kernels) or oracle_mem.sh (the bench's v2 format, arrays), run from a checkout's root. Each file is
# then compared with the copy committed beside its vectors (the A/Bs' records): "same" or "DIFFERS".
O=$1; mkdir -p "$O"; E=research/data/exitmerge
mk() { local n=$1 how=$2 k=$3 v=$4 ref=$5
  if [ "$how" = mem ]; then bash research/tools/suite/oracle_mem.sh "$k" "$v" > "$O/$n.exp"; else bash research/tools/suite/oracle.sh "$k" < "$v" > "$O/$n.exp"; fi
  echo "$n.exp $(md5sum < "$O/$n.exp" | cut -c1-8) lines $(wc -l < "$O/$n.exp") from $how $k $v; vs $ref: $(cmp -s "$O/$n.exp" "$ref" && echo same || echo DIFFERS)"; }
mk bs_default     mem binary_search research/data/suite/vec/binary_search.hex $E/rtl/bs_default.exp
mk bs_ext         mem binary_search $E/rtl/bs_ext.hex                          $E/rtl/bs_ext.exp
mk ns_default     mem ns_search     kernels/ns_search/vec.hex                  kernels/ns_search/vec.exp
mk ns_ext         mem ns_search     $E/rtl/ns_ext.hex                          $E/rtl/ns_ext.exp
mk ns_pfext       mem ns_search     research/data/prefetch/rtl/ext.hex         research/data/prefetch/rtl/ext.exp
mk prime_default  vec prime         kernels/prime/vec.hex                      kernels/prime/vec.exp
mk prime_ext      vec prime         $E/v2/rtl/prime_ext.hex                    $E/v2/rtl/prime_ext.exp
mk expint_default mem expint        kernels/expint/vec.hex                     kernels/expint/vec.exp
mk expint_ext     mem expint        $E/v2/rtl/expint_ext.hex                   $E/v2/rtl/expint_ext.exp
