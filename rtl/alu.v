module alu #(
    parameter WIDTH = 8
)(
    input  [WIDTH-1:0] A,
    input  [WIDTH-1:0] B,
    input  [2:0] opcode,
    output reg [WIDTH-1:0] result
);

    always @(*) begin
        case (opcode)

            3'b000: result = A + B;          // Addition

            3'b001: result = A - B;          // Subtraction

            3'b010: result = A & B;          // Bitwise AND

            3'b011: result = A | B;          // Bitwise OR

            3'b100: result = A ^ B;          // Bitwise XOR

            3'b101: result = A << 1;         // Logical Left Shift

            3'b110: result = A >> 1;         // Logical Right Shift

            3'b111: result = (A < B) ? 
                             {{(WIDTH-1){1'b0}}, 1'b1} :
                             {WIDTH{1'b0}};    // Less Than Comparison

            default: result = {WIDTH{1'b0}};

        endcase
    end

endmodule
