// ---------------------------------------------------------------------------
// rtl/optin/bd_mem2p.v -- bd_mem_ff (rtl/optin/bd_mem_ff.v) with a SECOND port
// on the same RAMB18: port A is bd_mem_ff's one port, port by port, line by
// line and instance name by instance name (usetup, gplain.ubuf / gbufg.ubuf,
// uco, uram); port B is a WRITE port with its own lines (usetup_b,
// gplain_b.ubuf / gbufg_b.ubuf, uco_b) and its own clock (CLKBWRCLK).
//
// Opt-in (2026-11-30): bdc/mem.py emits it only under bdc/emit.py's
// BDC_MEM_2PORT=1, for an in-place controller with one load and one store
// (the load and the bench's host slot on port A, the store on port B; no
// arbiter between load and store).  Like bd_mem_ff it is not under rtl/*.v:
// hw/build_bench.sh reads it only for a kernel that instantiates it, so no
// other build reads one more module (bd_mem_ff.v's header: a module merely
// read moves yosys's auto-name counter and every route with it).
//
// WHY (research/data/storetoken/README.md, 2026-11-30): with the store token
// (BDC_STORE_LOOPTOKEN=2) and BDC_MEM_TOKLINK, an in-place loop's period is
// bound by its one port's load-then-store sequence.  Graph bounds: test_stdint
// s1's FIFO route 33018 -> 22716 ps with a second port and three links one
// stage deeper (-31 %); image_resize s1 v14 -40 % with the token cuts.
//
// THE ORDERING THIS CELL DOES NOT GIVE.  One port serialized every access at
// its arbiter; two ports do not.  On a RAMB18 a read of the word the other
// port is writing returns undefined data.  The design using it must keep a
// load and a store of the SAME word from overlapping at the RAM -- here the
// in-place token chain (the store's token is its own iteration's load's
// completion) and Dynamatic's dependence analysis (no deps: a store of k and a
// load of k+j touch different words).  Asked of formal before any route
// (research/FOR-FORMAL.md 2026-11-30); cells/sim/bd_prims_sim.v's RAMB18E1
// prints "RAMB18 COLLISION" on a same-word overlap within T_CO.
//
// Port B's two lines are bd_delay FASTFALL lines as port A's, for the same
// reason (bd_mem_ff.v's header): the RAM samples only the rising edge of its
// clock, the station releases its operands only after the port's ack fell.
// Port B carries no read data, so its uco_b only orders the handshake (the
// address / data hold after the write edge: pulse_high >= DCO_B's rise); it
// needs no clock-to-out cover.
//
// NOT YET (2026-11-30): rule B for port B's lines (cells/verify/tighten.py)
// and port B in the GLS RAM model (cells/gls/prims.v) -- both memo-keyed paths
// frozen while flow v14's farm parts run.  Until they exist no route of this
// cell is a result: RTL only.
// ---------------------------------------------------------------------------

`default_nettype none

module bd_mem2p #(parameter AW       = 10,   // word address bits (RAMB18, x16)
                  parameter DW       = 16,
                  parameter DSETUP   = 8,    // port A: placeholder, sized post-route
                  parameter DCO      = 12,   // port A: placeholder, sized post-route
                  parameter DSETUP_B = 8,    // port B: placeholder, sized post-route
                  parameter DCO_B    = 12,   // port B: placeholder, sized post-route
                  parameter USE_BUFG = 0)
    (input  wire             req,
     output wire             ack,
     input  wire [AW-1:0]    addr,
     input  wire [DW-1:0]    wdata,
     input  wire             we,
     output wire [DW-1:0]    rdata,
     input  wire             req_b,
     output wire             ack_b,
     input  wire [AW-1:0]    addr_b,
     input  wire [DW-1:0]    wdata_b,
     input  wire             we_b);

    // ---- port A: bd_mem_ff's port
    wire strobe;
    bd_delay #(.N(DSETUP), .FASTFALL(1)) usetup (.a(req), .z(strobe));

    (* clkbuf_inhibit *) wire ram_clk;
    generate
        if (USE_BUFG) begin : gbufg
            BUFG ubuf (.I(strobe), .O(ram_clk));
        end else begin : gplain
            (* keep *) LUT1 #(.INIT(2'h2)) ubuf (.I0(strobe), .O(ram_clk));
        end
    endgenerate

    bd_delay #(.N(DCO), .FASTFALL(1)) uco (.a(ram_clk), .z(ack));

    // ---- port B: the same structure on its own clock
    wire strobe_b;
    bd_delay #(.N(DSETUP_B), .FASTFALL(1)) usetup_b (.a(req_b), .z(strobe_b));

    (* clkbuf_inhibit *) wire ram_clk_b;
    generate
        if (USE_BUFG) begin : gbufg_b
            BUFG ubuf (.I(strobe_b), .O(ram_clk_b));
        end else begin : gplain_b
            (* keep *) LUT1 #(.INIT(2'h2)) ubuf (.I0(strobe_b), .O(ram_clk_b));
        end
    endgenerate

    bd_delay #(.N(DCO_B), .FASTFALL(1)) uco_b (.a(ram_clk_b), .z(ack_b));

    wire [13:0] a14, b14;
    assign a14 = {addr, 4'b0000};        // x18 port: word address is [13:4]
    assign b14 = {addr_b, 4'b0000};

    RAMB18E1 #(.RAM_MODE("TDP"),
               .READ_WIDTH_A(18), .WRITE_WIDTH_A(18),
               .READ_WIDTH_B(18), .WRITE_WIDTH_B(18),
               .DOA_REG(0), .DOB_REG(0),
               .WRITE_MODE_A("WRITE_FIRST"), .WRITE_MODE_B("WRITE_FIRST"),
               .SIM_DEVICE("7SERIES"))
        uram (
            .CLKARDCLK(ram_clk),      .CLKBWRCLK(ram_clk_b),
            .ENARDEN(1'b1),           .ENBWREN(1'b1),
            .REGCEAREGCE(1'b0),       .REGCEB(1'b0),
            .RSTRAMARSTRAM(1'b0),     .RSTRAMB(1'b0),
            .RSTREGARSTREG(1'b0),     .RSTREGB(1'b0),
            .ADDRARDADDR(a14),        .ADDRBWRADDR(b14),
            .DIADI(wdata),            .DIBDI(wdata_b),
            .DIPADIP(2'b0),           .DIPBDIP(2'b0),
            .WEA({2{we}}),            .WEBWE({2'b00, {2{we_b}}}),
            .DOADO(rdata),            .DOBDO(),
            .DOPADOP(),               .DOPBDOP());
endmodule

`default_nettype wire
