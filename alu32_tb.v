
`timescale 1ns/1ps
`include "alu32.v"

module alu32_tb;

reg [31:0] a, b;
reg [3:0] s;
wire [63:0] yout;

wire signed [63:0] signed_yout;
assign signed_yout = yout;

integer i;

alu32 uut (
    .a(a),
    .b(b),
    .s(s),
    .yout(yout)
);

initial begin

    $dumpfile("alu32.vcd");
    $dumpvars(0, alu32_tb);

    a = 32'd200;
    b = 32'd320;

    $monitor("Time=%0t A=%d B=%d S=%b Y=%d",
             $time, a, b, s, signed_yout);

    for (i = 0; i < 16; i = i + 1) begin
        s = i;
        #10;
    end

    $finish;

end

endmodule
