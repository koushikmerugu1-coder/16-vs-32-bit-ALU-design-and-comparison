
module alu16 (
    input [15:0] a, b,
    input [3:0] s,
    output reg [31:0] yout
);

always @(*) begin
    case (s)

        4'b0000: yout = a + b;          // Addition
        4'b0001: yout = a - b;          // Subtraction
        4'b0010: yout = a * b;          // Multiplication
        4'b0011: yout = a << 1;         // Left shift
        4'b0100: yout = a + 16'd1;      // Increment
        4'b0101: yout = a - 16'd1;      // Decrement

        4'b0110: yout = {16'b0, (a | b)};   // OR
        4'b0111: yout = {16'b0, (a & b)};   // AND
        4'b1000: yout = {16'b0, (a ^ b)};   // XOR
        4'b1001: yout = {16'b0, (~a)};      // NOT
        4'b1010: yout = {16'b0, ~(a | b)};  // NOR
        4'b1011: yout = {16'b0, ~(a & b)};  // NAND
        4'b1100: yout = {16'b0, ~(a ^ b)};  // XNOR

        4'b1101: yout = {16'b0, a[0], a[15:1]};
                                            // Rotate right

        4'b1110: yout = {16'b0, a[14:0], a[15]};
                                            // Rotate left

        4'b1111: yout = (a > b) ? 32'd1 : 32'd0;
                                            // Comparison

        default: yout = 32'b0;

    endcase
end

endmodule
