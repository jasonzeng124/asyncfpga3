# T274 C4 Q-PORT: does the shipped boundary check a kernel's OUTPUT port (data before request)? (auditor helper c4)

**STATUS: FINAL (~20:20Z). Verdict table and bottom line at the end (section 7).**

Worktree /tmp/bot/t274/c4/rs = claude/research 9fe13b205c (v34 rule set), never committed. Scripts in out/scripts/,
evidence in out/sta/, out/rules/, out/gls/. Toolchain for the spec routes: $SHARED/research_tc/npnr_a18 (the specs'
PIN npnr 8eb763d9512916cd); CPUs 59, 60, 63 only.

## 1. The prototype behind phase 2 finding (a)

research/data/pipe/phase2/README.md:33-36 leaves (a) open; REPORT.md:55-56 gives the data: "With DELAY 0, the data at
the port trails its request by 1.25 ns at SLOW_MAX and 0.48 ns at FAST, and every call read the previous call's value",
"tighten.py does not audit a port". The design: pipe_emit.py's K3 output stage (PHASE1.md:93-96: one bd_link on every
data result, request delay SDELAY 0), read by gls_stream.py's sink, which FORCES the soak-top boundary nets and samples
the data 500 ps after the request rises (pipe.patch, gls_stream.py doc; 100 ps pre-route,
data/ovl_straight_pipe_preroute.txt:3-6). REPORT.md's own NOT SHOWN list says the bench / PS7 of a routed design was not
used. So the prototype's "read the previous value" is a property of a 0.5 ns sampler, not of gen_bench.py's bench.

## 2. The output port, end to end, in the shipped flow (file:line at 9fe13b205c)

| stage | what it does with out0 | class |
|---|---|---|
| bdc/emit.py _op_end :5509-5596 | `out0_req = req(src)`, `out0_data = data(src)`: the port is the last operator's own outputs, no link, no delay of its own | - |
| the last operator (umux / uxori / utrunci / uextsi on the 14 routes I looked at) | has its own request line `<op>.udly.chain`; at the floor, 1 element, on all 3 rebuilt routes | (i) sizable, at floor |
| tighten.py rule A (:18-23) on that operator | measures "request is the last thing the cell emits" at the cell's outputs = the port nets: **-2829 / -2177 / -2808 ps (data after request) "PAD to N -- VIOLATION"** on prime / crc32buf / fold64 (slow) | measured, NOT gating: corner_audit.py:484-485 demotes A to 'a' when A' exists, :499-501 demotes A' when A'j is sized; SUPERSEDED['a'] :213 |
| corner_audit.py A'j with CA_BENCHCAP=1 (:146-178, clocked sinks :1584-1606, event :1704-1705) | each result_hold / o_data_capture D/CE pin is a "clocked capture": data's late arrival from the upstream link's C node must beat the request's earliest entry into the bench clock domain + 19000 ps (2 x 10 ns - 1 ns) | (ii) checked, rule A = SIZED_RULES (:194): a negative row lands in negative_sized.tsv and pads the operator's line |
| gen_bench.py :576-580, :1256 sync_o_req; :748-758 o_req_latched (async set), :785-797 sync_o_reql; :1143-1153 capture | result_hold <= o_data_pl only in S_WAIT_RES when BOTH 2-flop synchronised copies read 1, i.e. on the 2nd edge after the first stage could see the request; bench_o_ack rises after that edge (:1185, o_ack_pl :694), so the data is held while captured; ODATA = result_hold (:1316). History :1155-1176: reading raw o_data_pl at the o_req_latched edge gave a board SIG mismatch on gcd -- the port race is real on silicon, and this capture is the fix | (iii) structural: data may trail the request by up to ~2T - 0.3 ns |
| bench_sta.py :20-21 | a pin whose cone reaches a kernel cell is counted, not timed: the port is never timed | (iv) not covered |
| PS_BUNDLE / gen_bundle_mon.py (build_ps.sh:54-57) | an out0 bundling monitor; opt-in (bench_gate.sh:154), no verdict reads BUNDLE_*, job_misc.sh: PS_BUNDLE=1 -> GENSIM-REFUSED | (iv) not covered |
| GLS (build_ps.sh -> bench_sta -> gsplit -> gensim at BENCH_P) | the real bench, at BENCH_P = bench_sta's period (12000-15000 ps here), not the board's 10000 | catches a port defect only past the capture margin at BENCH_P (section 5) |
| ps7_bench.v (the PS model) | AXI reads ODATA after BSTATUS.done | - |
| CA_BENCHCAP in the specs | in ENV of validation/specs/x2 60/60, v32/specs/x2 32/32, suite/board/v32s234 90/90, unroll8 23/23, tripfuse/board_comp 33/33; absent from 741 older specs (v10-v16 incl. suite/board/v16's 219 board routes, ouredge, keepdepth) and not a corner_audit default | coverage is per spec |

## 3. Routes rebuilt (scripts/mkroute.sh: rcache key-ours get, read-only; no board_rebuild, no git ops)

| route (spec) | out0 operator | sdf md5 (= spec) | trimmed fasm | GLS netlist_baked smax / min |
|---|---|---|---|---|
| prime_s1 (validation/specs/x2) | umux3 (bd_mux), line 1 element (start 6) | 8a83762f OK | f9e62f00 (spec unpinned; = boardcmp / benchclk records) | d21512db / fe52e22f (= T273 b3's, byte-equal) |
| crc32buf_s1 (validation/specs/x2) | uxori4, line 1 (start 2) | f105b66c OK | a8dade88 (= benchclk record) | 070f68c2 / 5d30fbea |
| fold64_s2 (tripfuse/board_comp) | utrunci1 (acc ^ acc>>32), line 1 (start 21, est 80) | ea8749cf OK | 30fbe5d5 (= benchclk record) | a34c18d9 / 2f689cae |

## 4. Own STA of the port (scripts/port_sta.py on the GLS's own baked netlist, SLOW_MAX = smax env, FAST_MIN = min env)

Common launch at the upstream link's C node driving the operator (as the rule's A'j does); data through one latch
crossing. Capture margin = R_sync - THD - ck_sync + 2T + ck_hold - TSU - D (earliest edge that can see the request,
plus two edges, minus the capture flop's setup).

| route | corner | launch | data - request at the port | data - request at the bench flops | capture margin T=10 ns | rule's A'j margin (v34) |
|---|---|---|---|---|---|---|
| prime_s1 | SLOW_MAX / FAST_MIN | ulink_n56 (worst of 3) | -1238 / -436 | -1432 / -582 | 21122 / 20249 | +19720 slow / +19401 fast |
| crc32buf_s1 | SLOW_MAX / FAST_MIN | ulink_n37 | **+1539 / +543** | +270 / -142 | 19380 / 19792 | +18007 / +18893 |
| fold64_s2 | SLOW_MAX / FAST_MIN | ulink_n166 | **+2260 / +1039** | **+2380 / +1113** | 17270 / 18537 | +16251 / +17583 |

- On 2 of 3 shipped routes the data TRAILS its request at the port, as in the prototype (by more: up to 2.26 ns).
- My data arrivals equal the rule's (prime 2544 ps, crc32buf 5301 ps, fold64 4644 ps at the same result_hold D pins);
  the rule's request entry is 369 ps earlier on fold64 (rule_slow/signoff.txt: "walks must-be-later at SMIN, must-be-earlier
  at SMAX"; my STA uses SLOW_MAX for both legs), so its margin is
  my "entry + 19000 - data" model minus that (16620 - 369 = 16251).
- The 1000 ps allowance vs what the capture needs: THD 241 + TSU 109 - clock skew 40 = 310 ps (fold64 SLOW_MAX): the
  19000 event is ~0.7 ns conservative at 10 ns.
- The board's FCLK0 is 100 MHz in every board script default (0x00100A00; run_all_bench.sh:26-36 also lists 250 MHz
  as possible "not above the bitstream's Fmax"); build_bench.sh closes the bench at 83 MHz.

## 5. NEGs (one route, fold64_s2; planted copies only)

Plants (scripts/plant.py): `data30 +X` = +X ps on o_data_pl[30]'s wire into result_hold[30] (one ICBUF in the GLS
netlist; the same INTERCONNECT, all three fields and the FAST_MAX comment, in a copy of the rule's soak_xray.sdf);
`req0` = the operator's request OR, its line LUT and every wire from the OR to the line and from the line to the bench
set to 0 ps (8 GLS lines / 8 SDF lines: the request path made as fast as it can be). Bit 30's own STA margin (port_sta.py
PS_BITS=1): 17630 (SLOW_MAX) / 18690 (FAST_MIN) at T = 10 ns, +2 x (T - 10 ns) at a longer period. The rule's bit-30
data arrival in the NEG, 26324 ps, is my 4324 + 22000.

| plant | GLS SLOW_MAX, BENCH_P 14000 (bench_sta's, as shipped) | GLS FAST_MIN, BENCH_P 12000 (as shipped) | GLS FAST_MIN, forced 10000 (board FCLK0) | bench_sta | v34 rule, A'j utrunci1 (slow / fast) |
|---|---|---|---|---|---|
| none | PASS 10/10 | PASS 10/10 | PASS 10/10 | BENCHSTA line identical in every run | +16251 / +17583; line at floor 1 |
| req0 | PASS 10/10 | - | PASS 10/10 | identical | +14906 / +16985: the event moves 1345 ps earlier, still positive; tighten A -3551 'a' |
| data30 +17500 | - | - | PASS 10/10 | identical | - |
| data30 +20000 | - | - | PASS 10/10 | identical | - |
| data30 +22000 | PASS 10/10 | PASS 10/10 | **FAIL 9/10** (mism_st 3) | identical | **-5429 / -4263**: negative_sized.tsv `A -5429 A'j bridge_i.udut.utrunci1 line`; lines.tsv `PAD 1->26` (slow) / `1->48` (fast) |
| data30 +24000 / +27000 | PASS / PASS | - | - | identical | - |
| data30 +35000 | **FAIL 7/10** (mism_st 3 / X) | - | - | identical | - |

Verdicts: aud_verdict.py (T272's) against my own C oracle (out/oracle/fold64_or.c; expected md5 = kernels/fold64/vec.exp).
Baselines on the other two routes (oracles out/oracle/prime_or.py, crc32buf_or.py, written from the kernels' C; their
outputs equal kernels/*/vec.exp): crc32buf_s1 (data trails its request at the port by +1.5 ns) SLOW_MAX at bench_sta's
BENCH_P 15000 PASS 12/12, FAST_MIN forced 10000 PASS 12/12; prime_s1 SLOW_MAX 15000 PASS 12/12, FAST_MIN 10000 PASS 12/12.
Reading: the rule's line (entry + 19000) sits ~1.4 ns inside the true worst-case window (my STA) and the GLS's observed
threshold at 10 ns (20-22 ns) sits above my worst-phase margin 18690 (the GLS does not hit the worst phase every call).
The shipped GLS runs at bench_sta's 12-14 ns, so it passes a port that is 22-27 ns late, which fails at the board's 10 ns.
Removing the request line entirely (req0) is caught by nothing and needs to be caught by nothing: the bench still
captures >= 2T after the earlier request (rule +14906, GLS PASS).

## 6. The INPUT port

gen_bench.py: S_PREP loads bench_op* on the edge where prep_ctr == 0 (:1060-1088) and moves to S_ISSUE when prep_ctr >=
run_gap (:1107-1109); S_ISSUE sets bench_set_req (:1112); req_core <= 1 on the next edge (:687-692). So the request is
launched (run_gap + 2) clock periods after the operands, both from the same clock (no phase uncertainty): 2T at
RUNGAP 0 (a board option: xsdb_bench_gen.tcl 9th arg, rungap_sweep.sh), 17T at the default 15 (bench_gate / GLS never
write RUNGAP; ps7_bench.v:350 only on +RUNGAP). In FIXED mode (the GLS's MODE=1) bench_op changes on the first run of each
vector, so the race is exercised once per vector. Own STA (scripts/in_sta.py; per link: a link's latch data from the bench
vs THAT link's own request; RUNGAP 0, T = 10 ns):

| route | entry link | data at its latches (late) SLOW_MAX / FAST_MIN | its request (early) | margin T=10 ns, RUNGAP 0 | any-pin bound (earliest request anywhere) |
|---|---|---|---|---|---|
| prime_s1 | ulink_n1__0 | 7164 / 2776 | 3435 / 1082 | 16271 / 18306 | 15615 / 18224 |
| crc32buf_s1 | ulink_n1__1 | 7214 / 2590 | 3616 / 1167 | 16402 / 18577 | 16152 / 18457 |
| fold64_s2 | ulink_n1__0 | 7616 / 2911 | 3717 / 1286 | 16101 / 18375 | 15811 / 18192 |

The other links that take bench data directly (fold64: ulink_n44, ulink_n_trueResult_8) get their request from inside
the kernel, later. No rule times any of it: tighten.py:2340-2341 prints "data enters from outside the design ... -- not
audited"; corner_audit.py:941-948 marks those links' I-noup gaps COVERED by the argument "the clocked bench registers a
call's operands >= 1 bench cycle before S_ISSUE raises the request (gen_bench.py)" -- fold64's verdict.tsv has exactly
these 3 links (ulink_n1__0, ulink_n44, ulink_n_trueResult_8) as such COVERED rows; prime 5, crc32buf 2. The argument is
true and conservative (>= 2 cycles, not 1).

Input NEG (fold64 FAST_MIN, GLS forced 10000, +X on the entry link's worst data wire, bench mux LUT -> ulink_n1__0
lat.pair[6] A3, ICBUF 962 ps):

| plant | RUNGAP 0 | RUNGAP default (15) |
|---|---|---|
| inE +16000 | PASS 10/10 | - |
| inE +19000 | PASS 10/10 | - |
| inE +22000 | **FAIL 8/10**: batches 4, 6 HANG (completed 0/2, 1/2; odata stays 88888888) -- a kernel hang (mechanism not traced; run with +TBATCH=100000 +TEND=400000000; the same run at the shipped TBATCH 1.2 ms was still going after 50 min and was stopped) | - |
| inE +26000 | skipped | PASS 10/10 (prepcyc 32: the 17T window) |
| (a non-entry link, trueResult_8 A2, +16000 / +20000) | PASS / PASS | +20000 PASS |
| v34 rule (slow) on the inE +20000 SDF copy (the plant is in its soak.sdf / signoff_max.sdf / signoff_min.sdf: 22439 / 22439 / 22042 ps) | negative_sized.tsv, verdict.tsv, lines.tsv byte-identical to the baseline; verify.txt differs only in its own path: the rule does not see the input port | |

## 7. Verdict table

| id | claim quoted | verdict | evidence | note |
|---|---|---|---|---|
| C4-1 | pipe/phase2 REPORT.md:56 (finding (a)): "tighten.py does not audit a port" | OVERSTATED | emit.py _op_end :5509-5596 makes out0 the last operator's own outputs; tighten rule A on that operator measures data vs request right there and fires on all 3 routes: -2829 / -2177 / -2808 ps "PAD to N -- VIOLATION" (prime / crc32buf / fold64, slow; out/rules/*_slow.txt) | the row exists but does not gate: corner_audit.py:484-485 and :499-501 demote it to 'a' (SUPERSEDED :213) and gate on A'j instead. Literally true of the prototype, whose K3 link's req_out leads data_out by design |
| C4-2 | REPORT.md:55: "With DELAY 0, the data at the port trails its request by 1.25 ns at SLOW_MAX and 0.48 ns at FAST" | CONFIRMED (in kind, on shipped routes) | own STA, common launch at the upstream link's C node: data - request at the port +2260 / +1039 ps (fold64), +1539 / +543 (crc32buf), -1238 / -436 (prime), SLOW_MAX / FAST_MIN | I did not rerun the prototype (pipe_emit K3 + forced-net sampler). The shipped routes show the same condition with their out0 line at 1 element |
| C4-3 | REPORT.md:55: "... and every call read the previous call's value", read as a risk for the shipped boundary | REFUTED (shipped bench) | the prototype's sink forced boundary nets and sampled 500 ps after the request (pipe.patch gls_stream.py doc). The shipped bench captures on the 2nd synchroniser edge (gen_bench.py :1143-1153). GLS PASS on fold64 (data +2.3 ns late, 10/10) and crc32buf (+1.5 ns, 12/12) at SLOW_MAX / BENCH_P and FAST_MIN / 10 ns. Capture margin 17.3-21.1 ns at 10 ns | holds only for a sampler that reads within ~0.5 ns of the request. Nothing in the shipped flow reads that way. gen_bench.py :1155-1176 records that the bench once did (gcd board SIG mismatch) and was fixed |
| C4-4 | auditor hypothesis H-hole: "the shipped boundary does not check out0's data before its request" | REFUTED | corner_audit.py CA_BENCHCAP=1 A'j clocked-capture rows (rule A, SIZED_RULES :194) on the out0 operator, v34 rule() slow / fast: prime +19720 / +19401, crc32buf +18007 / +18893, fold64 +16251 / +17583. NEG data30 +22000 gives -5429 / -4263, a row in negative_sized.tsv, and the sizer pads the line 1->26 / 1->48 | coverage is per spec. CA_BENCHCAP=1 is in all 238 specs of the current sets I counted. It is absent from 741 older specs (v10-v16, incl. suite/board/v16's 219 board routes) and is not a default |
| C4-5 | auditor hypothesis H-covered: "every shipped gate covers the output port" | OVERSTATED | bench_sta.py:20-21 never times the port (BENCHSTA line identical under every plant). The shipped GLS runs at bench_sta's BENCH_P (bench_gate.sh:176-177 requires >= 12000; :219 +FCLK_PS=$BENCH_P; 12000-15000 here), not 10000: data30 +22000 PASS at 12000 and 14000, FAIL 9/10 at 10000. The PS_BUNDLE monitor is opt-in and unread (build_ps.sh:54-57, bench_gate.sh:154). tighten A is demoted | the port rests on ONE gating row (A'j clocked capture) plus the bench's structure. The GLS cannot stand in for that row at the board clock |
| C4-6 | corner_audit.py:158-166: "the bench samples out0's data at least two full clock periods after a synchroniser's first stage can first have seen the request ... less 1000 ps" | CONFIRMED | gen_bench.py :576-580, :785-797, :1143-1153: capture only when both 2-flop copies read 1, bench_o_ack after. Own STA: the allowance actually needed is THD 241 + TSU 109 - skew 40 = 310 ps (fold64 SLOW_MAX). The rule's data arrivals equal mine at the same pins (2544 / 5301 / 4644 ps; NEG 26324 = 4324 + 22000) | assumes FCLK0 <= 100 MHz. Every board script defaults to 0x00100A00. run_all_bench.sh:34-35 lists 250 MHz as settable; there the window is ~7.7 ns and fold64 would still clear it by ~5 ns |
| C4-7 | classify out0 data-before-request: (i) sized (ii) checked (iii) structural (iv) not covered | (ii) + (iii); (i) only in principle; (iv) for bench_sta, PS_BUNDLE, GLS below the BENCH_P margin | (ii) A'j clocked rows as in C4-4. (iii) the 2-flop capture gives 17.3-21.1 ns at 10 ns. (i) lines.tsv `BD_SZ_..._UTRUNCI1 1 1 ... floor 1`; the NEG shows the sizer would pad it. tighten A is measured but demoted | the port's own delay element (the operator's line) is not what makes it safe; the bench is. Removing the line's delay (req0) moves A'j to +14906 / +16985 and GLS still PASSes, correctly |
| C4-8 | build_ps.sh:54-55 "the host cannot see an out0 bundling violation: it reads O_DATA two synchronizer clocks after o_req"; gen_bundle_mon.py:5-9 "cannot see ... at all" | OVERSTATED ("at all") | a violation is invisible up to the capture margin (17.3-21.1 ns at 10 ns; more at BENCH_P). Beyond it the host does see it: data30 +35000 FAIL 7/10 at 14 ns, +22000 FAIL 9/10 at 10 ns | true for every violation of the size real routes have (<= 2.4 ns) |
| C4-9 | corner_audit.py:941-948 (input side): "the clocked bench registers a call's operands >= 1 bench cycle before S_ISSUE raises the request" | CONFIRMED (conservative), covered by argument only | gen_bench.py :1060-1112, :687-692: the gap is (run_gap + 2) cycles from one clock. Own STA entry-link margin 16.1-16.4 ns SLOW_MAX / 18.3-18.6 ns FAST_MIN at 10 ns, RUNGAP 0. GLS input NEG at RUNGAP 0: +16000 / +19000 PASS, +22000 FAIL 8/10 (2 hangs); at the default RUNGAP +26000 PASS. Rule NEG +20000: output byte-identical | no rule times bench -> kernel (tighten.py:2340-2341 "not audited"). The shipped GLS never sets RUNGAP, so it cannot see an input defect under ~17T; neither can the board at the default. RUNGAP 0 is a board option (rungap_sweep.sh) |

**Bottom line**
1. The output port is checked. corner_audit's A'j clocked-capture row (CA_BENCHCAP=1, in all 238 current specs) times out0's data at the bench flops against the request + 19 ns; v34 gives +16.3..+19.7 ns on 3 rebuilt routes, and a +22 ns plant drives it to -5.4 / -4.3 ns and a line pad.
2. It needs checking. As in the DELAY 0 prototype, data trails its request at the port on 2 of 3 shipped routes (+2.3 ns fold64, +1.5 ns crc32buf). tighten's own rule A flags this (-2.2..-2.8 ns), but that row is demoted, so finding (a)'s "tighten.py does not audit a port" is OVERSTATED.
3. What makes the port safe is the bench's 2-flop capture, not the kernel's delay line: 17.3-21.1 ns of margin at 10 ns, against a rule allowance (1 ns) that is 3x what the capture needs (0.31 ns). The prototype's "read the previous value" is REFUTED for the shipped bench (GLS PASS on both trailing routes).
4. Nothing else gates it. bench_sta never times the port. GLS runs at 12-15 ns and passed a +22 ns port defect that fails at the board's 10 ns. PS_BUNDLE is opt-in. "Covered everywhere" is OVERSTATED: the port rests on that one rule row.
5. The input port has the same shape and is safe by structure ((run_gap+2) clocks, >= 16.1 ns at RUNGAP 0 and 10 ns; a +22 ns NEG hangs the GLS only at RUNGAP 0). No rule times it: it is COVERED by a written argument that my STA and NEGs confirm, and a rule NEG leaves the verdict byte-identical.
