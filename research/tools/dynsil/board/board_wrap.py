#!/usr/bin/env python3
"""board_wrap.py EXPORTED_TOP.v KERNEL > dynb_top.v -- the BOARD version of research/tools/dynsil/dynsil_wrap.py: a
Dynamatic-exported kernel (research/tools/suite/dyn_export.py) on its own clock, FCLK1, swept by the host, with a real
AXI3 slave on M_AXI_GP0 in a second, fixed clock domain, FCLK0 (100 MHz), so xsdb can run calls on silicon at any
FCLK1 and read the answers -- and the routed GLS of the SAME bits can run the same AXI traffic.

Two clock domains, nothing between them on a timed path:

  * Host domain, hclk = PS7 FCLKCLK0 through BUFG bufg_fclk0 (100 MHz, never changed while a bench runs): the AXI3
    slave (cells/hw/gen_bench.py's bridge style: single beats, AWID / ARID echoed as BID / RID, async reset on
    MAXIGP0ARESETN), the host registers, the frequency counter's window, and the two synchronizers INTO this domain.
  * Kernel domain, clk = PS7 FCLKCLK1 through BUFG bufg_fclk1 (the clock xsdb sweeps through FPGA1_CLK_CTRL): the
    kernel, its argument / valid / ready / result / cycle registers and the call FSM, exactly dynsil_wrap.py's (every
    kernel input off a register, every output into a register, the kernel's ready a register; per call: rst held 3
    cycles, every input valid from the first cycle, held until taken, outputs always ready, cycles counted from 1 to
    the cycle the last output is taken; the kernel back in rst between calls), plus a free-running 24-bit Gray counter.

Crossings (CLAUDE.md: an async signal entering a clocked FSM needs a synchronizer, not a delay):
  host -> kernel   KRST  (CTRL[0], 1 from reset)  -> rs[2:0], 3 flops: the kernel domain's synchronous reset grst
                   GO    (a toggle, one per write)  -> go_s[2:0]: 2 flops, then one for the edge
                   ARGk  (host registers) -> argk, loaded ONLY on the GO edge, written by the host before it toggles GO
                         (held stable from that write on: never changing near the capturing edge)
  kernel -> host   done_t (toggles once per finished call) -> done_s[1:0], 2 flops
                   fgray  (24-bit Gray code, one bit changes per FCLK1 edge) -> fg_s1, fg_s2, 2 flops per bit
                   RESULT / CYCLES / KSTAT / KARGk -> rdata_q, the AXI read-data register, captured only when the
                         host reads them: after it saw done_s change, by which time the kernel FSM is idle and holds
                         them (no read of a kernel register is meaningful while a call runs, and none is made)
  research/tools/dynsil/board/cdc_check.py checks on the routed netlist that these are the ONLY crossings.

Register map (byte offsets from 0x40000000; word index = offset / 4):
  0x00 CTRL    RW [0] KRST: 1 holds the whole kernel domain in reset (reset value 1)
  0x04 GO      W  any write toggles GO (a call starts on the kernel's next GO edge); R [0] the GO toggle
  0x08 ARG0    RW argument word 0          0x0C ARG1  RW argument word 1
  0x10 STATUS  RO [0] DONE (done_t synchronized) [1] GO [2] KRST [3] FBUSY [4] FDONE
  0x14 RESULT  RO result[31:0]             0x18 RESULT_HI RO result[63:32]
  0x1C CYCLES  RO cycles of the last call (dynsil_wrap.py's count)
  0x20 KSTAT   RO {24'd0, got bits (5), FSM state (2), done_t}
  0x24 KARG0   RO the argument word the kernel took (echo)   0x28 KARG1 RO
  0x2C FWIN    RW frequency window, FCLK0 cycles (reset 2^20 = 10.49 ms at 100 MHz)
  0x30 FCTL    W  start a frequency measurement; R [0] FBUSY [1] FDONE
  0x34 FCOUNT  RO FCLK1 edges counted in the last window (24 bits, +-1)
  0x38 META    RO {8'd0, NWORDS[7:0], result width[7:0], 8'hB0}
  0x3C MAGIC   RO 32'hDB0A0001
Scalar kernels only (one data output at most, argument channels up to 64 bits, at most 2 argument words; no memories)."""
import re
import sys

PORT = re.compile(r"(input|output)\s*(?:wire\s*)?(?:\[\s*(\d+)\s*:\s*(\d+)\s*\])?\s*(\w+)")
MAGIC = 0xDB0A0001
FWIN_RESET = 1 << 20


def main():
    path, kernel = sys.argv[1], sys.argv[2]
    src = open(path).read()
    m = re.search(r"\bmodule\s+" + re.escape(kernel) + r"\s*\((.*?)\)\s*;", src, re.S)
    if not m:
        sys.exit("no module %s in %s" % (kernel, path))
    ports = {}
    for d, hi, lo, name in PORT.findall(m.group(1)):
        ports[name] = (d, int(hi) - int(lo) + 1 if hi else 1)
    chans = [n[:-6] for n in ports if n.endswith("_valid")]
    chin = [c for c in chans if ports[c + "_valid"][0] == "input"]
    chout = [c for c in chans if ports[c + "_valid"][0] == "output"]
    known = {"clk", "rst"} | {c + s for c in chans for s in ("", "_valid", "_ready")}
    extra = [p for p in ports if p not in known]
    if extra:
        sys.exit("board_wrap: ports that are not channels: %s (memories are not supported)" % extra)
    din = [c for c in chin if c in ports]
    dout = [c for c in chout if c in ports]
    if len(dout) > 1:
        sys.exit("board_wrap: %d data outputs; this wrapper takes one" % len(dout))
    words, k = {}, 0
    for c in din:
        w = ports[c][1]
        if w > 64:
            sys.exit("board_wrap: %s is %d bits wide (max 64)" % (c, w))
        words[c] = list(range(k, k + (w + 31) // 32))
        k += len(words[c])
    nw = k
    if nw > 2:
        sys.exit("board_wrap: %d argument words (max 2)" % nw)
    rw = ports[dout[0]][1] if dout else 0

    o = []
    e = o.append
    e("// GENERATED by research/tools/dynsil/board/board_wrap.py from %s -- do not edit." % path.split("/")[-1])
    e("// Dynamatic's %s on FCLK1 (swept), an AXI3 slave on FCLK0 (100 MHz): see that script's header." % kernel)
    e("`timescale 1ps/1ps")
    e("`default_nettype none")
    e("module dynb_top (output wire led_red, output wire led_green);")
    e("  wire [3:0] fclk;")
    e("  wire hclk;               // FCLK0 -> BUFG: the host domain (AXI slave), 100 MHz")
    e("  wire clk;                // FCLK1 -> BUFG: the kernel domain, swept")
    e("  wire aresetn;")
    e("  wire awvalid, awready, wvalid, wready, bvalid, bready, arvalid, arready, rvalid, rready;")
    e("  wire [31:0] awaddr, wdata, araddr, rdata;")
    e("  wire [11:0] awid, arid, bid, rid;")
    e("  wire [3:0] wstrb;")
    e("  wire [1:0] bresp, rresp;")
    e("  PS7 ps7_i (")
    e("    .MAXIGP0ACLK(hclk), .MAXIGP0ARESETN(aresetn),")
    e("    .MAXIGP0AWVALID(awvalid), .MAXIGP0AWREADY(awready), .MAXIGP0AWADDR(awaddr), .MAXIGP0AWID(awid),")
    e("    .MAXIGP0WVALID(wvalid), .MAXIGP0WREADY(wready), .MAXIGP0WDATA(wdata), .MAXIGP0WSTRB(wstrb),")
    e("    .MAXIGP0BVALID(bvalid), .MAXIGP0BREADY(bready), .MAXIGP0BRESP(bresp), .MAXIGP0BID(bid),")
    e("    .MAXIGP0ARVALID(arvalid), .MAXIGP0ARREADY(arready), .MAXIGP0ARADDR(araddr), .MAXIGP0ARID(arid),")
    e("    .MAXIGP0RVALID(rvalid), .MAXIGP0RREADY(rready), .MAXIGP0RDATA(rdata), .MAXIGP0RRESP(rresp),")
    e("    .MAXIGP0RLAST(1'b1), .MAXIGP0RID(rid),")
    e("    .FCLKCLK(fclk), .FCLKRESETN(), .FCLKCLKTRIGN(4'b0));")
    e("  BUFG bufg_fclk0 (.I(fclk[0]), .O(hclk));")
    e("  BUFG bufg_fclk1 (.I(fclk[1]), .O(clk));")
    e("")
    e("  // ================= host domain (hclk) =================")
    e("  reg        axi_awready, axi_wready, axi_bvalid, axi_arready, axi_rvalid, aw_en;")
    e("  reg [4:0]  axi_awaddr, axi_araddr;")
    e("  reg [11:0] axi_bid, axi_rid;")
    e("  reg [31:0] rdata_q;")
    e("  reg        h_krst, h_go;")
    e("  reg [31:0] h_arg0, h_arg1, h_fwin, f_left;")
    e("  reg        f_busy, f_done;")
    e("  reg [23:0] f_start, f_count;")
    e("  // synchronizers into the host domain (2 flops each)")
    e("  reg [1:0]  done_s = 2'b00;")
    e("  reg [23:0] fg_s1 = 24'd0, fg_s2 = 24'd0, fg_bq = 24'd0;")
    e("  assign awready = axi_awready; assign wready = axi_wready; assign bvalid = axi_bvalid;")
    e("  assign bresp = 2'b00; assign bid = axi_bid;")
    e("  assign arready = axi_arready; assign rvalid = axi_rvalid; assign rresp = 2'b00; assign rid = axi_rid;")
    e("  assign rdata = rdata_q;")
    e("  wire do_write = axi_awready && awvalid && axi_wready && wvalid;")
    e("  function [23:0] g2b(input [23:0] g);")
    e("    integer i;")
    e("    begin g2b[23] = g[23]; for (i = 22; i >= 0; i = i - 1) g2b[i] = g2b[i + 1] ^ g[i]; end")
    e("  endfunction")
    e("")
    e("  // kernel-domain registers the host reads (declared here, written in the kernel domain below)")
    e("  reg done_t = 1'b0;")
    e("  reg [23:0] fgray = 24'd0;")
    e("  reg [31:0] cyc_last = 32'd0;")
    for i in range(nw):
        e("  reg [31:0] arg%d = 32'h0;" % i)
    if rw:
        e("  reg [%d:0] res = %d'd0;" % (rw - 1, rw))
    e("  wire [31:0] kstat;")
    e("")
    e("  always @(posedge hclk) begin")
    e("    done_s <= {done_s[0], done_t};")
    e("    fg_s1 <= fgray; fg_s2 <= fg_s1; fg_bq <= g2b(fg_s2);")
    e("  end")
    e("")
    e("  reg [31:0] rmux;")
    e("  always @(*) begin")
    e("    case (axi_araddr)")
    e("      5'd0:  rmux = {31'd0, h_krst};")
    e("      5'd1:  rmux = {31'd0, h_go};")
    e("      5'd2:  rmux = h_arg0;")
    e("      5'd3:  rmux = h_arg1;")
    e("      5'd4:  rmux = {27'd0, f_done, f_busy, h_krst, h_go, done_s[1]};")
    if rw:
        e("      5'd5:  rmux = %s;" % ("res[31:0]" if rw >= 32 else "{%d'd0, res}" % (32 - rw)))
        e("      5'd6:  rmux = %s;" % ("{%d'd0, res[%d:32]}" % (64 - rw, rw - 1) if rw > 32 else "32'd0"))
    e("      5'd7:  rmux = cyc_last;")
    e("      5'd8:  rmux = kstat;")
    for i in range(nw):
        e("      5'd%d:  rmux = arg%d;" % (9 + i, i))
    e("      5'd11: rmux = h_fwin;")
    e("      5'd12: rmux = {30'd0, f_done, f_busy};")
    e("      5'd13: rmux = {8'd0, f_count};")
    e("      5'd14: rmux = {8'd0, 8'd%d, 8'd%d, 8'hB0};" % (nw, rw))
    e("      5'd15: rmux = 32'h%08X;" % MAGIC)
    e("      default: rmux = 32'hD5D5D5D5;")
    e("    endcase")
    e("  end")
    e("")
    e("  always @(posedge hclk or negedge aresetn) begin")
    e("    if (!aresetn) begin")
    e("      axi_awready <= 1'b0; axi_wready <= 1'b0; axi_bvalid <= 1'b0; axi_arready <= 1'b0; axi_rvalid <= 1'b0;")
    e("      axi_bid <= 12'd0; axi_rid <= 12'd0; aw_en <= 1'b1; axi_awaddr <= 5'd0; axi_araddr <= 5'd0;")
    e("      rdata_q <= 32'd0;")
    e("      h_krst <= 1'b1; h_go <= 1'b0; h_arg0 <= 32'd0; h_arg1 <= 32'd0; h_fwin <= 32'd%d;" % FWIN_RESET)
    e("      f_left <= 32'd0; f_busy <= 1'b0; f_done <= 1'b0; f_start <= 24'd0; f_count <= 24'd0;")
    e("    end else begin")
    e("      if (~axi_awready && awvalid && wvalid && aw_en) begin")
    e("        axi_awready <= 1'b1; axi_wready <= 1'b1; axi_awaddr <= awaddr[6:2]; axi_bid <= awid; aw_en <= 1'b0;")
    e("      end else begin")
    e("        axi_awready <= 1'b0; axi_wready <= 1'b0;")
    e("        if (bvalid && bready) aw_en <= 1'b1;")
    e("      end")
    e("      if (do_write) begin")
    e("        case (axi_awaddr)")
    e("          5'd0:  h_krst <= wdata[0];")
    e("          5'd1:  h_go <= ~h_go;")
    e("          5'd2:  h_arg0 <= wdata;")
    e("          5'd3:  h_arg1 <= wdata;")
    e("          5'd11: h_fwin <= wdata;")
    e("          default: ;")
    e("        endcase")
    e("      end")
    e("      if (do_write && ~axi_bvalid) axi_bvalid <= 1'b1;")
    e("      else if (bready && axi_bvalid) axi_bvalid <= 1'b0;")
    e("      if (~axi_arready && arvalid) begin")
    e("        axi_arready <= 1'b1; axi_araddr <= araddr[6:2]; axi_rid <= arid;")
    e("      end else axi_arready <= 1'b0;")
    e("      if (axi_arready && arvalid && ~axi_rvalid) begin axi_rvalid <= 1'b1; rdata_q <= rmux; end")
    e("      else if (axi_rvalid && rready) axi_rvalid <= 1'b0;")
    e("      // frequency counter: FCLK1 edges (the synchronized Gray count) over h_fwin FCLK0 cycles")
    e("      if (do_write && axi_awaddr == 5'd12) begin")
    e("        f_left <= h_fwin; f_start <= fg_bq; f_busy <= 1'b1; f_done <= 1'b0;")
    e("      end else if (f_busy) begin")
    e("        f_left <= f_left - 32'd1;")
    e("        if (f_left == 32'd1) begin f_count <= fg_bq - f_start; f_busy <= 1'b0; f_done <= 1'b1; end")
    e("      end")
    e("    end")
    e("  end")
    e("")
    e("  // ================= kernel domain (clk = FCLK1) =================")
    e("  // reset and GO synchronizers (2 flops, then one for the edge)")
    e("  reg [2:0] rs = 3'b111;")
    e("  reg [2:0] go_s = 3'b000;")
    e("  always @(posedge clk) begin")
    e("    rs <= {rs[1:0], h_krst};")
    e("    go_s <= {go_s[1:0], h_go};")
    e("  end")
    e("  wire grst = rs[2];")
    e("  wire go_e = go_s[2] ^ go_s[1];")
    e("")
    e("  // free-running FCLK1 edge counter, Gray-coded for the crossing (no reset: it only has to count)")
    e("  reg [23:0] fbin = 24'd0;")
    e("  always @(posedge clk) begin fbin <= fbin + 24'd1; fgray <= fbin ^ {1'b0, fbin[23:1]}; end")
    e("")
    e("  // the call FSM (dynsil_wrap.py's; arguments loaded on the GO edge)")
    e("  localparam [1:0] S_IDLE = 2'd0, S_RST = 2'd1, S_RUN = 2'd2;")
    e("  reg [1:0] st = S_IDLE;")
    e("  reg [1:0] rc = 2'd0;")
    e("  reg krst = 1'b1;")
    e("  reg orr = 1'b0;            // every output channel's ready (a register: no constant folds into the kernel)")
    e("  reg [31:0] cyc = 32'd0;")
    for c in chin:
        e("  reg v_%s = 1'b0;" % c)
    for c in chout:
        e("  reg g_%s = 1'b0;" % c)
    for c in chin:
        e("  wire r_%s;" % c)
    for c in chout:
        e("  wire v_o_%s;" % c)
    if rw:
        e("  wire [%d:0] o_%s;" % (rw - 1, dout[0]))
    tk = {c: "(v_o_%s & orr)" % c for c in chout}
    allg = " & ".join("(g_%s | %s)" % (c, tk[c]) for c in chout)
    anyt = " | ".join("(%s & ~g_%s)" % (tk[c], c) for c in chout)
    e("  always @(posedge clk) begin")
    e("    if (grst) begin")
    e("      st <= S_IDLE; krst <= 1'b1; done_t <= 1'b0; orr <= 1'b0; rc <= 2'd0;")
    e("      " + " ".join("v_%s <= 1'b0;" % c for c in chin))
    e("      " + " ".join("g_%s <= 1'b0;" % c for c in chout))
    e("    end else case (st)")
    e("      S_IDLE: begin")
    e("        krst <= 1'b1; orr <= 1'b0;")
    e("        if (go_e) begin")
    e("          st <= S_RST; rc <= 2'd0;")
    for i in range(nw):
        e("          arg%d <= h_arg%d;" % (i, i))
    e("        end")
    e("      end")
    e("      S_RST: begin")
    e("        krst <= 1'b1; rc <= rc + 2'd1;")
    e("        if (rc == 2'd2) begin")
    e("          st <= S_RUN; krst <= 1'b0; orr <= 1'b1; cyc <= 32'd0;")
    e("          " + " ".join("v_%s <= 1'b1;" % c for c in chin))
    e("          " + " ".join("g_%s <= 1'b0;" % c for c in chout))
    e("        end")
    e("      end")
    e("      S_RUN: begin")
    e("        cyc <= cyc + 32'd1;")
    for c in chin:
        e("        if (v_%s & r_%s) v_%s <= 1'b0;" % (c, c, c))
    for c in chout:
        cap = (" res <= o_%s;" % c) if c in dout else ""
        e("        if (%s & ~g_%s) begin g_%s <= 1'b1;%s end" % (tk[c], c, c, cap))
    e("        if (%s) cyc_last <= cyc + 32'd1;" % anyt)
    e("        if (%s) begin st <= S_IDLE; krst <= 1'b1; orr <= 1'b0; done_t <= ~done_t; end" % allg)
    e("      end")
    e("      default: st <= S_IDLE;")
    e("    endcase")
    e("  end")
    e("")
    conn = [".clk(clk)", ".rst(krst)"]
    for c in chin:
        if c in ports:
            ws = words[c]
            w = ports[c][1]
            if len(ws) == 1:
                expr = "arg%d[%d:0]" % (ws[0], w - 1)
            else:
                expr = "{arg%d[%d:0], arg%d}" % (ws[1], w - 33, ws[0])
            conn.append(".%s(%s)" % (c, expr))
        conn += [".%s_valid(v_%s)" % (c, c), ".%s_ready(r_%s)" % (c, c)]
    for c in chout:
        if c in ports:
            conn.append(".%s(o_%s)" % (c, c))
        conn += [".%s_valid(v_o_%s)" % (c, c), ".%s_ready(orr)" % c]
    e("  %s dut (" % kernel)
    e("    " + ",\n    ".join(conn) + ");")
    e("")
    e("  assign kstat = {24'd0, %s, st, done_t};" % (
        "{" + ", ".join(["1'b0"] * (5 - min(5, len(chout))) + ["g_%s" % c for c in chout[:5]]) + "}"))
    e("  assign led_red = done_t;")
    e("  assign led_green = h_krst;")
    e("endmodule")
    e("`default_nettype wire")
    print("\n".join(o))
    sys.stderr.write("board_wrap %s: inputs %s, outputs %s, %d argument words, result %d bits\n" % (
        kernel, chin, chout, nw, rw))


if __name__ == "__main__":
    main()
