`timescale 1ns/1ps

module alu_4bit (
    input  [3:0] A,
    input  [3:0] B,
    input  [2:0] OP,
    output reg  [3:0] RESULT,
    output reg        CARRY_BORROW
);

    always @(*) begin

        RESULT = 4'b0000;
        CARRY_BORROW = 1'b0;

        case (OP)

            // ADDITION
            3'b000: begin
                {CARRY_BORROW, RESULT} = A + B;
            end

            // SUBTRACTION
            3'b001: begin
                RESULT = A - B;
                CARRY_BORROW = 1'b0;
            end

            // AND
            3'b010: begin
                RESULT = A & B;
            end

            // OR
            3'b011: begin
                RESULT = A | B;
            end

            // XOR
            3'b100: begin
                RESULT = A ^ B;
            end

            // INVALID OPERATION
            default: begin
                RESULT = 4'b0000;
                CARRY_BORROW = 1'b0;
            end

        endcase
    end

endmodule
