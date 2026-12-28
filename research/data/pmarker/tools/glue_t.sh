F=$1; O=$F/O; R=$F/R; N=su_prime_1; T=$2
source $F/fns.sh
pm_rec 0 0 $O/it_0.txt; pm_rec 1 1 $O/it_1.txt
P0=$(grep -o 'P=[0-9]*' "$O/it_0.txt" | head -1 | cut -d= -f2); P3=$(grep -o 'P=[0-9]*' "$O/it_1.txt" | head -1 | cut -d= -f2)
local_lw() { lw=1; [ -n "$P3" ] && [ -n "$P0" ] && { pm_lower 1 0 "$P3" "$P0" "search:"; lw=$?; }; echo "lw=$lw (P3=$P3 P0=$P0)"; }
local_lw
# the reverse (new = it0): P lower -> must ship
lw=1; pm_lower 0 1 "$P0" "$P3" "search(rev):"; echo "rev rc=$?"
