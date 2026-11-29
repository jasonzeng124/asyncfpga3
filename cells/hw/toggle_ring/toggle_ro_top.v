// ---------------------------------------------------------------------------
// toggle_ro_top.v -- where does THIS die sit in prjxray's RAMB18 clock-to-out
// and slice flip-flop clock-to-Q band?
//
// WHY.  Board item 36 (cells/hw/carry_ring/, run 2026-11-29) measured CARRY4
// and MUXF7; the sizing rule and the draws now use its band.  Two cell types
// every memory kernel's cycle runs through were never measured: the RAMB18E1
// (bd_mem: CLKARDCLK -> DOADO, the clock-to-out rule C sizes the uco line
// against, at prjxray's SLOW_MAX 2454 ps on every corner) and the slice
// flip-flop (bd_mem_ff under BDC_MEM_FASTFALL=2).  The draws spread both over
// [0.20, 1.0] and rules B / C price the RAM at SLOW_MAX.  At the LUT band the
// board showed (x 0.23) the RAM's clock-to-out would be ~1.0 ns, not 2.454:
// most of a uco line.  Only a measurement can say where it is.
//
// INSTRUMENT.  hw/ro_many_top.v's, unchanged in every respect the host
// depends on (as carry_ro_top.v: BSCANE2 USER1, 48-bit DR, TAG 0xA5,
// constants 8/9/10, sampler 12, group echo 13, control word [3:0] addr,
// [4] run, [5] clear, [9:6] group; 8 slots = BUFG + 32-bit counter;
// G = 8 groups x 8 rings, only the selected group oscillates).
//
// THE RINGS.  Ring r = g*8 + b has kind KIND[(g + b) % 8], each kind once in
// every slot and once in every group:
//     {L8, B1, T1, B2, T4, L16, B4, T8}
// Every ring closes through ro_many's NAND, fb = ~(z & en), the node the slot
// mux taps.
//   L8, L16  reference: fb -> 8 / 16 LUT1 buffers -> z (ro_many's ring).
//   Bn       fb -> PRE LUT1 buffers -> n RAM TOGGLE STAGES -> z.
//   Tn       fb -> PRE LUT1 buffers -> n FLIP-FLOP TOGGLE STAGES -> z.
//            (PRE = 5 for n = 2, 4, 8; PRE1 = 17 for n = 1: THE PULSE below)
//
// A TOGGLE STAGE turns every edge of its input a (either direction) into one
// edge of its output y:
//   clk = a ^ d(a)          LUT2 XOR of a and a PW-LUT1 delayed copy: a pulse
//                           of width ~PW hops on every edge of a; its rising
//                           edge follows a through the XOR's direct input
//   RAM:  RAMB18E1 in bd_mem's configuration (TDP, x18, DOA_REG 0,
//         WRITE_FIRST), address 0, write enables on, DIADI[0] = ~DOADO[0]:
//         every clock writes the inverse and, write-first, shows it, so
//         DOADO[0] toggles: CLKARDCLK -> DOADO once per edge.  THE WRITE-FIRST
//         PATH, not a read: a read toggle needs RAM contents, which neither
//         cells/gls/fid/fasm2net.py nor the GLS RAM model handles yet (bd_mem
//         has none); prjxray has one CLK -> DO arc for both.
//   FF:   FDCE, D = ~Q (a LUT1 of Q), C = clk: Q toggles, C -> Q once per edge.
//   p = en_n ? q : p        q = DOADO[0] or Q, held while the ring runs and
//                           transparent while it is parked (a LUT latch,
//                           bd_latch's form)
//   y = ~(q ^ p)            LUT2 XNOR: 1 while parked (p follows q), and one
//                           edge per toggle while running
// So parked (en = 0) every stage output is 1, z = 1 and fb = 1; selecting the
// group drops fb: exactly ONE edge enters the ring, whatever state the RAMs
// and flops were left in.  The address / D feedback changes a clock-to-out
// plus a LUT after the edge (>= 585 ps + a LUT at FAST_MIN for the RAM), past
// the RAM's data-in hold and the flop's.
//
// THE PULSE.  A stage's clock is HIGH for the delay line (PW hops) after each
// edge of a and LOW for the rest of the ring's loop, until the next edge of a
// one loop later; a RAM's clock period is the loop.  toggle_pulse.py checks all
// three on the route's prjxray delays at the band's four corners (high, low
// >= 1250 ps; RAM period >= 2576 ps).  The first build (2026-11-29, PRE 5 on
// every ring) failed it: a one-stage ring's loop is about as long as the delay
// line, so a T1 flop's clock was low for -443 .. +1038 ps and one T1 ring died
// in the GLS (claude/audit T201 found it; research's GLS had run group 0 only).
// So the one-stage rings (T1, B1) get PRE1 = 17 lead-in LUTs, the others keep 5.
//
// THE START.  Selecting a group raises en; every stage's hold latch must close
// (en -> uenn -> the latch's select) before the group's first edge reaches the
// latch's data pin, or the edge is swallowed and the ring never starts.  The
// rebuilt pair had +44 ps of that at FAST_MIN (s1 grp[5].ro[7], claude/audit
// T211; >= 408 ps at the measured band).  So the rings' NANDs take en through
// EN_DLY LUT1s (en_d) and the latches take it directly: the latches close first
// by EN_DLY hops.  toggle_pulse.py checks this race too (>= 500 ps).
//
// WHAT IS MEASURED.  Per ring the period is linear in the band, as gen.py
// annotates it (GLS_SDF_FIELD=band, GLS_SDF_BAND=x,
// GLS_SDF_BAND_CELL=RAMB18E1_RAMB18E1=yr,SLICE_FFX=yf):
//     P = P_fast + x * (span of LUT, wire and site-pip arcs)
//                + yr * (span of the RAM's CLK -> DO arcs)
//                + yf * (span of the flop's CK -> Q arcs)
// The L rings pin x; B1 / B2 / B4 give yr; T1 / T4 / T8 give yf.
// hw/toggle_ring/toggle_fit.py does the fit and judges itself.
// ---------------------------------------------------------------------------

`default_nettype none

module toggle_ro_top (output wire led_red, output wire led_green);

    localparam integer B   = 8;          // measurement slots = BUFGs = counters
    localparam integer G   = 8;          // groups, scanned one at a time
    localparam integer K   = G * B;      // 64 rings
    localparam integer W   = 48;         // DR width -- do not widen (ro_many)
    localparam integer PRE = 5;          // LUT buffers ahead of a 2-, 4- or 8-stage toggle chain
    localparam integer PRE1 = 17;        // ... ahead of a one-stage chain (T1, B1): THE PULSE
    localparam integer EN_DLY = 6;       // LUT1s between en and the group's NANDs: THE START
    localparam integer PW  = 8;          // LUT buffers in each stage's pulse delay
    localparam [7:0]   TAG = 8'hA5;

    // kind codes: 0 = L (LUT links), 1 = B (RAM toggles), 2 = T (flop toggles)
    // KIND[(g+b)%8] = {L8, B1, T1, B2, T4, L16, B4, T8}
    function integer kcls(input integer g, input integer b);
        case ((g + b) % 8)
            0: kcls = 0;  1: kcls = 1;  2: kcls = 2;  3: kcls = 1;
            4: kcls = 2;  5: kcls = 0;  6: kcls = 1;  default: kcls = 2;
        endcase
    endfunction
    function integer klen(input integer g, input integer b);
        case ((g + b) % 8)
            0: klen = 8;  1: klen = 1;  2: klen = 1;  3: klen = 2;
            4: klen = 4;  5: klen = 16; 6: klen = 4;  default: klen = 8;
        endcase
    endfunction

    // ---- BSCANE2 (USER1) -- as ro_many_top ---------------------------------
    wire bs_capture, bs_shift, bs_update, bs_sel;
    wire bs_tck_raw, bs_tdi;
    wire sr_tdo;

    (* keep *) BSCANE2 #(.JTAG_CHAIN(1)) bscan_i (
        .CAPTURE (bs_capture),
        .DRCK    (),
        .RESET   (),
        .RUNTEST (),
        .SEL     (bs_sel),
        .SHIFT   (bs_shift),
        .TCK     (bs_tck_raw),
        .TDI     (bs_tdi),
        .TMS     (),
        .UPDATE  (bs_update),
        .TDO     (sr_tdo));

    wire tck;
    BUFG bufg_tck (.I(bs_tck_raw), .O(tck));

    reg  [9:0] hold = 10'b0000_00_0000;
    wire [3:0] hold_addr  = hold[3:0];
    wire       hold_run   = hold[4];
    wire       hold_clr   = hold[5];
    wire [3:0] hold_group = hold[9:6];

    // ---- the rings ---------------------------------------------------------
    wire [K-1:0] ring_fb;

    genvar g, b, i, j, e;
    generate for (g = 0; g < G; g = g + 1) begin : grp
        wire en = (hold_group == g[3:0]);
        // the toggle stages' hold latches are transparent while the group is parked
        (* keep *) wire en_n;
        (* keep *) LUT1 #(.INIT(2'h1)) uenn (.I0(en), .O(en_n));
        // the rings start EN_DLY hops after the hold latches close (THE START)
        (* keep *) wire [EN_DLY:0] ed;
        assign ed[0] = en;
        for (e = 0; e < EN_DLY; e = e + 1) begin : edl
            (* keep *) LUT1 #(.INIT(2'h2)) u (.I0(ed[e]), .O(ed[e+1]));
        end
        wire en_d = ed[EN_DLY];

        for (b = 0; b < B; b = b + 1) begin : ro
            localparam integer KC = kcls(g, b);
            localparam integer N  = klen(g, b);
            wire z, fb;

            // the closing inversion, ro_many's NAND (INIT 4'h7 = ~(I1 & I0))
            (* keep *) LUT2 #(.INIT(4'h7)) inv (.I0(z), .I1(en_d), .O(fb));
            assign ring_fb[g * B + b] = fb;

            if (KC == 0) begin : lring
                (* keep *) wire [N:0] s;
                assign s[0] = fb;
                for (i = 0; i < N; i = i + 1) begin : lk
                    (* keep *) LUT1 #(.INIT(2'h2)) u (.I0(s[i]), .O(s[i+1]));
                end
                assign z = s[N];
            end

            if (KC != 0) begin : tring
                localparam integer NP = (N == 1) ? PRE1 : PRE;
                (* keep *) wire [NP:0] s;
                assign s[0] = fb;
                for (i = 0; i < NP; i = i + 1) begin : lk
                    (* keep *) LUT1 #(.INIT(2'h2)) u (.I0(s[i]), .O(s[i+1]));
                end
                (* keep *) wire [N:0] t;           // t[k] = output of toggle stage k-1
                assign t[0] = s[NP];
                for (i = 0; i < N; i = i + 1) begin : st
                    // the pulse: clk = a ^ (a delayed by PW LUT1 buffers)
                    (* keep *) wire [PW:0] d;
                    assign d[0] = t[i];
                    for (j = 0; j < PW; j = j + 1) begin : pd
                        (* keep *) LUT1 #(.INIT(2'h2)) u (.I0(d[j]), .O(d[j+1]));
                    end
                    (* keep *) wire clk;
                    (* keep *) LUT2 #(.INIT(4'h6)) ux (.I0(t[i]), .I1(d[PW]), .O(clk));
                    wire q;
                    if (KC == 1) begin : ram
                        wire [15:0] dout;
                        (* keep *) wire din0;
                        // WRITE_FIRST toggle (bd_mem's configuration: TDP, x18, DOA_REG 0, write-first): address 0,
                        // both write enables on, DIADI[0] = ~DOADO[0]: every clock writes the inverse of what the
                        // port shows and, write-first, shows it -- DOADO[0] toggles, CLKARDCLK -> DOADO once per edge.
                        // No INIT content (fasm2net decodes none: bd_mem never has any)
                        (* keep *) LUT1 #(.INIT(2'h1)) uinv (.I0(dout[0]), .O(din0));
                        (* keep *) RAMB18E1 #(.RAM_MODE("TDP"),
                                   .READ_WIDTH_A(18), .WRITE_WIDTH_A(18),
                                   .READ_WIDTH_B(0),  .WRITE_WIDTH_B(0),
                                   .DOA_REG(0), .DOB_REG(0),
                                   .WRITE_MODE_A("WRITE_FIRST"), .WRITE_MODE_B("WRITE_FIRST"),
                                   .SIM_DEVICE("7SERIES"))
                            uram (
                                .CLKARDCLK(clk),          .CLKBWRCLK(1'b0),
                                .ENARDEN(1'b1),           .ENBWREN(1'b0),
                                .REGCEAREGCE(1'b0),       .REGCEB(1'b0),
                                .RSTRAMARSTRAM(1'b0),     .RSTRAMB(1'b0),
                                .RSTREGARSTREG(1'b0),     .RSTREGB(1'b0),
                                .ADDRARDADDR(14'b0),      .ADDRBWRADDR(14'b0),
                                .DIADI({15'b0, din0}),    .DIBDI(16'b0),
                                .DIPADIP(2'b0),           .DIPBDIP(2'b0),
                                .WEA(2'b11),              .WEBWE(4'b0),
                                .DOADO(dout),             .DOBDO(),
                                .DOPADOP(),               .DOPBDOP());
                        assign q = dout[0];
                    end else begin : flop
                        (* keep *) wire qn;
                        (* keep *) FDCE #(.INIT(1'b0)) uff (.C(clk), .CE(1'b1), .CLR(1'b0), .D(qn), .Q(q));
                        (* keep *) LUT1 #(.INIT(2'h1)) uinv (.I0(q), .O(qn));
                    end
                    // the hold latch on a LUT, bd_latch's form (INIT B8: p = en_n ? q : p), not the slice's LDCE:
                    // an LDCE's constant SR / GE pins are sinks the router may fail to tie (seed 1 left one unrouted)
                    (* keep *) wire p;
                    (* keep *) LUT3 #(.INIT(8'hB8)) up (.I0(q), .I1(en_n), .I2(p), .O(p));
                    // y = ~(q ^ p): 1 while parked
                    (* keep *) LUT2 #(.INIT(4'h9)) uy (.I0(q), .I1(p), .O(t[i+1]));
                end
                assign z = t[N];
            end
        end
    end endgenerate

    // ---- the eight measurement slots -- as ro_many_top ---------------------
    wire [B*32-1:0] cnt_flat;
    wire [B-1:0]    ovf;
    wire [B-1:0]    slot_node;

    generate for (b = 0; b < B; b = b + 1) begin : slot
        wire [G-1:0] cand;
        for (g = 0; g < G; g = g + 1) begin : leg
            assign cand[g] = ring_fb[g * B + b];
        end
        wire ck_raw = cand[hold_group[2:0]];

        wire ck;
        BUFG bg (.I(ck_raw), .O(ck));

        reg [1:0]  srun = 2'b00;
        reg [1:0]  sclr = 2'b00;
        reg [31:0] c    = 32'h0;
        reg        o    = 1'b0;

        always @(posedge ck) begin
            srun <= {srun[0], hold_run};
            sclr <= {sclr[0], hold_clr};
            if (sclr[1]) begin
                c <= 32'h0;
                o <= 1'b0;
            end else if (srun[1]) begin
                c <= c + 32'h1;
                if (&c) o <= 1'b1;
            end
        end

        assign cnt_flat[b*32 +: 32] = c;
        assign ovf[b] = o;
        assign slot_node[b] = ck_raw;
    end endgenerate

    reg [B-1:0] rs0 = {B{1'b0}};
    reg [B-1:0] rs1 = {B{1'b0}};
    always @(posedge tck) begin
        rs0 <= slot_node;
        rs1 <= rs0;
    end

    reg [31:0] mux_d;
    reg        mux_o;
    always @* begin
        mux_d = 32'h0000_0000;
        mux_o = 1'b0;
        case (hold_addr)
            4'd0:  begin mux_d = cnt_flat[ 31:  0]; mux_o = ovf[0]; end
            4'd1:  begin mux_d = cnt_flat[ 63: 32]; mux_o = ovf[1]; end
            4'd2:  begin mux_d = cnt_flat[ 95: 64]; mux_o = ovf[2]; end
            4'd3:  begin mux_d = cnt_flat[127: 96]; mux_o = ovf[3]; end
            4'd4:  begin mux_d = cnt_flat[159:128]; mux_o = ovf[4]; end
            4'd5:  begin mux_d = cnt_flat[191:160]; mux_o = ovf[5]; end
            4'd6:  begin mux_d = cnt_flat[223:192]; mux_o = ovf[6]; end
            4'd7:  begin mux_d = cnt_flat[255:224]; mux_o = ovf[7]; end
            4'd8:  mux_d = 32'hDEAD_BEEF;
            4'd9:  mux_d = 32'h5A5A_1234;
            4'd10: mux_d = 32'h0000_0000;
            4'd12: mux_d = {24'h0, rs1};
            4'd13: mux_d = {28'h0, hold_group};
            default: mux_d = 32'h0000_0000;
        endcase
    end

    wire is_cnt = (hold_addr <= 4'd7);
    wire [31:0] cap_data = (is_cnt && hold_run) ? 32'hFFFF_FFFF : mux_d;

    wire [W-1:0] cap_word = {TAG, 2'b00, mux_o, hold_run, hold_addr, cap_data};

    reg [W-1:0] sr = {W{1'b0}};
    always @(posedge tck) begin
        if (bs_sel && bs_capture)     sr <= cap_word;
        else if (bs_sel && bs_shift)  sr <= {bs_tdi, sr[W-1:1]};
    end
    always @(posedge tck) begin
        if (bs_sel && bs_update) hold <= sr[9:0];
    end
    assign sr_tdo = sr[0];

    assign led_red   = hold_run;
    assign led_green = cnt_flat[22];

endmodule

`default_nettype wire
