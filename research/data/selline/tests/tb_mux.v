// tb_mux.v -- select-driven mux.
//
// The property that distinguishes this cell from the merge, and the reason it
// is what sits at the bottom of an if, is that THE UNSELECTED INPUT KEEPS ITS
// TOKEN.  So the bench holds a token standing on both inputs at all times and
// checks, every round, that only the branch the control named was consumed and
// the other one is still exactly where it was, value intact.
//
// That is also why the inputs are driven with offer/retract rather than send:
// a token that is offered and not taken is the normal, correct state of a
// mux input, and a testbench that can only do complete handshakes cannot
// express it.
//
// One line per input (2026-12-23): the two legs are built at different
// lengths (DELAY0 = 2, DELAY1 = 9), and every round checks that the request
// took the SELECTED input's leg -- control-to-output latency on an x round
// short, on a y round longer by about seven hops -- so a cell that wired the
// legs crosswise, or still had one line behind the OR, fails here.  A second
// phase sends the rounds back to back (no idle gap, the next control token
// raised as soon as the previous one is acknowledged, alternating s), which is
// where the OR behind the lines would glitch if one leg could still be high
// when the other rises: bd_monitor counts every z_req edge.
// BD_SIM_DEFS=-DTB_MUX_FASTFALL builds the legs as FASTFALL lines.

`timescale 1ps / 1ps

module tb_mux;

    localparam integer W = 8;
    localparam integer H = `BD_HOP_PS;
    localparam integer T = 12 * H;

    integer errors = 0;
    integer i;

    task fail(input [511:0] why);
    begin
        errors = errors + 1;
        $display("  FAIL %0s at %0t", why, $time);
    end
    endtask

    reg rst = 1'b1;

    wire         x_req, x_ack;      wire [W-1:0] x_data;
    wire         y_req, y_ack;      wire [W-1:0] y_data;
    wire         c_req, c_ack;      wire [0:0]   c_data;
    wire         z_req, z_ack;      wire [W-1:0] z_data;

    bd_source #(.W(W)) xsrc (.req(x_req), .ack(x_ack), .data(x_data));
    bd_source #(.W(W)) ysrc (.req(y_req), .ack(y_ack), .data(y_data));
    bd_source #(.W(1)) csrc (.req(c_req), .ack(c_ack), .data(c_data));

`ifdef TB_MUX_FASTFALL
    localparam integer FF = 1;
`else
    localparam integer FF = 0;
`endif
    localparam integer D0 = 2, D1 = 9;
    bd_mux #(.W(W), .DELAY0(D0), .DELAY1(D1), .FASTFALL(FF)) dut (
        .rst(rst),
        .x_req(x_req), .x_ack(x_ack), .x_data(x_data),
        .y_req(y_req), .y_ack(y_ack), .y_data(y_data),
        .ctl_req(c_req), .ctl_ack(c_ack), .s(c_data[0]),
        .z_req(z_req), .z_ack(z_ack), .z_data(z_data));

    bd_sink #(.W(W)) zsnk (.req(z_req), .ack(z_ack), .data(z_data));

    bd_monitor #(.W(W), .CHAN("mux-z")) mz (.req(z_req), .ack(z_ack), .data(z_data));

    // Exclusivity of the joins: the two branches may never be acknowledged in
    // the same transaction.
    reg watching = 1'b0;
    always @* if (watching && x_ack === 1'b1 && y_ack === 1'b1)
        fail("both branches acknowledged at once");

    // Control-to-output latency of the last round: c_req rise to z_req rise.
    time t_c, t_z;
    always @(posedge c_req) t_c = $time;
    always @(posedge z_req) t_z = $time;
    time lat_x_max, lat_y_min;
    initial begin lat_x_max = 0; lat_y_min = 0; end
    task note_lat(input sv);
    begin
        if (t_z <= t_c) fail("z_req did not rise after the control token");
        else if (sv) begin
            if (lat_y_min == 0 || t_z - t_c < lat_y_min) lat_y_min = t_z - t_c;
        end else begin
            if (t_z - t_c > lat_x_max) lat_x_max = t_z - t_c;
        end
    end
    endtask

    // -- one round ----------------------------------------------------------
    // The control send and the selected input's retraction have to run
    // concurrently: ctl_ack is z_ack, and z_ack cannot fall until the taken
    // branch has dropped its request, so a sequential bench would deadlock.
    reg [W-1:0] xheld, yheld;
    task round(input sv);
    begin
        xheld = x_data;
        yheld = y_data;
        fork
            csrc.send({sv});
            begin
                if (sv) begin wait (y_ack === 1'b1); ysrc.retract; end
                else    begin wait (x_ack === 1'b1); xsrc.retract; end
            end
        join
        #(2 * T);
    end
    endtask

    integer nz;
    reg [7:0] nx, ny;

    initial begin
        $display("tb_mux");
        #(4 * T);
        rst = 1'b0;
        #(4 * T);
        mz.arm; watching = 1'b1;

        nx = 8'h10;
        ny = 8'hA0;
        xsrc.offer(nx);
        ysrc.offer(ny);
        #(2 * T);

        nz = 0;
        for (i = 0; i < 16; i = i + 1) begin
            // A fixed pattern for the first four so both repeats and switches
            // are covered deterministically, then random.
            reg sv;
            sv = (i < 4) ? i[0] : ($random & 1);

            round(sv);
            nz = nz + 1;
            note_lat(sv);

            if (zsnk.n != nz) fail("mux dropped a token");
            else if (zsnk.seen[nz-1] !== (sv ? yheld : xheld)) begin
                errors = errors + 1;
                $display("  FAIL s=%b: got %h expected %h at %0t",
                         sv, zsnk.seen[nz-1], sv ? yheld : xheld, $time);
            end

            // The branch that was not named must still be standing there,
            // request up, value unchanged, never acknowledged.
            if (sv) begin
                if (x_req !== 1'b1 || x_data !== xheld)
                    fail("unselected x token was disturbed");
                ny = ny + 1;
                ysrc.offer(ny);
            end else begin
                if (y_req !== 1'b1 || y_data !== yheld)
                    fail("unselected y token was disturbed");
                nx = nx + 1;
                xsrc.offer(nx);
            end
            #(2 * T);
        end

        $display("  %0d rounds, %0d tokens out", 16, zsnk.n);

        // -- back to back: no idle time between rounds, s alternating ------
        // The selected input is re-offered by the same fork that sends the
        // control, so the next round's control token can rise as soon as
        // ctl_ack has fallen.
        for (i = 0; i < 16; i = i + 1) begin : b2b
            reg sv;
            sv = i[0] ^ (i >= 8 ? i[1] : 1'b0);
            xheld = x_data;
            yheld = y_data;
            fork
                csrc.send({sv});
                begin
                    if (sv) begin
                        wait (y_ack === 1'b1); ysrc.retract;
                        ny = ny + 1; ysrc.offer(ny);
                    end else begin
                        wait (x_ack === 1'b1); xsrc.retract;
                        nx = nx + 1; xsrc.offer(nx);
                    end
                end
            join
            nz = nz + 1;
            note_lat(sv);
            if (zsnk.n != nz) fail("mux dropped a token (back to back)");
            else if (zsnk.seen[nz-1] !== (sv ? yheld : xheld)) begin
                errors = errors + 1;
                $display("  FAIL b2b s=%b: got %h expected %h at %0t",
                         sv, zsnk.seen[nz-1], sv ? yheld : xheld, $time);
            end
        end
        $display("  back to back: %0d tokens out", zsnk.n);

        // The request must have taken the selected input's own leg.
        $display("  latency c_req->z_req: x max %0t, y min %0t (legs %0d / %0d, hop %0d)",
                 lat_x_max, lat_y_min, D0, D1, H);
        if (!(lat_y_min > lat_x_max + (D1 - D0 - 2) * `BD_HOP_PS / 2))
            fail("the y round's request did not take the longer y leg");
        if (lat_x_max == 0 || lat_y_min == 0) fail("a latency was not measured");

        errors = errors + mz.errors;
        if (errors == 0) $display("tb_mux PASS");
        else             $display("tb_mux FAIL (%0d)", errors);
        $finish;
    end

    initial begin
        #60_000_000;
        $display("tb_mux FAIL (timeout)");
        $finish;
    end
endmodule
