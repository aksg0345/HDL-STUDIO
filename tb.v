// ======================================================
// ==================== TESTBENCH =======================
// ======================================================
module tb;

    reg clk = 0;
    reg rst = 1;

    wire        tvalid, tready, tlast;
    wire [7:0]  tdata;

    // Instantiate design
    axis_design dut (
        .clk(clk),
        .rst(rst),
        .tvalid(tvalid),
        .tready(tready),
        .tdata(tdata),
        .tlast(tlast)
    );

    // Instantiate slave
    axis_slave slave_inst (
        .clk(clk),
        .rst(rst),
        .tvalid(tvalid),
        .tready(tready),
        .tdata(tdata),
        .tlast(tlast)
    );

    // clock
    always #5 clk = ~clk;

    initial begin
        $dumpfile("axis.vcd");
        $dumpvars(0, tb);

        #20 rst = 0;
        #200 $finish;
    end
endmodule
