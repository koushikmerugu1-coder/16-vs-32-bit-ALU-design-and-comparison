module alu16_top (
     input [3:0] SW,
     output [7:0] LD
);
     wire [31:0] yout;
     alu16 uut (
         .a(16'd100), .b(16'd200),
         .s(SW), .yout(yout)
     );
     assign LD = yout[7:0];
endmodule
