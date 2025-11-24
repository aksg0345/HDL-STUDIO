`timescale 1ns/1ps

// ======================================================
// =============== AXI-STREAM DESIGN ====================
//      master + slave inside single module
// ======================================================
module axis_design (
    input  wire       clk,
    input  wire       rst,
    output reg        tvalid,
    input  wire       tready,
    output reg [7:0]  tdata,
    output reg        tlast
);

    reg [2:0] count;

    always @(posedge clk) begin
        if (rst) begin
            tvalid <= 0;
            tdata  <= 0;
            tlast  <= 0;
            count  <= 0;
        end else begin
            tvalid <= 1;

            if (tvalid && tready) begin
                tdata <= count;
                tlast <= (count == 3);  // last on 4th byte
                count <= count + 1;
            end
        end
    end

endmodule


// ======================================================
// =============== AXI-STREAM SLAVE =====================
// ======================================================
module axis_slave (
    input  wire      clk,
    input  wire      rst,
    input  wire      tvalid,
    output reg       tready,
    input  wire [7:0] tdata,
    input  wire      tlast
);

    always @(posedge clk) begin
        if (rst) begin
            tready <= 1;
        end 
        else begin
            tready <= 1; // always ready

            if (tvalid && tready) begin
                $display("SLAVE RECEIVED: DATA=%0d  LAST=%b", tdata, tlast);
            end
        end
    end
endmodule



