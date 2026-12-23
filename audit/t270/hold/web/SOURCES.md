# T270 hold audit: primary sources (web research)

Fetched 2026-12-22. Every number below was copied from a file in this directory tree. Local copies sit next to this file, one directory per download.
Tools: curl, the docs.amd.com Fluid Topics JSON API (`/api/khub/...`), pypdf 7.4.2 (pure Python, installed in `_tools/pylib`), all run with `python3 -I`. Scripts are in `_scripts/`.

---------------------------------------------------------------------------------------------------

## 1. DS187 Zynq-7000 DC and AC Switching Characteristics (Z-7010, speed grade -1)

**Document:** DS187 (v1.21), December 1, 2020, Product Specification. This is DS187 itself, so the DS181 fallback was not needed.
- Landing URL: https://docs.amd.com/v/u/en-US/ds187-XC7Z010-XC7Z020-Data-Sheet
- The legacy URL https://www.xilinx.com/support/documentation/data_sheets/ds187-XC7Z010-XC7Z020-Data-Sheet.pdf redirects to https://docs.amd.com/v/u/uaBd8Qxmf_K1~~tiVnOxrw
- The PDF itself was downloaded from https://docs.amd.com/api/khub/documents/uaBd8Qxmf_K1~~tiVnOxrw/content
- Local files: `ds187/ds187.pdf` (2.6 MB, kept), `ds187_txt/ds187_layout.txt`, `ds187_txt/ds187_plain.txt`, and `ds187_txt/ds187_excerpts_p13_16_44_46-48_52-53.txt`, which holds the quoted pages.

**Column headings differ from the brief.** The brief expected "-3, -2/-2LI, -1, -1LQ". The PL switching tables actually use four columns: **-3 | -2 | -1C/-1I/-1LI | -1Q**. All "-1" values below come from the **-1C/-1I/-1LI** column. The -1Q value is given in brackets where it differs.

**Speed-file basis (p.13).** The data sheet says: "All values represented in this data sheet are based on the speed specifications in the ISE® Design Suite 14.7 and Vivado® Design Suite 2016.3 as outlined in Table 14."
- Table 14 gives speed specification version 1.11 for XC7Z010 and XC7Z020 in Vivado 2016.3.

**Testing basis (p.13):**
- "Internal timing parameters are derived from measuring internal test patterns. All AC switching characteristics are representative of worst-case supply voltage and junction temperature conditions."
- "For more specific, more precise, and worst-case guaranteed data, use the values reported by the static timing analyzer and back-annotate to the simulation net list."

### Table 65: Block RAM and FIFO Switching Characteristics (p.46-48)

All rows below sit under the section heading "Setup and Hold Times Before/After Clock CLK". Values are setup/hold in ns, with units "ns, Min".

| Symbol | Row text (verbatim) | -1C/-1I/-1LI | -1Q |
|---|---|---|---|
| TRCCK_ADDRA/TRCKC_ADDRA | "ADDR inputs(8)" | **0.57/0.36** | 0.57/0.52 |
| TRDCK_DI_WF_NC/TRCKD_DI_WF_NC | "Data input setup/hold time when block RAM is configured in WRITE_FIRST or NO_CHANGE mode(9)" | **0.74/0.67** | 0.74/0.67 |
| TRDCK_DI_RF/TRCKD_DI_RF | "Data input setup/hold time when block RAM is configured in READ_FIRST mode(9)" | **0.25/0.41** | 0.25/0.50 |
| TRDCK_DI_ECC/TRCKD_DI_ECC | "DIN inputs with block RAM ECC in standard mode(9)" | **0.63/0.50** | 0.63/0.50 |
| TRDCK_DI_ECCW/TRCKD_DI_ECCW | "DIN inputs with block RAM ECC encode only(9)" | **1.17/0.50** | 1.17/0.50 |
| TRDCK_DI_ECC_FIFO/TRCKD_DI_ECC_FIFO | "DIN inputs with FIFO ECC in standard mode(9)" | **1.32/0.64** | 1.32/0.64 |
| TRCCK_INJECTBITERR/TRCKC_INJECTBITERR | "Inject single/double bit error in ECC mode" | 0.74/0.40 | 0.74/0.52 |
| TRCCK_EN/TRCKC_EN | "Block RAM enable (EN) input" | **0.45/0.23** | 0.45/0.41 |
| TRCCK_REGCE/TRCKC_REGCE | "CE input of output register" | 0.36/0.16 | 0.36/0.39 |
| TRCCK_RSTREG/TRCKC_RSTREG | "Synchronous RSTREG input" | 0.35/0.07 | 0.35/0.17 |
| TRCCK_RSTRAM/TRCKC_RSTRAM | "Synchronous RSTRAM input" | 0.36/0.46 | 0.36/0.57 |
| TRCCK_WEA/TRCKC_WEA | "Write enable (WE) input (block RAM only)" | **0.54/0.20** | 0.54/0.42 |
| TRCCK_WREN/TRCKC_WREN | "WREN FIFO inputs" | 0.47/0.43 | 0.47/0.43 |
| TRCCK_RDEN/TRCKC_RDEN | "RDEN FIFO inputs" | 0.43/0.43 | 0.43/0.62 |

Clock-to-out rows for reference, at -1 in ns, Max:
- TRCKO_DO, "Clock CLK to DOUT output (without output register)": **2.46**
- TRCKO_DO_REG, "Clock CLK to DOUT output (with output register)": **0.89**

Footnotes attached to the setup/hold rows (p.48):
- "8. The ADDR setup and hold must be met when EN is asserted (even when WE is deasserted). Otherwise, block RAM data corruption is possible."
- "9. These parameters include both A and B inputs as well as the parity inputs of A and B."

**Layout caveat, checked with pypdf text coordinates (`_scripts/pos.py`):**
- In the PDF, the TRDCK_DI_ECC/TRCKD_DI_ECC label is vertically centred across three description sub-rows:
  - ECC standard: 0.63/0.50
  - encode only: 1.17/0.50
  - FIFO ECC: 1.32/0.64
- The ECCW and ECC_FIFO rows then repeat the last two sets of values.
- The revision history for v1.15 (02/23/2015) says: "In Table 65, added TRDCK_DI_ECCW/TRCKD_DI_ECCW and TRDCK_DI_ECC_FIFO/TRCKD_DI_ECC_FIFO". The assignment in the table above follows from that.

### Table 62: CLB Switching Characteristics (p.44)

Section heading: "Setup and Hold Times of CLB Flip-Flops Before/After Clock CLK". Units are "ns, Min".

| Symbol | Row text (verbatim) | -1C/-1I/-1LI | -1Q |
|---|---|---|---|
| TAS/TAH | "AN – DN input to CLK on A – D flip-flops" | **0.11/0.18** | 0.11/0.28 |
| TDICK/TCKDI | "AX–DX input to CLK on A – D flip-flops" | **0.09/0.26** | 0.09/0.35 |
| TDICK/TCKDI (second row) | "AX–DX input through MUXs and/or carry logic to CLK on A – D flip-flops" | **0.81/0.11** | 0.81/0.20 |
| TCECK_CLB/TCKCE_CLB | "CE input to CLK on A – D flip-flops" | 0.21/0.01 | 0.21/0.13 |
| TSRCK/TCKSR | "SR input to CLK on A – D flip-flops" | 0.53/0.05 | 0.53/0.18 |

How the symbols were assigned to rows:
- The text coordinates show "TAS/TAH" on the same baseline as the AN–DN row (y=385.6).
- "TDICK/TCKDI" sits at y=356.6. That is exactly the midpoint of the two AX–DX rows (369.6 and 343.6), so it labels both rows.

Also from this table, TCKO "Clock to AQ – DQ outputs" is 0.53 ns, Max, at -1.

### Clock buffers and clock tree (p.52-53)

**Table 67: Global Clock Switching Characteristics (Including BUFGCTRL).** Values at -1:
- "TBCCKO_O(2) BUFGCTRL delay from I0/I1 to O": **0.11** ns
- "TBCCCK_CE/TBCCKC_CE(1) CE pins setup/hold": 0.18/0.42 (-1Q 0.18/0.84)
- "FMAX_BUFG Global clock tree (BUFG)": 464.00 MHz
- Note 2: "TBGCKO_O (BUFG delay from I0 to O) values are the same as TBCCKO_O values."

**Table 70 (BUFH).** "TBHCKO_O BUFH delay from I to O" is 0.14 ns at -1.

**Table 71: Duty-Cycle Distortion and Clock-Tree Skew.**
- "TCKSKEW Global clock tree skew(2)" for XC7Z010 is **0.27** ns. The value is the same in the -3, -2 and -1C/-1I/-1LI columns; -1Q is N/A.
- "TDCD_CLK Global clock tree duty-cycle distortion(1)" is 0.20 ns.
- Note 2: "The TCKSKEW value represents the worst-case clock-tree skew observable between sequential I/O elements. Significantly less clock-tree skew exists for I/O registers that are close to each other and fed by the same or adjacent clock-tree branches. Use the Xilinx Timing Analyzer tools to evaluate application specific clock skew."
- No per-clock-region skew row exists apart from "TBUFIOSKEW I/O clock tree skew across one clock region", which is 0.03 ns.

### PS clocking (p.16), relevant to item 2

**Table 20: System Reference Clock Input Requirements.** "TJTPSCLK PS_CLK RMS clock jitter tolerance" is **±0.5 %**, Max.

**Table 21: PS PLL Switching Characteristics.** This table contains only:
- TLOCK_PSPLL: 60 µs
- FPSPLL_MAX: 1600 MHz at -1
- FPSPLL_MIN: 780 MHz

**DS187 has no PS-PLL or FCLK output-jitter specification.**

**Confidence: HIGH.** The values were read from the official PDF, and the row/symbol alignment was checked with text coordinates. The only interpretive step is the ECC sub-row assignment described above.

---------------------------------------------------------------------------------------------------

## 2. FCLK jitter written by the processing_system7 (PS7) IP

**Claim checked: CONFIRMED.** The PS7-generated XDC contains `set_input_jitter clk_fpga_0 0.3` when clk_fpga_0 has a 10 ns period. The value is not hard-coded. In every file found it equals **3 % of the FCLK period**, and AMD AR 56156 states that rule.

### 2a. Generated XDC for an xc7z010clg400-1 design (Digilent Zybo Z7-10)

- Raw URL, pinned to the last commit that touched the file (26ea80a…, 2018-03-23): https://raw.githubusercontent.com/Digilent/Zybo-Z7-10-base-linux/26ea80aa9ff044232f27d4ea4bbf47518771173f/src/bd/system/ip/system_processing_system7_0_0/system_processing_system7_0_0.xdc
- Same file on master: https://raw.githubusercontent.com/Digilent/Zybo-Z7-10-base-linux/master/src/bd/system/ip/system_processing_system7_0_0/system_processing_system7_0_0.xdc
- Local copy: `ps7xdc_2/file.xdc`

Header lines 5-12, verbatim:
```
##  File name :       ps7_constraints.xdc
##                    FPGA:              xc7z010clg400-1
##                    Speedgrade:         -1
```

Lines 20-27, verbatim:
```
create_clock -name clk_fpga_1 -period "7.499" [get_pins "PS7_i/FCLKCLK[1]"]
set_input_jitter clk_fpga_1 0.22497
#The clocks are asynchronous, user should constrain them appropriately.#
create_clock -name clk_fpga_2 -period "5" [get_pins "PS7_i/FCLKCLK[2]"]
set_input_jitter clk_fpga_2 0.15
#The clocks are asynchronous, user should constrain them appropriately.#
create_clock -name clk_fpga_0 -period "10" [get_pins "PS7_i/FCLKCLK[0]"]
set_input_jitter clk_fpga_0 0.3
```

### 2b. Jitter/period ratio across all files found

Eight public generated PS7 XDCs were checked, containing 20 FCLK clocks in total. The computed results are in `ps7xdc_summary/ratios.txt`, and each source file is in `ps7xdc_N/` with its `URL.txt`.

**jitter/period = 0.03000 for every clock, on every FCLK index (clk_fpga_0 to clk_fpga_3).** Examples:

| Repo (file) | Part | Clocks |
|---|---|---|
| Xilinx/revCtrl (`ps7xdc_1`, pinned 88d9164a…) | xc7z020clg484-1 | `create_clock -name clk_fpga_0 -period "20"` / `set_input_jitter clk_fpga_0 0.6` |
| quartiq/redpid (`ps7xdc_3`, pinned 6946facc…) | xc7z010clg400-1 | periods 8/4/20/5, jitter 0.24/0.12/0.6/0.15 |
| Digilent/Arty-Z7-20-base (`ps7xdc_5`) | xc7z020clg400-1 | periods 10/8.461/12.999/20, jitter 0.3/0.25383/0.38997/0.6 |
| Digilent/Cora-Z7-07S (`ps7xdc_4`) | xc7z007s | 10 → 0.3 |
| q3k/zturn-stuff (`ps7xdc_6`) | xc7z020 | 6/20/10/5 → 0.18/0.6/0.3/0.15 |
| Digilent/Arty-Z7-20-linux_bd (`ps7xdc_7`) | xc7z020 | 10/7 → 0.3/0.21 |
| arunchaudhary123/FPGA-DESIGN-HDMI (`ps7xdc_8`) | xc7z010 | 10 → 0.3 |

### 2c. AMD Answer Record 56156 (primary statement of the 3 % rule)

- URL: https://adaptivesupport.amd.com/s/article/56156?language=en_US
- Title: "56156 - Zynq-7000 SoC, PS PLLs – What is the jitter on the FCLK when using the PLLs that reside in the PS?" (page dated Sep 23, 2021; tagged ISE 14.5-14.7 and Vivado 2013.1)
- The page only rendered server-side with a crawler User-Agent. Its text is in `ar56156_txt/ar56156_live.txt`. The 2021 Wayback snapshot (`ar56156_txt/ar56156.txt`) is an empty Salesforce shell.

Quotes, verbatim:
- "The Processing System 7 block will derate the Zynq-7000 PL FCLK rate by 3% to include all jitter sources in the PS."
- "The following clock constraints are added to the Processing System 7 .xdc file upon generation of the output products:" The constraints shown are:
  - `create_clock -name clk_fpga_0 -period "20" [get_pins "PS7_i/FCLKCLK[0]"]`
  - `set_input_jitter clk_fpga_0 0.6`
  - `set_clock_groups -asynchronous -group {clk_fpga_0}`
- "There are currently no plans to provide more specific representations of FCLK jitter."

Two notes on this:
- The AR's example includes `set_clock_groups -asynchronous`, but the newer generated files above (2015-2018) do not contain that line. They carry only the comment "#The clocks are asynchronous, user should constrain them appropriately.#".
- A third-party example of the same rule appears as an explicit formula in https://github.com/cambridgehackers/connectal/blob/master/constraints/xilinx/xc7z045ffg900.xdc: `set_input_jitter clk_fpga_0 [expr 0.03 * [get_property CLKIN1_PERIOD ...]]`. This was read via WebFetch only, so treat it as corroboration, not as a primary source.

### 2d. Vivado IP template (data/ip/xilinx/processing_system7_v5_5/...): UNVERIFIED

No public copy of the generator template was found. Searches tried:
- "set_input_jitter clk_fpga_0"
- processing_system7_v5_5 together with set_input_jitter, ttcl, or ps7_constraints
- PCW_FCLK together with set_input_jitter and expr

What *is* established:
- The output follows 3 % × period, as shown in 2b and 2c.
- The header calls the generated file "ps7_constraints.xdc".

### 2e. UG585 and DS187 PS-PLL jitter spec: none found

**UG585 v1.15 (2026-02-06), https://docs.amd.com/r/en-US/ug585-zynq-7000-SoC-TRM:**
- All 54 topics of the "Clocks" chapter (including Clocks > PL Clocks, Clocks > Clock Generator Design > PLL, and Clocks > Programming Model > PLLs) plus the PS–PL "Clocks" and "Clocks and PLLs" topics were fetched via the API (`ug585_clocks/`, index in `index.tsv`). **None contains the word "jitter".**
- A full-document search of UG585 for "jitter" only returns PL MMCM/PLL text, I/O clocks, and a DDR register.
- UG585 "PL Clocks" says only: "The four clocks that are generated by the PS are completely asynchronous to each other with no relationship to other PL clocks."

**DS187:** see item 1. It gives only the PS_CLK input jitter tolerance of ±0.5 % RMS, and no output-jitter specification.

**Confidence:**
- HIGH for the generated line and the 3 % rule (8 files plus the AMD AR).
- UNVERIFIED for the template source.
- HIGH that UG585 and DS187 give no FCLK output-jitter number.

---------------------------------------------------------------------------------------------------

## 3. Vivado: min/max delays within one corner, clock pessimism removal, corners, hold fixing

All quotes were fetched through the docs.amd.com topic-content API. Each local .txt file starts with its SOURCE URL and CONTENT_API URL.
- UG906 en-US: map vF5tt10QrBqeisWcwKH4VQ, edition 2026-11-25
- UG906 2025.1: map HKXDYGChb9XYiCDCLp4tqA, edition 2025-05-29
- UG906 2022.1: map STCs6L3bOUvFWOLpRUwlVQ
- UG903 en-US: edition 2026-11-20
- UG904 en-US: edition 2026-11-11

### 3a. Four analyses: Slow/Fast corners, each with max and min (UG906 "Max and Min Delay Analysis")

- URL: https://docs.amd.com/r/2025.1-English/ug906-vivado-design-analysis/Max-and-Min-Delay-Analysis
- Local file: `ug906_txt/Max_and_Min_Delay_Analysis__2025.1-English.txt`. The 2022.1 and en-US versions are alongside it.

Quotes, verbatim:
- "It considers a range of manufacturing and environmental variations that are combined into delay models that are grouped by timing corners and corner variations. It is sufficient to analyze timing against all the recommended corners, and for each corner, to perform all the checks under the most pessimistic conditions. For example, a design targeted to an AMD FPGA must pass the four following analyses: Max delay analysis in Slow Corner / Min delay analysis in Slow Corner / Max delay analysis in Fast Corner / Min delay analysis in Fast Corner"
- "Depending on the check performed, the delays that represent the most pessimistic situation are used. This is the reason why the following checks and delay types are always associated: Max Delay with Setup and Recovery Checks / Min Delay with Hold and Removal Checks"

### 3b. Which delays apply to launch clock, data path and capture clock (same corner)

UG906 2025.1 "Max Delay with Setup and Recovery Checks" (https://docs.amd.com/r/2025.1-English/ug906-vivado-design-analysis/Max-Delay-with-Setup-and-Recovery-Checks):
- "The worst-case delays (slowest delays) of a given corner are used for the source clock path and data/reset path accumulated delay."
- "The best-case delays (fastest delays) of the same corner are used for the destination clock path accumulated delay."

UG906 2025.1 "Min Delay with Hold and Removal Checks" (https://docs.amd.com/r/2025.1-English/ug906-vivado-design-analysis/Min-Delay-with-Hold-and-Removal-Checks):
- "The best-case delays (fastest delays) of a given corner are used for the source clock path and data/reset path accumulated delay."
- "The worst-case delays (slowest delays) of the same corner are used for the destination clock path accumulated delay."

UG906 en-US "Setup/Recovery (Max Delay Analysis)" (https://docs.amd.com/r/en-US/ug906-vivado-design-analysis/Setup/Recovery-Max-Delay-Analysis):
- "Use the following combinations for max delay analysis: source clock (Slow_max), datapath (Slow_max), destination clock (Slow_min) / source clock (Fast_max), datapath (Fast_max), destination clock (Fast_min)"

UG906 en-US "Hold/Removal (Min Delay Analysis)" (https://docs.amd.com/r/en-US/ug906-vivado-design-analysis/Hold/Removal-Min-Delay-Analysis):
- "Use the following combinations for min delay analysis: source clock (Slow_min), datapath (Slow_min), destination clock (Slow_max) / source clock (Fast_min), datapath (Fast_min), destination clock (Fast_max)"
- "Important: Delays from different corners are never mixed on the same path when calculating slack. Most setup or recovery violations occur with slow corner delays. Most hold or removal violations occur with fast corner delays. However, because this is not always true, especially for I/O timing, AMD recommends performing both max and min delay analyses on both corners."

UG906 en-US "Timing Path Summary" (https://docs.amd.com/r/en-US/ug906-vivado-design-analysis/Timing-Path-Summary):
- Destination Clock Delay (DCD): "For max delay analysis (setup/recovery), Vivado uses the minimum cell and net delay values / For min delay analysis (hold/removal), Vivado uses the maximum delay values"
- Source Clock Delay (SCD): "For max delay analysis (setup/recovery), Vivado uses the maximum cell and net delay values / For min delay analysis (hold/removal), Vivado uses the minimum delay values"
- Clock Pessimism Removal (CPR): "This field shows the extra skew introduced when source and destination clocks use different delay types on shared circuitry. Vivado removes this pessimism to eliminate skew on the shared path. In routed designs, the last common clock tree node usually lies in routing resources and does not appear in path details."

### 3c. Clock pessimism removal (UG906 "Clock Pessimism Removal")

Source: https://docs.amd.com/r/en-US/ug906-vivado-design-analysis/Clock-Pessimism-Removal (the 2025.1 wording is in the local file as well).

Quotes, verbatim:
- "the tool analyzes the source and destination clocks with different delays, even on their common circuitry."
- "This delay difference on the shared section introduces additional pessimism into the skew computation. To avoid unrealistic slack, the tool compensates for this pessimism using a delay called clock pessimism removal (CPR)."
- "CPR = common clock circuitry (max delay – min delay)"
- "Max Delay Analysis (Setup/Recovery) The tool adds CPR to the destination clock path delay. Min Delay Analysis (Hold/Removal) The tool subtracts CPR from the destination clock path delay."
- Report example (hold): "Clock Path Skew: 0.301ns (DCD - SCD - CPR) / Destination Clock Delay (DCD): 2.581ns / Source Clock Delay (SCD): 2.133ns / Clock Pessimism Removal (CPR): 0.147ns"
- "Before routing, the tool treats the clock buffer output pin as the common point. In this case, CPR compensates only for pessimism from the clock root to the buffer output."
- "After routing, the tool identifies the common point as the last shared routing resource between the source and destination clock paths in the device architecture. This point does not appear in the netlist, so CRP cannot be directly retrieved by subtracting clock delays from the timing report. The timing engine computes the CPR value based on device information not directly available to the user."

UG906 en-US, the "Description" topic of the TIMING-12 "Clock Reconvergence Pessimism Removal Disabled" check (https://docs.amd.com/r/en-US/ug906-vivado-design-analysis/Description):
- "The CRPR feature removes artificially induced pessimism caused by using the maximum and minimum delays along the common portion of a clock network. If CRPR is disabled, timing analysis can become overly pessimistic, making closure more difficult."

### 3d. Jitter and uncertainty (useful context for item 2)

UG906 en-US "Clock Uncertainty" (https://docs.amd.com/r/en-US/ug906-vivado-design-analysis/Clock-Uncertainty):
- "For primary clocks, define jitter using set_input_jitter and set_system_jitter."
- "Important: When a path is fully routed using only dedicated routing resources, user clock uncertainty for intra-clock paths is not considered for hold timing analysis."

UG906 en-US "Timing Path Summary":
- "Total Input Jitter (TIJ) This field shows the combined input jitter for the source and destination clocks. Use the set_input_jitter constraint to define input jitter for each primary clock."

UG903 en-US "Input Jitter" (https://docs.amd.com/r/en-US/ug903-vivado-using-constraints/Input-Jitter):
- "Use set_input_jitter to specify input jitter for each primary clock individually. You cannot set input jitter directly on a generated clock."
- "If an MMCM or PLL drives the generated clock, the engine replaces input jitter with computed discrete jitter."

UG903 en-US "Clock Jitter":
- "For AMD FPGAs, jitter properties are predictable. You can let the timing engine compute them automatically, or specify them separately."

The local files are in `ug903_txt/`.

### 3e. Hold fixing (UG904 en-US)

"Routing" (https://docs.amd.com/r/en-US/ug904-vivado-implementation/Routing):
- "The Vivado router performs routing on the placed design, and performs optimization on the routed design to resolve hold time violations."

"Aggressive Hold-Fixing" (breadcrumb: Implementing the Design > Physical Optimization > Available Physical Optimizations; this is a phys_opt_design option), https://docs.amd.com/r/en-US/ug904-vivado-implementation/Aggressive-Hold-Fixing:
- "Performs optimizations to insert data path delay to fix hold-time violations. This optimization considers significantly more hold violations than the standard hold-fix algorithm. Tip: Hold-Fixing only fixes hold time violations above a certain threshold. This is because the router is expected to fix any hold time violations that are less than the threshold."

"Hold-Fixing" (also a phys_opt option):
- "Hold-Fixing attempts to improve the slack of high-hold violators by increasing the delay on the hold critical path."

"Router Messaging":
- "The router provides helpful messages when it struggles to meet timing goals due to congestion or excessive hold violation fixing."
- "The overall router hold-fix effort is expected to be very high, which impacts the ability to meet overall setup requirements."

"Impact of Poor Timing Constraints":
- "Cross-clock paths and multi-cycle paths in which a positive hold time requirement causes route delay insertion"

The local files are in `ug904_txt/`.

**Confidence: HIGH.** These are verbatim from current official AMD docs. "On-chip variation" is not a phrase UG906 uses. The within-corner min/max mechanism is described in 3a and 3b instead.

---------------------------------------------------------------------------------------------------

## 4. prjxray (f4pga/prjxray) timing model

All files are pinned to prjxray master commit **c9f02d8576042325425824647ab5555b1bc77833** (2025-06-05) and prjxray-db commit **0a0addedd73e7e4139d52a6d8db4258763e0f1f3** (2021-12-14). Each local directory `prjxray_*` or `prjxraydb_*` has a `URL.txt`.

### 4a. prjxray/timing.py, class IntristicDelay: CONFIRMED

- Raw URL: https://raw.githubusercontent.com/f4pga/prjxray/c9f02d8576042325425824647ab5555b1bc77833/prjxray/timing.py
- Blob URL: https://github.com/f4pga/prjxray/blob/c9f02d8576042325425824647ab5555b1bc77833/prjxray/timing.py#L112-L133
- Class line: L112, `class IntristicDelay(namedtuple('IntristicDelay', 'min max')):`

Docstring L113-122, verbatim (the typos are in the original):
```
    """ An intristic delay instance.

    Represents is the intristic delay through an element (e.g. a site pin or
    interconnect pip).

    The intristic delay of an element is generally modelled at a particular
    "corner" of a design.  The "corner" generally speaking is modelled over
    process, voltage and temperature PVT.  The IntristicDelay object
    reperesents the minimum or maximum delay through all instances of the
    element at 1 corner.
```

Related code:
- L97-106 define `class PvtCorner` with FAST ("Corner where device operates with fastest intristic delays.") and SLOW ("...slowest intristic delays.").
- L171-195 define `fast_slow_tuple_to_corners`, which contains `fast_min, fast_max, slow_min, slow_max = map(float, arr)`. This maps the 4-tuples to FAST→IntristicDelay(min, max) and SLOW→IntristicDelay(min, max).

### 4b. Model accuracy versus Vivado (minitests/timing/README.md, L4-20)

- Raw URL: https://raw.githubusercontent.com/f4pga/prjxray/c9f02d8576042325425824647ab5555b1bc77833/minitests/timing/README.md
- Rendered: https://f4pga.readthedocs.io/projects/prjxray/en/latest/db_dev_process/minitests/timing.html (local text in `rtd_minitest_timing/page.txt`)

Quotes, verbatim:
- "For each clock path, the final timing is provided for each of the 4 corners of analysis."
- "From the timing metadata, ``create_timing_worksheet_db.py`` creates a worksheet breaking down the interconnect timing calculation and generating a final comparision between the reduced model implemented in prjxray and the Vivado timing results."
- "The prjxray timing handles most nets +/- 1.5% delay.  The large exception to this is clock nets, which appear to use a table lookup that is not understood at this time."

### 4c. Where the BEL/cell timing SDFs come from (fuzzers/007-timing/bel)

**README** (https://raw.githubusercontent.com/f4pga/prjxray/c9f02d8576042325425824647ab5555b1bc77833/fuzzers/007-timing/bel/README.md, L3-13):
- "This fuzzer is suppose to extract all the BEL timings for Xilinx 7-series FPGAs. The extracted timings are saved as SDF files."
- "Vivado/`runme.tcl` -> `fixup_timings_txt.py` -> `tim2json.py` -> `makesdf.py` -> `sdfmerge.py`"
- "The fuzzer uses Vivado tcl script to read all the FPGA timings data."
- L43: "timings file: each timing entry starts with entry name followed by 5 timings values"

**Vivado commands/properties** (fuzzers/007-timing/bel/runme.tcl, same commit):
- L34: `set properties [list "DELAY" "FAST_MAX" "FAST_MIN" "SLOW_MAX" "SLOW_MIN"]`
- L79: `set speed_models [get_speed_models -of_objects $bel]`
- L107-112: for each speed model, `lappend timing_line "$property:$value"` with `set value [get_property $property $speed_model]`

In short, the data is the Vivado `get_speed_models -of_objects <bel>` objects and their DELAY / FAST_MAX / FAST_MIN / SLOW_MAX / SLOW_MIN properties. One random tile of each type is dumped after place_design/route_design.

**Classifying setup/hold models** (fuzzers/007-timing/bel/tim2json.py L20-37): `check_sequential()` searches the speed-model name for the keywords 'setup', 'hold', 'remov', 'recov'.

**SDF writer** (utils/makesdf.py, https://raw.githubusercontent.com/f4pga/prjxray/c9f02d8576042325425824647ab5555b1bc77833/utils/makesdf.py):
- L63 IOPATH: `(IOPATH {input} {output} ({FAST_MIN}::{FAST_MAX})({SLOW_MIN}::{SLOW_MAX}))`
- L91 timing checks: `({prop} {input} (posedge {clock}) ({SLOW_MIN}::{SLOW_MAX}))` with `prop=...['sequential'].upper()`

The consequences:
- prjxray emits **separate SETUP and HOLD entries, not SETUPHOLD**.
- The `(a::b)` pair in each check is the Vivado speed model's **SLOW_MIN::SLOW_MAX**, so it is slow corner only.
- IOPATHs carry both corners: (FAST_MIN::FAST_MAX)(SLOW_MIN::SLOW_MAX).
- In prjxray-db, `grep -c SETUPHOLD` on BRAM_L.sdf, CLBLL_L.sdf and slicel.sdf returns 0.

**Delay 4-tuple definition in the docs** (docs/dev_database/common/tile_type.rst L98-101; rendered at https://f4pga.readthedocs.io/projects/prjxray/en/latest/dev_database/common/tile_type.html):
- "``delay`` - a four-element list, which contain information about the delay of pins. First two elements are related to the *fast corner* of the technological process, the second two elements to the *slow corner*. The first element of the pair is the minimum value of the corner, the second describes the maximum value."

### 4d. Cross-check of prjxray-db numbers against DS187 -1 (my observation, not stated by prjxray)

Source files:
- https://raw.githubusercontent.com/f4pga/prjxray-db/0a0addedd73e7e4139d52a6d8db4258763e0f1f3/zynq7/timings/BRAM_L.sdf
- This file is byte-identical to artix7/timings/BRAM_L.sdf, and slicel.sdf is likewise identical between the two.
- prjxray settings/zynq7.sh at this commit: `export XRAY_PART="xc7z020clg484-1"`

Checks found, verbatim:
- `(SETUP DIADIU (posedge CLKARDCLKU) (-0.667::0.737))` with `(HOLD DIADIU (posedge CLKARDCLKU) (-0.737::0.667))`. The max values 0.737/0.667 match DS187 -1 TRDCK_DI_WF_NC/TRCKD_DI_WF_NC = 0.74/0.67.
- `(SETUP DIADIU (posedge CLKARDCLKU) (-0.405::0.241))` with `(HOLD ... (-0.241::0.405))`. The values 0.241/0.405 correspond to DS187 READ_FIRST 0.25/0.41.
- ADDR: SETUP (-0.360::0.566) and HOLD (-0.566::0.360), versus DS187 0.57/0.36.
- ENARDENU: SETUP (-0.227::0.443) and HOLD (-0.443::0.227), versus DS187 0.45/0.23.
- WEAU: SETUP (-0.197::0.532) and HOLD (-0.532::0.197), versus DS187 0.54/0.20.
- Pattern: the SLOW_MIN of each SETUP entry equals minus the SLOW_MAX of the matching HOLD entry, and the reverse. This is an inference from the numbers, not documented by prjxray.
- Slice FF from slicel.sdf, cell "FF_INIT": `(SETUP DIN (posedge CLK) (-0.057::-0.046))` and `(HOLD DIN (posedge CLK) (0.181::0.225))`. These are BEL-pin values, so they are not directly comparable to the DS187 site-pin TDICK/TAS.

### 4e. Docs page

There is no dedicated prjxray readthedocs page on the timing model beyond:
- the rendered minitest README (4b)
- the tile_type `delay` definition (4c)

URLs tried that returned 404:
- https://f4pga.readthedocs.io/projects/prjxray/en/latest/db_dev_process/fuzzers/007-timing.html
- …/fuzzers/timing-bel.html

**Confidence: HIGH.** These are verbatim from pinned commits. The SETUP/HOLD-versus-SETUPHOLD point and the SLOW-only checks come directly from makesdf.py L91.
