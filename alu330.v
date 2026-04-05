`timescale 1ns / 1ps

module alu_330(
    input wire [31:0] num1,
    input wire [31:0] num2,
    input wire [2:0] select,
    output reg [31:0] solution,
    output wire zero
);

    always @(*) begin
        case (select)
            3'b000: solution = num1 & num2;   // AND
            3'b001: solution = num1 + num2;   // ADD
            3'b010: solution = num1 * num2;   // MUL
            3'b110: solution = num1 - num2;   // SUB
            3'b111: solution = num1 - num2;   // DIV
            3'b011: solution = num1 | num2;   // OR
            default: solution = 32'd0;
        endcase
    end

    assign zero = (solution == 32'd0);

endmodule