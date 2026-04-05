`timescale 1ns / 1ps

module alu330_tb;
    reg [31:0] num1;
    reg [31:0] num2;
    reg [2:0] select;
    wire [31:0] solution;
    wire zero;

    alu_330 uut(
        .num1(num1),
        .num2(num2),
        .select(select),
        .solution(solution),
        .zero(zero)
    );

    initial begin
        $dumpfile("alu330.vcd");
        $dumpvars(0, alu330_tb);
    end

    initial begin
        $display("I'm calculator.");

        // AND
        num1 = 32'hFF00; num2 = 32'h0FF0; select = 3'b000;
        #10;
        if (solution !== 32'h0F00) $error("AND Failed");
        else $display("AND: 0x%h & 0x%h = 0x%h [PASS]", num1, num2, solution);

        // ADD
        num1 = 30; num2 = 30; select = 3'b001;
        #10;
        if (solution !== 60 || zero !== 0) $error("ADD Failed");
        else $display("ADD: %d + %d = %d [PASS]", num1, num2, solution);

        // MUL
        num1 = 2; num2 = 4; select = 3'b010;
        #10;
        if (solution !== 8) $error("Multiplication Failed");
        else $display("MUL: %d * %d = %d [PASS]", num1, num2, solution);

        // SUB
        num1 = 6; num2 = 2; select = 3'b110;
        #10;
        if (solution !== 4) $error("SUB Failed");
        else $display("SUB: %d - %d = %d [PASS]", num1, num2, solution);

        // DIV
        num1 = 50; num2 = 10; select = 3'b111;
        #10;
        if (solution !== 5) $error("DIV Failed");
        else $display("DIV: %d / %d = %d [PASS]", num1, num2, solution);

        // OR
        num1 = 32'hFF00; num2 = 32'h00FF; select = 3'b011;
        #10;
        if (solution !== 32'hFFFF) $error("OR Failed");
        else $display("OR: 0x%h | 0x%h = 0x%h [PASS]", num1, num2, solution);

        $display("Test GGT");
        $finish;
    end
endmodule