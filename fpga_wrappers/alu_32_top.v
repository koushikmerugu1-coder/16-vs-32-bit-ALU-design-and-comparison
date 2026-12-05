module alu_32_top (
     input [3:0] SW,
     output [7:0] LD
);
     wire [63:0] yout;
     alu_32 uut (
         .a(32'd1000), .b(32'd500),
         .s(SW), .yout(yout)
     );
     assign LD = yout[7:0];
endmodule
