// ---------------------------------------------------------------------------
// prims.v -- simulation models for the bel-level primitives nextpnr-xilinx
// emits in gcd_hw_routed.json, shaped so that EVERY timing arc the routed SDF
// annotates has a specify path to land on.
//
// These are not Xilinx UNISIMs.  SLICE_LUTX / SELMUX2_1 / SLICE_FFX / ICBUF are
// nextpnr-xilinx bel names (and, for ICBUF, this flow's own), and there is no
// vendor model for them.  They are written against nextpnr-xilinx's sources
// (xilinx/pack.cc, xilinx/fasm.cc) for what each bel port means.
//
// TIMING LIVES ENTIRELY IN THE SPECIFY BLOCKS.  There is no #delay on any
// behavioural assignment.  iverilog's module-path delays are real delays on the
// output net -- verified on a two-inverter probe -- so a specify path is
// sufficient to break the zero-time feedback loops this netlist is full of
// (every C-element and every latch in the library is a LUT feeding its own
// input).  Mixing an assign delay with a path delay would add the two, so the
// assigns carry none and every number in the simulation comes from the SDF.
//
// The default values below are nextpnr's own nominal arcs and are what an arc
// gets if the SDF does not annotate it.  On this design that set is exactly the
// arcs nextpnr's timing model omits because the pin is tied off or the function
// does not read it -- proved, not assumed: no unrouted LUT pin in this netlist
// carries a live dependence.  They are never zero, so no combinational loop can
// close in zero time.
//
// SLICE_LUTX INIT is PHYSICALLY addressed (A1 = bit 0).  gen.py pre-applies
// nextpnr's X_ORIG_PORT_A<n> permutation, so this module is a plain decoder.
// ---------------------------------------------------------------------------

`timescale 1ps/1ps
`default_nettype none
`ifdef GLS_FID
`include "fid_core.vh"
`endif

// ---- ICBUF ------------------------------------------- one routed net hop --
// One instance per INTERCONNECT entry in the routed SDF, i.e. one per sink
// pin.  This exists because iverilog 11 parses (INTERCONNECT ...) and then
// applies nothing -- so the only way to get nextpnr's routed wire delays into
// the simulation is to make each of them an IOPATH on a cell of its own.
// It also makes the fanout of a driver arrive at its sinks at different times,
// which is the physical truth and is exactly what a bundled-data design's
// margin is spent on.
// The delay is a PARAMETER as well as an SDF target: netlist.v leaves it at
// the default and lets $sdf_annotate fill it in (that is the acceptance-gate
// build), while netlist_baked.v sets it from the same parsed SDF number at
// generation time.  Both carry identical delays -- proved by diffing a run --
// and the baked one exists only because iverilog's annotator does a linear
// scope scan per entry, which on 58k instances costs minutes of wall clock
// before time 0.
// A wire is a TRANSPORT delay: FPGA interconnect is a chain of buffers, so a
// pulse narrower than the wire's delay still comes out the far end.  iverilog's
// module-path delay is not that -- with more than one edge in flight it drops
// edges (a 906 ps pulse into a 1245 ps path never arrives, and two pulses 300
// ps apart lose their second rise), which read as a latch that never opened.
// Four-phase control never puts two edges of one wire within a wire delay of
// each other, so it was never caught out (a data cone's glitches are, and a
// dropped one hides a hazard rather than inventing one); a two-phase link's
// enable pulse is exactly that wide.  The baked build (-DGLS_TRANSPORT_IC) uses a
// nonblocking transport assignment; the annotated build keeps the specify
// path, which is what $sdf_annotate attaches its IOPATH to.
module ICBUF (input wire I, output wire O);
    parameter D = 1;
`ifdef GLS_TRANSPORT_IC
    reg o = 1'bx;
    always @(I) o <= #D I;
    assign O = o;
`else
    assign O = I;
    specify (I => O) = D; endspecify
`endif
endmodule

`ifndef GLS_FID
// ---- SLICE_LUTX --------------------------------------------------- 1 LUT --
// One nextpnr SLICE_LUTX bel drives exactly one of O5/O6 (checked: no cell in
// this design connects both).  O6 is the full six-input function; O5 is
// architecturally restricted to A1..A5 and reads INIT[31:0].
module SLICE_LUTX (
    input  wire A1, A2, A3, A4, A5, A6,
    output wire O5, O6
);
    parameter [63:0] INIT = 64'h0;
    parameter TA1O6=124, TA2O6=124, TA3O6=124, TA4O6=124, TA5O6=124, TA6O6=124;
    parameter TA1O5=124, TA2O5=124, TA3O5=124, TA4O5=124, TA5O5=124;
    // read only by the GLS_FID model; accepted here so one testbench
    // elaborates against both
    parameter integer META6 = 0, META5 = 0, TLOOP6 = 0, TLOOP5 = 0, SEED = 1;
    parameter integer OUSE = 0;       // GLS_FID: 6 / 5 = the one output the bel drives (0: both)
    parameter [5:0] FB6 = 6'b0;
    parameter [4:0] FB5 = 5'b0;

    wire [31:0] s5 = A6 ? INIT[63:32] : INIT[31:0];
    wire [15:0] s4 = A5 ?   s5[31:16] :   s5[15:0];
    wire [ 7:0] s3 = A4 ?   s4[15:8]  :   s4[7:0];
    wire [ 3:0] s2 = A3 ?   s3[7:4]   :   s3[3:0];
    wire [ 1:0] s1 = A2 ?   s2[3:2]   :   s2[1:0];
    assign O6 = A1 ? s1[1] : s1[0];

    wire [15:0] t4 = A5 ? INIT[31:16] : INIT[15:0];
    wire [ 7:0] t3 = A4 ?   t4[15:8]  :   t4[7:0];
    wire [ 3:0] t2 = A3 ?   t3[7:4]   :   t3[3:0];
    wire [ 1:0] t1 = A2 ?   t2[3:2]   :   t2[1:0];
    assign O5 = A1 ? t1[1] : t1[0];

    specify
        (A1 => O6) = TA1O6; (A2 => O6) = TA2O6; (A3 => O6) = TA3O6;
        (A4 => O6) = TA4O6; (A5 => O6) = TA5O6; (A6 => O6) = TA6O6;
        (A1 => O5) = TA1O5; (A2 => O5) = TA2O5; (A3 => O5) = TA3O5;
        (A4 => O5) = TA4O5; (A5 => O5) = TA5O5;
    endspecify
endmodule

`else
// GLS_FID (opt-in, cells/gls/fid_core.vh): per-pin TRANSPORT arcs, output =
// mux tree of the delayed pins, and a metastability resolver on a state node.
// gen.py (GLS_MODEL=fid) sets META6/META5 = 1, TLOOP6/TLOOP5 = feedback
// wire + arc and FB6/FB5 = the feedback pin mask on a LUT whose output is
// routed back into one of its own pins, and SEED = the cell's index.
module SLICE_LUTX (
    input  wire A1, A2, A3, A4, A5, A6,
    output wire O5, O6
);
    parameter [63:0] INIT = 64'h0;
    parameter TA1O6=124, TA2O6=124, TA3O6=124, TA4O6=124, TA5O6=124, TA6O6=124;
    parameter TA1O5=124, TA2O5=124, TA3O5=124, TA4O5=124, TA5O5=124;
    parameter integer META6 = 0, META5 = 0, TLOOP6 = 0, TLOOP5 = 0, SEED = 1;
    parameter integer OUSE = 0;       // GLS_FID: 6 / 5 = the one output the bel drives (0: both)
    parameter [5:0] FB6 = 6'b0;
    parameter [4:0] FB5 = 5'b0;
    generate if (OUSE == 6) begin : g_lut FID_LUT6_O6 #(.INIT(INIT),
        .T1_6(TA1O6), .T2_6(TA2O6), .T3_6(TA3O6), .T4_6(TA4O6), .T5_6(TA5O6), .T6_6(TA6O6),
        .T1_5(TA1O5), .T2_5(TA2O5), .T3_5(TA3O5), .T4_5(TA4O5), .T5_5(TA5O5),
        .TLOOP6(TLOOP6), .TLOOP5(TLOOP5), .FB6(FB6), .FB5(FB5), .SEED(SEED)) u (
        .A1(A1), .A2(A2), .A3(A3), .A4(A4), .A5(A5), .A6(A6),
        .EN6(META6 ? 1'b1 : 1'b0), .EN5(META5 ? 1'b1 : 1'b0), .O5(O5), .O6(O6));
    end else if (OUSE == 5) begin : g_lut FID_LUT6_O5 #(.INIT(INIT),
        .T1_6(TA1O6), .T2_6(TA2O6), .T3_6(TA3O6), .T4_6(TA4O6), .T5_6(TA5O6), .T6_6(TA6O6),
        .T1_5(TA1O5), .T2_5(TA2O5), .T3_5(TA3O5), .T4_5(TA4O5), .T5_5(TA5O5),
        .TLOOP6(TLOOP6), .TLOOP5(TLOOP5), .FB6(FB6), .FB5(FB5), .SEED(SEED)) u (
        .A1(A1), .A2(A2), .A3(A3), .A4(A4), .A5(A5), .A6(A6),
        .EN6(META6 ? 1'b1 : 1'b0), .EN5(META5 ? 1'b1 : 1'b0), .O5(O5), .O6(O6));
    end else begin : g_lut FID_LUT6 #(.INIT(INIT),
        .T1_6(TA1O6), .T2_6(TA2O6), .T3_6(TA3O6), .T4_6(TA4O6), .T5_6(TA5O6), .T6_6(TA6O6),
        .T1_5(TA1O5), .T2_5(TA2O5), .T3_5(TA3O5), .T4_5(TA4O5), .T5_5(TA5O5),
        .TLOOP6(TLOOP6), .TLOOP5(TLOOP5), .FB6(FB6), .FB5(FB5), .SEED(SEED)) u (
        .A1(A1), .A2(A2), .A3(A3), .A4(A4), .A5(A5), .A6(A6),
        .EN6(META6 ? 1'b1 : 1'b0), .EN5(META5 ? 1'b1 : 1'b0), .O5(O5), .O6(O6));
    end endgenerate
endmodule
`endif

`ifndef GLS_FID
// ---- SELMUX2_1 ------------------------------------------ MUXF7 / MUXF8 --
// The bel's two data pins are named by the bare digits 0 and 1 in both the
// JSON and the SDF.  gen.py renames them D0/D1 on BOTH sides of the rewrite,
// so nothing here has to be an escaped identifier.
module SELMUX2_1 (
    input  wire D0, D1, S0,
    output wire OUT
);
    parameter TD0OUT=104, TD1OUT=104, TS0OUT=273;
    assign OUT = S0 ? D1 : D0;
    specify
        (D0 => OUT) = TD0OUT; (D1 => OUT) = TD1OUT; (S0 => OUT) = TS0OUT;
    endspecify
endmodule

`else
module SELMUX2_1 (
    input  wire D0, D1, S0,
    output wire OUT
);
    parameter TD0OUT=104, TD1OUT=104, TS0OUT=273;
    FID_MUX2 #(.TD0(TD0OUT), .TD1(TD1OUT), .TS0(TS0OUT)) u (.D0(D0), .D1(D1), .S0(S0), .OUT(OUT));
endmodule
`endif

`ifndef GLS_FID
// ---- SLICE_FFX ------------------------------------------ FDRE and FDSE --
// Both map to this bel and they differ only in what SR does.  X_ORIG_PORT_SR
// records which: "R" -> synchronous reset to 0, "S" -> synchronous set to 1.
// gen.py passes it as SRVAL.  20 of the 247 flops here are FDSE, and gcd_hw's
// rst_sr is built out of them -- modelled as FDRE it would never assert the
// rig's reset at all.  INIT is the configuration (global set/reset) value.
module SLICE_FFX (
    input  wire CK, D, CE, SR,
    output reg  Q
);
    parameter [0:0] INIT  = 1'b0;
    parameter [0:0] SRVAL = 1'b0;
    // ASYNC=1: FDCE/FDPE -- SR clears/presets at once (gen.py).  The SDF has
    // no SR->Q arc, so it takes TCKQ (assumption, stated); recovery/removal
    // of SR against CK is not checked.
    parameter [0:0] ASYNC = 1'b0;
    parameter TCKQ = 100;
    // The SDF's SETUPHOLD for this bel.  iverilog applies no TIMINGCHECK, so
    // the check is behavioural: a D (or CE) change inside TSU before or THD
    // after a rising CK is reported, and the flop goes X, which the vector
    // compare then catches.  TSU/THD 0 (no SETUPHOLD in the SDF) checks
    // nothing.
    parameter TSU = 0;
    parameter THD = 0;
    parameter integer SEED = 1;     // read only by the GLS_FID model
    initial Q = INIT;
    time t_ck = 0, t_in = 0;

    always @(posedge CK) begin
        if (TSU > 0 && t_in > 0 && $time - t_in < TSU) begin
            $display("FF SETUP VIOLATION %m at %0t (input moved %0t ago)",
                     $time, $time - t_in);
            Q <= 1'bx;
        end else if (SR) Q <= SRVAL;
        else if (CE)     Q <= D;
        t_ck = $time;
    end

    always @(D or CE) begin
        if (THD > 0 && t_ck > 0 && $time - t_ck < THD) begin
            $display("FF HOLD VIOLATION %m at %0t (CK rose %0t ago)",
                     $time, $time - t_ck);
            Q <= 1'bx;
        end
        t_in = $time;
    end

    always @(posedge SR) if (ASYNC) Q <= #(TCKQ) SRVAL;

    specify
        (posedge CK => (Q +: D)) = TCKQ;
    endspecify
endmodule

`else
// GLS_FID: every pin is TRANSPORT and the flop decides on its own copies.
//
// Pins (S6).  CK, D, CE and SR each reach the flop's capture node through
// their own transport arc (every edge kept, nothing arrives early), and Q
// leaves the node a transport TCKQ - TCKI later.  nextpnr's SDF has only CK->Q
// and a SETUPHOLD per pin, so the pin->node arcs are not characterised: TCKI
// (CK) defaults to 1 ps and TDI/TCEI/TSRI to TCKI, which keeps the SDF's
// aperture where the SDF puts it and makes the external CK->Q exactly TCKQ.
// They are fid-only parameters for exploring internal skew.  Data copies land
// 1 ps before their arc, so a copy and the CK copy never share a time step (a
// change at the same instant as CK is a 1 ps-setup aperture event).
//
// Aperture.  A D, CE or SR change inside [-TSU, +THD] around a rising CK does
// not go X; the flop resolves to the old or the new next state (offset from
// the aperture centre plus N(0, ap/4) noise picks which) after an extra
// t_r = TAU_FF*ln(ap/(2|delta|)), i.e. an exponential tail.  SR is in the
// aperture since S6 (the SDF has SETUPHOLD SR 100/100 on the FDSE/FDRE that
// use it).  Without a SETUPHOLD in the SDF the aperture is +META_FFW= (default
// 50 ps), centred.  TAU_FF default 75 ps (+META_TAU_FF=): at or above every
// FPGA flop tau in Beer et al., ASYNC 2010 (57/51/73 ps at 130/90/65 nm); no
// 28 nm 7-series figure was found, and a longer tau is the pessimistic side.
//
// Minimum pulse width (S6).  A CK pulse is never swallowed by the model's own
// mechanics.  A clean high pulse of width p (or a low gap of width p before a
// rise) is judged against TMPW with the runt law of FID_RESOLVE:
//   delta = p - TMPW + N(0, WMPW/4);  delta <= -WMPW/2: no capture (high
//   runt: the flop keeps its pre-edge state; low runt: the master never
//   tracked D, the edge re-captures the state it holds);  otherwise the new
//   value if delta > 0, else the old one, after TAU_FF*ln(WMPW/(2|delta|)).
// No minimum pulse width for a slice FF was found: prjxray-db's timings/*.sdf
// carry no WIDTH/PERIOD check, and the 7-series data sheet could not be read
// from here.  TMPW = 70 / WMPW = 40 ps (+FF_MPW=, +FF_MPW_WIN=, 0 = off) are an
// ASSUMPTION, chosen so the band [50, 90] ends below the fastest CK->Q in the
// SDFs used here (99 ps): the decision then precedes Q.  If a high runt is
// judged after Q already moved (TMPW + WMPW/2 > TCKQ - TCKI), Q shows a
// glitch back to the outcome -- pessimistic, stated.
//
// Q is driven from a token queue ({capture generation, value}, transport), so
// a capture undone by a runt decision can be cancelled before it reaches Q.
module SLICE_FFX (
    input  wire CK, D, CE, SR,
    output reg  Q
);
    parameter [0:0] INIT  = 1'b0;
    parameter [0:0] SRVAL = 1'b0;
    parameter TCKQ = 100;
    parameter TSU = 0;
    parameter THD = 0;
    parameter integer SEED = 1;
    parameter [0:0] ASYNC = 1'b0;     // FDCE/FDPE: SR acts at once (see the default model)
    parameter integer TCKI = -1, TDI = -1, TCEI = -1, TSRI = -1;  // GLS_FID only
    parameter integer TMPW = -1, WMPW = -1;                       // GLS_FID only
    localparam integer AK = (TCKI >= 0) ? TCKI : 1;
    localparam integer AD = (TDI >= 0) ? TDI : AK, AC = (TCEI >= 0) ? TCEI : AK,
                       AS = (TSRI >= 0) ? TSRI : AK;
    localparam integer ED = (AD > 0) ? AD - 1 : 0, EC = (AC > 0) ? AC - 1 : 0,
                       ES = (AS > 0) ? AS - 1 : 0;
    localparam integer LQ = (TCKQ > AK) ? TCKQ - AK : 0;     // node -> Q
    integer tau, wff, seed, gseed, verbose, tsu, thd, ap, c0, noise, delta, ad, trp;
    integer mpw, wm, n_meta, n_runt, gen, g_rise, lq_rise, dl, p;
    real trr;
    reg choose, st, pre_rise, nw, od, rise_clean, outc, lowrunt, highrunt;
    reg [63:0] cancelv = 64'b0;
    initial begin
        Q = INIT; st = INIT;
        tau = 75; wff = 50; gseed = 0; verbose = 0; n_meta = 0; n_runt = 0; gen = 0;
        mpw = (TMPW >= 0) ? TMPW : 70;
        wm  = (WMPW >= 0) ? WMPW : 40;
        if ($value$plusargs("META_TAU_FF=%d", tau)) ;
        if ($value$plusargs("META_FFW=%d", wff)) ;
        if ($value$plusargs("META_SEED=%d", gseed)) ;
        if ($value$plusargs("META_VERBOSE=%d", verbose)) ;
        if ($value$plusargs("FF_MPW=%d", mpw)) ;
        if ($value$plusargs("FF_MPW_WIN=%d", wm)) ;
        if (wm < 2) wm = 2;
        seed = SEED * 6151 + gseed * 98317 + 29;
        tsu = (TSU > 0) ? TSU : wff / 2;
        thd = (THD > 0) ? THD : wff / 2;
        ap = tsu + thd;
        c0 = (thd - tsu) / 2;           // aperture centre, ps after CK
    end
    time t_ck = 0, t_in = 0, t_rise = 0, t_fall = 0;

    // the pin copies (an initial sample too: a tie-off produces no event)
    reg ck = 1'bx, d = 1'bx, ce = 1'bx, sr = 1'bx;
    initial begin #0; ck <= #(AK) CK; d <= #(ED) D; ce <= #(EC) CE; sr <= #(ES) SR; end
    always @(CK) ck <= #(AK) CK;
    always @(D)  d  <= #(ED) D;
    always @(CE) ce <= #(EC) CE;
    always @(SR) sr <= #(ES) SR;

    // Q: transport token queue
    reg [32:0] tok = 33'bx;
    task launch(input integer dly, input integer g, input reg v);
        tok <= #(dly) {g[31:0], v};
    endtask
    always @(tok) if (cancelv[tok[6:1]] !== 1'b1) Q = tok[0];
    task newgen;
        begin gen = gen + 1; cancelv[gen % 64] = 1'b0; end
    endtask

    // offset -> (choose, trp) over a window w centred at 0
    task law(input integer dlt, input integer w, input reg vnew, input reg vold);
        begin
            choose = (dlt > 0) ? vnew : vold;
            ad = (dlt < 0) ? -dlt : dlt;
            if (ad < 1) ad = 1;
            if (2 * ad < w) begin
                trr = tau * $ln((1.0 * w) / (2.0 * ad));
                trp = (trr > 40.0 * tau) ? 40 * tau : $rtoi(trr);
            end else trp = 0;
        end
    endtask
    task resolve(input integer xoff, input reg vnew, input reg vold, input integer is_hold);
        begin
            noise = $dist_normal(seed, 0, (ap > 4) ? ap / 4 : 1);
            delta = c0 - xoff + noise;      // > 0: input early enough -> new
            law(delta, ap, vnew, vold);
            n_meta = n_meta + 1;
            if (verbose)
                $display("FFMETA %m t=%0t off=%0d delta=%0d -> %b after +%0d ps%s",
                         $time, xoff, delta, choose, trp, is_hold ? " (hold)" : "");
        end
    endtask
    // runt law: p against mpw; sets choose/trp, returns via 'outc' and trp
    task runt(input integer pw, input reg vnew, input reg vold, input integer is_low);
        begin
            noise = $dist_normal(seed, 0, (wm > 4) ? wm / 4 : 1);
            delta = pw - mpw + noise;
            if (delta <= -(wm / 2)) begin outc = vold; trp = 0; end
            else begin law(delta, wm, vnew, vold); outc = choose; end
            n_runt = n_runt + 1;
            if (verbose)
                $display("FFRUNT %m t=%0t %s pulse %0d ps (mpw %0d) delta=%0d -> %b after +%0d ps",
                         $time, is_low ? "low" : "high", pw, mpw, delta, outc, trp);
        end
    endtask

    // next state from (sr, ce, d) and a held state q, as the default model
    // reads it: SR wins only at 1; CE merges D and q when x
    function nsf(input s, input c, input dd, input q);
        nsf = (s === 1'b1) ? SRVAL : (c ? dd : q);
    endfunction
    reg sr_last = 1'bx, ce_last = 1'bx, d_last = 1'bx;
    reg sr_now = 1'bx, ce_now = 1'bx, d_now = 1'bx;

    reg ckp = 1'bx;
    always @(ck) begin
        if ((ckp === 1'b0 && ck !== 1'b0) || (ckp !== 1'b0 && ckp !== 1'b1 && ck === 1'b1)) begin
            // ---- rising edge on the node
            gen = gen + 1; cancelv[gen % 64] = 1'b0;          // newgen, inline (a task call is a thread in vvp)
            pre_rise = st;
            trp = 0;
            lowrunt = 1'b0;                                   // the low-runt test, cheapest terms first
            if (ckp === 1'b0 && ck === 1'b1 && mpw > 0 && t_fall > 0)
                if ($time - t_fall < mpw + wm / 2)
                    if (sr === 1'b1 || ce)
                        if (nsf(sr, ce, d, st) !== st) lowrunt = 1'b1;
            if (lowrunt) begin
                // low runt: did the master track the new inputs?
                runt($time - t_fall, nsf(sr, ce, d, st), st, 1);
                st = outc;
                launch(LQ + trp, gen, outc);
            end else if (t_in > 0 && $time - t_in < tsu) begin
                nw = nsf(sr, ce, d, st);
                od = nsf(sr_last, ce_last, d_last, st);
                if (nw === od && (nw === 1'b0 || nw === 1'b1)) begin
                    st = nw; launch(LQ, gen, nw);
                end else begin
                    resolve(-($time - t_in), nw, od, 0);
                    st = choose;
                    launch(LQ + trp, gen, choose);
                end
            end else if (sr === 1'b1) begin
                st = SRVAL; tok <= #(LQ) {gen[31:0], SRVAL};       // launch, inline
            end else if (ce) begin
                st = d; tok <= #(LQ) {gen[31:0], d};
            end
            g_rise = gen; lq_rise = LQ + trp;
            t_ck = $time;
            rise_clean = (ckp === 1'b0 && ck === 1'b1);
            t_rise = rise_clean ? $time : 0;
        end else if ((ckp === 1'b1 && ck !== 1'b1) || (ckp !== 1'b0 && ckp !== 1'b1 && ck === 1'b0)) begin
            // ---- falling edge: was the high pulse wide enough?
            highrunt = 1'b0;                                  // the high-runt test, cheapest terms first
            if (st !== pre_rise && ckp === 1'b1 && ck === 1'b0 && mpw > 0 && t_rise > 0)
                if ($time - t_rise < mpw + wm / 2 && g_rise == gen) highrunt = 1'b1;
            if (highrunt) begin
                p = $time - t_rise;
                runt(p, st, pre_rise, 0);
                if (!(outc === st && trp == 0)) begin
                    cancelv[g_rise % 64] = 1'b1;
                    newgen;
                    st = outc;
                    dl = t_rise + lq_rise + trp - $time;
                    launch((dl > 0) ? dl : 0, gen, outc);
                end
            end
            t_fall = (ckp === 1'b1 && ck === 1'b0) ? $time : 0;
        end
        ckp = ck;
    end

    // ASYNC: SR (its pin copy) clears/presets the node at once; any capture
    // still in flight is cancelled so it cannot land after the reset
    always @(sr) if (ASYNC && sr === 1'b1) begin
        cancelv[g_rise % 64] = 1'b1;
        newgen;
        st = SRVAL;
        launch(LQ, gen, SRVAL);
    end

    always @(d or ce or sr) begin
        if (ASYNC && sr === 1'b1) ;      // held in reset: nothing to resolve
        else if (t_ck > 0 && $time - t_ck < thd) begin
            nw = nsf(sr, ce, d, pre_rise);
            if (!(nw === st && (nw === 1'b0 || nw === 1'b1))) begin
                resolve($time - t_ck, nw, st, 1);
                if (delta > 0) begin
                    st = nw;
                    launch(LQ + trp, g_rise, nw);
                end
            end
        end
        t_in = $time;
        // the values before the latest change, for the setup-side "old"
        sr_last = sr_now; ce_last = ce_now; d_last = d_now;
        sr_now = sr; ce_now = ce; d_now = d;
    end
endmodule
`endif

// ---- SLICE_LATX ---------------------------------------- LDCE and LDPE --
// A slice storage element in LATCH mode (nextpnr: SLICE_FFX with X_ORIG_TYPE
// LDCE/LDPE).  Transparent while CK == GHIGH and CE (the gate enable) is 1;
// SR is ASYNCHRONOUS and wins: Q = SRVAL (0 for LDCE's CLR, 1 for LDPE's PRE).
// GHIGH comes from IS_CLK_INVERTED (gen.py) or the slice's CLKINV bit
// (fasm2net.py): a latch-mode element is open while its post-CLKINV clock is
// low.  nextpnr's SDF has only CK->Q for this bel; D->Q while open and SR->Q
// take the same number, an assumption, stated.
`ifndef GLS_FID
module SLICE_LATX (
    input  wire CK, D, CE, SR,
    output wire Q
);
    parameter [0:0] INIT  = 1'b0;
    parameter [0:0] SRVAL = 1'b0;
    parameter [0:0] GHIGH = 1'b1;
    parameter TCKQ = 100;
    reg q;
    initial q = INIT;
    always @* begin
        if (SR === 1'b1)                     q = SRVAL;
        else if (SR !== 1'b0)                q = 1'bx;
        else if (CK === GHIGH && CE === 1'b1) q = D;
        else if ((CK !== GHIGH && CK !== ~GHIGH) || CE === 1'bx)
                                             q = (q === D) ? q : 1'bx;
    end
    assign Q = q;
    specify
        (CK => Q) = TCKQ; (D => Q) = TCKQ; (SR => Q) = TCKQ; (CE => Q) = TCKQ;
    endspecify
endmodule

`else
// GLS_FID: each of CK/D/CE/SR reaches the storage node through its OWN arc as a
// TRANSPORT delay (every edge kept, so a D pulse narrower than the arc still
// passes while the latch is open, and an input edge never arrives early), and
// Q is the same latch function evaluated on the DELAYED pins.  nextpnr's SDF
// annotates only CK->Q, so D/CE/SR take TCKQ unless TDQ/TCEQ/TSRQ (>= 0) are
// given -- the same stated assumption as the default model.  The node is
// evaluated once per time step, 1 ps after the first delayed pin moves (the
// arcs are shortened by that 1 ps), so two pins whose copies land in the same
// step cannot leave a zero-width x in the state (x is sticky in a latch).
// No metastability on gate close: a D change at the closing edge resolves to
// whichever copy the step order gives (old D if the gate copy closes first).
module SLICE_LATX (
    input  wire CK, D, CE, SR,
    output wire Q
);
    parameter [0:0] INIT  = 1'b0;
    parameter [0:0] SRVAL = 1'b0;
    parameter [0:0] GHIGH = 1'b1;
    parameter TCKQ = 100;
    parameter integer TDQ = -1, TCEQ = -1, TSRQ = -1;   // GLS_FID only; <0 = TCKQ
    localparam integer AK = TCKQ, AD = (TDQ >= 0) ? TDQ : TCKQ,
                       AC = (TCEQ >= 0) ? TCEQ : TCKQ, AS = (TSRQ >= 0) ? TSRQ : TCKQ;
    localparam integer EK = (AK > 0) ? AK - 1 : 0, ED = (AD > 0) ? AD - 1 : 0,
                       EC = (AC > 0) ? AC - 1 : 0, ES = (AS > 0) ? AS - 1 : 0;
    reg ck = 1'bx, d = 1'bx, ce = 1'bx, sr = 1'bx;
    initial begin #0; ck <= #(EK) CK; d <= #(ED) D; ce <= #(EC) CE; sr <= #(ES) SR; end
    always @(CK) ck <= #(EK) CK;
    always @(D)  d  <= #(ED) D;
    always @(CE) ce <= #(EC) CE;
    always @(SR) sr <= #(ES) SR;
    reg q, armed = 1'b0;
    initial q = INIT;
    always @(ck or d or ce or sr) if (!armed) begin
        armed = 1'b1;
        #1;
        armed = 1'b0;
        if (sr === 1'b1)                     q = SRVAL;
        else if (sr !== 1'b0)                q = 1'bx;
        else if (ck === GHIGH && ce === 1'b1) q = d;
        else if ((ck !== GHIGH && ck !== ~GHIGH) || ce === 1'bx)
                                             q = (q === d) ? q : 1'bx;
    end
    assign Q = q;
endmodule
`endif

// ---- CARRY4 ------------------------------------------------------- 1 bel --
// Flat scalar bel ports (not UNISIM's buses).  The SDF annotates only the
// S*/CIN arcs; the DI* arcs it omits keep the nominal below.
`ifndef GLS_FID
module CARRY4 (
    input  wire CIN, CYINIT,
    input  wire DI0, DI1, DI2, DI3,
    input  wire S0, S1, S2, S3,
    output wire O0, O1, O2, O3,
    output wire CO0, CO1, CO2, CO3
);
    wire cin0 = CIN | CYINIT;
    assign CO0 = S0 ? cin0 : DI0;
    assign CO1 = S1 ? CO0  : DI1;
    assign CO2 = S2 ? CO1  : DI2;
    assign CO3 = S3 ? CO2  : DI3;
    assign O0  = S0 ^ cin0;
    assign O1  = S1 ^ CO0;
    assign O2  = S2 ^ CO1;
    assign O3  = S3 ^ CO2;

    parameter TCINCO0=271, TCINCO1=157, TCINCO2=228, TCINCO3=114;
    parameter TCINO0=222, TCINO1=334, TCINO2=239, TCINO3=313;
    parameter TCYINITCO0=271, TCYINITCO1=157, TCYINITCO2=228, TCYINITCO3=114;
    parameter TCYINITO0=222, TCYINITO1=334, TCYINITO2=239, TCYINITO3=313;
    parameter TDI0CO0=100, TDI0CO1=100, TDI0CO2=100, TDI0CO3=100;
    parameter TDI0O1=100, TDI0O2=100, TDI0O3=100, TDI1CO1=100;
    parameter TDI1CO2=100, TDI1CO3=100, TDI1O2=100, TDI1O3=100;
    parameter TDI2CO2=100, TDI2CO3=100, TDI2O3=100, TDI3CO3=100;
    parameter TS0CO0=340, TS0CO1=433, TS0CO2=514, TS0CO3=489;
    parameter TS0O0=223, TS0O1=400, TS0O2=520, TS0O3=584;
    parameter TS1CO1=469, TS1CO2=558, TS1CO3=513, TS1O1=205;
    parameter TS1O2=558, TS1O3=623, TS2CO2=296, TS2CO3=358;
    parameter TS2O2=228, TS2O3=330, TS3CO3=354, TS3O3=233;
    specify
        (CIN => CO0) = TCINCO0; (CIN => CO1) = TCINCO1; (CIN => CO2) = TCINCO2; (CIN => CO3) = TCINCO3;
        (CIN => O0) = TCINO0; (CIN => O1) = TCINO1; (CIN => O2) = TCINO2; (CIN => O3) = TCINO3;
        (CYINIT => CO0) = TCYINITCO0; (CYINIT => CO1) = TCYINITCO1; (CYINIT => CO2) = TCYINITCO2; (CYINIT => CO3) = TCYINITCO3;
        (CYINIT => O0) = TCYINITO0; (CYINIT => O1) = TCYINITO1; (CYINIT => O2) = TCYINITO2; (CYINIT => O3) = TCYINITO3;
        (DI0 => CO0) = TDI0CO0; (DI0 => CO1) = TDI0CO1; (DI0 => CO2) = TDI0CO2; (DI0 => CO3) = TDI0CO3;
        (DI0 => O1) = TDI0O1; (DI0 => O2) = TDI0O2; (DI0 => O3) = TDI0O3; (DI1 => CO1) = TDI1CO1;
        (DI1 => CO2) = TDI1CO2; (DI1 => CO3) = TDI1CO3; (DI1 => O2) = TDI1O2; (DI1 => O3) = TDI1O3;
        (DI2 => CO2) = TDI2CO2; (DI2 => CO3) = TDI2CO3; (DI2 => O3) = TDI2O3; (DI3 => CO3) = TDI3CO3;
        (S0 => CO0) = TS0CO0; (S0 => CO1) = TS0CO1; (S0 => CO2) = TS0CO2; (S0 => CO3) = TS0CO3;
        (S0 => O0) = TS0O0; (S0 => O1) = TS0O1; (S0 => O2) = TS0O2; (S0 => O3) = TS0O3;
        (S1 => CO1) = TS1CO1; (S1 => CO2) = TS1CO2; (S1 => CO3) = TS1CO3; (S1 => O1) = TS1O1;
        (S1 => O2) = TS1O2; (S1 => O3) = TS1O3; (S2 => CO2) = TS2CO2; (S2 => CO3) = TS2CO3;
        (S2 => O2) = TS2O2; (S2 => O3) = TS2O3; (S3 => CO3) = TS3CO3; (S3 => O3) = TS3O3;
    endspecify
endmodule

`else
// GLS_FID: per (input pin, output) TRANSPORT arcs, like FID_LUT6.  Each output
// has its own copy of every pin it depends on, delayed by THAT pin's arc to
// THAT output (minus the 1 ps FID_SAMPLE adds back), and the output is the
// carry/xor function above evaluated on its own delayed copies.  So a narrow
// pulse on S/DI/CIN passes, an edge following an earlier change is not early,
// and two pins changing together give the hazard their arrival order implies.
// Same parameter names as the default model (gen.py bakes T<pin><out>).
// Internal skew beyond the characterised arcs is not modelled.
module CARRY4 (
    input  wire CIN, CYINIT,
    input  wire DI0, DI1, DI2, DI3,
    input  wire S0, S1, S2, S3,
    output wire O0, O1, O2, O3,
    output wire CO0, CO1, CO2, CO3
);
    parameter TCINCO0=271, TCINCO1=157, TCINCO2=228, TCINCO3=114;
    parameter TCINO0=222, TCINO1=334, TCINO2=239, TCINO3=313;
    parameter TCYINITCO0=271, TCYINITCO1=157, TCYINITCO2=228, TCYINITCO3=114;
    parameter TCYINITO0=222, TCYINITO1=334, TCYINITO2=239, TCYINITO3=313;
    parameter TDI0CO0=100, TDI0CO1=100, TDI0CO2=100, TDI0CO3=100;
    parameter TDI0O1=100, TDI0O2=100, TDI0O3=100, TDI1CO1=100;
    parameter TDI1CO2=100, TDI1CO3=100, TDI1O2=100, TDI1O3=100;
    parameter TDI2CO2=100, TDI2CO3=100, TDI2O3=100, TDI3CO3=100;
    parameter TS0CO0=340, TS0CO1=433, TS0CO2=514, TS0CO3=489;
    parameter TS0O0=223, TS0O1=400, TS0O2=520, TS0O3=584;
    parameter TS1CO1=469, TS1CO2=558, TS1CO3=513, TS1O1=205;
    parameter TS1O2=558, TS1O3=623, TS2CO2=296, TS2CO3=358;
    parameter TS2O2=228, TS2O3=330, TS3CO3=354, TS3O3=233;
    localparam integer E_CIN_O0 = (TCINO0 > 0) ? TCINO0 - 1 : 0;
    localparam integer E_CYINIT_O0 = (TCYINITO0 > 0) ? TCYINITO0 - 1 : 0;
    localparam integer E_S0_O0 = (TS0O0 > 0) ? TS0O0 - 1 : 0;
    localparam integer E_CIN_O1 = (TCINO1 > 0) ? TCINO1 - 1 : 0;
    localparam integer E_CYINIT_O1 = (TCYINITO1 > 0) ? TCYINITO1 - 1 : 0;
    localparam integer E_S0_O1 = (TS0O1 > 0) ? TS0O1 - 1 : 0;
    localparam integer E_S1_O1 = (TS1O1 > 0) ? TS1O1 - 1 : 0;
    localparam integer E_DI0_O1 = (TDI0O1 > 0) ? TDI0O1 - 1 : 0;
    localparam integer E_CIN_O2 = (TCINO2 > 0) ? TCINO2 - 1 : 0;
    localparam integer E_CYINIT_O2 = (TCYINITO2 > 0) ? TCYINITO2 - 1 : 0;
    localparam integer E_S0_O2 = (TS0O2 > 0) ? TS0O2 - 1 : 0;
    localparam integer E_S1_O2 = (TS1O2 > 0) ? TS1O2 - 1 : 0;
    localparam integer E_S2_O2 = (TS2O2 > 0) ? TS2O2 - 1 : 0;
    localparam integer E_DI0_O2 = (TDI0O2 > 0) ? TDI0O2 - 1 : 0;
    localparam integer E_DI1_O2 = (TDI1O2 > 0) ? TDI1O2 - 1 : 0;
    localparam integer E_CIN_O3 = (TCINO3 > 0) ? TCINO3 - 1 : 0;
    localparam integer E_CYINIT_O3 = (TCYINITO3 > 0) ? TCYINITO3 - 1 : 0;
    localparam integer E_S0_O3 = (TS0O3 > 0) ? TS0O3 - 1 : 0;
    localparam integer E_S1_O3 = (TS1O3 > 0) ? TS1O3 - 1 : 0;
    localparam integer E_S2_O3 = (TS2O3 > 0) ? TS2O3 - 1 : 0;
    localparam integer E_S3_O3 = (TS3O3 > 0) ? TS3O3 - 1 : 0;
    localparam integer E_DI0_O3 = (TDI0O3 > 0) ? TDI0O3 - 1 : 0;
    localparam integer E_DI1_O3 = (TDI1O3 > 0) ? TDI1O3 - 1 : 0;
    localparam integer E_DI2_O3 = (TDI2O3 > 0) ? TDI2O3 - 1 : 0;
    localparam integer E_CIN_CO0 = (TCINCO0 > 0) ? TCINCO0 - 1 : 0;
    localparam integer E_CYINIT_CO0 = (TCYINITCO0 > 0) ? TCYINITCO0 - 1 : 0;
    localparam integer E_S0_CO0 = (TS0CO0 > 0) ? TS0CO0 - 1 : 0;
    localparam integer E_DI0_CO0 = (TDI0CO0 > 0) ? TDI0CO0 - 1 : 0;
    localparam integer E_CIN_CO1 = (TCINCO1 > 0) ? TCINCO1 - 1 : 0;
    localparam integer E_CYINIT_CO1 = (TCYINITCO1 > 0) ? TCYINITCO1 - 1 : 0;
    localparam integer E_S0_CO1 = (TS0CO1 > 0) ? TS0CO1 - 1 : 0;
    localparam integer E_S1_CO1 = (TS1CO1 > 0) ? TS1CO1 - 1 : 0;
    localparam integer E_DI0_CO1 = (TDI0CO1 > 0) ? TDI0CO1 - 1 : 0;
    localparam integer E_DI1_CO1 = (TDI1CO1 > 0) ? TDI1CO1 - 1 : 0;
    localparam integer E_CIN_CO2 = (TCINCO2 > 0) ? TCINCO2 - 1 : 0;
    localparam integer E_CYINIT_CO2 = (TCYINITCO2 > 0) ? TCYINITCO2 - 1 : 0;
    localparam integer E_S0_CO2 = (TS0CO2 > 0) ? TS0CO2 - 1 : 0;
    localparam integer E_S1_CO2 = (TS1CO2 > 0) ? TS1CO2 - 1 : 0;
    localparam integer E_S2_CO2 = (TS2CO2 > 0) ? TS2CO2 - 1 : 0;
    localparam integer E_DI0_CO2 = (TDI0CO2 > 0) ? TDI0CO2 - 1 : 0;
    localparam integer E_DI1_CO2 = (TDI1CO2 > 0) ? TDI1CO2 - 1 : 0;
    localparam integer E_DI2_CO2 = (TDI2CO2 > 0) ? TDI2CO2 - 1 : 0;
    localparam integer E_CIN_CO3 = (TCINCO3 > 0) ? TCINCO3 - 1 : 0;
    localparam integer E_CYINIT_CO3 = (TCYINITCO3 > 0) ? TCYINITCO3 - 1 : 0;
    localparam integer E_S0_CO3 = (TS0CO3 > 0) ? TS0CO3 - 1 : 0;
    localparam integer E_S1_CO3 = (TS1CO3 > 0) ? TS1CO3 - 1 : 0;
    localparam integer E_S2_CO3 = (TS2CO3 > 0) ? TS2CO3 - 1 : 0;
    localparam integer E_S3_CO3 = (TS3CO3 > 0) ? TS3CO3 - 1 : 0;
    localparam integer E_DI0_CO3 = (TDI0CO3 > 0) ? TDI0CO3 - 1 : 0;
    localparam integer E_DI1_CO3 = (TDI1CO3 > 0) ? TDI1CO3 - 1 : 0;
    localparam integer E_DI2_CO3 = (TDI2CO3 > 0) ? TDI2CO3 - 1 : 0;
    localparam integer E_DI3_CO3 = (TDI3CO3 > 0) ? TDI3CO3 - 1 : 0;
    reg cin_o0 = 1'bx, cyinit_o0 = 1'bx, s0_o0 = 1'bx;
    reg cin_o1 = 1'bx, cyinit_o1 = 1'bx, s0_o1 = 1'bx, s1_o1 = 1'bx, di0_o1 = 1'bx;
    reg cin_o2 = 1'bx, cyinit_o2 = 1'bx, s0_o2 = 1'bx, s1_o2 = 1'bx, s2_o2 = 1'bx, di0_o2 = 1'bx, di1_o2 = 1'bx;
    reg cin_o3 = 1'bx, cyinit_o3 = 1'bx, s0_o3 = 1'bx, s1_o3 = 1'bx, s2_o3 = 1'bx, s3_o3 = 1'bx, di0_o3 = 1'bx, di1_o3 = 1'bx, di2_o3 = 1'bx;
    reg cin_co0 = 1'bx, cyinit_co0 = 1'bx, s0_co0 = 1'bx, di0_co0 = 1'bx;
    reg cin_co1 = 1'bx, cyinit_co1 = 1'bx, s0_co1 = 1'bx, s1_co1 = 1'bx, di0_co1 = 1'bx, di1_co1 = 1'bx;
    reg cin_co2 = 1'bx, cyinit_co2 = 1'bx, s0_co2 = 1'bx, s1_co2 = 1'bx, s2_co2 = 1'bx, di0_co2 = 1'bx, di1_co2 = 1'bx, di2_co2 = 1'bx;
    reg cin_co3 = 1'bx, cyinit_co3 = 1'bx, s0_co3 = 1'bx, s1_co3 = 1'bx, s2_co3 = 1'bx, s3_co3 = 1'bx, di0_co3 = 1'bx, di1_co3 = 1'bx, di2_co3 = 1'bx, di3_co3 = 1'bx;
    initial begin
        #0;
        cin_o0 <= #(E_CIN_O0) CIN;
        cyinit_o0 <= #(E_CYINIT_O0) CYINIT;
        s0_o0 <= #(E_S0_O0) S0;
        cin_o1 <= #(E_CIN_O1) CIN;
        cyinit_o1 <= #(E_CYINIT_O1) CYINIT;
        s0_o1 <= #(E_S0_O1) S0;
        s1_o1 <= #(E_S1_O1) S1;
        di0_o1 <= #(E_DI0_O1) DI0;
        cin_o2 <= #(E_CIN_O2) CIN;
        cyinit_o2 <= #(E_CYINIT_O2) CYINIT;
        s0_o2 <= #(E_S0_O2) S0;
        s1_o2 <= #(E_S1_O2) S1;
        s2_o2 <= #(E_S2_O2) S2;
        di0_o2 <= #(E_DI0_O2) DI0;
        di1_o2 <= #(E_DI1_O2) DI1;
        cin_o3 <= #(E_CIN_O3) CIN;
        cyinit_o3 <= #(E_CYINIT_O3) CYINIT;
        s0_o3 <= #(E_S0_O3) S0;
        s1_o3 <= #(E_S1_O3) S1;
        s2_o3 <= #(E_S2_O3) S2;
        s3_o3 <= #(E_S3_O3) S3;
        di0_o3 <= #(E_DI0_O3) DI0;
        di1_o3 <= #(E_DI1_O3) DI1;
        di2_o3 <= #(E_DI2_O3) DI2;
        cin_co0 <= #(E_CIN_CO0) CIN;
        cyinit_co0 <= #(E_CYINIT_CO0) CYINIT;
        s0_co0 <= #(E_S0_CO0) S0;
        di0_co0 <= #(E_DI0_CO0) DI0;
        cin_co1 <= #(E_CIN_CO1) CIN;
        cyinit_co1 <= #(E_CYINIT_CO1) CYINIT;
        s0_co1 <= #(E_S0_CO1) S0;
        s1_co1 <= #(E_S1_CO1) S1;
        di0_co1 <= #(E_DI0_CO1) DI0;
        di1_co1 <= #(E_DI1_CO1) DI1;
        cin_co2 <= #(E_CIN_CO2) CIN;
        cyinit_co2 <= #(E_CYINIT_CO2) CYINIT;
        s0_co2 <= #(E_S0_CO2) S0;
        s1_co2 <= #(E_S1_CO2) S1;
        s2_co2 <= #(E_S2_CO2) S2;
        di0_co2 <= #(E_DI0_CO2) DI0;
        di1_co2 <= #(E_DI1_CO2) DI1;
        di2_co2 <= #(E_DI2_CO2) DI2;
        cin_co3 <= #(E_CIN_CO3) CIN;
        cyinit_co3 <= #(E_CYINIT_CO3) CYINIT;
        s0_co3 <= #(E_S0_CO3) S0;
        s1_co3 <= #(E_S1_CO3) S1;
        s2_co3 <= #(E_S2_CO3) S2;
        s3_co3 <= #(E_S3_CO3) S3;
        di0_co3 <= #(E_DI0_CO3) DI0;
        di1_co3 <= #(E_DI1_CO3) DI1;
        di2_co3 <= #(E_DI2_CO3) DI2;
        di3_co3 <= #(E_DI3_CO3) DI3;
    end
    always @(CIN) begin
        cin_o0 <= #(E_CIN_O0) CIN;
        cin_o1 <= #(E_CIN_O1) CIN;
        cin_o2 <= #(E_CIN_O2) CIN;
        cin_o3 <= #(E_CIN_O3) CIN;
        cin_co0 <= #(E_CIN_CO0) CIN;
        cin_co1 <= #(E_CIN_CO1) CIN;
        cin_co2 <= #(E_CIN_CO2) CIN;
        cin_co3 <= #(E_CIN_CO3) CIN;
    end
    always @(CYINIT) begin
        cyinit_o0 <= #(E_CYINIT_O0) CYINIT;
        cyinit_o1 <= #(E_CYINIT_O1) CYINIT;
        cyinit_o2 <= #(E_CYINIT_O2) CYINIT;
        cyinit_o3 <= #(E_CYINIT_O3) CYINIT;
        cyinit_co0 <= #(E_CYINIT_CO0) CYINIT;
        cyinit_co1 <= #(E_CYINIT_CO1) CYINIT;
        cyinit_co2 <= #(E_CYINIT_CO2) CYINIT;
        cyinit_co3 <= #(E_CYINIT_CO3) CYINIT;
    end
    always @(DI0) begin
        di0_o1 <= #(E_DI0_O1) DI0;
        di0_o2 <= #(E_DI0_O2) DI0;
        di0_o3 <= #(E_DI0_O3) DI0;
        di0_co0 <= #(E_DI0_CO0) DI0;
        di0_co1 <= #(E_DI0_CO1) DI0;
        di0_co2 <= #(E_DI0_CO2) DI0;
        di0_co3 <= #(E_DI0_CO3) DI0;
    end
    always @(DI1) begin
        di1_o2 <= #(E_DI1_O2) DI1;
        di1_o3 <= #(E_DI1_O3) DI1;
        di1_co1 <= #(E_DI1_CO1) DI1;
        di1_co2 <= #(E_DI1_CO2) DI1;
        di1_co3 <= #(E_DI1_CO3) DI1;
    end
    always @(DI2) begin
        di2_o3 <= #(E_DI2_O3) DI2;
        di2_co2 <= #(E_DI2_CO2) DI2;
        di2_co3 <= #(E_DI2_CO3) DI2;
    end
    always @(DI3) begin
        di3_co3 <= #(E_DI3_CO3) DI3;
    end
    always @(S0) begin
        s0_o0 <= #(E_S0_O0) S0;
        s0_o1 <= #(E_S0_O1) S0;
        s0_o2 <= #(E_S0_O2) S0;
        s0_o3 <= #(E_S0_O3) S0;
        s0_co0 <= #(E_S0_CO0) S0;
        s0_co1 <= #(E_S0_CO1) S0;
        s0_co2 <= #(E_S0_CO2) S0;
        s0_co3 <= #(E_S0_CO3) S0;
    end
    always @(S1) begin
        s1_o1 <= #(E_S1_O1) S1;
        s1_o2 <= #(E_S1_O2) S1;
        s1_o3 <= #(E_S1_O3) S1;
        s1_co1 <= #(E_S1_CO1) S1;
        s1_co2 <= #(E_S1_CO2) S1;
        s1_co3 <= #(E_S1_CO3) S1;
    end
    always @(S2) begin
        s2_o2 <= #(E_S2_O2) S2;
        s2_o3 <= #(E_S2_O3) S2;
        s2_co2 <= #(E_S2_CO2) S2;
        s2_co3 <= #(E_S2_CO3) S2;
    end
    always @(S3) begin
        s3_o3 <= #(E_S3_O3) S3;
        s3_co3 <= #(E_S3_CO3) S3;
    end
    wire f_o0 = s0_o0 ^ (cin_o0 | cyinit_o0);
    wire f_o1 = s1_o1 ^ (s0_o1 ? (cin_o1 | cyinit_o1) : di0_o1);
    wire f_o2 = s2_o2 ^ (s1_o2 ? (s0_o2 ? (cin_o2 | cyinit_o2) : di0_o2) : di1_o2);
    wire f_o3 = s3_o3 ^ (s2_o3 ? (s1_o3 ? (s0_o3 ? (cin_o3 | cyinit_o3) : di0_o3) : di1_o3) : di2_o3);
    wire f_co0 = (s0_co0 ? (cin_co0 | cyinit_co0) : di0_co0);
    wire f_co1 = (s1_co1 ? (s0_co1 ? (cin_co1 | cyinit_co1) : di0_co1) : di1_co1);
    wire f_co2 = (s2_co2 ? (s1_co2 ? (s0_co2 ? (cin_co2 | cyinit_co2) : di0_co2) : di1_co2) : di2_co2);
    wire f_co3 = (s3_co3 ? (s2_co3 ? (s1_co3 ? (s0_co3 ? (cin_co3 | cyinit_co3) : di0_co3) : di1_co3) : di2_co3) : di3_co3);
    FID_SAMPLE s_o0 (.f(f_o0), .o(O0));
    FID_SAMPLE s_o1 (.f(f_o1), .o(O1));
    FID_SAMPLE s_o2 (.f(f_o2), .o(O2));
    FID_SAMPLE s_o3 (.f(f_o3), .o(O3));
    FID_SAMPLE s_co0 (.f(f_co0), .o(CO0));
    FID_SAMPLE s_co1 (.f(f_co1), .o(CO1));
    FID_SAMPLE s_co2 (.f(f_co2), .o(CO2));
    FID_SAMPLE s_co3 (.f(f_co3), .o(CO3));
endmodule
`endif

// ---- DSP48E1_DSP48E1 ----------------------------------------- DSP48E1 --
// ONE configuration, the one this flow emits for a combinational multiply
// (yosys's 32x32 -> three cascaded DSPs, every pipeline register off):
// INMODE=0, ALUMODE=0, CARRYINSEL=0, CARRYIN=0, OPMODE[3:0]=0101 (X=Y=M),
// and OPMODE[6:4] (Z) one of 000 (head), 101 (PCIN>>>17, middle), 001 (PCIN,
// tail).  gen.py decodes the routed cell's control pins -- connected
// constant nets, DSP_VCC_PINS/DSP_GND_PINS tile constants, each XOR its
// IS_*_INVERTED parameter -- and REFUSES any cell outside this set (any *REG
// on, another OPMODE/ALUMODE/INMODE, a dynamic control pin, a connected
// output other than P/PCOUT/ACOUT), so nothing here is modelled by guess.
// The control pins are ports only so that their SDF arcs have a module path
// to land on; the function reads ZMUX/ACASC, which gen.py set from them.
//
//   A_USED = ACASC ? ACIN : A          (A_INPUT CASCADE / DIRECT, ACASCREG=0)
//   M      = signed(A_USED[24:0]) * signed(B[17:0])    43 bits, sign-extended
//   Z      = 0 | PCIN | PCIN>>>17      (ZMUX 0 / 1 / 5)
//   P = PCOUT = Z + M ;  ACOUT = A_USED
//
// Beyond that one configuration (cells/gls/dsp_model.py decides, and is the
// place the semantics and assumptions are written down): other COMBINATIONAL
// configurations, still every register off, set by XMUX/YMUX (OPMODE[3:0]),
// ZMUX (OPMODE[6:4]; 3 = C), ALUMODE, AGATE (INMODE[1]: multiplier A operand
// gated to zero) and CIN (CARRYIN with CARRYINSEL=000).  MUNK=1 (a logic
// ALUMODE reading a gated multiplier) drives every output bit x.  M is carried whole on
// X (Y contributes 0 when it selects M): exact for the arithmetic modes, and
// dsp_model.py refuses a logic mode that reads a nonzero M.  ZMUX 2/4/6 (P
// fed back, PREG=0) reach here as 0, only when the output provably does not
// depend on Z.  The ALU is the carry-save structure of UG479's ALUMODE tables:
//   Z' = ALUMODE[0] ? ~Z : Z ;  s = X^Y^Z' ;  c = maj(X,Y,Z')
//   r  = (ALUMODE[3] ? c : s) + ((ALUMODE[2] ? 0 : c) << 1) + CIN
//   P  = ALUMODE[1] ? ~r : r
// With the defaults (XMUX=YMUX=1, ALUMODE=0, AGATE=0, CIN=0) the original
// expression above is used verbatim (generate), so every route that was
// already accepted simulates exactly as before.
//
// The SDF gives every input bit an arc to every output bit and, on this
// chipdb, one value per (input group, output group) pair, so timing is one
// parameter per group pair (T<in>_<out>) on a full-connection path: the
// annotated build gets each per-bit IOPATH from the SDF (iverilog matches
// them pair by pair), the baked build the same numbers as parameters.
// `GLS_DSP_FAULT=<k>` flips P[k] and PCOUT[k]: the negative control.
//
// REGISTERED configurations (S7; dsp_model.py reg_config() decides and
// documents the UG479 semantics): AREG/ACASCREG, BREG/BCASCREG, CREG, MREG,
// PREG as parameters, clocked by CLK (CLKINV = IS_CLK_INVERTED), with
// CEA1/CEA2/CEB1/CEB2/CEC/CEM/CEP and synchronous RSTA/RSTB/RSTC/RSTM/RSTP
// (reset over enable; every register powers up 0).  ASEL1/BSEL1 are
// INMODE[0]/[4]: the multiplier reads A1/B1 instead of A2/B2.  gen.py
// connects CLK/CE/RST only on a registered cell; with every register
// parameter 0 (the default) the g_comb branch below is the combinational
// model above, unchanged, and those ports are never connected.  Timing of
// the registered outputs: one CLK->group parameter (TCLK_<out>), a NOMINAL
// 1000 ps unless the SDF carries the arc -- nextpnr writes no arc at all for
// a registered DSP48E1 -- and no setup/hold check on the register inputs.
//
// PRE-ADDER AND B CASCADE (S8; dsp_model.py has the semantics and what is
// refused), combinational cells only: DPORT=1 is USE_DPORT=TRUE with
// INMODE=00100, the multiplier's A operand is AD = D[24:0] + A[24:0] (A gated
// by AGATE as before; 25 bits, wraps); BCASC=1 is B_INPUT=CASCADE, the B
// operand is BCIN; BCOUT is the B operand the cell selected (BREG=0).  gen.py
// connects D/BCIN/BCOUT only on a cell whose routed JSON connects them, so
// every other instance's text is what it always was, and with DPORT=BCASC=0
// the function is the one above.  `GLS_DSP_PREADD_FAULT=1` makes the
// pre-adder subtract (D - A), `=2` drops D (AD = A): the negative control.
module DSP48E1_DSP48E1 (
    input  wire A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19, A20, A21, A22, A23, A24, A25, A26, A27, A28, A29,
    input  wire ACIN0, ACIN1, ACIN2, ACIN3, ACIN4, ACIN5, ACIN6, ACIN7, ACIN8, ACIN9, ACIN10, ACIN11, ACIN12, ACIN13, ACIN14, ACIN15, ACIN16, ACIN17, ACIN18, ACIN19, ACIN20, ACIN21, ACIN22, ACIN23, ACIN24, ACIN25, ACIN26, ACIN27, ACIN28, ACIN29,
    input  wire B0, B1, B2, B3, B4, B5, B6, B7, B8, B9, B10, B11, B12, B13, B14, B15, B16, B17,
    input  wire C0, C1, C2, C3, C4, C5, C6, C7, C8, C9, C10, C11, C12, C13, C14, C15, C16, C17, C18, C19, C20, C21, C22, C23, C24, C25, C26, C27, C28, C29, C30, C31, C32, C33, C34, C35, C36, C37, C38, C39, C40, C41, C42, C43, C44, C45, C46, C47,
    input  wire PCIN0, PCIN1, PCIN2, PCIN3, PCIN4, PCIN5, PCIN6, PCIN7, PCIN8, PCIN9, PCIN10, PCIN11, PCIN12, PCIN13, PCIN14, PCIN15, PCIN16, PCIN17, PCIN18, PCIN19, PCIN20, PCIN21, PCIN22, PCIN23, PCIN24, PCIN25, PCIN26, PCIN27, PCIN28, PCIN29, PCIN30, PCIN31, PCIN32, PCIN33, PCIN34, PCIN35, PCIN36, PCIN37, PCIN38, PCIN39, PCIN40, PCIN41, PCIN42, PCIN43, PCIN44, PCIN45, PCIN46, PCIN47,
    input  wire OPMODE0, OPMODE1, OPMODE2, OPMODE3, OPMODE4, OPMODE5, OPMODE6,
    input  wire ALUMODE0, ALUMODE1, ALUMODE2, ALUMODE3,
    input  wire CARRYINSEL0, CARRYINSEL1, CARRYINSEL2,
    input  wire CARRYIN,
    input  wire CLK, CEA1, CEA2, CEB1, CEB2, CEC, CEM, CEP, RSTA, RSTB, RSTC, RSTM, RSTP,
    input  wire D0, D1, D2, D3, D4, D5, D6, D7, D8, D9, D10, D11, D12, D13, D14, D15, D16, D17, D18, D19, D20, D21, D22, D23, D24,
    input  wire BCIN0, BCIN1, BCIN2, BCIN3, BCIN4, BCIN5, BCIN6, BCIN7, BCIN8, BCIN9, BCIN10, BCIN11, BCIN12, BCIN13, BCIN14, BCIN15, BCIN16, BCIN17,
    output wire BCOUT0, BCOUT1, BCOUT2, BCOUT3, BCOUT4, BCOUT5, BCOUT6, BCOUT7, BCOUT8, BCOUT9, BCOUT10, BCOUT11, BCOUT12, BCOUT13, BCOUT14, BCOUT15, BCOUT16, BCOUT17,
    output wire P0, P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22, P23, P24, P25, P26, P27, P28, P29, P30, P31, P32, P33, P34, P35, P36, P37, P38, P39, P40, P41, P42, P43, P44, P45, P46, P47,
    output wire PCOUT0, PCOUT1, PCOUT2, PCOUT3, PCOUT4, PCOUT5, PCOUT6, PCOUT7, PCOUT8, PCOUT9, PCOUT10, PCOUT11, PCOUT12, PCOUT13, PCOUT14, PCOUT15, PCOUT16, PCOUT17, PCOUT18, PCOUT19, PCOUT20, PCOUT21, PCOUT22, PCOUT23, PCOUT24, PCOUT25, PCOUT26, PCOUT27, PCOUT28, PCOUT29, PCOUT30, PCOUT31, PCOUT32, PCOUT33, PCOUT34, PCOUT35, PCOUT36, PCOUT37, PCOUT38, PCOUT39, PCOUT40, PCOUT41, PCOUT42, PCOUT43, PCOUT44, PCOUT45, PCOUT46, PCOUT47,
    output wire ACOUT0, ACOUT1, ACOUT2, ACOUT3, ACOUT4, ACOUT5, ACOUT6, ACOUT7, ACOUT8, ACOUT9, ACOUT10, ACOUT11, ACOUT12, ACOUT13, ACOUT14, ACOUT15, ACOUT16, ACOUT17, ACOUT18, ACOUT19, ACOUT20, ACOUT21, ACOUT22, ACOUT23, ACOUT24, ACOUT25, ACOUT26, ACOUT27, ACOUT28, ACOUT29
);
    parameter integer ZMUX = 0;
    parameter integer ACASC = 0;
    parameter integer XMUX = 1, YMUX = 1, ALUMODE = 0, AGATE = 0, CIN = 0, MUNK = 0;
    parameter integer AREG = 0, ACASCREG = 0, BREG = 0, BCASCREG = 0, CREG = 0, MREG = 0, PREG = 0;
    parameter integer ASEL1 = 0, BSEL1 = 0, CLKINV = 0;
    parameter TCLK_P = 1000, TCLK_PCOUT = 1000, TCLK_ACOUT = 1000;
    parameter TA_P=1000, TA_PCOUT=1000, TA_ACOUT=1000, TACIN_P=1000, TACIN_PCOUT=1000, TACIN_ACOUT=1000, TB_P=1000, TB_PCOUT=1000, TB_ACOUT=1000, TC_P=1000, TC_PCOUT=1000, TC_ACOUT=1000, TPCIN_P=1000, TPCIN_PCOUT=1000, TPCIN_ACOUT=1000, TOPMODE_P=1000, TOPMODE_PCOUT=1000, TOPMODE_ACOUT=1000, TALUMODE_P=1000, TALUMODE_PCOUT=1000, TALUMODE_ACOUT=1000, TCARRYINSEL_P=1000, TCARRYINSEL_PCOUT=1000, TCARRYINSEL_ACOUT=1000, TCARRYIN_P=1000, TCARRYIN_PCOUT=1000, TCARRYIN_ACOUT=1000;
    // S8: the pre-adder (DPORT) and the B cascade (BCASC), and the arcs of D, BCIN and BCOUT
    parameter integer DPORT = 0, BCASC = 0;
    parameter TD_P=1000, TD_PCOUT=1000, TD_ACOUT=1000, TD_BCOUT=1000, TBCIN_P=1000, TBCIN_PCOUT=1000, TBCIN_ACOUT=1000, TBCIN_BCOUT=1000, TA_BCOUT=1000, TACIN_BCOUT=1000, TB_BCOUT=1000, TC_BCOUT=1000, TPCIN_BCOUT=1000, TOPMODE_BCOUT=1000, TALUMODE_BCOUT=1000, TCARRYINSEL_BCOUT=1000, TCARRYIN_BCOUT=1000, TCLK_BCOUT=1000;
    wire [29:0] a_in = {A29, A28, A27, A26, A25, A24, A23, A22, A21, A20, A19, A18, A17, A16, A15, A14, A13, A12, A11, A10, A9, A8, A7, A6, A5, A4, A3, A2, A1, A0};
    wire [29:0] acin = {ACIN29, ACIN28, ACIN27, ACIN26, ACIN25, ACIN24, ACIN23, ACIN22, ACIN21, ACIN20, ACIN19, ACIN18, ACIN17, ACIN16, ACIN15, ACIN14, ACIN13, ACIN12, ACIN11, ACIN10, ACIN9, ACIN8, ACIN7, ACIN6, ACIN5, ACIN4, ACIN3, ACIN2, ACIN1, ACIN0};
    wire [17:0] b_in = {B17, B16, B15, B14, B13, B12, B11, B10, B9, B8, B7, B6, B5, B4, B3, B2, B1, B0};
    wire [47:0] pcin = {PCIN47, PCIN46, PCIN45, PCIN44, PCIN43, PCIN42, PCIN41, PCIN40, PCIN39, PCIN38, PCIN37, PCIN36, PCIN35, PCIN34, PCIN33, PCIN32, PCIN31, PCIN30, PCIN29, PCIN28, PCIN27, PCIN26, PCIN25, PCIN24, PCIN23, PCIN22, PCIN21, PCIN20, PCIN19, PCIN18, PCIN17, PCIN16, PCIN15, PCIN14, PCIN13, PCIN12, PCIN11, PCIN10, PCIN9, PCIN8, PCIN7, PCIN6, PCIN5, PCIN4, PCIN3, PCIN2, PCIN1, PCIN0};
    wire [47:0] c_in = {C47, C46, C45, C44, C43, C42, C41, C40, C39, C38, C37, C36, C35, C34, C33, C32, C31, C30, C29, C28, C27, C26, C25, C24, C23, C22, C21, C20, C19, C18, C17, C16, C15, C14, C13, C12, C11, C10, C9, C8, C7, C6, C5, C4, C3, C2, C1, C0};
    wire [24:0] d_in = {D24, D23, D22, D21, D20, D19, D18, D17, D16, D15, D14, D13, D12, D11, D10, D9, D8, D7, D6, D5, D4, D3, D2, D1, D0};
    wire [17:0] bcin = {BCIN17, BCIN16, BCIN15, BCIN14, BCIN13, BCIN12, BCIN11, BCIN10, BCIN9, BCIN8, BCIN7, BCIN6, BCIN5, BCIN4, BCIN3, BCIN2, BCIN1, BCIN0};
    wire [29:0] a_used = ACASC ? acin : a_in;
    // S8: the multiplier's operands.  DPORT=0 / BCASC=0 (every cell before
    // S8): ma = the gated A[24:0], mb = B, exactly as before.
    wire signed [24:0] ma;
    wire [17:0] b_used;
    generate
      if (DPORT) begin : g_dport
        // USE_DPORT=TRUE, INMODE=00100: AD = D + A2 (25 bits, wraps)
        wire [24:0] a_pre = AGATE ? 25'd0 : a_used[24:0];
`ifdef GLS_DSP_PREADD_FAULT
        // negative control only: 1 = the pre-adder subtracts, 2 = D dropped
        assign ma = (`GLS_DSP_PREADD_FAULT == 2) ? a_pre : d_in - a_pre;
`else
        assign ma = d_in + a_pre;
`endif
      end else begin : g_adirect
        assign ma = AGATE ? 25'sd0 : a_used[24:0];
      end
      if (BCASC) begin : g_bcasc
        assign b_used = bcin;          // B_INPUT=CASCADE
      end else begin : g_bdirect
        assign b_used = b_in;
      end
    endgenerate
    wire signed [17:0] mb = b_used;
    wire signed [42:0] m  = ma * mb;
    wire [47:0] z = (ZMUX == 1) ? pcin
                  : (ZMUX == 3) ? c_in
                  : (ZMUX == 5) ? {{17{pcin[47]}}, pcin[47:17]}
                  : 48'd0;
    wire [47:0] p_fn;
    wire [29:0] acout_fn;
    wire [17:0] bcout_fn;
    generate
      if (AREG == 0 && BREG == 0 && CREG == 0 && MREG == 0 && PREG == 0) begin : g_comb
        assign acout_fn = a_used;
        assign bcout_fn = b_used;      // S8: BREG=0, BCOUT = the selected B
        if (XMUX == 1 && YMUX == 1 && ALUMODE == 0 && AGATE == 0 && CIN == 0 && MUNK == 0) begin : g_mult
            assign p_fn = z + {{5{m[42]}}, m};
        end else if (MUNK) begin : g_unknown
            // logic mode on a gated multiplier's partial products: not
            // determined by UG479 (dsp_model.py), so every bit is unknown
            assign p_fn = {48{1'bx}};
        end else begin : g_alu
            wire [47:0] x = (XMUX == 1) ? {{5{m[42]}}, m}
                          : (XMUX == 3) ? {a_used, b_in}
                          : 48'd0;
            wire [47:0] y = (YMUX == 2) ? {48{1'b1}}
                          : (YMUX == 3) ? c_in
                          : 48'd0;
            wire [47:0] zi = ALUMODE[0] ? ~z : z;
            wire [47:0] s  = x ^ y ^ zi;
            wire [47:0] cy = (x & y) | (x & zi) | (y & zi);
            wire [47:0] r  = (ALUMODE[3] ? cy : s) + {(ALUMODE[2] ? 47'd0 : cy[46:0]), 1'b0} + (CIN ? 48'd1 : 48'd0);
            assign p_fn = ALUMODE[1] ? ~r : r;
        end
      end else begin : g_reg
        // ---- the registered pipeline (dsp_model.py: UG479 semantics) ----
        wire clk_i = CLKINV ? ~CLK : CLK;
        reg [29:0] a1r = 30'd0, a2r = 30'd0;
        reg [17:0] b1r = 18'd0, b2r = 18'd0;
        reg [47:0] cr = 48'd0, pr = 48'd0;
        reg [42:0] mr = 43'd0;
        wire [29:0] a1 = (AREG == 0) ? a_used : a1r;
        wire [29:0] a2 = (AREG == 0) ? a_used : a2r;
        // S9: the B registers load the selected operand (b_used: B, or BCIN with BCASC), yosys B_muxed
        wire [17:0] b1 = (BREG == 0) ? b_used : b1r;
        wire [17:0] b2 = (BREG == 0) ? b_used : b2r;
        wire [29:0] amux = ASEL1 ? a1 : a2;
        wire signed [24:0] rma = AGATE ? 25'sd0 : amux[24:0];
        wire signed [17:0] rmb = BSEL1 ? b1 : b2;
        wire signed [42:0] rm = rma * rmb;
        wire [42:0] mv = MREG ? mr : rm;
        wire [47:0] cv = CREG ? cr : c_in;
        wire [47:0] zr = (ZMUX == 1) ? pcin
                       : (ZMUX == 2) ? pr
                       : (ZMUX == 3) ? cv
                       : (ZMUX == 5) ? {{17{pcin[47]}}, pcin[47:17]}
                       : (ZMUX == 6) ? {{17{pr[47]}}, pr[47:17]}
                       : 48'd0;
        wire [47:0] x = (XMUX == 1) ? {{5{mv[42]}}, mv}
                      : (XMUX == 2) ? pr
                      : (XMUX == 3) ? {a2, b2}
                      : 48'd0;
        wire [47:0] y = (YMUX == 2) ? {48{1'b1}}
                      : (YMUX == 3) ? cv
                      : 48'd0;
        wire [47:0] zi = ALUMODE[0] ? ~zr : zr;
        wire [47:0] s  = x ^ y ^ zi;
        wire [47:0] cy = (x & y) | (x & zi) | (y & zi);
        wire [47:0] r  = (ALUMODE[3] ? cy : s) + {(ALUMODE[2] ? 47'd0 : cy[46:0]), 1'b0} + (CIN ? 48'd1 : 48'd0);
        wire [47:0] alu = MUNK ? {48{1'bx}} : (ALUMODE[1] ? ~r : r);
        // a rising edge is a clean 0 -> 1: a clock leaving x/z at the start of
        // simulation is not an edge (silicon leaves configuration with every
        // register 0 and no edge), or a PREG feedback would hold x forever
        reg clk_q;                       // x until the clock has had a value
        always @(clk_i) clk_q <= clk_i;
        always @(posedge clk_i) if (clk_q === 1'b0 && clk_i === 1'b1) begin
            if (AREG != 0) begin
                if (RSTA) begin a1r <= 30'd0; a2r <= 30'd0; end
                else begin
                    if (CEA1) a1r <= a_used;
                    if (CEA2) a2r <= (AREG == 2) ? a1r : a_used;
                end
            end
            if (BREG != 0) begin
                if (RSTB) begin b1r <= 18'd0; b2r <= 18'd0; end
                else begin
                    if (CEB1) b1r <= b_used;
                    if (CEB2) b2r <= (BREG == 2) ? b1r : b_used;
                end
            end
            if (CREG != 0) begin if (RSTC) cr <= 48'd0; else if (CEC) cr <= c_in; end
            if (MREG != 0) begin if (RSTM) mr <= 43'd0; else if (CEM) mr <= rm; end
            if (PREG != 0) begin if (RSTP) pr <= 48'd0; else if (CEP) pr <= alu; end
        end
        assign p_fn = PREG ? pr : alu;
        assign acout_fn = (AREG == 2 && ACASCREG == 1) ? a1r : a2;
        // S9: BCOUT = B2, or B1 when BREG=2 with BCASCREG=1 (yosys cells_sim.v DSP48E1; dsp_model.py S9)
`ifdef GLS_DSP_BCOUT_FAULT
        // negative control only: 1 = BCOUT zero, 2 = BCOUT one register stage short (the selected operand itself)
        assign bcout_fn = (`GLS_DSP_BCOUT_FAULT == 1) ? 18'd0 : b_used;
`else
        assign bcout_fn = (BREG == 2 && BCASCREG == 1) ? b1r : b2;
`endif
      end
    endgenerate
`ifdef GLS_DSP_FAULT
    wire [47:0] p = p_fn ^ (48'd1 << `GLS_DSP_FAULT);
`else
    wire [47:0] p = p_fn;
`endif
    assign {P47, P46, P45, P44, P43, P42, P41, P40, P39, P38, P37, P36, P35, P34, P33, P32, P31, P30, P29, P28, P27, P26, P25, P24, P23, P22, P21, P20, P19, P18, P17, P16, P15, P14, P13, P12, P11, P10, P9, P8, P7, P6, P5, P4, P3, P2, P1, P0} = p;
    assign {PCOUT47, PCOUT46, PCOUT45, PCOUT44, PCOUT43, PCOUT42, PCOUT41, PCOUT40, PCOUT39, PCOUT38, PCOUT37, PCOUT36, PCOUT35, PCOUT34, PCOUT33, PCOUT32, PCOUT31, PCOUT30, PCOUT29, PCOUT28, PCOUT27, PCOUT26, PCOUT25, PCOUT24, PCOUT23, PCOUT22, PCOUT21, PCOUT20, PCOUT19, PCOUT18, PCOUT17, PCOUT16, PCOUT15, PCOUT14, PCOUT13, PCOUT12, PCOUT11, PCOUT10, PCOUT9, PCOUT8, PCOUT7, PCOUT6, PCOUT5, PCOUT4, PCOUT3, PCOUT2, PCOUT1, PCOUT0} = p;
    assign {ACOUT29, ACOUT28, ACOUT27, ACOUT26, ACOUT25, ACOUT24, ACOUT23, ACOUT22, ACOUT21, ACOUT20, ACOUT19, ACOUT18, ACOUT17, ACOUT16, ACOUT15, ACOUT14, ACOUT13, ACOUT12, ACOUT11, ACOUT10, ACOUT9, ACOUT8, ACOUT7, ACOUT6, ACOUT5, ACOUT4, ACOUT3, ACOUT2, ACOUT1, ACOUT0} = acout_fn;
    assign {BCOUT17, BCOUT16, BCOUT15, BCOUT14, BCOUT13, BCOUT12, BCOUT11, BCOUT10, BCOUT9, BCOUT8, BCOUT7, BCOUT6, BCOUT5, BCOUT4, BCOUT3, BCOUT2, BCOUT1, BCOUT0} = bcout_fn;
    specify
        (A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19, A20, A21, A22, A23, A24, A25, A26, A27, A28, A29 *> P0, P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22, P23, P24, P25, P26, P27, P28, P29, P30, P31, P32, P33, P34, P35, P36, P37, P38, P39, P40, P41, P42, P43, P44, P45, P46, P47) = TA_P;
        (A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19, A20, A21, A22, A23, A24, A25, A26, A27, A28, A29 *> PCOUT0, PCOUT1, PCOUT2, PCOUT3, PCOUT4, PCOUT5, PCOUT6, PCOUT7, PCOUT8, PCOUT9, PCOUT10, PCOUT11, PCOUT12, PCOUT13, PCOUT14, PCOUT15, PCOUT16, PCOUT17, PCOUT18, PCOUT19, PCOUT20, PCOUT21, PCOUT22, PCOUT23, PCOUT24, PCOUT25, PCOUT26, PCOUT27, PCOUT28, PCOUT29, PCOUT30, PCOUT31, PCOUT32, PCOUT33, PCOUT34, PCOUT35, PCOUT36, PCOUT37, PCOUT38, PCOUT39, PCOUT40, PCOUT41, PCOUT42, PCOUT43, PCOUT44, PCOUT45, PCOUT46, PCOUT47) = TA_PCOUT;
        (A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19, A20, A21, A22, A23, A24, A25, A26, A27, A28, A29 *> ACOUT0, ACOUT1, ACOUT2, ACOUT3, ACOUT4, ACOUT5, ACOUT6, ACOUT7, ACOUT8, ACOUT9, ACOUT10, ACOUT11, ACOUT12, ACOUT13, ACOUT14, ACOUT15, ACOUT16, ACOUT17, ACOUT18, ACOUT19, ACOUT20, ACOUT21, ACOUT22, ACOUT23, ACOUT24, ACOUT25, ACOUT26, ACOUT27, ACOUT28, ACOUT29) = TA_ACOUT;
        (ACIN0, ACIN1, ACIN2, ACIN3, ACIN4, ACIN5, ACIN6, ACIN7, ACIN8, ACIN9, ACIN10, ACIN11, ACIN12, ACIN13, ACIN14, ACIN15, ACIN16, ACIN17, ACIN18, ACIN19, ACIN20, ACIN21, ACIN22, ACIN23, ACIN24, ACIN25, ACIN26, ACIN27, ACIN28, ACIN29 *> P0, P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22, P23, P24, P25, P26, P27, P28, P29, P30, P31, P32, P33, P34, P35, P36, P37, P38, P39, P40, P41, P42, P43, P44, P45, P46, P47) = TACIN_P;
        (ACIN0, ACIN1, ACIN2, ACIN3, ACIN4, ACIN5, ACIN6, ACIN7, ACIN8, ACIN9, ACIN10, ACIN11, ACIN12, ACIN13, ACIN14, ACIN15, ACIN16, ACIN17, ACIN18, ACIN19, ACIN20, ACIN21, ACIN22, ACIN23, ACIN24, ACIN25, ACIN26, ACIN27, ACIN28, ACIN29 *> PCOUT0, PCOUT1, PCOUT2, PCOUT3, PCOUT4, PCOUT5, PCOUT6, PCOUT7, PCOUT8, PCOUT9, PCOUT10, PCOUT11, PCOUT12, PCOUT13, PCOUT14, PCOUT15, PCOUT16, PCOUT17, PCOUT18, PCOUT19, PCOUT20, PCOUT21, PCOUT22, PCOUT23, PCOUT24, PCOUT25, PCOUT26, PCOUT27, PCOUT28, PCOUT29, PCOUT30, PCOUT31, PCOUT32, PCOUT33, PCOUT34, PCOUT35, PCOUT36, PCOUT37, PCOUT38, PCOUT39, PCOUT40, PCOUT41, PCOUT42, PCOUT43, PCOUT44, PCOUT45, PCOUT46, PCOUT47) = TACIN_PCOUT;
        (ACIN0, ACIN1, ACIN2, ACIN3, ACIN4, ACIN5, ACIN6, ACIN7, ACIN8, ACIN9, ACIN10, ACIN11, ACIN12, ACIN13, ACIN14, ACIN15, ACIN16, ACIN17, ACIN18, ACIN19, ACIN20, ACIN21, ACIN22, ACIN23, ACIN24, ACIN25, ACIN26, ACIN27, ACIN28, ACIN29 *> ACOUT0, ACOUT1, ACOUT2, ACOUT3, ACOUT4, ACOUT5, ACOUT6, ACOUT7, ACOUT8, ACOUT9, ACOUT10, ACOUT11, ACOUT12, ACOUT13, ACOUT14, ACOUT15, ACOUT16, ACOUT17, ACOUT18, ACOUT19, ACOUT20, ACOUT21, ACOUT22, ACOUT23, ACOUT24, ACOUT25, ACOUT26, ACOUT27, ACOUT28, ACOUT29) = TACIN_ACOUT;
        (B0, B1, B2, B3, B4, B5, B6, B7, B8, B9, B10, B11, B12, B13, B14, B15, B16, B17 *> P0, P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22, P23, P24, P25, P26, P27, P28, P29, P30, P31, P32, P33, P34, P35, P36, P37, P38, P39, P40, P41, P42, P43, P44, P45, P46, P47) = TB_P;
        (B0, B1, B2, B3, B4, B5, B6, B7, B8, B9, B10, B11, B12, B13, B14, B15, B16, B17 *> PCOUT0, PCOUT1, PCOUT2, PCOUT3, PCOUT4, PCOUT5, PCOUT6, PCOUT7, PCOUT8, PCOUT9, PCOUT10, PCOUT11, PCOUT12, PCOUT13, PCOUT14, PCOUT15, PCOUT16, PCOUT17, PCOUT18, PCOUT19, PCOUT20, PCOUT21, PCOUT22, PCOUT23, PCOUT24, PCOUT25, PCOUT26, PCOUT27, PCOUT28, PCOUT29, PCOUT30, PCOUT31, PCOUT32, PCOUT33, PCOUT34, PCOUT35, PCOUT36, PCOUT37, PCOUT38, PCOUT39, PCOUT40, PCOUT41, PCOUT42, PCOUT43, PCOUT44, PCOUT45, PCOUT46, PCOUT47) = TB_PCOUT;
        (B0, B1, B2, B3, B4, B5, B6, B7, B8, B9, B10, B11, B12, B13, B14, B15, B16, B17 *> ACOUT0, ACOUT1, ACOUT2, ACOUT3, ACOUT4, ACOUT5, ACOUT6, ACOUT7, ACOUT8, ACOUT9, ACOUT10, ACOUT11, ACOUT12, ACOUT13, ACOUT14, ACOUT15, ACOUT16, ACOUT17, ACOUT18, ACOUT19, ACOUT20, ACOUT21, ACOUT22, ACOUT23, ACOUT24, ACOUT25, ACOUT26, ACOUT27, ACOUT28, ACOUT29) = TB_ACOUT;
        (C0, C1, C2, C3, C4, C5, C6, C7, C8, C9, C10, C11, C12, C13, C14, C15, C16, C17, C18, C19, C20, C21, C22, C23, C24, C25, C26, C27, C28, C29, C30, C31, C32, C33, C34, C35, C36, C37, C38, C39, C40, C41, C42, C43, C44, C45, C46, C47 *> P0, P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22, P23, P24, P25, P26, P27, P28, P29, P30, P31, P32, P33, P34, P35, P36, P37, P38, P39, P40, P41, P42, P43, P44, P45, P46, P47) = TC_P;
        (C0, C1, C2, C3, C4, C5, C6, C7, C8, C9, C10, C11, C12, C13, C14, C15, C16, C17, C18, C19, C20, C21, C22, C23, C24, C25, C26, C27, C28, C29, C30, C31, C32, C33, C34, C35, C36, C37, C38, C39, C40, C41, C42, C43, C44, C45, C46, C47 *> PCOUT0, PCOUT1, PCOUT2, PCOUT3, PCOUT4, PCOUT5, PCOUT6, PCOUT7, PCOUT8, PCOUT9, PCOUT10, PCOUT11, PCOUT12, PCOUT13, PCOUT14, PCOUT15, PCOUT16, PCOUT17, PCOUT18, PCOUT19, PCOUT20, PCOUT21, PCOUT22, PCOUT23, PCOUT24, PCOUT25, PCOUT26, PCOUT27, PCOUT28, PCOUT29, PCOUT30, PCOUT31, PCOUT32, PCOUT33, PCOUT34, PCOUT35, PCOUT36, PCOUT37, PCOUT38, PCOUT39, PCOUT40, PCOUT41, PCOUT42, PCOUT43, PCOUT44, PCOUT45, PCOUT46, PCOUT47) = TC_PCOUT;
        (C0, C1, C2, C3, C4, C5, C6, C7, C8, C9, C10, C11, C12, C13, C14, C15, C16, C17, C18, C19, C20, C21, C22, C23, C24, C25, C26, C27, C28, C29, C30, C31, C32, C33, C34, C35, C36, C37, C38, C39, C40, C41, C42, C43, C44, C45, C46, C47 *> ACOUT0, ACOUT1, ACOUT2, ACOUT3, ACOUT4, ACOUT5, ACOUT6, ACOUT7, ACOUT8, ACOUT9, ACOUT10, ACOUT11, ACOUT12, ACOUT13, ACOUT14, ACOUT15, ACOUT16, ACOUT17, ACOUT18, ACOUT19, ACOUT20, ACOUT21, ACOUT22, ACOUT23, ACOUT24, ACOUT25, ACOUT26, ACOUT27, ACOUT28, ACOUT29) = TC_ACOUT;
        (PCIN0, PCIN1, PCIN2, PCIN3, PCIN4, PCIN5, PCIN6, PCIN7, PCIN8, PCIN9, PCIN10, PCIN11, PCIN12, PCIN13, PCIN14, PCIN15, PCIN16, PCIN17, PCIN18, PCIN19, PCIN20, PCIN21, PCIN22, PCIN23, PCIN24, PCIN25, PCIN26, PCIN27, PCIN28, PCIN29, PCIN30, PCIN31, PCIN32, PCIN33, PCIN34, PCIN35, PCIN36, PCIN37, PCIN38, PCIN39, PCIN40, PCIN41, PCIN42, PCIN43, PCIN44, PCIN45, PCIN46, PCIN47 *> P0, P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22, P23, P24, P25, P26, P27, P28, P29, P30, P31, P32, P33, P34, P35, P36, P37, P38, P39, P40, P41, P42, P43, P44, P45, P46, P47) = TPCIN_P;
        (PCIN0, PCIN1, PCIN2, PCIN3, PCIN4, PCIN5, PCIN6, PCIN7, PCIN8, PCIN9, PCIN10, PCIN11, PCIN12, PCIN13, PCIN14, PCIN15, PCIN16, PCIN17, PCIN18, PCIN19, PCIN20, PCIN21, PCIN22, PCIN23, PCIN24, PCIN25, PCIN26, PCIN27, PCIN28, PCIN29, PCIN30, PCIN31, PCIN32, PCIN33, PCIN34, PCIN35, PCIN36, PCIN37, PCIN38, PCIN39, PCIN40, PCIN41, PCIN42, PCIN43, PCIN44, PCIN45, PCIN46, PCIN47 *> PCOUT0, PCOUT1, PCOUT2, PCOUT3, PCOUT4, PCOUT5, PCOUT6, PCOUT7, PCOUT8, PCOUT9, PCOUT10, PCOUT11, PCOUT12, PCOUT13, PCOUT14, PCOUT15, PCOUT16, PCOUT17, PCOUT18, PCOUT19, PCOUT20, PCOUT21, PCOUT22, PCOUT23, PCOUT24, PCOUT25, PCOUT26, PCOUT27, PCOUT28, PCOUT29, PCOUT30, PCOUT31, PCOUT32, PCOUT33, PCOUT34, PCOUT35, PCOUT36, PCOUT37, PCOUT38, PCOUT39, PCOUT40, PCOUT41, PCOUT42, PCOUT43, PCOUT44, PCOUT45, PCOUT46, PCOUT47) = TPCIN_PCOUT;
        (PCIN0, PCIN1, PCIN2, PCIN3, PCIN4, PCIN5, PCIN6, PCIN7, PCIN8, PCIN9, PCIN10, PCIN11, PCIN12, PCIN13, PCIN14, PCIN15, PCIN16, PCIN17, PCIN18, PCIN19, PCIN20, PCIN21, PCIN22, PCIN23, PCIN24, PCIN25, PCIN26, PCIN27, PCIN28, PCIN29, PCIN30, PCIN31, PCIN32, PCIN33, PCIN34, PCIN35, PCIN36, PCIN37, PCIN38, PCIN39, PCIN40, PCIN41, PCIN42, PCIN43, PCIN44, PCIN45, PCIN46, PCIN47 *> ACOUT0, ACOUT1, ACOUT2, ACOUT3, ACOUT4, ACOUT5, ACOUT6, ACOUT7, ACOUT8, ACOUT9, ACOUT10, ACOUT11, ACOUT12, ACOUT13, ACOUT14, ACOUT15, ACOUT16, ACOUT17, ACOUT18, ACOUT19, ACOUT20, ACOUT21, ACOUT22, ACOUT23, ACOUT24, ACOUT25, ACOUT26, ACOUT27, ACOUT28, ACOUT29) = TPCIN_ACOUT;
        (OPMODE0, OPMODE1, OPMODE2, OPMODE3, OPMODE4, OPMODE5, OPMODE6 *> P0, P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22, P23, P24, P25, P26, P27, P28, P29, P30, P31, P32, P33, P34, P35, P36, P37, P38, P39, P40, P41, P42, P43, P44, P45, P46, P47) = TOPMODE_P;
        (OPMODE0, OPMODE1, OPMODE2, OPMODE3, OPMODE4, OPMODE5, OPMODE6 *> PCOUT0, PCOUT1, PCOUT2, PCOUT3, PCOUT4, PCOUT5, PCOUT6, PCOUT7, PCOUT8, PCOUT9, PCOUT10, PCOUT11, PCOUT12, PCOUT13, PCOUT14, PCOUT15, PCOUT16, PCOUT17, PCOUT18, PCOUT19, PCOUT20, PCOUT21, PCOUT22, PCOUT23, PCOUT24, PCOUT25, PCOUT26, PCOUT27, PCOUT28, PCOUT29, PCOUT30, PCOUT31, PCOUT32, PCOUT33, PCOUT34, PCOUT35, PCOUT36, PCOUT37, PCOUT38, PCOUT39, PCOUT40, PCOUT41, PCOUT42, PCOUT43, PCOUT44, PCOUT45, PCOUT46, PCOUT47) = TOPMODE_PCOUT;
        (OPMODE0, OPMODE1, OPMODE2, OPMODE3, OPMODE4, OPMODE5, OPMODE6 *> ACOUT0, ACOUT1, ACOUT2, ACOUT3, ACOUT4, ACOUT5, ACOUT6, ACOUT7, ACOUT8, ACOUT9, ACOUT10, ACOUT11, ACOUT12, ACOUT13, ACOUT14, ACOUT15, ACOUT16, ACOUT17, ACOUT18, ACOUT19, ACOUT20, ACOUT21, ACOUT22, ACOUT23, ACOUT24, ACOUT25, ACOUT26, ACOUT27, ACOUT28, ACOUT29) = TOPMODE_ACOUT;
        (ALUMODE0, ALUMODE1, ALUMODE2, ALUMODE3 *> P0, P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22, P23, P24, P25, P26, P27, P28, P29, P30, P31, P32, P33, P34, P35, P36, P37, P38, P39, P40, P41, P42, P43, P44, P45, P46, P47) = TALUMODE_P;
        (ALUMODE0, ALUMODE1, ALUMODE2, ALUMODE3 *> PCOUT0, PCOUT1, PCOUT2, PCOUT3, PCOUT4, PCOUT5, PCOUT6, PCOUT7, PCOUT8, PCOUT9, PCOUT10, PCOUT11, PCOUT12, PCOUT13, PCOUT14, PCOUT15, PCOUT16, PCOUT17, PCOUT18, PCOUT19, PCOUT20, PCOUT21, PCOUT22, PCOUT23, PCOUT24, PCOUT25, PCOUT26, PCOUT27, PCOUT28, PCOUT29, PCOUT30, PCOUT31, PCOUT32, PCOUT33, PCOUT34, PCOUT35, PCOUT36, PCOUT37, PCOUT38, PCOUT39, PCOUT40, PCOUT41, PCOUT42, PCOUT43, PCOUT44, PCOUT45, PCOUT46, PCOUT47) = TALUMODE_PCOUT;
        (ALUMODE0, ALUMODE1, ALUMODE2, ALUMODE3 *> ACOUT0, ACOUT1, ACOUT2, ACOUT3, ACOUT4, ACOUT5, ACOUT6, ACOUT7, ACOUT8, ACOUT9, ACOUT10, ACOUT11, ACOUT12, ACOUT13, ACOUT14, ACOUT15, ACOUT16, ACOUT17, ACOUT18, ACOUT19, ACOUT20, ACOUT21, ACOUT22, ACOUT23, ACOUT24, ACOUT25, ACOUT26, ACOUT27, ACOUT28, ACOUT29) = TALUMODE_ACOUT;
        (CARRYINSEL0, CARRYINSEL1, CARRYINSEL2 *> P0, P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22, P23, P24, P25, P26, P27, P28, P29, P30, P31, P32, P33, P34, P35, P36, P37, P38, P39, P40, P41, P42, P43, P44, P45, P46, P47) = TCARRYINSEL_P;
        (CARRYINSEL0, CARRYINSEL1, CARRYINSEL2 *> PCOUT0, PCOUT1, PCOUT2, PCOUT3, PCOUT4, PCOUT5, PCOUT6, PCOUT7, PCOUT8, PCOUT9, PCOUT10, PCOUT11, PCOUT12, PCOUT13, PCOUT14, PCOUT15, PCOUT16, PCOUT17, PCOUT18, PCOUT19, PCOUT20, PCOUT21, PCOUT22, PCOUT23, PCOUT24, PCOUT25, PCOUT26, PCOUT27, PCOUT28, PCOUT29, PCOUT30, PCOUT31, PCOUT32, PCOUT33, PCOUT34, PCOUT35, PCOUT36, PCOUT37, PCOUT38, PCOUT39, PCOUT40, PCOUT41, PCOUT42, PCOUT43, PCOUT44, PCOUT45, PCOUT46, PCOUT47) = TCARRYINSEL_PCOUT;
        (CARRYINSEL0, CARRYINSEL1, CARRYINSEL2 *> ACOUT0, ACOUT1, ACOUT2, ACOUT3, ACOUT4, ACOUT5, ACOUT6, ACOUT7, ACOUT8, ACOUT9, ACOUT10, ACOUT11, ACOUT12, ACOUT13, ACOUT14, ACOUT15, ACOUT16, ACOUT17, ACOUT18, ACOUT19, ACOUT20, ACOUT21, ACOUT22, ACOUT23, ACOUT24, ACOUT25, ACOUT26, ACOUT27, ACOUT28, ACOUT29) = TCARRYINSEL_ACOUT;
        (CARRYIN *> P0, P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22, P23, P24, P25, P26, P27, P28, P29, P30, P31, P32, P33, P34, P35, P36, P37, P38, P39, P40, P41, P42, P43, P44, P45, P46, P47) = TCARRYIN_P;
        (CARRYIN *> PCOUT0, PCOUT1, PCOUT2, PCOUT3, PCOUT4, PCOUT5, PCOUT6, PCOUT7, PCOUT8, PCOUT9, PCOUT10, PCOUT11, PCOUT12, PCOUT13, PCOUT14, PCOUT15, PCOUT16, PCOUT17, PCOUT18, PCOUT19, PCOUT20, PCOUT21, PCOUT22, PCOUT23, PCOUT24, PCOUT25, PCOUT26, PCOUT27, PCOUT28, PCOUT29, PCOUT30, PCOUT31, PCOUT32, PCOUT33, PCOUT34, PCOUT35, PCOUT36, PCOUT37, PCOUT38, PCOUT39, PCOUT40, PCOUT41, PCOUT42, PCOUT43, PCOUT44, PCOUT45, PCOUT46, PCOUT47) = TCARRYIN_PCOUT;
        (CARRYIN *> ACOUT0, ACOUT1, ACOUT2, ACOUT3, ACOUT4, ACOUT5, ACOUT6, ACOUT7, ACOUT8, ACOUT9, ACOUT10, ACOUT11, ACOUT12, ACOUT13, ACOUT14, ACOUT15, ACOUT16, ACOUT17, ACOUT18, ACOUT19, ACOUT20, ACOUT21, ACOUT22, ACOUT23, ACOUT24, ACOUT25, ACOUT26, ACOUT27, ACOUT28, ACOUT29) = TCARRYIN_ACOUT;
        (CLK *> P0, P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22, P23, P24, P25, P26, P27, P28, P29, P30, P31, P32, P33, P34, P35, P36, P37, P38, P39, P40, P41, P42, P43, P44, P45, P46, P47) = TCLK_P;
        (CLK *> PCOUT0, PCOUT1, PCOUT2, PCOUT3, PCOUT4, PCOUT5, PCOUT6, PCOUT7, PCOUT8, PCOUT9, PCOUT10, PCOUT11, PCOUT12, PCOUT13, PCOUT14, PCOUT15, PCOUT16, PCOUT17, PCOUT18, PCOUT19, PCOUT20, PCOUT21, PCOUT22, PCOUT23, PCOUT24, PCOUT25, PCOUT26, PCOUT27, PCOUT28, PCOUT29, PCOUT30, PCOUT31, PCOUT32, PCOUT33, PCOUT34, PCOUT35, PCOUT36, PCOUT37, PCOUT38, PCOUT39, PCOUT40, PCOUT41, PCOUT42, PCOUT43, PCOUT44, PCOUT45, PCOUT46, PCOUT47) = TCLK_PCOUT;
        (CLK *> ACOUT0, ACOUT1, ACOUT2, ACOUT3, ACOUT4, ACOUT5, ACOUT6, ACOUT7, ACOUT8, ACOUT9, ACOUT10, ACOUT11, ACOUT12, ACOUT13, ACOUT14, ACOUT15, ACOUT16, ACOUT17, ACOUT18, ACOUT19, ACOUT20, ACOUT21, ACOUT22, ACOUT23, ACOUT24, ACOUT25, ACOUT26, ACOUT27, ACOUT28, ACOUT29) = TCLK_ACOUT;
        // S8: D, BCIN and BCOUT
        (D0, D1, D2, D3, D4, D5, D6, D7, D8, D9, D10, D11, D12, D13, D14, D15, D16, D17, D18, D19, D20, D21, D22, D23, D24 *> P0, P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22, P23, P24, P25, P26, P27, P28, P29, P30, P31, P32, P33, P34, P35, P36, P37, P38, P39, P40, P41, P42, P43, P44, P45, P46, P47) = TD_P;
        (D0, D1, D2, D3, D4, D5, D6, D7, D8, D9, D10, D11, D12, D13, D14, D15, D16, D17, D18, D19, D20, D21, D22, D23, D24 *> PCOUT0, PCOUT1, PCOUT2, PCOUT3, PCOUT4, PCOUT5, PCOUT6, PCOUT7, PCOUT8, PCOUT9, PCOUT10, PCOUT11, PCOUT12, PCOUT13, PCOUT14, PCOUT15, PCOUT16, PCOUT17, PCOUT18, PCOUT19, PCOUT20, PCOUT21, PCOUT22, PCOUT23, PCOUT24, PCOUT25, PCOUT26, PCOUT27, PCOUT28, PCOUT29, PCOUT30, PCOUT31, PCOUT32, PCOUT33, PCOUT34, PCOUT35, PCOUT36, PCOUT37, PCOUT38, PCOUT39, PCOUT40, PCOUT41, PCOUT42, PCOUT43, PCOUT44, PCOUT45, PCOUT46, PCOUT47) = TD_PCOUT;
        (D0, D1, D2, D3, D4, D5, D6, D7, D8, D9, D10, D11, D12, D13, D14, D15, D16, D17, D18, D19, D20, D21, D22, D23, D24 *> ACOUT0, ACOUT1, ACOUT2, ACOUT3, ACOUT4, ACOUT5, ACOUT6, ACOUT7, ACOUT8, ACOUT9, ACOUT10, ACOUT11, ACOUT12, ACOUT13, ACOUT14, ACOUT15, ACOUT16, ACOUT17, ACOUT18, ACOUT19, ACOUT20, ACOUT21, ACOUT22, ACOUT23, ACOUT24, ACOUT25, ACOUT26, ACOUT27, ACOUT28, ACOUT29) = TD_ACOUT;
        (D0, D1, D2, D3, D4, D5, D6, D7, D8, D9, D10, D11, D12, D13, D14, D15, D16, D17, D18, D19, D20, D21, D22, D23, D24 *> BCOUT0, BCOUT1, BCOUT2, BCOUT3, BCOUT4, BCOUT5, BCOUT6, BCOUT7, BCOUT8, BCOUT9, BCOUT10, BCOUT11, BCOUT12, BCOUT13, BCOUT14, BCOUT15, BCOUT16, BCOUT17) = TD_BCOUT;
        (BCIN0, BCIN1, BCIN2, BCIN3, BCIN4, BCIN5, BCIN6, BCIN7, BCIN8, BCIN9, BCIN10, BCIN11, BCIN12, BCIN13, BCIN14, BCIN15, BCIN16, BCIN17 *> P0, P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22, P23, P24, P25, P26, P27, P28, P29, P30, P31, P32, P33, P34, P35, P36, P37, P38, P39, P40, P41, P42, P43, P44, P45, P46, P47) = TBCIN_P;
        (BCIN0, BCIN1, BCIN2, BCIN3, BCIN4, BCIN5, BCIN6, BCIN7, BCIN8, BCIN9, BCIN10, BCIN11, BCIN12, BCIN13, BCIN14, BCIN15, BCIN16, BCIN17 *> PCOUT0, PCOUT1, PCOUT2, PCOUT3, PCOUT4, PCOUT5, PCOUT6, PCOUT7, PCOUT8, PCOUT9, PCOUT10, PCOUT11, PCOUT12, PCOUT13, PCOUT14, PCOUT15, PCOUT16, PCOUT17, PCOUT18, PCOUT19, PCOUT20, PCOUT21, PCOUT22, PCOUT23, PCOUT24, PCOUT25, PCOUT26, PCOUT27, PCOUT28, PCOUT29, PCOUT30, PCOUT31, PCOUT32, PCOUT33, PCOUT34, PCOUT35, PCOUT36, PCOUT37, PCOUT38, PCOUT39, PCOUT40, PCOUT41, PCOUT42, PCOUT43, PCOUT44, PCOUT45, PCOUT46, PCOUT47) = TBCIN_PCOUT;
        (BCIN0, BCIN1, BCIN2, BCIN3, BCIN4, BCIN5, BCIN6, BCIN7, BCIN8, BCIN9, BCIN10, BCIN11, BCIN12, BCIN13, BCIN14, BCIN15, BCIN16, BCIN17 *> ACOUT0, ACOUT1, ACOUT2, ACOUT3, ACOUT4, ACOUT5, ACOUT6, ACOUT7, ACOUT8, ACOUT9, ACOUT10, ACOUT11, ACOUT12, ACOUT13, ACOUT14, ACOUT15, ACOUT16, ACOUT17, ACOUT18, ACOUT19, ACOUT20, ACOUT21, ACOUT22, ACOUT23, ACOUT24, ACOUT25, ACOUT26, ACOUT27, ACOUT28, ACOUT29) = TBCIN_ACOUT;
        (BCIN0, BCIN1, BCIN2, BCIN3, BCIN4, BCIN5, BCIN6, BCIN7, BCIN8, BCIN9, BCIN10, BCIN11, BCIN12, BCIN13, BCIN14, BCIN15, BCIN16, BCIN17 *> BCOUT0, BCOUT1, BCOUT2, BCOUT3, BCOUT4, BCOUT5, BCOUT6, BCOUT7, BCOUT8, BCOUT9, BCOUT10, BCOUT11, BCOUT12, BCOUT13, BCOUT14, BCOUT15, BCOUT16, BCOUT17) = TBCIN_BCOUT;
        (A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19, A20, A21, A22, A23, A24, A25, A26, A27, A28, A29 *> BCOUT0, BCOUT1, BCOUT2, BCOUT3, BCOUT4, BCOUT5, BCOUT6, BCOUT7, BCOUT8, BCOUT9, BCOUT10, BCOUT11, BCOUT12, BCOUT13, BCOUT14, BCOUT15, BCOUT16, BCOUT17) = TA_BCOUT;
        (ACIN0, ACIN1, ACIN2, ACIN3, ACIN4, ACIN5, ACIN6, ACIN7, ACIN8, ACIN9, ACIN10, ACIN11, ACIN12, ACIN13, ACIN14, ACIN15, ACIN16, ACIN17, ACIN18, ACIN19, ACIN20, ACIN21, ACIN22, ACIN23, ACIN24, ACIN25, ACIN26, ACIN27, ACIN28, ACIN29 *> BCOUT0, BCOUT1, BCOUT2, BCOUT3, BCOUT4, BCOUT5, BCOUT6, BCOUT7, BCOUT8, BCOUT9, BCOUT10, BCOUT11, BCOUT12, BCOUT13, BCOUT14, BCOUT15, BCOUT16, BCOUT17) = TACIN_BCOUT;
        (B0, B1, B2, B3, B4, B5, B6, B7, B8, B9, B10, B11, B12, B13, B14, B15, B16, B17 *> BCOUT0, BCOUT1, BCOUT2, BCOUT3, BCOUT4, BCOUT5, BCOUT6, BCOUT7, BCOUT8, BCOUT9, BCOUT10, BCOUT11, BCOUT12, BCOUT13, BCOUT14, BCOUT15, BCOUT16, BCOUT17) = TB_BCOUT;
        (C0, C1, C2, C3, C4, C5, C6, C7, C8, C9, C10, C11, C12, C13, C14, C15, C16, C17, C18, C19, C20, C21, C22, C23, C24, C25, C26, C27, C28, C29, C30, C31, C32, C33, C34, C35, C36, C37, C38, C39, C40, C41, C42, C43, C44, C45, C46, C47 *> BCOUT0, BCOUT1, BCOUT2, BCOUT3, BCOUT4, BCOUT5, BCOUT6, BCOUT7, BCOUT8, BCOUT9, BCOUT10, BCOUT11, BCOUT12, BCOUT13, BCOUT14, BCOUT15, BCOUT16, BCOUT17) = TC_BCOUT;
        (PCIN0, PCIN1, PCIN2, PCIN3, PCIN4, PCIN5, PCIN6, PCIN7, PCIN8, PCIN9, PCIN10, PCIN11, PCIN12, PCIN13, PCIN14, PCIN15, PCIN16, PCIN17, PCIN18, PCIN19, PCIN20, PCIN21, PCIN22, PCIN23, PCIN24, PCIN25, PCIN26, PCIN27, PCIN28, PCIN29, PCIN30, PCIN31, PCIN32, PCIN33, PCIN34, PCIN35, PCIN36, PCIN37, PCIN38, PCIN39, PCIN40, PCIN41, PCIN42, PCIN43, PCIN44, PCIN45, PCIN46, PCIN47 *> BCOUT0, BCOUT1, BCOUT2, BCOUT3, BCOUT4, BCOUT5, BCOUT6, BCOUT7, BCOUT8, BCOUT9, BCOUT10, BCOUT11, BCOUT12, BCOUT13, BCOUT14, BCOUT15, BCOUT16, BCOUT17) = TPCIN_BCOUT;
        (OPMODE0, OPMODE1, OPMODE2, OPMODE3, OPMODE4, OPMODE5, OPMODE6 *> BCOUT0, BCOUT1, BCOUT2, BCOUT3, BCOUT4, BCOUT5, BCOUT6, BCOUT7, BCOUT8, BCOUT9, BCOUT10, BCOUT11, BCOUT12, BCOUT13, BCOUT14, BCOUT15, BCOUT16, BCOUT17) = TOPMODE_BCOUT;
        (ALUMODE0, ALUMODE1, ALUMODE2, ALUMODE3 *> BCOUT0, BCOUT1, BCOUT2, BCOUT3, BCOUT4, BCOUT5, BCOUT6, BCOUT7, BCOUT8, BCOUT9, BCOUT10, BCOUT11, BCOUT12, BCOUT13, BCOUT14, BCOUT15, BCOUT16, BCOUT17) = TALUMODE_BCOUT;
        (CARRYINSEL0, CARRYINSEL1, CARRYINSEL2 *> BCOUT0, BCOUT1, BCOUT2, BCOUT3, BCOUT4, BCOUT5, BCOUT6, BCOUT7, BCOUT8, BCOUT9, BCOUT10, BCOUT11, BCOUT12, BCOUT13, BCOUT14, BCOUT15, BCOUT16, BCOUT17) = TCARRYINSEL_BCOUT;
        (CARRYIN *> BCOUT0, BCOUT1, BCOUT2, BCOUT3, BCOUT4, BCOUT5, BCOUT6, BCOUT7, BCOUT8, BCOUT9, BCOUT10, BCOUT11, BCOUT12, BCOUT13, BCOUT14, BCOUT15, BCOUT16, BCOUT17) = TCARRYIN_BCOUT;
        (CLK *> BCOUT0, BCOUT1, BCOUT2, BCOUT3, BCOUT4, BCOUT5, BCOUT6, BCOUT7, BCOUT8, BCOUT9, BCOUT10, BCOUT11, BCOUT12, BCOUT13, BCOUT14, BCOUT15, BCOUT16, BCOUT17) = TCLK_BCOUT;
    endspecify
endmodule


// ---- RAMB18E1_RAMB18E1 ----------------------------- bd_mem's RAMB18E1 --
// ONE configuration: the one cells/rtl/bd_mem.v instantiates.  TDP, port A x18
// (READ/WRITE_WIDTH_A = 18), port B disabled, DOA_REG = 0 (an unregistered
// read: the output latch changes one clock-to-out after the edge),
// WRITE_FIRST, no INIT content (the array powers up 0, the output latch at
// INIT_A).  gen.py refuses every other parameter value and fasm2net.py every
// other configuration bit, so a different RAM can never simulate as this one.
// Port B's pins are not ports here: gen.py refuses a cell whose ENBWREN is not
// a constant 0 (after IS_ENBWREN_INVERTED) or whose DOBDO/DOPBDOP have loads.
//
// Port A, on a clean rising edge of CLKARDCLK ^ IS_CLKARDCLK_INVERTED with
// EN = ENARDEN ^ IS_ENARDEN_INVERTED high:
//   WEA all 1  ->  mem[a] = {DIPADIP, DIADI} and DO = that word (WRITE_FIRST)
//   WEA all 0  ->  DO = mem[a]
//   RST = RSTRAMARSTRAM ^ IS_RSTRAMARSTRAM_INVERTED high -> DO = SRVAL_A
//                  (a write in the same edge still happens)
// with a = ADDRARDADDR[13:4] (x18: [3:0] are not address bits).  WEA bits that
// disagree (a byte write) are not modelled: the word and DO go X.  nextpnr
// wires the x18 cell's WEA[1:0] to the site's WEA0..3 in pairs (X_ORIG_PORT),
// and bd_mem drives all of them from one net.
//
// TIMING.  DO follows the edge by the SDF's CLKARDCLK -> DOADO / DOPADOP arc
// (prjxray-db timings/BRAM_*.sdf via fid/xray_delay.py; nextpnr writes no arc
// for this cell at all, and gen.py refuses to build one without it).  The
// checks are the SDF's SETUPHOLD windows, one pair per pin class, baked as
// parameters because iverilog applies no TIMINGCHECK (the SLICE_FFX approach):
// an ADDR / DI / WE / EN / RST change inside TSU before or THD after the edge
// poisons what that edge did -- DO goes X, and a write's word goes X (for an
// address that moved, both candidate words; for an unknown address, every
// word).  A clock that leaves 0 for x is an edge that may have happened, and
// is treated the same way.  X is the conservative answer here: the bench
// compares against the oracle and an X never matches it, which is what makes
// this the RAM boundary audited as a bundling boundary (bd_mem.v's header).
// The violation messages carry the pin class and the margin, like SLICE_FFX's.
//
// The output is a TRANSPORT delay in the baked build (-DGLS_TRANSPORT_IC, as
// ICBUF: every edge kept), and a specify path for $sdf_annotate otherwise.
// Parity (DIPADIP/DOPADOP) is stored and returned like the data bits.
module RAMB18E1_RAMB18E1 (
    input  wire CLKARDCLK, ENARDEN, RSTRAMARSTRAM,
    input  wire WEA0, WEA1, WEA2, WEA3,
    input  wire ADDRARDADDR0, ADDRARDADDR1, ADDRARDADDR2, ADDRARDADDR3, ADDRARDADDR4, ADDRARDADDR5, ADDRARDADDR6, ADDRARDADDR7, ADDRARDADDR8, ADDRARDADDR9, ADDRARDADDR10, ADDRARDADDR11, ADDRARDADDR12, ADDRARDADDR13,
    input  wire DIADI0, DIADI1, DIADI2, DIADI3, DIADI4, DIADI5, DIADI6, DIADI7, DIADI8, DIADI9, DIADI10, DIADI11, DIADI12, DIADI13, DIADI14, DIADI15,
    input  wire DIPADIP0, DIPADIP1,
    output wire DOADO0, DOADO1, DOADO2, DOADO3, DOADO4, DOADO5, DOADO6, DOADO7, DOADO8, DOADO9, DOADO10, DOADO11, DOADO12, DOADO13, DOADO14, DOADO15,
    output wire DOPADOP0, DOPADOP1,
    // PORT B (2026-11-30): read only when PORTB = 1 -- a WRITE-ONLY port B (rtl/optin/bd_mem2p.v, bdc/emit.py
    // BDC_MEM_2PORT).  gen.py connects these only for a RAM fasm2net.py decoded with port B on (x18 write); a bd_mem
    // netlist leaves them unconnected and PORTB 0, and simulates exactly as before.
    input  wire CLKBWRCLK, ENBWREN,
    input  wire WEBWE0, WEBWE1, WEBWE2, WEBWE3,
    input  wire ADDRBWRADDR0, ADDRBWRADDR1, ADDRBWRADDR2, ADDRBWRADDR3, ADDRBWRADDR4, ADDRBWRADDR5, ADDRBWRADDR6, ADDRBWRADDR7, ADDRBWRADDR8, ADDRBWRADDR9, ADDRBWRADDR10, ADDRBWRADDR11, ADDRBWRADDR12, ADDRBWRADDR13,
    input  wire DIBDI0, DIBDI1, DIBDI2, DIBDI3, DIBDI4, DIBDI5, DIBDI6, DIBDI7, DIBDI8, DIBDI9, DIBDI10, DIBDI11, DIBDI12, DIBDI13, DIBDI14, DIBDI15,
    input  wire DIPBDIP0, DIPBDIP1
);
    parameter [0:0] IS_CLKARDCLK_INVERTED = 1'b0, IS_ENARDEN_INVERTED = 1'b0,
                    IS_RSTRAMARSTRAM_INVERTED = 1'b0;
    parameter [17:0] INIT_A = 18'h0, SRVAL_A = 18'h0;
    parameter TCLK_DO = 1000, TCLK_DOP = 1000;   // gen.py refuses to leave these at the default
    parameter TSU_ADDR = 0, THD_ADDR = 0, TSU_DI = 0, THD_DI = 0, TSU_WE = 0, THD_WE = 0,
              TSU_EN = 0, THD_EN = 0, TSU_RST = 0, THD_RST = 0;
    parameter PORTB = 0;                                  // 1: port B is a write port (bd_mem2p)
    parameter [0:0] IS_CLKBWRCLK_INVERTED = 1'b0, IS_ENBWREN_INVERTED = 1'b0;
    parameter TSU_ADDRB = 0, THD_ADDRB = 0, TSU_DIB = 0, THD_DIB = 0, TSU_WEB = 0, THD_WEB = 0,
              TSU_ENB = 0, THD_ENB = 0;

    wire        clk  = CLKARDCLK ^ IS_CLKARDCLK_INVERTED;
    wire        en   = ENARDEN ^ IS_ENARDEN_INVERTED;
    wire        rst  = RSTRAMARSTRAM ^ IS_RSTRAMARSTRAM_INVERTED;
    wire [13:0] addr = {ADDRARDADDR13, ADDRARDADDR12, ADDRARDADDR11, ADDRARDADDR10, ADDRARDADDR9, ADDRARDADDR8, ADDRARDADDR7, ADDRARDADDR6, ADDRARDADDR5, ADDRARDADDR4, ADDRARDADDR3, ADDRARDADDR2, ADDRARDADDR1, ADDRARDADDR0};
    wire [17:0] din  = {DIPADIP1, DIPADIP0, DIADI15, DIADI14, DIADI13, DIADI12, DIADI11, DIADI10, DIADI9, DIADI8, DIADI7, DIADI6, DIADI5, DIADI4, DIADI3, DIADI2, DIADI1, DIADI0};
    wire [3:0]  we   = {WEA3, WEA2, WEA1, WEA0};

    reg  [17:0] mem [0:1023];
    reg  [17:0] q;                 // the output latch, before clock-to-out
    integer     i, nviol;
    initial begin
        for (i = 0; i < 1024; i = i + 1) mem[i] = 18'h0;
        q = INIT_A;
        nviol = 0;
    end

    // last change of each pin class (0 = not since time 0), the address before
    // the last change, and what the last edge did (for the hold side)
    time t_addr = 0, t_di = 0, t_we = 0, t_en = 0, t_rst = 0, t_ck = 0;
    reg  [13:0] a_now = 14'bx, a_old = 14'bx;
    reg         e_valid = 1'b0, e_wr = 1'b0, e_en = 1'b0, e_we = 1'b0;
    reg  [13:0] e_a = 14'bx;

    task poison(input [13:0] a);
        begin
            if (^a[13:4] === 1'bx) for (i = 0; i < 1024; i = i + 1) mem[i] = 18'bx;
            else mem[a[13:4]] = 18'bx;
        end
    endtask
    task viol(input [8*4-1:0] cls, input integer moved, input integer need, input integer hold);
        begin
            nviol = nviol + 1;
            $display("RAMB18 %0s VIOLATION %m %0s at %0t (input moved %0t ps %0s the edge, needs %0d ps)",
                     hold ? "HOLD" : "SETUP", cls, $time, moved, hold ? "after" : "before", need);
        end
    endtask

    reg ckp = 1'bx, ckdef = 1'bx;  // previous value; last 0/1 value (x only before the first)
    reg va, vd, vw, ve, vr, clean, may_wr;
    always @(clk) begin
        clean = (ckp === 1'b0 && clk === 1'b1);
        if (clean || (ckp === 1'b0 && clk !== 1'b0)
                  || (ckdef === 1'b1 && ckp !== 1'b0 && ckp !== 1'b1 && clk === 1'b1)) begin
            // a rising edge, or 0 -> x, or 1 -> x -> 1 (it may have dipped to 0):
            // one that may have happened
            t_ck = $time;
            va = TSU_ADDR > 0 && t_addr > 0 && $time - t_addr < TSU_ADDR;
            vd = TSU_DI   > 0 && t_di   > 0 && $time - t_di   < TSU_DI && we !== 4'b0000;
            vw = TSU_WE   > 0 && t_we   > 0 && $time - t_we   < TSU_WE;
            ve = TSU_EN   > 0 && t_en   > 0 && $time - t_en   < TSU_EN;
            vr = TSU_RST  > 0 && t_rst  > 0 && $time - t_rst  < TSU_RST;
            if (va) viol("ADDR", $time - t_addr, TSU_ADDR, 0);
            if (vd) viol("DI",   $time - t_di,   TSU_DI,   0);
            if (vw) viol("WE",   $time - t_we,   TSU_WE,   0);
            if (ve) viol("EN",   $time - t_en,   TSU_EN,   0);
            if (vr) viol("RST",  $time - t_rst,  TSU_RST,  0);
            if (!clean) $display("RAMB18 CLOCK %m went %b -> %b at %0t: treated as a possible edge", ckp, clk, $time);
            may_wr  = (we !== 4'b0000) && (en !== 1'b0);
            e_valid = 1'b1; e_wr = may_wr; e_en = (en !== 1'b0); e_we = (we !== 4'b0000); e_a = addr;
            if (en === 1'b0 && !ve && clean) begin
                // port disabled: the edge does nothing
            end else if (!clean || va || vd || vw || ve || vr || en !== 1'b1
                         || (we !== 4'b0000 && we !== 4'b1111) || ^addr[13:4] === 1'bx) begin
                if (may_wr) begin
                    poison(addr);
                    if (va) poison(a_old);
                end
                q = 18'bx;
            end else if (we === 4'b1111) begin
                mem[addr[13:4]] = din;
                q = (rst === 1'b1) ? SRVAL_A : (rst === 1'b0) ? din : 18'bx;
            end else begin
                q = (rst === 1'b1) ? SRVAL_A : (rst === 1'b0) ? mem[addr[13:4]] : 18'bx;
            end
        end
        ckp = clk;
        if (clk === 1'b0 || clk === 1'b1) ckdef = clk;
    end

    // the hold side: a change THD or less after the last edge undoes it
    always @(addr) begin
        if (e_valid && THD_ADDR > 0 && $time - t_ck < THD_ADDR) begin
            viol("ADDR", $time - t_ck, THD_ADDR, 1);
            if (e_en) q = 18'bx;
            if (e_wr) begin poison(e_a); poison(addr); end
        end
        a_old = a_now; a_now = addr;
        if ($time > 0) t_addr = $time;
    end
    always @(din) begin
        if (e_valid && e_wr && THD_DI > 0 && $time - t_ck < THD_DI) begin
            viol("DI", $time - t_ck, THD_DI, 1);
            poison(e_a); q = 18'bx;
        end
        if ($time > 0) t_di = $time;
    end
    always @(we) begin
        if (e_valid && e_en && THD_WE > 0 && $time - t_ck < THD_WE) begin
            viol("WE", $time - t_ck, THD_WE, 1);
            poison(e_a); q = 18'bx;
        end
        if ($time > 0) t_we = $time;
    end
    always @(en) begin
        if (e_valid && THD_EN > 0 && $time - t_ck < THD_EN) begin
            viol("EN", $time - t_ck, THD_EN, 1);
            q = 18'bx;
            if (e_we) poison(e_a);      // the edge may have been an enabled write
        end
        if ($time > 0) t_en = $time;
    end
    always @(rst) begin
        if (e_valid && e_en && THD_RST > 0 && $time - t_ck < THD_RST) begin
            viol("RST", $time - t_ck, THD_RST, 1);
            q = 18'bx;
        end
        if ($time > 0) t_rst = $time;
    end

    // ---- PORT B (PORTB = 1 only): a write port with port A's discipline -- setup / hold windows from the SDF (prjxray
    // BRAM_L: port B's equal port A's), an edge that is not a clean 0 -> 1 or any window missed poisons the word, and a
    // SAME-WORD OVERLAP with port A: on a RAMB18 a read of the word the other port is writing returns undefined data
    // (the write itself succeeds), two writes of one word leave it undefined.  An access of one port within TCLK_DO
    // (the read's clock-to-out: port A's data is in flight that long) of the other port's write of the same word
    // prints "RAMB18 COLLISION" (the gate's verdict fails on "RAMB18 " lines) and poisons port A's output, and the word
    // when both wrote.
    generate if (PORTB) begin : portb
        wire        clkb  = CLKBWRCLK ^ IS_CLKBWRCLK_INVERTED;
        wire        enb   = ENBWREN ^ IS_ENBWREN_INVERTED;
        wire [13:0] addrb = {ADDRBWRADDR13, ADDRBWRADDR12, ADDRBWRADDR11, ADDRBWRADDR10, ADDRBWRADDR9, ADDRBWRADDR8, ADDRBWRADDR7, ADDRBWRADDR6, ADDRBWRADDR5, ADDRBWRADDR4, ADDRBWRADDR3, ADDRBWRADDR2, ADDRBWRADDR1, ADDRBWRADDR0};
        wire [17:0] dinb  = {DIPBDIP1, DIPBDIP0, DIBDI15, DIBDI14, DIBDI13, DIBDI12, DIBDI11, DIBDI10, DIBDI9, DIBDI8, DIBDI7, DIBDI6, DIBDI5, DIBDI4, DIBDI3, DIBDI2, DIBDI1, DIBDI0};
        wire [3:0]  web   = {WEBWE3, WEBWE2, WEBWE1, WEBWE0};
        time tb_addr = 0, tb_di = 0, tb_we = 0, tb_en = 0, tb_ck = 0, tb_wr = 0;
        reg  [13:0] b_now = 14'bx, b_old = 14'bx, eb_a = 14'bx, wb_a = 14'bx;
        reg         eb_valid = 1'b0, eb_wr = 1'b0, eb_en = 1'b0;
        reg ckpb = 1'bx, ckdefb = 1'bx;
        reg vab, vdb, vwb, veb, cleanb, mayb;
        always @(clkb) begin
            cleanb = (ckpb === 1'b0 && clkb === 1'b1);
            if (cleanb || (ckpb === 1'b0 && clkb !== 1'b0)
                       || (ckdefb === 1'b1 && ckpb !== 1'b0 && ckpb !== 1'b1 && clkb === 1'b1)) begin
                tb_ck = $time;
                vab = TSU_ADDRB > 0 && tb_addr > 0 && $time - tb_addr < TSU_ADDRB;
                vdb = TSU_DIB   > 0 && tb_di   > 0 && $time - tb_di   < TSU_DIB && web !== 4'b0000;
                vwb = TSU_WEB   > 0 && tb_we   > 0 && $time - tb_we   < TSU_WEB;
                veb = TSU_ENB   > 0 && tb_en   > 0 && $time - tb_en   < TSU_ENB;
                if (vab) viol("ADDRB", $time - tb_addr, TSU_ADDRB, 0);
                if (vdb) viol("DIB",   $time - tb_di,   TSU_DIB,   0);
                if (vwb) viol("WEB",   $time - tb_we,   TSU_WEB,   0);
                if (veb) viol("ENB",   $time - tb_en,   TSU_ENB,   0);
                if (!cleanb) $display("RAMB18 CLOCK %m port B went %b -> %b at %0t: treated as a possible edge", ckpb, clkb, $time);
                mayb     = (web !== 4'b0000) && (enb !== 1'b0);
                eb_valid = 1'b1; eb_wr = mayb; eb_en = (enb !== 1'b0); eb_a = addrb;
                if (mayb && t_ck > 0 && $time - t_ck < TCLK_DO && addrb[13:4] === e_a[13:4]) begin
                    nviol = nviol + 1;
                    $display("RAMB18 COLLISION %m port B write after a port A access of word %0h, %0d ps apart (< %0d) at %0t",
                             addrb[13:4], $time - t_ck, TCLK_DO, $time);
                    q = 18'bx;
                    if (e_wr) poison(addrb);
                end
                if (enb === 1'b0 && !veb && cleanb) begin
                end else if (!cleanb || vab || vdb || vwb || veb || enb !== 1'b1
                             || (web !== 4'b0000 && web !== 4'b1111) || ^addrb[13:4] === 1'bx) begin
                    if (mayb) begin
                        poison(addrb);
                        if (vab) poison(b_old);
                    end
                end else if (web === 4'b1111) begin
                    mem[addrb[13:4]] = dinb;
                    tb_wr = $time; wb_a = addrb;
                end
            end
            ckpb = clkb;
            if (clkb === 1'b0 || clkb === 1'b1) ckdefb = clkb;
        end
        // port A after a port B write of the same word: runs beside port A's own edge block, its verdict in the NBA
        // region so that it overrides the read that block made in this time step
        always @(clk)
            if (ckp === 1'b0 && clk !== 1'b0 && tb_wr > 0 && $time - tb_wr < TCLK_DO && addr[13:4] === wb_a[13:4]
                && en !== 1'b0) begin
                nviol = nviol + 1;
                $display("RAMB18 COLLISION %m port A access after a port B write of word %0h, %0d ps apart (< %0d) at %0t",
                         addr[13:4], $time - tb_wr, TCLK_DO, $time);
                q <= 18'bx;
                if (we !== 4'b0000) mem[addr[13:4]] <= 18'bx;
            end
        always @(addrb) begin
            if (eb_valid && eb_wr && THD_ADDRB > 0 && $time - tb_ck < THD_ADDRB) begin
                viol("ADDRB", $time - tb_ck, THD_ADDRB, 1);
                poison(eb_a); poison(addrb);
            end
            b_old = b_now; b_now = addrb;
            if ($time > 0) tb_addr = $time;
        end
        always @(dinb) begin
            if (eb_valid && eb_wr && THD_DIB > 0 && $time - tb_ck < THD_DIB) begin
                viol("DIB", $time - tb_ck, THD_DIB, 1);
                poison(eb_a);
            end
            if ($time > 0) tb_di = $time;
        end
        always @(web) begin
            if (eb_valid && eb_en && THD_WEB > 0 && $time - tb_ck < THD_WEB) begin
                viol("WEB", $time - tb_ck, THD_WEB, 1);
                poison(eb_a);
            end
            if ($time > 0) tb_we = $time;
        end
        always @(enb) begin
            if (eb_valid && THD_ENB > 0 && $time - tb_ck < THD_ENB) begin
                viol("ENB", $time - tb_ck, THD_ENB, 1);
                if (eb_wr) poison(eb_a);
            end
            if ($time > 0) tb_en = $time;
        end
    end endgenerate

`ifdef GLS_TRANSPORT_IC
    reg [17:0] dq;
    initial dq = INIT_A;
    always @(q[15:0])  dq[15:0]  <= #(TCLK_DO)  q[15:0];
    always @(q[17:16]) dq[17:16] <= #(TCLK_DOP) q[17:16];
    assign {DOPADOP1, DOPADOP0, DOADO15, DOADO14, DOADO13, DOADO12, DOADO11, DOADO10, DOADO9, DOADO8, DOADO7, DOADO6, DOADO5, DOADO4, DOADO3, DOADO2, DOADO1, DOADO0} = dq;
`else
    assign {DOPADOP1, DOPADOP0, DOADO15, DOADO14, DOADO13, DOADO12, DOADO11, DOADO10, DOADO9, DOADO8, DOADO7, DOADO6, DOADO5, DOADO4, DOADO3, DOADO2, DOADO1, DOADO0} = q;
    specify
        (CLKARDCLK *> DOADO0, DOADO1, DOADO2, DOADO3, DOADO4, DOADO5, DOADO6, DOADO7, DOADO8, DOADO9, DOADO10, DOADO11, DOADO12, DOADO13, DOADO14, DOADO15) = TCLK_DO;
        (CLKARDCLK *> DOPADOP0, DOPADOP1) = TCLK_DOP;
    endspecify
`endif
endmodule


// ---- BUFGCTRL -------------------------------------------------- BUFG bel --
// All three came from a plain BUFG (X_ORIG_TYPE), with IS_S1/IS_CE1/
// IS_IGNORE1_INVERTED set so the I1 half of the glitchless mux is permanently
// deselected.  Modelled as the buffer that configuration reduces to.
`ifndef GLS_FID
module BUFGCTRL (
    input  wire I0, I1, S0, S1, CE0, CE1, IGNORE0, IGNORE1,
    output wire O
);
    parameter TI0O = 200;
    assign O = I0;
    specify (I0 => O) = TI0O; endspecify
endmodule

`else
// GLS_FID (S6): I0 -> O is a TRANSPORT delay, like a routed wire (ICBUF under
// GLS_TRANSPORT_IC): every edge kept, a pulse narrower than TI0O still comes
// out.  No pulse-width filter on the buffer itself (no BUFG minimum pulse
// width in prjxray-db; the flop's own TMPW judges a runt at the sink).
module BUFGCTRL (
    input  wire I0, I1, S0, S1, CE0, CE1, IGNORE0, IGNORE1,
    output wire O
);
    parameter TI0O = 200;
    reg o = 1'bx;
    initial begin #0; o <= #(TI0O) I0; end
    always @(I0) o <= #(TI0O) I0;
    assign O = o;
endmodule
`endif

// ---- BSCAN ------------------------------------------------------ BSCANE2 --
// Passive stub: SEL low, so the JTAG user-DR machine never activates, gcd_hw's
// hold register stays at its 12'h0 power-on value and the readback shifter
// never runs.  That is precisely the free-running, no-JTAG condition a
// software-driven sweep leaves the part in between scans.  The SDF carries no
// timing for this cell.
module BSCAN (
    input  wire TDO,
    output wire CAPTURE, DRCK, RESET, RUNTEST, SEL, SHIFT, TCK, TDI, TMS, UPDATE
);
    assign CAPTURE = 1'b0, DRCK = 1'b0, RESET = 1'b0, RUNTEST = 1'b0,
           SEL = 1'b0, SHIFT = 1'b0, TCK = 1'b0, TDI = 1'b0, TMS = 1'b0,
           UPDATE = 1'b0;
endmodule

// ---- pads ------------------------------------------------------------------
// No SDF timing for any of these.  PAD's port is an INTERCONNECT destination
// in this design (the OBUF drives it), so it is modelled as an input.
module PAD (input wire PAD);
endmodule

module IOB33_OUTBUF (input wire IN, output wire OUT);
    assign OUT = IN;
endmodule

module IOB33_INBUF_EN (input wire PAD, output wire OUT);
    assign OUT = PAD;
endmodule

module PSEUDO_GND (output wire Y); assign Y = 1'b0; endmodule
module PSEUDO_VCC (output wire Y); assign Y = 1'b1; endmodule

`default_nettype wire
