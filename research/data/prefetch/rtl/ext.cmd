# ext.hex (15 calls) was written by research/tools/suite/memvec.py in a tree whose build/frontend/ns_search is the control
# fixture (the signature: x, keys[625], answer[625]); ext.exp = research/tools/suite/oracle_mem.sh ns_search ext.hex (the C).
# keys = seq:0,1 makes every key distinct (keys[e] = e), answer = seq:1000,7, so a found element e answers 1000 + 8 e and
# an off-by-one answers something else; -1 = not found.
K="keys=seq:0,1;answer=seq:1000,7"
python3 research/tools/suite/memvec.py ns_search --call="0;$K" --call="624;$K" --call="-5;$K" --call="1;$K" --call="4;$K" \
  --call="5;$K" --call="312;$K" --call="623;$K" --call="620;$K" --call="8;keys=const:3@10=8@11=8;answer=seq:1000,7" \
  --call="8;keys=const:3@13=8@14=8;answer=seq:1000,7" --call="9;keys=const:7;answer=seq:1000,7" \
  --call="-2147483648;keys=seq:0,1@600=-2147483648;answer=seq:1000,7" --call="9;$K" \
  --call="-1;keys=seq:-624,1;answer=seq:1000,7" -o ext.hex
# calls: 0 first element (e 0) | 1 last element (e 624) | 2 no element | 3 e 1 (l 1) | 4 e 4 (last of row 0) | 5 e 5 (l 0
# of row 1) | 6 e 312 (l 2) | 7 e 623 (l 3, last row) | 8 e 620 (l 0, last row) | 9 x twice, e 10 and 11 (rows 2 / 2: the
# first wins) | 10 x at e 13 and 14 (l 3 and 4 of one row: the speculative load reads the second; the first wins) | 11
# all keys 7, x 9: none | 12 INT_MIN at e 600 | 13 e 9 (l 4 of row 1) | 14 keys e - 624, x -1: e 623
# nf.hex (the trace vector, 1 call: x = -5, not found, all 625 elements read): memvec.py ns_search --call="-5;$K" -o nf.hex;
# nf.exp = oracle_mem.sh ns_search nf.hex (ffffffff). Trace runs: rtl_addr.sh with RTL_EXTRA_V = a module doing
# $dumpvars(1, tb_ps.dut.u.bridge_i.udut) (the kernel instance's own nets); walk: trace_pf_walk.txt.
