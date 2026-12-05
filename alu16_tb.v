
`timescale 1ns/1ps
`include"alu16.v"
module alu16_tb;

reg [15:0] a, b;
reg [3:0] s;
wire [31:0] yout;

wire signed [31:0] signed_yout;
assign signed_yout = yout;

integer i;

alu16 uut (
    .a(a),
    .b(b),
    .s(s),
    .yout(yout)
);

initial begin

    $dumpfile("alu16.vcd");
    $dumpvars(0, alu16_tb);

    a = 16'd20;
    b = 16'd30;DLDFUIKSLKKDR9KDDRKLH9ILFDKKLDRH09DFHIDFG8DFN DRU XFM80DR9ESMHXD;8DF9G;LD 09OEU-0KHLKD8H,RM9 D[PDR,PFPDO-AE]

    $monitor("Time=%0t A=%d B=%d S=%b Y=%d",
             $time, a, b, s, signed_yout);

    for (i = 0; i < 16; i = i + 1) begin
        s = i;
        #10;
    end

    $finish;

end

endmodule
