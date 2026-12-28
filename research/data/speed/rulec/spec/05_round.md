# 05 One in-place sizing round: size_step.sh (everything except corner_audit / tighten / skew / arb_fork)

Scope: the round driver and every step it runs, in order, except the body of corner_audit.py (other parts). Code =
/tmp/bot/tmp/rulepar/old. "py3.12" = CPython 3.12 library semantics (this host's /usr/bin/python3 is 3.12.3).
UNSURE: the farm nodes' python3 version. It matters only for §10.2 (statistics, random).

## 0. Protocol with nextpnr (xilinx/line_size.cc, a18 = patches/nextpnr-xilinx-async-timing.patch in this tree)

- Chains: every SLICE_LUTX cell matching `^(bridge_i\.udut\..*)\.chain\.g\[([0-9]+)\]\.u$` is grouped by base into a std::map. A base whose indices are not exactly 0..n-1 is left alone (patches/nextpnr-xilinx-async-timing.patch:2819-2850).
- Rounds r = 1..7 (`rounds = 6` edit rounds + 1 evaluation). Round dir RD = `$NEXTPNR_SIZER_DIR/r<r>`. nextpnr writes
  RD/{routed.json, nextpnr.sdf} and runs `<NEXTPNR_SIZER> RD r > RD/sizer.log 2>&1` (patch:2747-2751, 3199, 3214-3219, 3241-3242).
- It reads the first line of RD/status.txt. Exit rc != 0, an empty status or "none" => round failed, loop breaks, route stays
  as it is (patch:3243-3253).
- It reads RD/chains.tsv as whitespace tokens `base m`, repeated, into std::map (a duplicate base: last wins). A base
  that is not in its chain map is ignored (patch:3171-3179, 3254-3260).
- raise_only = (r > 2). up = #{base: m > n}; down = #{base: m < n} only when !raise_only (patch:3255-3266).
- last = (r == 7) || (up == 0 && down == 0). If !last, every target is applied: under raise_only m := max(m, n), and
  each line with m != n is resized (patch:3156-3170, 3269-3272).
- **status.txt does not decide termination.** "clean" (prefix compare) only selects the CLEAN / NOT CLEAN log text
  (patch:3268, 3285-3287). The loop stops only on no-op proposals or at r = 7.
- Re-place (bench clock < --freq): r[0-9]* and race_lines.txt are moved to `attemptK/`, so the next attempt starts with
  no race_lines.txt (patch:3205-3211).

## 1. Environment (flow)

From research/tools/single_loop/build.sh:22: AUTO_RACE_Z=4.5, AUTO_RACE_KAPPA=0.13, AUTO_RACE_KEEP=1,
AUTO_GUARD_E=0.90,1.10, CA_CELL_BAND=m36, CA_BENCHCAP=1, CA_PAD_STALL_PS=10, CA_JOBS=2. AUTO_RULE_CORNERS is unset, so
it defaults to "0.20 0.31" (research/tools/inplace/size_step.sh:25,32).
GE = `--guard-lo 0.90 --guard-hi 1.10`, split by `%,*` / `#*,` (size_step.sh:24).
Per-corner env forced by size_step (size_step.sh:26-28): BD_SKEW_MUXN=1, BD_SKEW_E_JOIN= (empty), BD_SKEW_E_JOIN_DEPTH=1,
PYTHONHASHSEED=1, CA_FAST=1, BD_RAM_GUARD_PS=400, BD_SKEW_STEER_SELF=1, CA_JOINAWARE=1, BD_SKEW_AND_JOIN=1, CA_SIZERULE=1.
The other knobs are inherited, because build.sh exports them (build.sh:22) and nextpnr's system() passes them on (patch:3241-3242).
Not in the flow: CA_RAM_BAND=m50 (corner_sdf.py:135-144), CA_CHAIN_BAND_REL=D (corner_sdf.py:153-155),
AUTO_RACE_KEEP=0 (size_step.sh:47), AUTO_RACE_Z unset (size_step.sh:38).
The size_io / race steps run without PYTHONHASHSEED. None of them iterates a set into an output (§10, §11). Sets used:
race_find `seen`, race_pad `zmacs`, size_io `raise_set`, all membership-only (race_find.py:62-67; race_pad.py:79,82;
size_io.py:66-77). size_io `cur` iterates `sorted(set(...))` (size_io.py:61). So there is no ORDER HAZARD here.

## 2. Round order (size_step.sh DIR I; DIR = RD, I = r, ST = dirname(DIR) = the sizer dir)

| # | step | reads | writes | cite |
|---|---|---|---|---|
| 1 | xray_delay.py | DIR/routed.json, DIR/nextpnr.sdf | DIR/xray.sdf, DIR/arcs.tsv | size_step.sh:17-19 |
| 2 | size_io.py cur | routed.json, $SZ_START | DIR/sizes.vh (CUR) | size_step.sh:20 |
| 3 | stage | | CA=DIR/ca (rm -rf first); CA/seed1/pnr/{soak_xray.sdf->xray.sdf, soak_routed.json->routed.json, sizes.vh copy} | size_step.sh:21-23 |
| 4 | corner_audit.py x2 in parallel, c in "0.20" "0.31" | CA/seed1 | CA/rule_c/{sizes.vh, negative_sized.tsv}, DIR/ca_c.txt | size_step.sh:25-31 |
| 5 | presence check | | exit 1 if either file is missing | size_step.sh:32-34 |
| 6 | merge_rules.py | CA/rule_0.20, CA/rule_0.31 | CA/rule/{sizes.vh, negative_sized.tsv} | size_step.sh:35 |
| 7 | n = neg() | CA/rule/negative_sized.tsv | | size_step.sh:36-37 |
| 8 | race check, if (n == 0 or I >= 3) and AUTO_RACE_Z != "" | | §10 | size_step.sh:38-53 |
| 9 | size_io.py chains | routed.json, CA/rule/sizes.vh, DIR/sizes.vh, ST/race_lines.txt | DIR/chains.tsv | size_step.sh:54-55 |
| 10 | rm DIR/xray.sdf; status | | DIR/status.txt | size_step.sh:56-57 |

Failure semantics:
- xray_delay rc != 0, size_io rc != 0, a missing corner output and a merge failure all exit 1 before status.txt is
  written, so nextpnr breaks (size_step.sh:19,20,33,35,55; patch:3248).
- The race steps' exit codes are ignored (`set -uo`, no `-e`; size_step.sh:12,39,42,45).
- race_kappa failing => KP = "" (size_step.sh:42-43).
- Step 4 runs in the background with `wait`. The two corners are independent processes (size_step.sh:30-31).

## 3. Input: xray_delay.py (what the rule consumes)

> TARGET (60.1, 60.3): kernel scope only; four prjxray values per arc (FAST_MAX is not written today).

Delay source per arc = a 4-tuple in ns, COLS = (FAST_MIN, FAST_MAX, SLOW_MIN, SLOW_MAX) (cells/gls/fid/xray_delay.py:41-45,125):
- INTERCONNECT (one per routed sink pin, src pin -> dst pin, taken from nextpnr's SDF as the template;
  xray_delay.py:1086-1134). The value is the Elmore RC tree of the route rebuilt from prjxray-db:
  sum of path elements' intrinsic 4-tuples + site-pip `extra` 4-tuple, and then the scalar rc (ns) added to every column
  (xray_delay.py:17-35,895-913,1124-1125).
  Unresolvable arcs keep nextpnr's number in all 4 columns: nocell, nosink, noarrive, const, noroute, $PACKER_ nets
  (xray_delay.py:1097-1121). v4 = (npr/1000,)*4, where npr = the template's FIRST field (xray_delay.py:1091,1117).
- IOPATH (every template IOPATH matching `\(IOPATH\s+(\S+)\s+(\S+)\s+\((\d+):(\d+):(\d+)\)\s*\((\d+):(\d+):(\d+)\)\)`
  of an instance in routed.json): prjxray-db timings/<tiletype>.sdf cell arc by (cell type, site type/bel, pins), else
  nextpnr's number in all 4 (flag kept) (xray_delay.py:974,1144-1164,422-465).
- SETUPHOLD: the template's lines unchanged, with nextpnr's numbers (xray_delay.py:93-96,1165-1166). Exception:
  RAMB18E1 cells with no template arcs get inserted IOPATH CLKARDCLK->DO* and SETUPHOLD (su:su:su) (hd:hd:hd)
  (xray_delay.py:1049-1084,1139-1142).
- Rounding, each column independently: ps(x) = int(round(x * 1000.0)), round = half-even on the float product
  (xray_delay.py:982-983,1128,1132,1159,1162).
- **xray.sdf triple = (ps(FAST_MIN) : ps(SLOW_MIN) : ps(SLOW_MAX)), rise and fall equal** (xray_delay.py:46-56,1128-1130,1159-1160).
- **arcs.tsv** (tab-separated; header xray_delay.py:1170): kind src dst nextpnr_ps fast_min_ps fast_max_ps slow_min_ps
  slow_max_ps rc_ps n_bufpip flag net inpin_smax_ps site_extra_smax_ps n_passtr n_sitepip nextpnr_emulated_ps. kind is
  IC / IO / SH. Row order = template line order (xray_delay.py:1132-1133,1162-1163,1171-1172). src/dst are "INST/PORT"
  with SDF backslashes removed (xray_delay.py:978-979,1090,1137,1162).
- Fields consumed:
  - corner SDF (§6): triple field 1 = lo = FAST_MIN_ps and field 3 = hi = SLOW_MAX_ps; SETUPHOLD field 1.
  - race_mc: fast_min_ps, slow_max_ps (race_mc.py:118).
  - race_kappa: S side fast_max_ps / slow_max_ps, F side fast_min_ps / slow_min_ps (race_kappa.py:107). Element
    estimate: fast_min_ps, slow_min_ps (race_kappa.py:73-74).
  - race_find: kind/src/dst only (race_find.py:31-34).
- A C++ port supplies its own ints (lo, hi, and the 4 columns for the race check). The rest of this part is exact
  given those ints.
- Cost: input. Per net O(route tree) (xray_delay.py:683-708).

## 4. size_io.py cur  ->  DIR/sizes.vh (CUR)

- chains(routed) (size_io.py:23-35), over cells = the FIRST module's cells (size_io.py:24):
  - last[P] = max stage index over cell names matching `^(.*?)\.many\.stage\[(\d+)\]\.u\.` (non-greedy P) (size_io.py:25-29).
  - n_of[B] = max(i)+1 over names matching `^(?P<base>bridge_i\.udut\..+)\.chain\.g\[(?P<i>\d+)\]\.u$` (greedy B).
    The count comes from the index, not from the number of cells (size_io.py:20,30-34).
  - ch[B] = (macro(knob_of_base(B, last)), n_of[B]), in dict insertion order (size_io.py:35).
- knob_of_base(B, last), first match wins (research/tools/corner_audit.py:1192-1215):
  - `^(.*)_uport\.(.*)$` => B := g1+"."+g2, then continue (corner_audit.py:1197-1199).
  - `^(.*)\.udly_s$` => g1+"_short" (corner_audit.py:1200-1202).
  - `^(.*)\.udly$` => g1 (corner_audit.py:1203-1205).
  - `^(.*?)(?:\.(?:one|many\.stage\[\d+\])\.u)?\.uack$` => g1+".uack" (corner_audit.py:1206-1208).
  - `^(.*)\.many\.stage\[(\d+)\]\.u\.rdly$` => g1 if int(g2) == last.get(g1, -1) else g1+".sdelay". g1 here is greedy,
    last's keys are non-greedy: they are equal unless ".many.stage[" occurs twice. UNSURE whether that occurs
    (corner_audit.py:1209-1211).
  - `^(.*?)(?:\.one\.u)?\.rdly$` => g1 (corner_audit.py:1212-1214).
  - else B (corner_audit.py:1215).
- macro(p) = "BD_SZ_" + re.sub(`[^A-Za-z0-9]`, "_", p).upper() (corner_audit.py:1221-1222).
- by_mac[M] = max k over chains of M (size_io.py:52-54).
- START read: regex `` `define\s+(\S+)\s+(\d+) `` (re.match at line start); vals = last value; order = every hit,
  duplicates included (size_io.py:38-45).
- Output (size_io.py:56-63):
  ```
  // size_io.py: the sizes of the routed design (nextpnr's in-place line sizing)
  `define M <by_mac.get(M, vals[M])>          for M in START order
  `define M <by_mac[M]>                       for M in sorted(by_mac - vals) (codepoint order) with prefix BD_SZ_BRIDGE_I_UDUT_
  ```
- Cost: (c) topology only, O(#cells).

## 5. Corner-SDF bands (corner_audit -> corner_sdf.main, in process)

> TARGET (60.3): replaced by min / max corner sign-off (two corners, MIN for the must-be-later side, MAX for the must-be-earlier side); m36 retires with it.

- corner_audit's argv to corner_sdf: `soak_xray.sdf soak_routed.json OUT/soak.sdf --band str(B) --cell
  CARRY4=1,SELMUX2_1=1,SLICE_FFX=1 --inst-rx '\.chain\.g\[\d+\]\.u$:0.20'`. --cell is argparse's default; size_step
  passes no --cell (corner_audit.py:1265,1313-1320; size_step.sh:29-30).
- B as a double: 0.2 and 0.31. str(B) = "0.2" / "0.31", reparsed by float() (corner_audit.py:1264,1313; corner_sdf.py:54).
- cellband = {CARRY4: 1.0, SELMUX2_1: 1.0, SLICE_FFX: 1.0} (corner_sdf.py:109).
- CA_CELL_BAND=m36 (corner_sdf.py:116-123):
  ```
  s        = (0.314 + 0.686*B) / (0.314 + 0.686*0.2305)
  CARRY4   = round((s*(0.30 + 0.365*0.70) - 0.30)/0.70 + 0.025, 4)
  SELMUX2_1= round((s*(0.296 + 0.32*0.704) - 0.296)/0.704 + 0.025, 4)
  ```
  round(x, 4) = py3.12 correctly rounded decimal, half-even on the exact binary value. Evaluated here:
  B=0.2 -> CARRY4 0.3548, SELMUX2_1 0.3122; B=0.31 -> 0.4817, 0.4305. The source comment's 0.355 / 0.312 / 0.482 / 0.431
  are approximations (corner_sdf.py:113-114). SLICE_FFX stays 1.0.
- ib = {cell: 0.2} for every cell of the FIRST module whose name re.search-matches `\.chain\.g\[\d+\]\.u$`. All cells
  are candidates, not only bridge_i.udut.
  - The spec is split with rpartition(":") (corner_sdf.py:64,71-80).
  - No match => exit; a match without NEXTPNR_BEL => exit (corner_sdf.py:75-79).
- Line pass over xray.sdf, in order (corner_sdf.py:160-197):
  1. `\(CELLTYPE "([^"]*)"\)` sets ct, then falls through (corner_sdf.py:161-163).
  2. `\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\(`: band = ib[inst(dst)] if inst(dst) in ib else B, where inst(dst) =
     unesc(dst).rpartition("/")[0]. The cell band never applies to a wire (corner_sdf.py:164-173).
  3. `\(INSTANCE\s+(\S*?)\)` sets inst = unesc(g1); the line is copied (corner_sdf.py:174-180).
  4. `\(IOPATH\s+(\S+)\s+(\S+)\s+\(`: band = ib[inst] if inst in ib, elif ct in cellband then cellband[ct], else B
     (corner_sdf.py:181-190).
  5. `\(SETUPHOLD\s`: every triple becomes (a:a:a), with a = its first field as text (corner_sdf.py:191-194).
  6. Any other line with a triple => exit (corner_sdf.py:195-196).
- collapse: each triple `\((-?\d+):(-?\d+):(-?\d+)\)` on the line (rise and fall), lo = int(g1), hi = int(g3):
  **v = int(round(lo + band*(hi - lo)))**, written "(v:v:v)" (corner_sdf.py:42,99-104). The float expression is
  t = band*(double)(hi-lo); x = (double)lo + t; round half-even.
  - Ties are real. At B=0.31, 0.31*50 == 15.5 exactly in binary64 (likewise 150, 250, ...), so 101+15.5 -> 116, not 117.
  - At 0.3548 ties occur for d = 1250 and 3750; at 0.3122 for d = 2500; at 0.4305 for d = 1000 and 3000 (checked over
    d < 5000).
  - band 1.0 gives v = hi exactly.
- Every listed instance must occur as an INSTANCE, else exit (corner_sdf.py:198-201).
- Per-arc band in the flow:

| arc | B=0.20 | B=0.31 |
|---|---|---|
| IOPATH of a `*.chain.g[k].u` cell | 0.2 | 0.2 |
| INTERCONNECT into a `*.chain.g[k].u` cell | 0.2 | 0.2 |
| IOPATH CELLTYPE CARRY4 / SELMUX2_1 / SLICE_FFX | 0.3548 / 0.3122 / 1.0 | 0.4817 / 0.4305 / 1.0 |
| every other IOPATH and INTERCONNECT | 0.2 | 0.31 |
| SETUPHOLD | FAST_MIN (nextpnr's own, or RAM su/hd) | same |

- Cost: one O(#lines) pass per band, per-arc arithmetic. No walk.

## 6. corner_audit (other parts)

Outputs used here: CA/rule_c/sizes.vh and CA/rule_c/negative_sized.tsv, where c is the literal "0.20" / "0.31"; the
directory name becomes the merge tag (size_step.sh:30,33-34).

## 7. merge_rules.py OUT=CA/rule DIRS=(rule_0.20, rule_0.31)

- For each d in DIRS order, each line of d/sizes.vh (research/tools/auto/merge_rules.py:10-21):
  - A `` `define\s+(\S+)\s+(\d+) `` match is (k, v): first sight sets order.append(k), best[k] = (v, d). A later d
    replaces it only if v > best (strict). **Tie -> rule_0.20.**
  - A non-define line starting with "//" is kept as a header, line + "  [<basename d>]".
  - Any other line is dropped.
- sizes.vh out (merge_rules.py:22-27):
  ```
  // merge_rules.py: per line the largest proposal of rule_0.20, rule_0.31
  <headers in DIRS order>
  `define K V   // rule_0.20|rule_0.31            (3 spaces; for k in first-seen order)
  ```
- negative_sized.tsv out: header `rule\tmargin\tkey\tfix\tcorner`, then for d in order every line of d's file that is
  not the "rule\t" header and not blank, plus "\t" + basename(d). Rows are not deduplicated: a line short at both
  corners counts twice (merge_rules.py:28-35).
- neg() = number of non-empty lines after line 1 (`tail -n +2 | grep -c .`) (size_step.sh:36).
- Cost: O(#lines).

## 8-10. Race check (latch-fed steer races), size_step.sh:38-53

> TARGET (60.2 d): every unparsed / skipped / failed race outcome becomes a gating row; the race decision moves to the min / max sign-off.

Gate: `(n == 0 || I >= 3) && AUTO_RACE_Z != ""`. So rounds 3..7 always run it, and rounds 1-2 only on a rule-clean merge
(size_step.sh:38). Inputs: DIR/routed.json and DIR/arcs.tsv (the prjxray 4 columns, not the corner SDF).

### 10.1 race_find.py ROUTED ARCS DIR/specs 20000  ->  DIR/race.txt (stdout+stderr)

Topology only (c). It reads kind/src/dst of arcs.tsv and no delay.
- ic = {dst: [src...]} over IC rows, in file order (race_find.py:23-32). (`io` is built and never used; race_find.py:33-34.)
- Candidate enumeration, all in dict/list order (race_find.py:35-60):
  - for dst in ic matching `^(?P<p>.*\.)(?P<st>ucond_br\d+)\.u\$LUT(?P<h>[56])/(?P<pin>A\d)$`
    - for src in ic[dst] matching `^(?P<L>.+)\.lat\.odd\.u/O6$` (greedy L)
      - steer = inst(dst); opin = O6 if h == 6 else O5
      - for dst2 in ic with dst2.startswith(steer+"/") and dst2 != dst
        - for s2 in ic[dst2], with j = inst(s2), where "_j." must be a substring of j
          - gl = [s3 for d3 in ic if d3.startswith(j+"/") for s3 in ic[d3] if re.match(esc(L)+`\.rdly\.chain\.g\[\d+\]\.u/O6$`, s3)]
          - if gl is non-empty: append (steer, pin, pin(dst2), opin, L, j, glast = gl[0])
- Dedupe on (steer, cpin, rpin): **first wins** (race_find.py:62-67).
- Per race (race_find.py:68-107):
  - ctl = L+".ctl.u.u/O6"; if no IC src equals it, ctl = L+".ctl.u.u$LUT6/O6".
  - en = IC dsts starting with L+".lat.odd.u/" whose srcs contain ctl.
  - g0 = IC dsts matching L`\.rdly\.chain\.g\[0\]\.u/A\d$` with ctl in srcs.
  - If either count != 1 => print "`<steer> <L>: skipped (enable pins a, request-line entries b)`".
  - Request-line trace: k = 0, cur = g0. Loop: emit `F IO cur gk/O6`. If gk/O6 == glast, stop. Else
    nxt = IC dsts starting with `L.rdly.chain.g[k+1].u/` whose srcs contain gk/O6; a count != 1 => skipped "(request line
    not traced)". Otherwise emit `F IC gk/O6 nxt`.
  - jin = IC dsts starting with j+"/" containing glast; a count != 1 => skipped "(join pin not found)". The join's
    output is always j+"/O6".
- Spec file DIR/specs/NAME.txt, all names re.escape'd (race_find.py:77-110):
  ```
  # <steer> condition <cpin> (latch <L>.lat.odd.u) vs request <rpin> (join <j>); generated by race_find.py
  S IC ctl en | S IO en L.lat.odd.u/O6 | S IC L.lat.odd.u/O6 steer/cpin | S IO steer/cpin steer/opin
  F IC ctl g0 | (F IO .. gk/O6 | F IC gk/O6 g[k+1]/Ax)* | F IC glast jin | F IO jin j/O6 | F IC j/O6 steer/rpin | F IO steer/rpin steer/opin
  ```
  - NAME = re.sub(`[^\w]+`, "_", steer.split(".")[-2] + steer[-1] + "_" + cpin), e.g. `ucond_br36_A3` (race_find.py:108).
  - ORDER HAZARD (files): two races with equal NAME (same ucond_brN/half/cpin, different rpin or parent) overwrite each
    other's spec. race.txt still has both because race_mc runs right after the write, but race_kappa (§10.3) sees only
    the last one.
- Runs `race_mc.py ROUTED ARCS spec "20000"` as a subprocess and prints one line per race (race_find.py:111-119):
  `"<steer-sans-prefix> (<opin> cond <cpin>, req <rpin>) link <L-sans-prefix>: corners <c1> / <c2> / <c3> / <c4> | <model-points tail> | <below 0 line>"`.
  "sans-prefix" = str.replace("bridge_i.udut.", "") on all occurrences. Each corner is the text after "= " ("N ps").
  If race_mc failed: the 2nd field = the last 200 chars of its stderr, which contain no "margin" text.
- Cost: Python is O(P*|ic|^2) for the pair scan and O(len*|ic|) per trace. With a pin index it is O(P*deg + len). No
  weights, so cacheable per route topology.

### 10.2 race_mc.py ROUTED ARCS SPEC 20000 (Monte Carlo)

- Spec: lines `S|F KIND SRC_RX DST_RX` and the optional `chain RX`; the default chain RX = `.*\.chain\.g\[\d+\]\.u$`
  (race_mc.py:39-49).
- Each S/F line must fullmatch **exactly one** row of arcs.tsv (IC/IO, same kind), else sys.exit with rc 1
  (race_mc.py:111-115).
- Per arc (race_mc.py:116-121):
  - lo = int(fast_min_ps), hi = int(slow_max_ps).
  - inst = dst instance for IC, src instance for IO. chain = fullmatch(chain RX, inst).
  - pips = branch(dst) for IC, else None. reg = region(inst).
- branch(dst) (race_mc.py:73-102; same walk as cells/gls/gen.py WireModel):
  - Net bit = cell.connections[pin][0]. ROUTING = the first netname in JSON order whose bits[0] is that bit
    (race_mc.py:65-71,79-81). modules["top"] (race_mc.py:65).
  - par = {fl[i]: fl[i+1] for i in 0, 3, .. < len-2}, fl = ROUTING.split(";") (wire -> pip; a duplicate wire: last wins).
  - site, b from NEXTPNR_BEL; pre = "SITEWIRE/<site>/".
  - LUT bel (b ends with "LUT"): sinks = the par keys `pre + b[0] + [1-6]`.
  - Otherwise: sinks = the keys starting with pre+pin. If there are none: the leaf site wires (keys under pre with a
    non-empty pip that no other pip has as its source).
  - If len(sinks) != 1, the arc uses its own factor.
  - Walk: w = sink. While w in par and par[w] != "" and w unseen: append par[w], then w = par[w].split("->")[0].
    The walk therefore stops at the first SITEPIP (its source is not a par key) or at the root.
  - pips = the list from sink toward the source, or None if empty.
- region(inst) = (X//10, Y//10) from NEXTPNR_BEL `^[A-Z0-9_]*?_X(\d+)Y(\d+)/`, else None (race_mc.py:104-109).
- Arc delay at bands (xc, xr): d = lo + b*(hi-lo), with b = xc if chain else xr, as floats with no rounding.
  - Under scatter: f = (sum of pf(p) over pips, left to right from int 0) / len(pips) for an IC arc with pips, else
    af[(side, i)].
  - Then f *= rf(reg) (1.0 if reg is None), d = max(0.0, d*f), and t += d in arc order from 0.0 (race_mc.py:128-141).
- No-scatter corners: for xc in (0.20, 0.31), for xr in (0.20, 0.31), print
  `corner chains %.2f rest %.2f, no scatter: F - S = %.0f ps` (race_mc.py:143-146). Informational only.
- **RNG: random.Random(12345)** (race_mc.py:147). This is CPython's MT19937 seeded by init_by_array([12345]), not
  init_genrand and not std::seed_seq.
  - random() = ((a>>5)*67108864.0 + (b>>6)) / 2^53.
  - uniform(a,b) = a + (b-a)*random(), with (0.31-0.20) = 0.10999999999999999.
  - gauss(0,1) (py3.12 random.py:578-587): if gauss_next is None: x = random()*tau; g = sqrt(-2*log(1.0 - random()));
    return cos(x)*g and keep sin(x)*g in gauss_next. Otherwise return gauss_next and clear it. **gauss_next carries
    across calls and samples.**
- Draw order per sample i < 20000 (race_mc.py:149-165):
  1. xc = uniform(.20,.31), then xr = uniform(.20,.31).
  2. af: for s in "S","F", for i over path[s]: 1 + 0.126*gauss(). This covers every arc, including those that use pips.
  3. margin = total(F) - total(S), F evaluated first.
     - Inside total, per arc in order: for an IC arc with pips, pf(p) = 1 + 0.126*gauss() is drawn the first time
       pip string p appears in this sample (pcache keyed by the pip string, so pips are shared between arcs and sides).
     - Then rf(reg) = 1 + 0.02*gauss() is drawn on the first sight of reg (rcache).
     - Both caches reset per sample.
- Statistics (race_mc.py:166-174):
  - ms sorted ascending.
  - mu = statistics.mean: exact rational sum / n, rounded once to double.
  - sd = statistics.pstdev: exact rational variance, correctly rounded sqrt (py3.12 statistics.py:208-240,425-436,977-990).
  - q(p) = ms[min(n-1, int(p*n))].
  - Line: `model points N: margin F - S mean %.0f ps, sd %.0f ps (mean / sd %.2f); quantiles 1e-4 %.0f, 1e-3 %.0f, 0.01 %.0f, 0.5 %.0f`.
    mean / sd = mu/sd, or inf if sd == 0.
  - For t in (0, 20, 50): `  below %3d ps: k of N (%.2g)` plus, if k == 0, `  (normal tail at mean/sd: %.2g)` =
    0.5*erfc((mu-t)/sd/sqrt 2). sd == 0 with k == 0 raises ZeroDivisionError, so race_mc fails.
- %-formatting is correctly rounded from the binary value, i.e. the same as glibc printf.
- Cost: Monte Carlo, O(N*(A + P)) per race with N = 20000, A = |S|+|F| (2*len + 8), P = pips on the IC arcs. Plus the
  sort O(N log N) and the spec matching O(A*|arcs|).

### 10.3 race_kappa.py ARCS DIR/specs 0.13  ->  DIR/racek.txt (only if AUTO_RACE_KAPPA is set)

- Specs = sorted(glob(DIR/specs/*.txt)), codepoint order of the path (race_kappa.py:83). This includes specs whose
  race_mc failed.
- head = the first "#" line. rules = S/F lines with >= 4 words. head must match
  `# (\S+) condition (\S+) \(latch (\S+)\.lat\.odd\.u\)`, else "not a race_find.py spec" (race_kappa.py:84-95).
- steer and link are the head fields with "bridge_i.udut." removed (race_kappa.py:96-97).
- Each rule needs exactly 1 arc, else `<steer> link <link>: skipped (...)` (race_kappa.py:100-110).
- tot[S,c] += int(c_max_ps) and tot[F,c] += int(c_min_ps), for c in fast, slow (race_kappa.py:106-107).
- k_c = (F_c - S_c)/float(F_c + S_c) if F_c + S_c != 0, else 0.0. kappa = min(k_fast, k_slow) (race_kappa.py:111-115).
- Element estimate e (computed once, lazily) (race_kappa.py:54-75,120-121):
  - io[inst] = IO rows whose src re.search-matches `\.chain\.g\[\d+\]\.u/A\d$`, kept per src instance in file order.
  - For each IC row with src `^(.*\.chain\.g\[)(\d+)(\]\.u)/O6$` and dst `^(.*\.chain\.g\[)(\d+)(\]\.u)/A\d$`, with
    equal group 1 and dst index = src index + 1: b = the first io[inst(dst)] row with src == dst.
  - fast += ic.fast_min + b.fast_min and slow += ic.slow_min + b.slow_min, as ints.
  - All chains in the design count, not only kernel chains.
  - e_c = statistics.median: sorted; odd count -> the middle int; even -> (a+b)/2 float; None if empty.
- Need, for c in (fast, slow) (race_kappa.py:122-130):
  - deficit = S_c*(1+T)/(1-T) - F_c, evaluated as ((S*(1.13))/0.87) - F, where 1+T and 1-T are double ops.
  - If deficit > 0: ec = e_c, or 200 / 480 when e_c is falsy (None or 0); need = max(need, int(ceil(deficit/ec)));
    short = max(short, int(ceil(deficit))).
- Line (race_kappa.py:116-118,131-133):
  `<steer> link <link>: kappa %.3f (fast %.3f: F %d / S %d ps; slow %.3f: F %d / S %d ps) | target %.2f: +<need> (element <e_fast> / <e_slow> ps)[, short <short> ps]`.
  The element values use %s (int, float or None).
- Cost: O(A) per spec after matching, O(|arcs|) once for e.

### 10.4 race_pad.py DIR/race.txt 4.5 DIR/sizes.vh CA/rule/sizes.vh CA/rule/negative_sized.tsv [--kappa DIR/racek.txt 0.13]

- pre = "BD_SZ_BRIDGE_I_UDUT_" (no 6th arg) (research/tools/auto/race_pad.py:38).
- Races = the race.txt lines matching (race_pad.py:40-47):
  `^(\S+) \(\S+ cond \S+, req \S+\) link (\S+): .*margin F - S mean (-?\d+) ps, sd (\d+) ps \(mean / sd (-?[\d.]+|inf)\)`.
  - **z = float(the %.2f text)** (inf -> 1e9), so the comparison is on mu/sd rounded to 2 decimals.
  - mean and sd are the %.0f ints.
  - A race whose race_mc failed has no "margin" text, so it is not a race here.
- No races => print "race: no latch-fed steer race found" and return. **--kappa is then ignored too**, and nothing is
  written (race_pad.py:48-50).
- cur = DIR/sizes.vh; prop = CA/rule/sizes.vh, keeping its raw lines (race_pad.py:17-25,51-52).
- short = races with z < 4.5, in race.txt order (race_pad.py:53). For each: mac = pre + link.upper(). There is no
  `[^A-Za-z0-9]`->_ mapping, so a link containing "." or "[" never matches. If mac is not in cur, skip. Otherwise
  want = max(prop.get(mac, cur[mac]), cur[mac] + 1) and padded[mac] = max(padded.get(mac, 0), want)
  (race_pad.py:55-60).
- kappa lines, in racek.txt order, matching
  `^(\S+) link (\S+): kappa (-?[\d.]+) .*\| target [\d.]+: \+(\d+) .*?(?:, short (\d+) ps)?$` (race_pad.py:62-78):
  - k = float(the %.3f text). kmin is tracked with strict <, first one wins.
  - If k >= 0.13, continue. Otherwise kshort.append((k, steer, link, need, short or 0)); mac as above; if mac is in cur,
    want = max(prop.get(mac, cur[mac]), cur[mac] + max(1, need)) and padded is max-merged.
- **If padded is non-empty** (race_pad.py:84-101):
  - prop is rewritten line by line: every `` `define M .. `` with M in padded becomes
    `` `define M <padded[M]>   // race_pad: <why> `` and all other lines are kept. Macros in padded but not in prop
    are appended in padded insertion order.
  - why = "latch-fed steer below 4.5 sd" (%.1f) if M is the mac of any z-short race (even one skipped for not being in
    cur), else "latch-fed steer split kappa below 0.13" (%.2f) (race_pad.py:79-83).
  - Append to NEG, z rows first and then kappa rows, ALL of short and kshort, including those whose mac was skipped:
    `R\t<mean - int(round(4.5*sd))>\tR <steer> (latch <link>: <mean> +- <sd> ps, <z %.2f> sd)\tline`
    `R\t<-max(1, short)>\tR <steer> (latch <link>: split kappa <k %.3f> < 0.13, +<max(1,need)>)\tline`
    These rows have 4 columns (no corner). round(4.5*sd) is half-even: sd = 1, 3, 5 -> 4, 14, 22.
- **If padded is empty, no R row is written even when short or kshort is non-empty** (race_pad.py:84).
- Summary to race_pad.txt: `race: N latch-fed steer race(s), weakest <steer> (<link>) %.2f sd; below 4.5 sd: K[; split kappa weakest ...][ -> padded M a->b, ...]`.
  - weakest = min over (z, steer, link, mean, sd) tuples.
  - padded is listed sorted by mac. cur[m] raises KeyError for a mac that is not in cur, but such macs never enter
    padded (race_pad.py:102-108).
- Cost: O(lines).

### 10.5 race_lines (AUTO_RACE_KEEP=1), size_step.sh:47-51

ST/race_lines.txt := sort -u( old ST/race_lines.txt ∪ { "BD_SZ_BRIDGE_I_UDUT_" + toupper(X) : race.txt contains
` link X:` with X in `[A-Za-z0-9_]+` } ).
- This takes every race race_find printed, passed or not, including those whose race_mc failed. Skipped lines have no
  " link ".
- It persists across rounds in the sizer dir and is moved aside on a re-place (§0).
- sort order is irrelevant: the reader uses a set.

### 10.6 n := neg() again (size_step.sh:52)

The count includes race_pad's R rows.

## 11. size_io.py chains  ->  DIR/chains.tsv

- pv = CA/rule/sizes.vh, after merge and race_pad, read with the define regex (last value wins).
- cv = DIR/sizes.vh (CUR).
- RAISE = the non-blank stripped lines of ST/race_lines.txt, or the empty set if the file is missing
  (size_io.py:65-73).
- For (B, (M, k)) in sorted(chains(routed).items()), sorted by base string in codepoint order (size_io.py:74-78):
  - t = pv.get(M, cv.get(M, k))
  - if M in RAISE: t = max(t, cv.get(M, k))
  - print "%s %d" % (B, max(1, t)). The separator is ONE space despite the .tsv name. Every chain of one macro gets the
    same t.
- race_lines.txt is updated (§10.5) BEFORE this step, so this round's race links are already never shortened.
- nextpnr adds its own raise-only from r >= 3 (§0).
- Cost: (c) O(#cells).

## 12. status.txt

> TARGET (60.2): NOT CLEAN also on an audit that did not run (rc >= 2), a J row below 0, race rows, gap rows, the C-element return gate; the verdict is an output, not log text.

`clean 0` if n == 0, else `short <n>`. n = the merged negative rows (both corners' rows, each counted) + R rows
(size_step.sh:57). A summary line goes to stdout, i.e. sizer.log (size_step.sh:58). nextpnr uses status only to log
CLEAN vs NOT CLEAN (§0).

## 13. Port divergence hazards (ranked)

1. race_mc reproduction (§10.2). Every one of these must match, because races near z = 4.5 flip:
   - CPython MT19937 init_by_array([12345]), random() 53-bit construction, gauss() pair caching across samples.
   - The exact draw order: xc, xr, af for all S arcs and then all F arcs, then lazy pip and region draws in F-then-S
     arc order.
   - Pip identity and order from the ROUTING strings (walk stops at the first SITEPIP).
   - Exact-rational mean and correctly rounded pstdev; z = the %.2f text compared with < 4.5; mean and sd = %.0f ints.
   - libm cos, sin, log and erfc.
   With nextpnr's own delays (lo, hi) the margins differ anyway. A byte-exact port needs the same ints AND the same
   pip lists.
2. Rounding:
   - corner_sdf v = round-half-even(lo + b*(hi-lo)), with real ties (B = 0.31, hi-lo = 50*(2j+1); m36 bands at
     d = 1000, 1250, 2500); compile with no FMA contraction.
   - The m36 band constants come from round(., 4): 0.3548, 0.3122, 0.4817, 0.4305.
   - xray ps() is half-even.
   - race_pad int(round(4.5*sd)) is half-even.
   - kappa is compared after %.3f, z after %.2f.
   - race_kappa's ceil divides by a possibly .5 median.
3. Silent-drop semantics:
   - race_mc exit (≠1 arc matched) => the race leaves z and kappa padding but still enters race_lines.
   - No margin line at all => --kappa is ignored.
   - R rows exist only if some pad's macro is in CUR.
   - mac = pre + LINK.upper() without the macro() mapping.
   - Spec-name collisions hide races from race_kappa.
   - Merge ties go to rule_0.20; rows are counted per corner.
   - nextpnr ends on up == down == 0, not on "clean".
